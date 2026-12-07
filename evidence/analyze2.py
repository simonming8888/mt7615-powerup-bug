#!/usr/bin/env python3
"""Find the 7 PowerUp string references in RTMPSetProfileParameters via
$LCxxx local symbols + HI16/LO16 relocations, then disassemble around
each to find the store instructions and their target array offsets.
"""
import sys
sys.path.insert(0, "/home/hatch/.local/lib/python3.12/site-packages")
from elftools.elf.elffile import ELFFile
from capstone import Cs, CS_ARCH_MIPS, CS_MODE_MIPS32, CS_MODE_LITTLE_ENDIAN
import struct

KO = "/home/hatch/workspace/research/mt7615-ko/mt_7615e.ko"

POWERUP_KEYS = [
    "PowerUpCckOfdm",
    "PowerUpHT20",
    "PowerUpHT40",
    "PowerUpVHT20",
    "PowerUpVHT40",
    "PowerUpVHT80",
    "PowerUpVHT160",
]

with open(KO, "rb") as f:
    elf = ELFFile(f)
    text_sec = elf.get_section_by_name(".text")
    text_data = text_sec.data()
    str_sec = elf.get_section_by_name(".rodata.str1.4")
    str_data = str_sec.data()
    symtab = elf.get_section_by_name(".symtab")
    rel_sec = elf.get_section_by_name(".rel.text")

    # String offsets within .rodata.str1.4
    str_off = {}
    for key in POWERUP_KEYS:
        idx = str_data.find(key.encode() + b"\x00")
        str_off[key] = idx

    # Find $LC symbols with matching values
    lc_by_value = {}
    for sym in symtab.iter_symbols():
        if sym.name.startswith("$LC") and sym.entry["st_shndx"] == 17:
            lc_by_value[sym.entry["st_value"]] = sym.name
    print("LC symbols matching PowerUp strings:")
    lc_for_key = {}
    for key in POWERUP_KEYS:
        off = str_off[key]
        name = lc_by_value.get(off)
        lc_for_key[key] = name
        print(f"  {key}: offset 0x{off:x} -> {name}")

    # Find HI16 relocations referencing those $LC symbols
    # Build map: symbol index -> symbol name
    sym_names = {}
    for i, sym in enumerate(symtab.iter_symbols()):
        sym_names[i] = sym.name

    # For each key, find the .text addresses (HI16 reloc offsets) that load it
    refs = {k: [] for k in POWERUP_KEYS}
    for rel in rel_sec.iter_relocations():
        sym_idx = rel["r_info_sym"]
        rtype = rel["r_info_type"]
        name = sym_names.get(sym_idx, "")
        # find which key this $LC belongs to
        for key in POWERUP_KEYS:
            if lc_for_key.get(key) == name and rtype == 5:  # HI16
                refs[key].append(rel["r_offset"])
    print()
    for key in POWERUP_KEYS:
        addrs = sorted(set(refs[key]))
        print(f"{key}: HI16 refs at .text offsets: {[hex(a) for a in addrs]}")

    # Disassemble RTMPSetProfileParameters
    func_start = 0xC2D04
    func_size = 0x8474
    code = text_data[func_start:func_start+func_size]
    md = Cs(CS_ARCH_MIPS, CS_MODE_MIPS32 + CS_MODE_LITTLE_ENDIAN)
    md.detail = True
    insns = list(md.disasm(code, func_start))
    insn_by_addr = {i.address: i for i in insns}

    # For each key, look at the code around the HI16 ref (the lui) and find the
    # following jal to RTMPGetKeyParameter, then the stores after it.
    # The lui is at refs[key]; the addiu (LO16) follows; then args set up, then jal.
    print()
    for key in POWERUP_KEYS:
        for ref in sorted(set(refs[key])):
            # print instructions from ref to ref+0x60
            print(f"--- {key} ref at 0x{ref:x} ---")
            for a in range(ref, ref+0x50, 4):
                ins = insn_by_addr.get(a)
                if ins:
                    print(f"  {ins.address:08x}: {ins.mnemonic}\t{ins.op_str}")
            print()
