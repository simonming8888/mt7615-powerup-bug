#!/usr/bin/env python3
"""Analyze mt_7615e.ko (5.0.5.2) for the PowerUp copy-paste bug.

Finds the 7 RTMPGetKeyParameter("PowerUpXXX") call sites in
RTMPSetProfileParameters, then for each block determines the target
array offset used by the store instructions (sb) that write the
parsed values. If all 7 blocks store to the SAME offset, the bug
exists (all write to cPowerUpCckOfdm). If they differ, no bug.
"""
import sys
sys.path.insert(0, "/home/hatch/.local/lib/python3.12/site-packages")
from elftools.elf.elffile import ELFFile
from capstone import Cs, CS_ARCH_MIPS, CS_MODE_MIPS32, CS_MODE_LITTLE_ENDIAN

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
    text_off = text_sec["sh_offset"]  # file offset of .text
    str_sec = elf.get_section_by_name(".rodata.str1.4")
    str_data = str_sec.data()
    str_off = str_sec["sh_offset"]

    # Find file offsets of the PowerUp strings
    str_addrs = {}
    for key in POWERUP_KEYS:
        idx = str_data.find(key.encode() + b"\x00")
        if idx < 0:
            print(f"STRING NOT FOUND: {key}")
            continue
        str_addrs[key] = idx  # offset within .rodata.str1.4
        print(f"string {key}: .rodata.str1.4+0x{idx:x} (file 0x{str_off+idx:x})")

    # Find relocations in .rel.text that reference .rodata.str1.4 at those offsets
    rel_sec = elf.get_section_by_name(".rel.text")
    # rel.text entries: r_offset (in .text), r_info (sym+type), addend is in place (REL, no explicit addend for MIPS? actually MIPS REL has addend in the instruction)
    # For MIPS, relocation type: R_MIPS_HI16=5, R_MIPS_LO16=6
    # We need the symbol table to resolve which symbol each reloc refers to
    symtab = elf.get_section_by_name(".symtab")
    # Get section index of .rodata.str1.4
    str_sec_idx = None
    for i, s in enumerate(elf.iter_sections()):
        if s.name == ".rodata.str1.4":
            str_sec_idx = i
            break
    print(f".rodata.str1.4 section index: {str_sec_idx}")

    # Map: (section_offset_of_string) -> list of .text offsets that reference it
    refs = {k: [] for k in POWERUP_KEYS}
    for rel in rel_sec.iter_relocations():
        sym_idx = rel["r_info_sym"]
        rtype = rel["r_info_type"]
        sym = symtab.get_symbol(sym_idx)
        # MIPS HI16/LO16 relocs against a section symbol
        if sym.name == ".rodata.str1.4" or sym.entry["st_shndx"] == str_sec_idx:
            # The addend is embedded in the instruction at r_offset (MIPS REL)
            # Read the instruction to get the immediate
            insn_off = rel["r_offset"]
            if insn_off + 4 <= len(text_data):
                import struct
                word = struct.unpack("<I", text_data[insn_off:insn_off+4])[0]
                imm = word & 0xFFFF
                # sign-extend for LO16, but for HI16 it's the high part
                # The referenced target = section_base + imm (for LO16) or (imm<<16) for HI16
                # For our purpose, track HI16 (type 5) which gives high 16 bits
                if rtype == 5:  # R_MIPS_HI16
                    target_hi = imm
                    # target offset within section = (imm << 16) >> 16? Actually HI16 gives upper 16 bits of (S + A)
                    # We approximate: the string offset's high 16 bits
                    for key, soff in str_addrs.items():
                        if (soff >> 16) == target_hi or (soff & 0xFFFF0000) >> 16 == target_hi:
                            refs[key].append((insn_off, "HI16", rtype))
                elif rtype == 6:  # R_MIPS_LO16
                    for key, soff in str_addrs.items():
                        if (soff & 0xFFFF) == imm:
                            refs[key].append((insn_off, "LO16", rtype))
    print()
    for key in POWERUP_KEYS:
        print(f"{key}: {len(refs[key])} reloc refs: {refs[key][:6]}")

    # Disassemble RTMPSetProfileParameters: .text offset 0xc2d04, size 0x8474
    func_start = 0xC2D04
    func_size = 0x8474
    func_end = func_start + func_size
    code = text_data[func_start:func_end]
    md = Cs(CS_ARCH_MIPS, CS_MODE_MIPS32 + CS_MODE_LITTLE_ENDIAN)
    md.detail = True
    insns = list(md.disasm(code, func_start))
    print(f"\ndisassembled {len(insns)} instructions in RTMPSetProfileParameters (0x{func_start:x}-0x{func_end:x})")

    # Find jal instructions (call to RTMPGetKeyParameter at 0xbf0d8)
    # In relocatable code, jal target is a relocation; find jal insns and check reloc
    # Simpler: find all 'jal' and record their addresses
    jal_addrs = [i.address for i in insns if i.mnemonic == "jal"]
    print(f"jal instructions: {len(jal_addrs)}")
    # Save disassembly for inspection
    with open("/home/hatch/workspace/research/mt7615-ko/RTMPSetProfileParameters.asm", "w") as out:
        for i in insns:
            out.write(f"{i.address:08x}: {i.mnemonic}\t{i.op_str}\n")
    print("wrote RTMPSetProfileParameters.asm")
