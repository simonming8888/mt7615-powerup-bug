000c2d04: addiu	$sp, $sp, -0x98
000c2d08: addiu	$a2, $zero, 0x800
000c2d0c: sw	$s1, 0x74($sp)
000c2d10: sw	$s0, 0x70($sp)
000c2d14: move	$s1, $a1
000c2d18: move	$s0, $a0
000c2d1c: addiu	$a1, $sp, 0x28
000c2d20: move	$a0, $zero
000c2d24: sw	$ra, 0x94($sp)
000c2d28: sw	$fp, 0x90($sp)
000c2d2c: sw	$s7, 0x8c($sp)
000c2d30: sw	$s6, 0x88($sp)
000c2d34: sw	$s5, 0x84($sp)
000c2d38: sw	$s4, 0x80($sp)
000c2d3c: sw	$s3, 0x7c($sp)
000c2d40: jal	0
000c2d44: sw	$s2, 0x78($sp)
000c2d48: lw	$v0, 0x28($sp)
000c2d4c: bnez	$v0, 0xc2d5c
000c2d50: lui	$s2, 0x36
000c2d54: j	0xcb148
000c2d58: addiu	$v0, $zero, 1
000c2d5c: addu	$s2, $s0, $s2
000c2d60: jal	0
000c2d64: lw	$a0, 0x6b54($s2)
000c2d68: move	$a0, $s0
000c2d6c: jal	0
000c2d70: sw	$v0, 0x54($sp)
000c2d74: jal	0
000c2d78: move	$a0, $s0
000c2d7c: lui	$a0, 0
000c2d80: lw	$a1, 0x28($sp)
000c2d84: addiu	$v0, $zero, 1
000c2d88: addiu	$a0, $a0, 0
000c2d8c: addiu	$a2, $zero, 0x19
000c2d90: move	$a3, $s1
000c2d94: jal	0
000c2d98: sw	$v0, 0x10($sp)
000c2d9c: beqz	$v0, 0xc2e64
000c2da0: lw	$a0, 0x28($sp)
000c2da4: move	$a1, $zero
000c2da8: addiu	$a2, $zero, 0xa
000c2dac: jal	0
000c2db0: lui	$s4, 0xd
000c2db4: addu	$s4, $s0, $s4
000c2db8: andi	$s3, $v0, 0xff
000c2dbc: sb	$s3, 0x1db2($s4)
000c2dc0: jal	0
000c2dc4: lw	$a0, 0x6b54($s2)
000c2dc8: sltu	$v0, $v0, $s3
000c2dcc: beqz	$v0, 0xc2e30
000c2dd0: lui	$s3, 0
000c2dd4: jal	0
000c2dd8: lw	$a0, 0x6b54($s2)
000c2ddc: sb	$v0, 0x1db2($s4)
000c2de0: move	$a1, $v0
000c2de4: lw	$v0, ($s3)
000c2de8: andi	$v0, $v0, 0x1000
000c2dec: beqz	$v0, 0xc2e68
000c2df0: lui	$a0, 0
000c2df4: lui	$v0, 0
000c2df8: lw	$v0, 0x1b0($v0)
000c2dfc: andi	$v0, $v0, 1
000c2e00: beqz	$v0, 0xc2e68
000c2e04: nop	
000c2e08: lw	$a0, 0x6b54($s2)
000c2e0c: jal	0
000c2e10: sw	$a1, 0x5c($sp)
000c2e14: lui	$a0, 0
000c2e18: lw	$a1, 0x5c($sp)
000c2e1c: addiu	$a0, $a0, 0
000c2e20: jal	0
000c2e24: move	$a2, $v0
000c2e28: j	0xc2e68
000c2e2c: lui	$a0, 0
000c2e30: lw	$v0, ($s3)
000c2e34: andi	$v0, $v0, 0x1000
000c2e38: beqz	$v0, 0xc2e68
000c2e3c: lui	$a0, 0
000c2e40: lui	$v0, 0
000c2e44: lw	$v0, 0x1b0($v0)
000c2e48: andi	$v0, $v0, 1
000c2e4c: beqz	$v0, 0xc2e6c
000c2e50: lw	$a1, 0x28($sp)
000c2e54: lui	$a0, 0
000c2e58: lbu	$a1, 0x1db2($s4)
000c2e5c: jal	0
000c2e60: addiu	$a0, $a0, 0
000c2e64: lui	$a0, 0
000c2e68: lw	$a1, 0x28($sp)
000c2e6c: addiu	$v0, $zero, 1
000c2e70: addiu	$a0, $a0, 0
000c2e74: addiu	$a2, $zero, 0x19
000c2e78: move	$a3, $s1
000c2e7c: jal	0
000c2e80: sw	$v0, 0x10($sp)
000c2e84: beqz	$v0, 0xc2f08
000c2e88: lui	$v0, 0xd
000c2e8c: lw	$a1, 0x28($sp)
000c2e90: move	$a0, $s0
000c2e94: jal	0
000c2e98: move	$a2, $zero
000c2e9c: beqz	$v0, 0xc2f08
000c2ea0: lui	$v0, 0xd
000c2ea4: lui	$s3, 0
000c2ea8: lw	$v0, ($s3)
000c2eac: andi	$v0, $v0, 0x1000
000c2eb0: beqz	$v0, 0xc2f08
000c2eb4: lui	$v0, 0xd
000c2eb8: lui	$v0, 0
000c2ebc: lw	$v0, 0x1b0($v0)
000c2ec0: andi	$v0, $v0, 1
000c2ec4: beqz	$v0, 0xc2f08
000c2ec8: lui	$v0, 0xd
000c2ecc: lui	$v1, 0x24
000c2ed0: addu	$v1, $s0, $v1
000c2ed4: lui	$a0, 0
000c2ed8: lbu	$a1, 0x3bf($v1)
000c2edc: lbu	$a2, 0x3c0($v1)
000c2ee0: lbu	$a3, 0x3c1($v1)
000c2ee4: lbu	$v0, 0x3c4($v1)
000c2ee8: lbu	$t0, 0x3c2($v1)
000c2eec: lbu	$v1, 0x3c3($v1)
000c2ef0: addiu	$a0, $a0, 0
000c2ef4: sw	$t0, 0x10($sp)
000c2ef8: sw	$v1, 0x14($sp)
000c2efc: jal	0
000c2f00: sw	$v0, 0x18($sp)
000c2f04: lui	$v0, 0xd
000c2f08: addu	$v0, $s0, $v0
000c2f0c: addiu	$v1, $zero, 0x7615
000c2f10: lhu	$v0, 0x13a8($v0)
000c2f14: beq	$v0, $v1, 0xc2f24
000c2f18: addiu	$v1, $zero, 0x7637
000c2f1c: bne	$v0, $v1, 0xc2f54
000c2f20: addiu	$v1, $zero, 0x7622
000c2f24: lui	$s3, 0x24
000c2f28: ori	$s3, $s3, 0x3cb
000c2f2c: lui	$s5, 0xd
000c2f30: lui	$s7, 0
000c2f34: addu	$s3, $s0, $s3
000c2f38: addu	$s5, $s0, $s5
000c2f3c: addiu	$s7, $s7, 0
000c2f40: addiu	$s2, $zero, 1
000c2f44: addiu	$s4, $sp, 0x38
000c2f48: addiu	$s6, $zero, 1
000c2f4c: j	0xc301c
000c2f50: lui	$fp, 0
000c2f54: beq	$v0, $v1, 0xc2f24
000c2f58: addiu	$v1, $zero, 0x6632
000c2f5c: beq	$v0, $v1, 0xc2f24
000c2f60: addiu	$v1, $zero, 0x7663
000c2f64: bne	$v0, $v1, 0xc3030
000c2f68: lui	$a0, 0
000c2f6c: j	0xc2f28
000c2f70: lui	$s3, 0x24
000c2f74: addiu	$a1, $zero, 0x10
000c2f78: move	$a2, $s7
000c2f7c: jal	0
000c2f80: move	$a3, $s2
000c2f84: lw	$a1, 0x28($sp)
000c2f88: move	$a0, $s4
000c2f8c: addiu	$a2, $zero, 0x19
000c2f90: move	$a3, $s1
000c2f94: jal	0
000c2f98: sw	$s6, 0x10($sp)
000c2f9c: beqz	$v0, 0xc3014
000c2fa0: lw	$a1, 0x28($sp)
000c2fa4: move	$a0, $s0
000c2fa8: jal	0
000c2fac: andi	$a2, $s2, 0xff
000c2fb0: beqz	$v0, 0xc3014
000c2fb4: lw	$v0, ($fp)
000c2fb8: andi	$v0, $v0, 0x1000
000c2fbc: beqz	$v0, 0xc3014
000c2fc0: lui	$v1, 0
000c2fc4: addiu	$v1, $v1, 0
000c2fc8: lw	$v0, 0x30($v1)
000c2fcc: andi	$v0, $v0, 1
000c2fd0: beqz	$v0, 0xc3018
000c2fd4: addiu	$s2, $s2, 1
000c2fd8: addiu	$s2, $s2, -1
000c2fdc: lbu	$v0, 2($s3)
000c2fe0: lbu	$a3, 1($s3)
000c2fe4: sw	$v0, 0x10($sp)
000c2fe8: lbu	$v0, 3($s3)
000c2fec: lbu	$a2, ($s3)
000c2ff0: sw	$v0, 0x14($sp)
000c2ff4: lbu	$v0, 4($s3)
000c2ff8: lui	$a0, 0
000c2ffc: sw	$v0, 0x18($sp)
000c3000: lbu	$v0, 5($s3)
000c3004: addiu	$a0, $a0, 0
000c3008: move	$a1, $s2
000c300c: jal	0
000c3010: sw	$v0, 0x1c($sp)
000c3014: addiu	$s2, $s2, 1
000c3018: addiu	$s3, $s3, 6
000c301c: lbu	$v0, 0x1db2($s5)
000c3020: slt	$v0, $s2, $v0
000c3024: bnez	$v0, 0xc2f74
000c3028: move	$a0, $s4
000c302c: lui	$a0, 0
000c3030: lw	$a1, 0x28($sp)
000c3034: addiu	$v0, $zero, 1
000c3038: addiu	$a0, $a0, 0
000c303c: addiu	$a2, $zero, 0x19
000c3040: move	$a3, $s1
000c3044: jal	0
000c3048: sw	$v0, 0x10($sp)
000c304c: beqz	$v0, 0xc30a8
000c3050: lui	$a0, 0
000c3054: lw	$a1, 0x28($sp)
000c3058: lui	$s3, 0
000c305c: move	$a0, $s0
000c3060: jal	0
000c3064: addiu	$a2, $zero, 2
000c3068: lw	$v0, ($s3)
000c306c: andi	$v0, $v0, 0x1000
000c3070: beqz	$v0, 0xc30a8
000c3074: lui	$a0, 0
000c3078: lui	$v0, 0
000c307c: lw	$v0, 0x1b0($v0)
000c3080: andi	$v0, $v0, 1
000c3084: beqz	$v0, 0xc30ac
000c3088: lw	$a1, 0x28($sp)
000c308c: lui	$v0, 0x24
000c3090: addu	$v0, $s0, $v0
000c3094: lui	$a0, 0
000c3098: lbu	$a1, 0x438($v0)
000c309c: jal	0
000c30a0: addiu	$a0, $a0, 0
000c30a4: lui	$a0, 0
000c30a8: lw	$a1, 0x28($sp)
000c30ac: addiu	$v0, $zero, 1
000c30b0: addiu	$a0, $a0, 0
000c30b4: addiu	$a2, $zero, 0x19
000c30b8: move	$a3, $s1
000c30bc: jal	0
000c30c0: sw	$v0, 0x10($sp)
000c30c4: beqz	$v0, 0xc3120
000c30c8: lui	$a0, 0
000c30cc: lw	$a1, 0x28($sp)
000c30d0: lui	$s3, 0
000c30d4: move	$a0, $s0
000c30d8: jal	0
000c30dc: addiu	$a2, $zero, 1
000c30e0: lw	$v0, ($s3)
000c30e4: andi	$v0, $v0, 0x1000
000c30e8: beqz	$v0, 0xc3120
000c30ec: lui	$a0, 0
000c30f0: lui	$v0, 0
000c30f4: lw	$v0, 0x1b0($v0)
000c30f8: andi	$v0, $v0, 1
000c30fc: beqz	$v0, 0xc3124
000c3100: lw	$a1, 0x28($sp)
000c3104: lui	$v0, 0x24
000c3108: addu	$v0, $s0, $v0
000c310c: lui	$a0, 0
000c3110: lbu	$a1, 0x439($v0)
000c3114: jal	0
000c3118: addiu	$a0, $a0, 0
000c311c: lui	$a0, 0
000c3120: lw	$a1, 0x28($sp)
000c3124: addiu	$v0, $zero, 1
000c3128: addiu	$a0, $a0, 0
000c312c: addiu	$a2, $zero, 0x19
000c3130: move	$a3, $s1
000c3134: jal	0
000c3138: sw	$v0, 0x10($sp)
000c313c: beqz	$v0, 0xc319c
000c3140: lui	$a0, 0
000c3144: lw	$a0, 0x28($sp)
000c3148: move	$a1, $zero
000c314c: jal	0
000c3150: addiu	$a2, $zero, 0xa
000c3154: lui	$v1, 0xd
000c3158: addu	$v1, $s0, $v1
000c315c: andi	$a1, $v0, 0xff
000c3160: lui	$s3, 0
000c3164: sb	$a1, 0x142c($v1)
000c3168: lw	$v0, ($s3)
000c316c: andi	$v0, $v0, 0x1000
000c3170: beqz	$v0, 0xc319c
000c3174: lui	$a0, 0
000c3178: lui	$v0, 0
000c317c: lw	$v0, 0x30($v0)
000c3180: andi	$v0, $v0, 1
000c3184: beqz	$v0, 0xc319c
000c3188: nop	
000c318c: lui	$a0, 0
000c3190: jal	0
000c3194: addiu	$a0, $a0, 0
000c3198: lui	$a0, 0
000c319c: lw	$a1, 0x28($sp)
000c31a0: addiu	$v0, $zero, 1
000c31a4: addiu	$a0, $a0, 0
000c31a8: addiu	$a2, $zero, 0x19
000c31ac: move	$a3, $s1
000c31b0: jal	0
000c31b4: sw	$v0, 0x10($sp)
000c31b8: beqz	$v0, 0xc3228
000c31bc: lui	$v0, 0x24
000c31c0: lw	$a0, 0x28($sp)
000c31c4: move	$a1, $zero
000c31c8: jal	0
000c31cc: addiu	$a2, $zero, 0xa
000c31d0: lui	$v1, 0x36
000c31d4: addu	$v1, $s0, $v1
000c31d8: andi	$s2, $v0, 0xff
000c31dc: jal	0
000c31e0: lw	$a0, 0x6b54($v1)
000c31e4: beqz	$s2, 0xc31f0
000c31e8: lui	$s3, 0
000c31ec: sw	$zero, 0x78($v0)
000c31f0: lw	$v0, ($s3)
000c31f4: andi	$v0, $v0, 0x1000
000c31f8: beqz	$v0, 0xc3228
000c31fc: lui	$v0, 0x24
000c3200: lui	$v0, 0
000c3204: lw	$v0, 0x30($v0)
000c3208: andi	$v0, $v0, 1
000c320c: beqz	$v0, 0xc3228
000c3210: lui	$v0, 0x24
000c3214: lui	$a0, 0
000c3218: addiu	$a0, $a0, 0
000c321c: jal	0
000c3220: move	$a1, $s2
000c3224: lui	$v0, 0x24
000c3228: addu	$v0, $s0, $v0
000c322c: lbu	$v0, 0x428($v0)
000c3230: bnez	$v0, 0xc3270
000c3234: lui	$v0, 0xd
000c3238: lui	$a0, 0
000c323c: lw	$a1, 0x28($sp)
000c3240: addiu	$v0, $zero, 1
000c3244: addiu	$a0, $a0, 0
000c3248: addiu	$a2, $zero, 0x19
000c324c: move	$a3, $s1
000c3250: jal	0
000c3254: sw	$v0, 0x10($sp)
000c3258: beqz	$v0, 0xc3270
000c325c: lui	$v0, 0xd
000c3260: lw	$a1, 0x28($sp)
000c3264: jal	0
000c3268: move	$a0, $s0
000c326c: lui	$v0, 0xd
000c3270: ori	$v0, $v0, 0x2835
000c3274: addu	$v0, $s0, $v0
000c3278: lui	$s7, 0
000c327c: lui	$a0, 0xd
000c3280: sw	$v0, 0x4c($sp)
000c3284: addiu	$s7, $s7, 0
000c3288: move	$s4, $v0
000c328c: move	$fp, $zero
000c3290: move	$s2, $zero
000c3294: addu	$s6, $s0, $a0
000c3298: j	0xc3388
000c329c: addiu	$s5, $sp, 0x38
000c32a0: move	$a0, $s5
000c32a4: addiu	$a1, $zero, 0x10
000c32a8: move	$a2, $s7
000c32ac: jal	0
000c32b0: move	$a3, $s3
000c32b4: lw	$a1, 0x28($sp)
000c32b8: move	$a0, $s5
000c32bc: addiu	$a2, $zero, 0x21
000c32c0: move	$a3, $s1
000c32c4: jal	0
000c32c8: sw	$zero, 0x10($sp)
000c32cc: beqz	$v0, 0xc3380
000c32d0: addiu	$v0, $zero, 0x1688
000c32d4: mul	$v0, $s2, $v0
000c32d8: lw	$a0, 0x28($sp)
000c32dc: jal	0
000c32e0: sw	$v0, 0x48($sp)
000c32e4: lw	$v1, 0x48($sp)
000c32e8: lui	$a0, 0xd
000c32ec: ori	$a0, $a0, 0x2810
000c32f0: addu	$fp, $v1, $a0
000c32f4: addu	$fp, $s0, $fp
000c32f8: lw	$a1, 0x28($sp)
000c32fc: addiu	$fp, $fp, 4
000c3300: move	$a2, $v0
000c3304: jal	0
000c3308: move	$a0, $fp
000c330c: jal	0
000c3310: lw	$a0, 0x28($sp)
000c3314: lw	$a1, 0x48($sp)
000c3318: lui	$a2, 0xd
000c331c: addu	$v1, $s0, $a1
000c3320: addu	$v0, $v1, $v0
000c3324: addu	$v0, $a2, $v0
000c3328: move	$a0, $fp
000c332c: jal	0
000c3330: sb	$zero, 0x2814($v0)
000c3334: lui	$v1, 0
000c3338: sb	$v0, ($s4)
000c333c: lw	$v0, ($v1)
000c3340: andi	$v0, $v0, 0x1000
000c3344: beqz	$v0, 0xc337c
000c3348: lui	$a0, 0
000c334c: addiu	$a0, $a0, 0
000c3350: lw	$v0, 0x30($a0)
000c3354: andi	$v0, $v0, 1
000c3358: beqz	$v0, 0xc337c
000c335c: lui	$a0, 0
000c3360: lbu	$a3, -0x260($s4)
000c3364: move	$a2, $fp
000c3368: move	$a1, $s2
000c336c: jal	0
000c3370: addiu	$a0, $a0, 0
000c3374: j	0xc3380
000c3378: addiu	$fp, $zero, 1
000c337c: addiu	$fp, $zero, 1
000c3380: addiu	$s4, $s4, 0x1688
000c3384: move	$s2, $s3
000c3388: lbu	$v0, 0x1db2($s6)
000c338c: slt	$v0, $s2, $v0
000c3390: bnez	$v0, 0xc32a0
000c3394: addiu	$s3, $s2, 1
000c3398: bnez	$fp, 0xc35b8
000c339c: lui	$a0, 0
000c33a0: lui	$a0, 0
000c33a4: lw	$a1, 0x28($sp)
000c33a8: addiu	$a0, $a0, 0
000c33ac: addiu	$a2, $zero, 0x100
000c33b0: move	$a3, $s1
000c33b4: jal	0
000c33b8: sw	$zero, 0x10($sp)
000c33bc: beqz	$v0, 0xc35b8
000c33c0: lui	$a0, 0
000c33c4: lw	$a0, 0x28($sp)
000c33c8: lui	$s7, 0
000c33cc: jal	0
000c33d0: addiu	$a1, $s7, 0
000c33d4: addiu	$v0, $v0, 1
000c33d8: lbu	$a2, 0x1db2($s6)
000c33dc: andi	$a1, $v0, 0xff
000c33e0: beq	$a2, $a1, 0xc3414
000c33e4: lui	$s3, 0
000c33e8: lw	$v0, ($s3)
000c33ec: andi	$v0, $v0, 0x1000
000c33f0: beqz	$v0, 0xc3414
000c33f4: lui	$v0, 0
000c33f8: lw	$v0, 0xb0($v0)
000c33fc: andi	$v0, $v0, 1
000c3400: beqz	$v0, 0xc3414
000c3404: lui	$a0, 0
000c3408: jal	0
000c340c: addiu	$a0, $a0, 0
000c3410: lbu	$a2, 0x1db2($s6)
000c3414: sltiu	$a2, $a2, 2
000c3418: bnez	$a2, 0xc3514
000c341c: lw	$a0, 0x28($sp)
000c3420: jal	0
000c3424: addiu	$a1, $s7, 0
000c3428: lui	$s6, 0xd
000c342c: move	$s2, $v0
000c3430: move	$s3, $zero
000c3434: addu	$fp, $s0, $s6
000c3438: j	0xc3504
000c343c: lui	$s7, 0
000c3440: lbu	$v0, 0x1db2($fp)
000c3444: slt	$v0, $s3, $v0
000c3448: beqz	$v0, 0xc35b4
000c344c: addiu	$v0, $zero, 0x1688
000c3450: mul	$s5, $s3, $v0
000c3454: jal	0
000c3458: move	$a0, $s2
000c345c: lui	$v1, 0xd
000c3460: ori	$v1, $v1, 0x2810
000c3464: addu	$s4, $s5, $v1
000c3468: addu	$s4, $s0, $s4
000c346c: addiu	$s4, $s4, 4
000c3470: move	$a2, $v0
000c3474: move	$a1, $s2
000c3478: jal	0
000c347c: move	$a0, $s4
000c3480: jal	0
000c3484: move	$a0, $s2
000c3488: addu	$s5, $s0, $s5
000c348c: addu	$s5, $s5, $v0
000c3490: addu	$s5, $s6, $s5
000c3494: move	$a0, $s4
000c3498: jal	0
000c349c: sb	$zero, 0x2814($s5)
000c34a0: lw	$a0, 0x4c($sp)
000c34a4: sb	$v0, ($a0)
000c34a8: lw	$v0, ($s7)
000c34ac: andi	$v0, $v0, 0x1000
000c34b0: beqz	$v0, 0xc34e4
000c34b4: lui	$a1, 0
000c34b8: lui	$a1, 0
000c34bc: addiu	$a1, $a1, 0
000c34c0: lw	$v0, 0x1b0($a1)
000c34c4: andi	$v0, $v0, 1
000c34c8: beqz	$v0, 0xc34e0
000c34cc: lui	$a0, 0
000c34d0: move	$a2, $s4
000c34d4: addiu	$a0, $a0, 0
000c34d8: jal	0
000c34dc: move	$a1, $s3
000c34e0: lui	$a1, 0
000c34e4: move	$a0, $zero
000c34e8: jal	0
000c34ec: addiu	$a1, $a1, 0
000c34f0: lw	$a2, 0x4c($sp)
000c34f4: move	$s2, $v0
000c34f8: addiu	$a2, $a2, 0x1688
000c34fc: addiu	$s3, $s3, 1
000c3500: sw	$a2, 0x4c($sp)
000c3504: bnez	$s2, 0xc3440
000c3508: lui	$a0, 0
000c350c: j	0xc35bc
000c3510: lw	$a1, 0x28($sp)
000c3514: jal	0
000c3518: lw	$a0, 0x28($sp)
000c351c: beqz	$v0, 0xc35b8
000c3520: lui	$a0, 0
000c3524: jal	0
000c3528: lw	$a0, 0x28($sp)
000c352c: sltiu	$v0, $v0, 0x21
000c3530: beqz	$v0, 0xc35b4
000c3534: lui	$s4, 0xd
000c3538: lw	$a0, 0x28($sp)
000c353c: jal	0
000c3540: ori	$s2, $s4, 0x2814
000c3544: addu	$s2, $s0, $s2
000c3548: lw	$a1, 0x28($sp)
000c354c: move	$a2, $v0
000c3550: jal	0
000c3554: move	$a0, $s2
000c3558: lw	$a0, 0x28($sp)
000c355c: jal	0
000c3560: lui	$s3, 0
000c3564: addu	$v0, $s0, $v0
000c3568: addu	$v0, $s4, $v0
000c356c: move	$a0, $s2
000c3570: sb	$zero, 0x2814($v0)
000c3574: jal	0
000c3578: addu	$s4, $s0, $s4
000c357c: sb	$v0, 0x2835($s4)
000c3580: lw	$v0, ($s3)
000c3584: andi	$v0, $v0, 0x1000
000c3588: beqz	$v0, 0xc35b8
000c358c: lui	$a0, 0
000c3590: lui	$v0, 0
000c3594: lw	$v0, 0x1b0($v0)
000c3598: andi	$v0, $v0, 1
000c359c: beqz	$v0, 0xc35bc
000c35a0: lw	$a1, 0x28($sp)
000c35a4: lui	$a0, 0
000c35a8: addiu	$a0, $a0, 0
000c35ac: jal	0
000c35b0: move	$a1, $s2
000c35b4: lui	$a0, 0
000c35b8: lw	$a1, 0x28($sp)
000c35bc: addiu	$a0, $a0, 0
000c35c0: addiu	$a2, $zero, 0x100
000c35c4: move	$a3, $s1
000c35c8: jal	0
000c35cc: sw	$zero, 0x10($sp)
000c35d0: beqz	$v0, 0xc3644
000c35d4: lui	$a0, 0
000c35d8: lui	$s7, 0
000c35dc: lui	$s4, 0xd
000c35e0: lw	$a0, 0x28($sp)
000c35e4: addiu	$a1, $s7, 0
000c35e8: jal	0
000c35ec: ori	$s3, $s4, 0x25d5
000c35f0: addu	$s3, $s0, $s3
000c35f4: addu	$s4, $s0, $s4
000c35f8: addiu	$s7, $s7, 0
000c35fc: j	0xc363c
000c3600: move	$s2, $zero
000c3604: lbu	$v1, 0x1db2($s4)
000c3608: slt	$v1, $s2, $v1
000c360c: beqz	$v1, 0xc362c
000c3610: move	$a0, $zero
000c3614: move	$a0, $v0
000c3618: move	$a1, $zero
000c361c: jal	0
000c3620: addiu	$a2, $zero, 0xa
000c3624: sb	$v0, ($s3)
000c3628: move	$a0, $zero
000c362c: jal	0
000c3630: move	$a1, $s7
000c3634: addiu	$s2, $s2, 1
000c3638: addiu	$s3, $s3, 0x1688
000c363c: bnez	$v0, 0xc3604
000c3640: lui	$a0, 0
000c3644: lw	$a1, 0x28($sp)
000c3648: addiu	$v0, $zero, 1
000c364c: addiu	$a0, $a0, 0
000c3650: addiu	$a2, $zero, 0x19
000c3654: move	$a3, $s1
000c3658: jal	0
000c365c: sw	$v0, 0x10($sp)
000c3660: beqz	$v0, 0xc36c8
000c3664: lui	$a0, 0
000c3668: lw	$a0, 0x28($sp)
000c366c: move	$a1, $zero
000c3670: jal	0
000c3674: addiu	$a2, $zero, 0xa
000c3678: lui	$v1, 0x24
000c367c: addu	$v1, $s0, $v1
000c3680: sltu	$a1, $zero, $v0
000c3684: lui	$s3, 0
000c3688: sw	$v0, 0x6c8($v1)
000c368c: sb	$a1, 0x6c4($v1)
000c3690: lw	$v1, ($s3)
000c3694: andi	$v1, $v1, 0x1000
000c3698: beqz	$v1, 0xc36c8
000c369c: lui	$a0, 0
000c36a0: lui	$v1, 0
000c36a4: lw	$v1, 0x30($v1)
000c36a8: andi	$v1, $v1, 1
000c36ac: beqz	$v1, 0xc36c8
000c36b0: nop	
000c36b4: lui	$a0, 0
000c36b8: addiu	$a0, $a0, 0
000c36bc: jal	0
000c36c0: move	$a2, $v0
000c36c4: lui	$a0, 0
000c36c8: lw	$a1, 0x28($sp)
000c36cc: addiu	$v0, $zero, 1
000c36d0: addiu	$a0, $a0, 0
000c36d4: addiu	$a2, $zero, 0x64
000c36d8: move	$a3, $s1
000c36dc: jal	0
000c36e0: sw	$v0, 0x10($sp)
000c36e4: beqz	$v0, 0xc38ec
000c36e8: lui	$a0, 0
000c36ec: lui	$s7, 0
000c36f0: lw	$a0, 0x28($sp)
000c36f4: jal	0
000c36f8: addiu	$a1, $s7, 0
000c36fc: lui	$s6, 0xd
000c3700: move	$s4, $v0
000c3704: ori	$v0, $s6, 0x3458
000c3708: addu	$v0, $s0, $v0
000c370c: sw	$v0, 0x48($sp)
000c3710: lui	$v0, 0xf
000c3714: addu	$v0, $s0, $v0
000c3718: sw	$v0, 0x4c($sp)
000c371c: lui	$v0, 0x19
000c3720: addu	$v0, $s0, $v0
000c3724: sw	$v0, 0x50($sp)
000c3728: move	$s3, $zero
000c372c: move	$s5, $zero
000c3730: addu	$s2, $s0, $s6
000c3734: ori	$fp, $s6, 0x1db8
000c3738: j	0xc384c
000c373c: lui	$s7, 0
000c3740: move	$a1, $zero
000c3744: move	$a0, $s4
000c3748: jal	0
000c374c: addiu	$a2, $zero, 0xa
000c3750: lbu	$v1, 0x1db2($s2)
000c3754: sltu	$a1, $s3, $v1
000c3758: beqz	$a1, 0xc3860
000c375c: lui	$a3, 0xd
000c3760: addiu	$a0, $zero, 0x1688
000c3764: mul	$v1, $s3, $a0
000c3768: andi	$a0, $v0, 0xff
000c376c: addu	$s5, $v1, $fp
000c3770: jal	0
000c3774: sw	$v1, 0x60($sp)
000c3778: lw	$v1, 0x60($sp)
000c377c: addu	$v1, $s0, $v1
000c3780: addu	$v1, $s6, $v1
000c3784: sb	$v0, 0x1dd0($v1)
000c3788: lw	$v1, ($s7)
000c378c: andi	$v1, $v1, 0x1000
000c3790: beqz	$v1, 0xc37c0
000c3794: addu	$s5, $s0, $s5
000c3798: lui	$a1, 0
000c379c: addiu	$a1, $a1, 0
000c37a0: lw	$v1, 0x30($a1)
000c37a4: andi	$v1, $v1, 1
000c37a8: beqz	$v1, 0xc37c0
000c37ac: lui	$a0, 0
000c37b0: move	$a2, $v0
000c37b4: addiu	$a0, $a0, 0
000c37b8: jal	0
000c37bc: move	$a1, $s3
000c37c0: bnez	$s3, 0xc37f8
000c37c4: lw	$v1, 0x48($sp)
000c37c8: lbu	$a1, 0x1db2($s2)
000c37cc: j	0xc37e4
000c37d0: addiu	$v0, $zero, 1
000c37d4: lbu	$a0, 0x1dd0($s2)
000c37d8: sb	$a0, ($v1)
000c37dc: andi	$v0, $v0, 0xff
000c37e0: addiu	$v1, $v1, 0x1688
000c37e4: sltu	$a0, $v0, $a1
000c37e8: bnez	$a0, 0xc37d4
000c37ec: addiu	$v0, $v0, 1
000c37f0: j	0xc380c
000c37f4: lw	$a2, 0x4c($sp)
000c37f8: move	$a1, $s4
000c37fc: jal	0
000c3800: move	$a0, $s0
000c3804: j	0xc3834
000c3808: lui	$a1, 0
000c380c: lbu	$v0, 0x1dd0($s2)
000c3810: move	$a1, $s4
000c3814: sb	$v0, -0x79a8($a2)
000c3818: lw	$v1, 0x50($sp)
000c381c: lbu	$v0, 0x1dd0($s2)
000c3820: move	$a0, $s0
000c3824: sb	$v0, 0x3a8($v1)
000c3828: jal	0
000c382c: move	$a2, $s5
000c3830: lui	$a1, 0
000c3834: move	$a0, $zero
000c3838: jal	0
000c383c: addiu	$a1, $a1, 0
000c3840: addiu	$s3, $s3, 1
000c3844: move	$s4, $v0
000c3848: andi	$s3, $s3, 0xff
000c384c: bnez	$s4, 0xc3740
000c3850: lui	$v0, 0xd
000c3854: addu	$v0, $s0, $v0
000c3858: lbu	$v1, 0x1db2($v0)
000c385c: lui	$a3, 0xd
000c3860: move	$v0, $zero
000c3864: addiu	$a0, $zero, 0x1688
000c3868: addu	$a2, $s0, $a3
000c386c: j	0xc38a8
000c3870: ori	$t0, $a3, 0x1db8
000c3874: addu	$v1, $a1, $s0
000c3878: addu	$v1, $a3, $v1
000c387c: lbu	$a1, 0x1dd0($v1)
000c3880: bnez	$a1, 0xc3890
000c3884: nop	
000c3888: lbu	$a1, 0x1dd0($a2)
000c388c: sb	$a1, 0x1dd0($v1)
000c3890: mul	$v1, $v0, $a0
000c3894: addiu	$a1, $v0, 1
000c3898: andi	$v0, $a1, 0xff
000c389c: addu	$s5, $v1, $t0
000c38a0: lbu	$v1, 0x1db2($a2)
000c38a4: addu	$s5, $s0, $s5
000c38a8: sltu	$v1, $v0, $v1
000c38ac: bnez	$v1, 0xc3874
000c38b0: mul	$a1, $v0, $a0
000c38b4: beqz	$s5, 0xc38e8
000c38b8: lui	$s3, 0
000c38bc: lw	$v0, ($s3)
000c38c0: andi	$v0, $v0, 0x1000
000c38c4: beqz	$v0, 0xc38e8
000c38c8: lui	$v0, 0
000c38cc: lw	$v0, 0x1b0($v0)
000c38d0: andi	$v0, $v0, 1
000c38d4: beqz	$v0, 0xc38e8
000c38d8: lui	$a0, 0
000c38dc: lbu	$a1, 0x18($s5)
000c38e0: jal	0
000c38e4: addiu	$a0, $a0, 0
000c38e8: lui	$a0, 0
000c38ec: lw	$a1, 0x28($sp)
000c38f0: addiu	$v0, $zero, 1
000c38f4: addiu	$a0, $a0, 0
000c38f8: addiu	$a2, $zero, 0xa
000c38fc: move	$a3, $s1
000c3900: jal	0
000c3904: sw	$v0, 0x10($sp)
000c3908: beqz	$v0, 0xc3920
000c390c: lui	$a0, 0
000c3910: lw	$a1, 0x28($sp)
000c3914: jal	0
000c3918: move	$a0, $s0
000c391c: lui	$a0, 0
000c3920: lw	$a1, 0x28($sp)
000c3924: addiu	$v0, $zero, 1
000c3928: addiu	$a0, $a0, 0
000c392c: addiu	$a2, $zero, 0x19
000c3930: move	$a3, $s1
000c3934: jal	0
000c3938: sw	$v0, 0x10($sp)
000c393c: beqz	$v0, 0xc3954
000c3940: lui	$a0, 0
000c3944: lw	$a1, 0x28($sp)
000c3948: jal	0
000c394c: move	$a0, $s0
000c3950: lui	$a0, 0
000c3954: lw	$a1, 0x28($sp)
000c3958: addiu	$v0, $zero, 1
000c395c: addiu	$a0, $a0, 0
000c3960: addiu	$a2, $zero, 0x64
000c3964: move	$a3, $s1
000c3968: jal	0
000c396c: sw	$v0, 0x10($sp)
000c3970: beqz	$v0, 0xc3d04
000c3974: lui	$a0, 0
000c3978: lw	$a0, 0x28($sp)
000c397c: lui	$s7, 0
000c3980: jal	0
000c3984: addiu	$a1, $s7, 0
000c3988: lui	$a0, 0
000c398c: sw	$zero, 0x48($sp)
000c3990: j	0xc3cf8
000c3994: addiu	$s6, $a0, 0
000c3998: move	$a0, $v0
000c399c: jal	0
000c39a0: addiu	$a2, $zero, 0xa
000c39a4: lw	$a1, 0x48($sp)
000c39a8: andi	$s5, $v0, 0xff
000c39ac: addiu	$v0, $zero, 2
000c39b0: beq	$a1, $v0, 0xc3d00
000c39b4: lui	$s3, 0
000c39b8: addiu	$fp, $s5, -1
000c39bc: lui	$s4, 0xd
000c39c0: andi	$fp, $fp, 0xff
000c39c4: ori	$s4, $s4, 0x1dd1
000c39c8: addu	$s4, $s0, $s4
000c39cc: sltiu	$fp, $fp, 0xe
000c39d0: j	0xc3c98
000c39d4: move	$s2, $zero
000c39d8: addu	$v0, $s0, $v0
000c39dc: lbu	$a0, 0x6c4($v0)
000c39e0: beqz	$a0, 0xc3ba0
000c39e4: nop	
000c39e8: sltiu	$v1, $s5, 0xf
000c39ec: bnez	$v1, 0xc3a9c
000c39f0: addiu	$v1, $zero, 2
000c39f4: lw	$a0, 0x6c8($v0)
000c39f8: bne	$a0, $v1, 0xc3a54
000c39fc: sltiu	$v1, $s5, 0x65
000c3a00: beqz	$v1, 0xc3a1c
000c3a04: nop	
000c3a08: lbu	$v0, -0x4070($v0)
000c3a0c: bnez	$v0, 0xc3a28
000c3a10: nop	
000c3a14: j	0xc3bb8
000c3a18: sb	$s5, ($s4)
000c3a1c: lbu	$v0, -0x406f($v0)
000c3a20: beqz	$v0, 0xc3bb4
000c3a24: nop	
000c3a28: lw	$v0, ($s3)
000c3a2c: andi	$v1, $v0, 1
000c3a30: beqz	$v1, 0xc3c5c
000c3a34: lui	$a2, 0
000c3a38: lw	$v1, ($a2)
000c3a3c: andi	$v1, $v1, 1
000c3a40: beqz	$v1, 0xc3c60
000c3a44: andi	$v0, $v0, 0x1000
000c3a48: lui	$a0, 0
000c3a4c: j	0xc3c48
000c3a50: addiu	$a0, $a0, 0
000c3a54: lbu	$v1, -1($s4)
000c3a58: andi	$v1, $v1, 0x31
000c3a5c: beqz	$v1, 0xc3bf8
000c3a60: nop	
000c3a64: lbu	$v0, -0x406f($v0)
000c3a68: beqz	$v0, 0xc3bb4
000c3a6c: nop	
000c3a70: lw	$v0, ($s3)
000c3a74: andi	$v1, $v0, 1
000c3a78: beqz	$v1, 0xc3c5c
000c3a7c: lui	$a0, 0
000c3a80: lw	$v1, ($a0)
000c3a84: andi	$v1, $v1, 1
000c3a88: beqz	$v1, 0xc3c60
000c3a8c: andi	$v0, $v0, 0x1000
000c3a90: lui	$a0, 0
000c3a94: j	0xc3c48
000c3a98: addiu	$a0, $a0, 0
000c3a9c: beqz	$fp, 0xc3af0
000c3aa0: nop	
000c3aa4: lbu	$v1, -1($s4)
000c3aa8: andi	$v1, $v1, 0xe
000c3aac: beqz	$v1, 0xc3bf8
000c3ab0: nop	
000c3ab4: lbu	$v0, -0x4070($v0)
000c3ab8: beqz	$v0, 0xc3bb4
000c3abc: nop	
000c3ac0: lw	$v0, ($s3)
000c3ac4: andi	$v1, $v0, 1
000c3ac8: beqz	$v1, 0xc3c5c
000c3acc: nop	
000c3ad0: lui	$a1, 0
000c3ad4: lw	$v1, ($a1)
000c3ad8: andi	$v1, $v1, 1
000c3adc: beqz	$v1, 0xc3c60
000c3ae0: andi	$v0, $v0, 0x1000
000c3ae4: lui	$a0, 0
000c3ae8: j	0xc3c48
000c3aec: addiu	$a0, $a0, 0
000c3af0: lbu	$v1, ($s4)
000c3af4: bnez	$v1, 0xc3bf8
000c3af8: nop	
000c3afc: lbu	$v0, -0x4070($v0)
000c3b00: bnez	$v0, 0xc3b4c
000c3b04: lui	$v0, 0x24
000c3b08: lbu	$v0, -1($s4)
000c3b0c: andi	$v0, $v0, 0xe
000c3b10: beqz	$v0, 0xc3b4c
000c3b14: lui	$v0, 0x24
000c3b18: addiu	$v0, $zero, 1
000c3b1c: sb	$v0, ($s4)
000c3b20: lw	$v0, ($s3)
000c3b24: andi	$v1, $v0, 1
000c3b28: beqz	$v1, 0xc3c5c
000c3b2c: nop	
000c3b30: lw	$v1, 0x80($s6)
000c3b34: andi	$v1, $v1, 1
000c3b38: beqz	$v1, 0xc3c60
000c3b3c: andi	$v0, $v0, 0x1000
000c3b40: lui	$a0, 0
000c3b44: j	0xc3c48
000c3b48: addiu	$a0, $a0, 0
000c3b4c: addu	$v0, $s0, $v0
000c3b50: lbu	$v0, -0x406f($v0)
000c3b54: bnez	$v0, 0xc3c5c
000c3b58: lw	$v0, ($s3)
000c3b5c: lbu	$v0, -1($s4)
000c3b60: andi	$v0, $v0, 0x31
000c3b64: beqz	$v0, 0xc3c5c
000c3b68: lw	$v0, ($s3)
000c3b6c: addiu	$v0, $zero, 0x24
000c3b70: sb	$v0, ($s4)
000c3b74: lw	$v0, ($s3)
000c3b78: andi	$v1, $v0, 1
000c3b7c: beqz	$v1, 0xc3c5c
000c3b80: nop	
000c3b84: lw	$v1, 0x80($s6)
000c3b88: andi	$v1, $v1, 1
000c3b8c: beqz	$v1, 0xc3c60
000c3b90: andi	$v0, $v0, 0x1000
000c3b94: lui	$a0, 0
000c3b98: j	0xc3c48
000c3b9c: addiu	$a0, $a0, 0
000c3ba0: beqz	$s5, 0xc3bec
000c3ba4: nop	
000c3ba8: lbu	$v0, -0x4070($v0)
000c3bac: bnez	$v0, 0xc3bc0
000c3bb0: nop	
000c3bb4: sb	$s5, ($s4)
000c3bb8: j	0xc3c5c
000c3bbc: lw	$v0, ($s3)
000c3bc0: lw	$v0, ($s3)
000c3bc4: andi	$v1, $v0, 1
000c3bc8: beqz	$v1, 0xc3c5c
000c3bcc: lui	$a2, 0
000c3bd0: lw	$v1, ($a2)
000c3bd4: andi	$v1, $v1, 1
000c3bd8: beqz	$v1, 0xc3c60
000c3bdc: andi	$v0, $v0, 0x1000
000c3be0: lui	$a0, 0
000c3be4: j	0xc3c48
000c3be8: addiu	$a0, $a0, 0
000c3bec: lbu	$v0, -0x4070($v0)
000c3bf0: beqz	$v0, 0xc3c00
000c3bf4: nop	
000c3bf8: j	0xc3c5c
000c3bfc: lw	$v0, ($s3)
000c3c00: lbu	$v0, 0x1dd0($v1)
000c3c04: andi	$v1, $v0, 0xe
000c3c08: bnez	$v1, 0xc3c18
000c3c0c: andi	$v0, $v0, 0x31
000c3c10: bnez	$v0, 0xc3c1c
000c3c14: addiu	$v0, $zero, 0x24
000c3c18: addiu	$v0, $zero, 1
000c3c1c: sb	$v0, ($s4)
000c3c20: lw	$v0, ($s3)
000c3c24: andi	$v1, $v0, 1
000c3c28: beqz	$v1, 0xc3c5c
000c3c2c: nop	
000c3c30: lw	$v1, 0x80($s6)
000c3c34: andi	$v1, $v1, 1
000c3c38: beqz	$v1, 0xc3c60
000c3c3c: andi	$v0, $v0, 0x1000
000c3c40: lui	$a0, 0
000c3c44: addiu	$a0, $a0, 0
000c3c48: lui	$a1, 0
000c3c4c: jal	0
000c3c50: addiu	$a1, $a1, 0x5fbc
000c3c54: lui	$v0, 0
000c3c58: lw	$v0, ($v0)
000c3c5c: andi	$v0, $v0, 0x1000
000c3c60: beqz	$v0, 0xc3c90
000c3c64: nop	
000c3c68: lw	$v0, 0x1b0($s6)
000c3c6c: andi	$v0, $v0, 1
000c3c70: beqz	$v0, 0xc3c94
000c3c74: addiu	$s2, $s2, 1
000c3c78: addiu	$s2, $s2, -1
000c3c7c: lui	$a0, 0
000c3c80: lbu	$a2, ($s4)
000c3c84: addiu	$a0, $a0, 0
000c3c88: jal	0
000c3c8c: move	$a1, $s2
000c3c90: addiu	$s2, $s2, 1
000c3c94: addiu	$s4, $s4, 0x1688
000c3c98: lui	$v1, 0xd
000c3c9c: addu	$v1, $s0, $v1
000c3ca0: lbu	$v0, 0x1db2($v1)
000c3ca4: sltu	$v0, $s2, $v0
000c3ca8: bnez	$v0, 0xc39d8
000c3cac: lui	$v0, 0x24
000c3cb0: lw	$v0, ($s3)
000c3cb4: andi	$v0, $v0, 0x1000
000c3cb8: beqz	$v0, 0xc3ce4
000c3cbc: move	$a0, $zero
000c3cc0: lw	$v0, 0x1b0($s6)
000c3cc4: andi	$v0, $v0, 1
000c3cc8: beqz	$v0, 0xc3ce0
000c3ccc: lui	$a0, 0
000c3cd0: lw	$a1, 0x48($sp)
000c3cd4: addiu	$a0, $a0, 0
000c3cd8: jal	0
000c3cdc: move	$a2, $s5
000c3ce0: move	$a0, $zero
000c3ce4: jal	0
000c3ce8: addiu	$a1, $s7, 0
000c3cec: lw	$v1, 0x48($sp)
000c3cf0: addiu	$v1, $v1, 1
000c3cf4: sw	$v1, 0x48($sp)
000c3cf8: bnez	$v0, 0xc3998
000c3cfc: move	$a1, $zero
000c3d00: lui	$a0, 0
000c3d04: lw	$a1, 0x28($sp)
000c3d08: addiu	$v0, $zero, 1
000c3d0c: addiu	$a0, $a0, 0
000c3d10: addiu	$a2, $zero, 0xa
000c3d14: move	$a3, $s1
000c3d18: jal	0
000c3d1c: sw	$v0, 0x10($sp)
000c3d20: beqz	$v0, 0xc3d94
000c3d24: lui	$a0, 0
000c3d28: lw	$a0, 0x28($sp)
000c3d2c: move	$a1, $zero
000c3d30: addiu	$a2, $zero, 0xa
000c3d34: jal	0
000c3d38: lui	$s2, 0x24
000c3d3c: addu	$s2, $s0, $s2
000c3d40: andi	$a1, $v0, 0xff
000c3d44: lui	$s3, 0
000c3d48: sb	$a1, 0x499($s2)
000c3d4c: lw	$v0, ($s3)
000c3d50: andi	$v0, $v0, 0x1000
000c3d54: beqz	$v0, 0xc3d78
000c3d58: lui	$v0, 0
000c3d5c: lw	$v0, 0x1b0($v0)
000c3d60: andi	$v0, $v0, 1
000c3d64: beqz	$v0, 0xc3d78
000c3d68: lui	$a0, 0
000c3d6c: jal	0
000c3d70: addiu	$a0, $a0, 0
000c3d74: lbu	$a1, 0x499($s2)
000c3d78: sltiu	$a1, $a1, 2
000c3d7c: bnez	$a1, 0xc3d90
000c3d80: lui	$v0, 0x24
000c3d84: addu	$v0, $s0, $v0
000c3d88: addiu	$v1, $zero, 1
000c3d8c: sb	$v1, 0x499($v0)
000c3d90: lui	$a0, 0
000c3d94: lw	$a1, 0x28($sp)
000c3d98: addiu	$v0, $zero, 1
000c3d9c: addiu	$a0, $a0, 0
000c3da0: addiu	$a2, $zero, 0xa
000c3da4: move	$a3, $s1
000c3da8: jal	0
000c3dac: sw	$v0, 0x10($sp)
000c3db0: beqz	$v0, 0xc3e10
000c3db4: lui	$a0, 0
000c3db8: lw	$a0, 0x28($sp)
000c3dbc: move	$a1, $zero
000c3dc0: jal	0
000c3dc4: addiu	$a2, $zero, 0xa
000c3dc8: lui	$v1, 0x24
000c3dcc: addu	$v1, $s0, $v1
000c3dd0: andi	$a1, $v0, 0xff
000c3dd4: lui	$s3, 0
000c3dd8: sb	$a1, 0x49a($v1)
000c3ddc: lw	$v0, ($s3)
000c3de0: andi	$v0, $v0, 0x1000
000c3de4: beqz	$v0, 0xc3e10
000c3de8: lui	$a0, 0
000c3dec: lui	$v0, 0
000c3df0: lw	$v0, 0x30($v0)
000c3df4: andi	$v0, $v0, 1
000c3df8: beqz	$v0, 0xc3e10
000c3dfc: nop	
000c3e00: lui	$a0, 0
000c3e04: jal	0
000c3e08: addiu	$a0, $a0, 0
000c3e0c: lui	$a0, 0
000c3e10: lw	$a1, 0x28($sp)
000c3e14: addiu	$v0, $zero, 1
000c3e18: addiu	$a0, $a0, 0
000c3e1c: addiu	$a2, $zero, 0xa
000c3e20: move	$a3, $s1
000c3e24: jal	0
000c3e28: sw	$v0, 0x10($sp)
000c3e2c: beqz	$v0, 0xc3ea0
000c3e30: lui	$a0, 0
000c3e34: lw	$a0, 0x28($sp)
000c3e38: lui	$s2, 0x24
000c3e3c: move	$a1, $zero
000c3e40: addiu	$a2, $zero, 0xa
000c3e44: jal	0
000c3e48: addu	$s2, $s0, $s2
000c3e4c: lw	$a0, 0x28($sp)
000c3e50: move	$a1, $zero
000c3e54: sw	$v0, 0x490($s2)
000c3e58: jal	0
000c3e5c: addiu	$a2, $zero, 0xa
000c3e60: lui	$s3, 0
000c3e64: sw	$v0, 0x494($s2)
000c3e68: lw	$v0, ($s3)
000c3e6c: andi	$v0, $v0, 0x1000
000c3e70: beqz	$v0, 0xc3ea0
000c3e74: lui	$a0, 0
000c3e78: lui	$v0, 0
000c3e7c: lw	$v0, 0x1b0($v0)
000c3e80: andi	$v0, $v0, 1
000c3e84: beqz	$v0, 0xc3ea4
000c3e88: lw	$a1, 0x28($sp)
000c3e8c: lui	$a0, 0
000c3e90: lw	$a1, 0x490($s2)
000c3e94: jal	0
000c3e98: addiu	$a0, $a0, 0
000c3e9c: lui	$a0, 0
000c3ea0: lw	$a1, 0x28($sp)
000c3ea4: addiu	$v0, $zero, 1
000c3ea8: addiu	$a0, $a0, 0
000c3eac: addiu	$a2, $zero, 0xa
000c3eb0: move	$a3, $s1
000c3eb4: jal	0
000c3eb8: sw	$v0, 0x10($sp)
000c3ebc: beqz	$v0, 0xc3f4c
000c3ec0: lui	$a0, 0
000c3ec4: lw	$a0, 0x28($sp)
000c3ec8: move	$a1, $zero
000c3ecc: jal	0
000c3ed0: addiu	$a2, $zero, 0xa
000c3ed4: andi	$v0, $v0, 0xffff
000c3ed8: addiu	$v1, $v0, -0x14
000c3edc: andi	$v1, $v1, 0xffff
000c3ee0: sltiu	$v1, $v1, 0x3d5
000c3ee4: beqz	$v1, 0xc3efc
000c3ee8: addiu	$v1, $zero, 0x64
000c3eec: lui	$v1, 0x24
000c3ef0: addu	$v1, $s0, $v1
000c3ef4: j	0xc3f08
000c3ef8: sh	$v0, 0x444($v1)
000c3efc: lui	$v0, 0x24
000c3f00: addu	$v0, $s0, $v0
000c3f04: sh	$v1, 0x444($v0)
000c3f08: lui	$s3, 0
000c3f0c: lw	$v0, ($s3)
000c3f10: andi	$v0, $v0, 0x1000
000c3f14: beqz	$v0, 0xc3f4c
000c3f18: lui	$a0, 0
000c3f1c: lui	$v0, 0
000c3f20: lw	$v0, 0x1b0($v0)
000c3f24: andi	$v0, $v0, 1
000c3f28: beqz	$v0, 0xc3f50
000c3f2c: lw	$a1, 0x28($sp)
000c3f30: lui	$v0, 0x24
000c3f34: addu	$v0, $s0, $v0
000c3f38: lui	$a0, 0
000c3f3c: lhu	$a1, 0x444($v0)
000c3f40: jal	0
000c3f44: addiu	$a0, $a0, 0
000c3f48: lui	$a0, 0
000c3f4c: lw	$a1, 0x28($sp)
000c3f50: addiu	$v0, $zero, 1
000c3f54: addiu	$a0, $a0, 0
000c3f58: addiu	$a2, $zero, 0xa
000c3f5c: move	$a3, $s1
000c3f60: jal	0
000c3f64: sw	$v0, 0x10($sp)
000c3f68: beqz	$v0, 0xc3fc0
000c3f6c: lw	$a1, 0x28($sp)
000c3f70: lw	$a0, 0x28($sp)
000c3f74: move	$a1, $zero
000c3f78: jal	0
000c3f7c: addiu	$a2, $zero, 0xa
000c3f80: lui	$v1, 0x24
000c3f84: addu	$v1, $s0, $v1
000c3f88: andi	$a1, $v0, 0xff
000c3f8c: lui	$s3, 0
000c3f90: sb	$a1, -0x400c($v1)
000c3f94: lw	$v0, ($s3)
000c3f98: andi	$v0, $v0, 0x1000
000c3f9c: beqz	$v0, 0xc3fbc
000c3fa0: lui	$v0, 0
000c3fa4: lw	$v0, 0x1b0($v0)
000c3fa8: andi	$v0, $v0, 1
000c3fac: beqz	$v0, 0xc3fbc
000c3fb0: lui	$a0, 0
000c3fb4: jal	0
000c3fb8: addiu	$a0, $a0, 0
000c3fbc: lw	$a1, 0x28($sp)
000c3fc0: move	$a0, $s0
000c3fc4: jal	0
000c3fc8: move	$a2, $s1
000c3fcc: lui	$a0, 0
000c3fd0: lw	$a1, 0x28($sp)
000c3fd4: addiu	$v0, $zero, 1
000c3fd8: addiu	$a0, $a0, 0
000c3fdc: addiu	$a2, $zero, 0xa
000c3fe0: move	$a3, $s1
000c3fe4: jal	0
000c3fe8: sw	$v0, 0x10($sp)
000c3fec: beqz	$v0, 0xc4134
000c3ff0: lui	$a0, 0
000c3ff4: lui	$s7, 0
000c3ff8: lw	$a0, 0x28($sp)
000c3ffc: addiu	$a1, $s7, 0
000c4000: jal	0
000c4004: lui	$s3, 0x24
000c4008: addu	$s3, $s0, $s3
000c400c: addiu	$s7, $s7, 0
000c4010: move	$s2, $zero
000c4014: j	0xc4080
000c4018: addiu	$s4, $zero, 1
000c401c: lbu	$v1, 0x6c4($s3)
000c4020: beqz	$v1, 0xc4054
000c4024: nop	
000c4028: beqz	$s2, 0xc4040
000c402c: move	$a0, $v0
000c4030: bne	$s2, $s4, 0xc4070
000c4034: move	$a1, $zero
000c4038: j	0xc4064
000c403c: nop	
000c4040: move	$a1, $zero
000c4044: jal	0
000c4048: addiu	$a2, $zero, 0xa
000c404c: j	0xc4070
000c4050: sb	$v0, 0x4bd($s3)
000c4054: bnez	$s2, 0xc4074
000c4058: move	$a0, $zero
000c405c: move	$a0, $v0
000c4060: move	$a1, $zero
000c4064: jal	0
000c4068: addiu	$a2, $zero, 0xa
000c406c: sb	$v0, 0x4bc($s3)
000c4070: move	$a0, $zero
000c4074: jal	0
000c4078: move	$a1, $s7
000c407c: addiu	$s2, $s2, 1
000c4080: bnez	$v0, 0xc401c
000c4084: nop	
000c4088: lui	$v0, 0x24
000c408c: addu	$v0, $s0, $v0
000c4090: lbu	$v1, 0x6c4($v0)
000c4094: beqz	$v1, 0xc40d4
000c4098: lui	$s3, 0
000c409c: lw	$v1, ($s3)
000c40a0: andi	$v1, $v1, 0x1000
000c40a4: beqz	$v1, 0xc4100
000c40a8: lui	$v1, 0
000c40ac: lw	$v1, 0x30($v1)
000c40b0: andi	$v1, $v1, 1
000c40b4: beqz	$v1, 0xc4100
000c40b8: lui	$a0, 0
000c40bc: lbu	$a2, 0x4bd($v0)
000c40c0: lbu	$a1, 0x4bc($v0)
000c40c4: jal	0
000c40c8: addiu	$a0, $a0, 0
000c40cc: j	0xc4104
000c40d0: lui	$v0, 0xd
000c40d4: lw	$v1, ($s3)
000c40d8: andi	$v1, $v1, 0x1000
000c40dc: beqz	$v1, 0xc4100
000c40e0: lui	$v1, 0
000c40e4: lw	$v1, 0x30($v1)
000c40e8: andi	$v1, $v1, 1
000c40ec: beqz	$v1, 0xc4100
000c40f0: lui	$a0, 0
000c40f4: lbu	$a1, 0x4bc($v0)
000c40f8: jal	0
000c40fc: addiu	$a0, $a0, 0
000c4100: lui	$v0, 0xd
000c4104: addu	$v0, $s0, $v0
000c4108: lbu	$v0, -0x37bb($v0)
000c410c: sltiu	$v0, $v0, 2
000c4110: beqz	$v0, 0xc4134
000c4114: lui	$a0, 0
000c4118: lui	$v0, 0x24
000c411c: addu	$v0, $s0, $v0
000c4120: lbu	$a0, 0x4bc($v0)
000c4124: lbu	$v1, 0x4bd($v0)
000c4128: sb	$a0, 0x6b7($v0)
000c412c: sb	$v1, 0x6b8($v0)
000c4130: lui	$a0, 0
000c4134: lw	$a1, 0x28($sp)
000c4138: addiu	$v0, $zero, 1
000c413c: addiu	$a0, $a0, 0
000c4140: addiu	$a2, $zero, 0x20
000c4144: move	$a3, $s1
000c4148: jal	0
000c414c: sw	$v0, 0x10($sp)
000c4150: beqz	$v0, 0xc4278
000c4154: lui	$a0, 0
000c4158: lui	$s7, 0
000c415c: lw	$a0, 0x28($sp)
000c4160: addiu	$a1, $s7, 0
000c4164: jal	0
000c4168: lui	$s3, 0x24
000c416c: addu	$s3, $s0, $s3
000c4170: addiu	$s7, $s7, 0
000c4174: move	$s2, $zero
000c4178: j	0xc41e4
000c417c: addiu	$s4, $zero, 1
000c4180: lbu	$v1, 0x6c4($s3)
000c4184: beqz	$v1, 0xc41b8
000c4188: nop	
000c418c: beqz	$s2, 0xc41a4
000c4190: move	$a0, $v0
000c4194: bne	$s2, $s4, 0xc41d4
000c4198: move	$a1, $zero
000c419c: j	0xc41c8
000c41a0: nop	
000c41a4: move	$a1, $zero
000c41a8: jal	0
000c41ac: addiu	$a2, $zero, 0xa
000c41b0: j	0xc41d4
000c41b4: sb	$v0, 0x4bf($s3)
000c41b8: bnez	$s2, 0xc41d8
000c41bc: move	$a0, $zero
000c41c0: move	$a0, $v0
000c41c4: move	$a1, $zero
000c41c8: jal	0
000c41cc: addiu	$a2, $zero, 0xa
000c41d0: sb	$v0, 0x4be($s3)
000c41d4: move	$a0, $zero
000c41d8: jal	0
000c41dc: move	$a1, $s7
000c41e0: addiu	$s2, $s2, 1
000c41e4: bnez	$v0, 0xc4180
000c41e8: nop	
000c41ec: lui	$v0, 0x24
000c41f0: addu	$v0, $s0, $v0
000c41f4: lbu	$v1, 0x6c4($v0)
000c41f8: beqz	$v1, 0xc4240
000c41fc: lui	$s3, 0
000c4200: lw	$v1, ($s3)
000c4204: andi	$v1, $v1, 0x1000
000c4208: beqz	$v1, 0xc4278
000c420c: lui	$a0, 0
000c4210: lui	$v1, 0
000c4214: lw	$v1, 0x30($v1)
000c4218: andi	$v1, $v1, 1
000c421c: beqz	$v1, 0xc427c
000c4220: lw	$a1, 0x28($sp)
000c4224: lbu	$a2, 0x4bf($v0)
000c4228: lbu	$a1, 0x4be($v0)
000c422c: lui	$a0, 0
000c4230: jal	0
000c4234: addiu	$a0, $a0, 0
000c4238: j	0xc4278
000c423c: lui	$a0, 0
000c4240: lw	$v1, ($s3)
000c4244: andi	$v1, $v1, 0x1000
000c4248: beqz	$v1, 0xc4278
000c424c: lui	$a0, 0
000c4250: lui	$v1, 0
000c4254: lw	$v1, 0x30($v1)
000c4258: andi	$v1, $v1, 1
000c425c: beqz	$v1, 0xc427c
000c4260: lw	$a1, 0x28($sp)
000c4264: lui	$a0, 0
000c4268: lbu	$a1, 0x4be($v0)
000c426c: jal	0
000c4270: addiu	$a0, $a0, 0
000c4274: lui	$a0, 0
000c4278: lw	$a1, 0x28($sp)
000c427c: addiu	$v0, $zero, 1
000c4280: addiu	$a0, $a0, 0
000c4284: addiu	$a2, $zero, 0x20
000c4288: move	$a3, $s1
000c428c: jal	0
000c4290: sw	$v0, 0x10($sp)
000c4294: beqz	$v0, 0xc4564
000c4298: lui	$a0, 0
000c429c: lui	$s3, 0x24
000c42a0: addu	$s4, $s0, $s3
000c42a4: lui	$a0, 0
000c42a8: lui	$a1, 0
000c42ac: addiu	$a0, $a0, 0
000c42b0: jal	0
000c42b4: addiu	$a1, $a1, 0x5fa0
000c42b8: lbu	$v0, 0x6c4($s4)
000c42bc: beqz	$v0, 0xc4420
000c42c0: lw	$a0, 0x28($sp)
000c42c4: lui	$s7, 0
000c42c8: jal	0
000c42cc: addiu	$a1, $s7, 0
000c42d0: addiu	$s7, $s7, 0
000c42d4: addiu	$s3, $sp, 0x2c
000c42d8: j	0xc42f4
000c42dc: move	$s2, $zero
000c42e0: sw	$v0, ($s3)
000c42e4: move	$a1, $s7
000c42e8: jal	0
000c42ec: addiu	$s2, $s2, 1
000c42f0: addiu	$s3, $s3, 4
000c42f4: bnez	$v0, 0xc42e0
000c42f8: move	$a0, $zero
000c42fc: addiu	$v0, $zero, 2
000c4300: beq	$s2, $v0, 0xc4334
000c4304: lui	$s3, 0
000c4308: lw	$v0, ($s3)
000c430c: andi	$v0, $v0, 0x1000
000c4310: beqz	$v0, 0xc4338
000c4314: lui	$s6, 0x24
000c4318: lui	$v0, 0
000c431c: lw	$v0, 0x1b0($v0)
000c4320: andi	$v0, $v0, 1
000c4324: beqz	$v0, 0xc4338
000c4328: lui	$a0, 0
000c432c: jal	0
000c4330: addiu	$a0, $a0, 0
000c4334: lui	$s6, 0x24
000c4338: lui	$s2, 0
000c433c: lw	$a0, 0x2c($sp)
000c4340: ori	$s4, $s6, 0x4c7
000c4344: ori	$s7, $s6, 0x4ce
000c4348: jal	0
000c434c: addiu	$a1, $s2, 0
000c4350: addu	$s4, $s0, $s4
000c4354: addu	$s7, $s0, $s7
000c4358: addu	$s6, $s0, $s6
000c435c: j	0xc4398
000c4360: addiu	$s5, $s2, 0
000c4364: lbu	$v1, 0x4bf($s6)
000c4368: beqz	$v1, 0xc4384
000c436c: move	$a0, $v0
000c4370: move	$a1, $zero
000c4374: jal	0
000c4378: addiu	$a2, $zero, 0xa
000c437c: j	0xc4388
000c4380: sb	$v0, ($s4)
000c4384: sb	$zero, ($s4)
000c4388: move	$a0, $zero
000c438c: jal	0
000c4390: move	$a1, $s5
000c4394: addiu	$s4, $s4, 1
000c4398: beqz	$v0, 0xc43a8
000c439c: nop	
000c43a0: bne	$s4, $s7, 0xc4364
000c43a4: nop	
000c43a8: lui	$s5, 0x24
000c43ac: lw	$a0, 0x30($sp)
000c43b0: addiu	$a1, $s2, 0
000c43b4: ori	$s4, $s5, 0x4c0
000c43b8: jal	0
000c43bc: ori	$s6, $s5, 0x4c7
000c43c0: addu	$s4, $s0, $s4
000c43c4: addu	$s6, $s0, $s6
000c43c8: addu	$s5, $s0, $s5
000c43cc: j	0xc4408
000c43d0: addiu	$s2, $s2, 0
000c43d4: lbu	$v1, 0x4be($s5)
000c43d8: beqz	$v1, 0xc43f4
000c43dc: move	$a0, $v0
000c43e0: move	$a1, $zero
000c43e4: jal	0
000c43e8: addiu	$a2, $zero, 0xa
000c43ec: j	0xc43f8
000c43f0: sb	$v0, ($s4)
000c43f4: sb	$zero, ($s4)
000c43f8: move	$a0, $zero
000c43fc: jal	0
000c4400: move	$a1, $s2
000c4404: addiu	$s4, $s4, 1
000c4408: beqz	$v0, 0xc448c
000c440c: nop	
000c4410: bne	$s4, $s6, 0xc43d4
000c4414: nop	
000c4418: j	0xc4490
000c441c: lw	$v0, ($s3)
000c4420: lui	$s2, 0
000c4424: addiu	$a1, $s2, 0
000c4428: ori	$s5, $s3, 0x4c7
000c442c: jal	0
000c4430: ori	$s3, $s3, 0x4c0
000c4434: addu	$s3, $s0, $s3
000c4438: addu	$s5, $s0, $s5
000c443c: j	0xc4478
000c4440: addiu	$s2, $s2, 0
000c4444: lbu	$v1, 0x4be($s4)
000c4448: beqz	$v1, 0xc4464
000c444c: move	$a0, $v0
000c4450: move	$a1, $zero
000c4454: jal	0
000c4458: addiu	$a2, $zero, 0xa
000c445c: j	0xc4468
000c4460: sb	$v0, ($s3)
000c4464: sb	$zero, ($s3)
000c4468: move	$a0, $zero
000c446c: jal	0
000c4470: move	$a1, $s2
000c4474: addiu	$s3, $s3, 1
000c4478: beqz	$v0, 0xc4488
000c447c: nop	
000c4480: bne	$s3, $s5, 0xc4444
000c4484: nop	
000c4488: lui	$s3, 0
000c448c: lw	$v0, ($s3)
000c4490: andi	$v0, $v0, 0x1000
000c4494: beqz	$v0, 0xc44f4
000c4498: lui	$v1, 0x24
000c449c: lui	$v0, 0
000c44a0: lw	$v0, 0x1b0($v0)
000c44a4: andi	$v0, $v0, 1
000c44a8: beqz	$v0, 0xc44f8
000c44ac: addu	$v1, $s0, $v1
000c44b0: lui	$v1, 0x24
000c44b4: addu	$v1, $s0, $v1
000c44b8: lui	$a0, 0
000c44bc: lb	$a1, 0x4c0($v1)
000c44c0: lb	$a2, 0x4c1($v1)
000c44c4: lb	$a3, 0x4c2($v1)
000c44c8: lb	$v0, 0x4c6($v1)
000c44cc: lb	$t1, 0x4c3($v1)
000c44d0: lb	$t0, 0x4c4($v1)
000c44d4: lb	$v1, 0x4c5($v1)
000c44d8: addiu	$a0, $a0, 0
000c44dc: sw	$t1, 0x10($sp)
000c44e0: sw	$t0, 0x14($sp)
000c44e4: sw	$v1, 0x18($sp)
000c44e8: jal	0
000c44ec: sw	$v0, 0x1c($sp)
000c44f0: lui	$v1, 0x24
000c44f4: addu	$v1, $s0, $v1
000c44f8: lbu	$v0, 0x6c4($v1)
000c44fc: beqz	$v0, 0xc4564
000c4500: lui	$a0, 0
000c4504: lw	$v0, ($s3)
000c4508: andi	$v0, $v0, 0x1000
000c450c: beqz	$v0, 0xc4568
000c4510: lw	$a1, 0x28($sp)
000c4514: lui	$v0, 0
000c4518: lw	$v0, 0x1b0($v0)
000c451c: andi	$v0, $v0, 1
000c4520: beqz	$v0, 0xc456c
000c4524: addiu	$v0, $zero, 1
000c4528: lb	$a1, 0x4c7($v1)
000c452c: lb	$a2, 0x4c8($v1)
000c4530: lb	$a3, 0x4c9($v1)
000c4534: lb	$v0, 0x4cd($v1)
000c4538: lb	$t1, 0x4ca($v1)
000c453c: lb	$t0, 0x4cb($v1)
000c4540: lui	$a0, 0
000c4544: lb	$v1, 0x4cc($v1)
000c4548: addiu	$a0, $a0, 0
000c454c: sw	$t1, 0x10($sp)
000c4550: sw	$t0, 0x14($sp)
000c4554: sw	$v1, 0x18($sp)
000c4558: jal	0
000c455c: sw	$v0, 0x1c($sp)
000c4560: lui	$a0, 0
000c4564: lw	$a1, 0x28($sp)
000c4568: addiu	$v0, $zero, 1
000c456c: addiu	$a0, $a0, 0
000c4570: addiu	$a2, $zero, 0x20
000c4574: move	$a3, $s1
000c4578: jal	0
000c457c: sw	$v0, 0x10($sp)
000c4580: beqz	$v0, 0xc4850
000c4584: lui	$a0, 0
000c4588: lui	$s3, 0x24
000c458c: addu	$s4, $s0, $s3
000c4590: lui	$a0, 0
000c4594: lui	$a1, 0
000c4598: addiu	$a0, $a0, 0
000c459c: jal	0
000c45a0: addiu	$a1, $a1, 0x5fa0
000c45a4: lbu	$v0, 0x6c4($s4)
000c45a8: beqz	$v0, 0xc470c
000c45ac: lw	$a0, 0x28($sp)
000c45b0: lui	$s7, 0
000c45b4: jal	0
000c45b8: addiu	$a1, $s7, 0
000c45bc: addiu	$s7, $s7, 0
000c45c0: addiu	$s3, $sp, 0x2c
000c45c4: j	0xc45e0
000c45c8: move	$s2, $zero
000c45cc: sw	$v0, ($s3)
000c45d0: move	$a1, $s7
000c45d4: jal	0
000c45d8: addiu	$s2, $s2, 1
000c45dc: addiu	$s3, $s3, 4
000c45e0: bnez	$v0, 0xc45cc
000c45e4: move	$a0, $zero
000c45e8: addiu	$v0, $zero, 2
000c45ec: beq	$s2, $v0, 0xc4620
000c45f0: lui	$s3, 0
000c45f4: lw	$v0, ($s3)
000c45f8: andi	$v0, $v0, 0x1000
000c45fc: beqz	$v0, 0xc4624
000c4600: lui	$s6, 0x24
000c4604: lui	$v0, 0
000c4608: lw	$v0, 0x1b0($v0)
000c460c: andi	$v0, $v0, 1
000c4610: beqz	$v0, 0xc4624
000c4614: lui	$a0, 0
000c4618: jal	0
000c461c: addiu	$a0, $a0, 0
000c4620: lui	$s6, 0x24
000c4624: lui	$s2, 0
000c4628: lw	$a0, 0x2c($sp)
000c462c: ori	$s4, $s6, 0x4c7
000c4630: ori	$s7, $s6, 0x4ce
000c4634: jal	0
000c4638: addiu	$a1, $s2, 0
000c463c: addu	$s4, $s0, $s4
000c4640: addu	$s7, $s0, $s7
000c4644: addu	$s6, $s0, $s6
000c4648: j	0xc4684
000c464c: addiu	$s5, $s2, 0
000c4650: lbu	$v1, 0x4bf($s6)
000c4654: beqz	$v1, 0xc4670
000c4658: move	$a0, $v0
000c465c: move	$a1, $zero
000c4660: jal	0
000c4664: addiu	$a2, $zero, 0xa
000c4668: j	0xc4674
000c466c: sb	$v0, ($s4)
000c4670: sb	$zero, ($s4)
000c4674: move	$a0, $zero
000c4678: jal	0
000c467c: move	$a1, $s5
000c4680: addiu	$s4, $s4, 1
000c4684: beqz	$v0, 0xc4694
000c4688: nop	
000c468c: bne	$s4, $s7, 0xc4650
000c4690: nop	
000c4694: lui	$s5, 0x24
000c4698: lw	$a0, 0x30($sp)
000c469c: addiu	$a1, $s2, 0
000c46a0: ori	$s4, $s5, 0x4c0
000c46a4: jal	0
000c46a8: ori	$s6, $s5, 0x4c7
000c46ac: addu	$s4, $s0, $s4
000c46b0: addu	$s6, $s0, $s6
000c46b4: addu	$s5, $s0, $s5
000c46b8: j	0xc46f4
000c46bc: addiu	$s2, $s2, 0
000c46c0: lbu	$v1, 0x4be($s5)
000c46c4: beqz	$v1, 0xc46e0
000c46c8: move	$a0, $v0
000c46cc: move	$a1, $zero
000c46d0: jal	0
000c46d4: addiu	$a2, $zero, 0xa
000c46d8: j	0xc46e4
000c46dc: sb	$v0, ($s4)
000c46e0: sb	$zero, ($s4)
000c46e4: move	$a0, $zero
000c46e8: jal	0
000c46ec: move	$a1, $s2
000c46f0: addiu	$s4, $s4, 1
000c46f4: beqz	$v0, 0xc4778
000c46f8: nop	
000c46fc: bne	$s4, $s6, 0xc46c0
000c4700: nop	
000c4704: j	0xc477c
000c4708: lw	$v0, ($s3)
000c470c: lui	$s2, 0
000c4710: addiu	$a1, $s2, 0
000c4714: ori	$s5, $s3, 0x4c7
000c4718: jal	0
000c471c: ori	$s3, $s3, 0x4c0
000c4720: addu	$s3, $s0, $s3
000c4724: addu	$s5, $s0, $s5
000c4728: j	0xc4764
000c472c: addiu	$s2, $s2, 0
000c4730: lbu	$v1, 0x4be($s4)
000c4734: beqz	$v1, 0xc4750
000c4738: move	$a0, $v0
000c473c: move	$a1, $zero
000c4740: jal	0
000c4744: addiu	$a2, $zero, 0xa
000c4748: j	0xc4754
000c474c: sb	$v0, ($s3)
000c4750: sb	$zero, ($s3)
000c4754: move	$a0, $zero
000c4758: jal	0
000c475c: move	$a1, $s2
000c4760: addiu	$s3, $s3, 1
000c4764: beqz	$v0, 0xc4774
000c4768: nop	
000c476c: bne	$s3, $s5, 0xc4730
000c4770: nop	
000c4774: lui	$s3, 0
000c4778: lw	$v0, ($s3)
000c477c: andi	$v0, $v0, 0x1000
000c4780: beqz	$v0, 0xc47e0
000c4784: lui	$v1, 0x24
000c4788: lui	$v0, 0
000c478c: lw	$v0, 0x1b0($v0)
000c4790: andi	$v0, $v0, 1
000c4794: beqz	$v0, 0xc47e4
000c4798: addu	$v1, $s0, $v1
000c479c: lui	$v1, 0x24
000c47a0: addu	$v1, $s0, $v1
000c47a4: lui	$a0, 0
000c47a8: lb	$a1, 0x4ce($v1)
000c47ac: lb	$a2, 0x4cf($v1)
000c47b0: lb	$a3, 0x4d0($v1)
000c47b4: lb	$v0, 0x4d4($v1)
000c47b8: lb	$t1, 0x4d1($v1)
000c47bc: lb	$t0, 0x4d2($v1)
000c47c0: lb	$v1, 0x4d3($v1)
000c47c4: addiu	$a0, $a0, 0
000c47c8: sw	$t1, 0x10($sp)
000c47cc: sw	$t0, 0x14($sp)
000c47d0: sw	$v1, 0x18($sp)
000c47d4: jal	0
000c47d8: sw	$v0, 0x1c($sp)
000c47dc: lui	$v1, 0x24
000c47e0: addu	$v1, $s0, $v1
000c47e4: lbu	$v0, 0x6c4($v1)
000c47e8: beqz	$v0, 0xc4850
000c47ec: lui	$a0, 0
000c47f0: lw	$v0, ($s3)
000c47f4: andi	$v0, $v0, 0x1000
000c47f8: beqz	$v0, 0xc4854
000c47fc: lw	$a1, 0x28($sp)
000c4800: lui	$v0, 0
000c4804: lw	$v0, 0x1b0($v0)
000c4808: andi	$v0, $v0, 1
000c480c: beqz	$v0, 0xc4858
000c4810: addiu	$v0, $zero, 1
000c4814: lb	$a1, 0x4d5($v1)
000c4818: lb	$a2, 0x4d6($v1)
000c481c: lb	$a3, 0x4d7($v1)
000c4820: lb	$v0, 0x4db($v1)
000c4824: lb	$t1, 0x4d8($v1)
000c4828: lb	$t0, 0x4d9($v1)
000c482c: lui	$a0, 0
000c4830: lb	$v1, 0x4da($v1)
000c4834: addiu	$a0, $a0, 0
000c4838: sw	$t1, 0x10($sp)
000c483c: sw	$t0, 0x14($sp)
000c4840: sw	$v1, 0x18($sp)
000c4844: jal	0
000c4848: sw	$v0, 0x1c($sp)
000c484c: lui	$a0, 0
000c4850: lw	$a1, 0x28($sp)
000c4854: addiu	$v0, $zero, 1
000c4858: addiu	$a0, $a0, 0
000c485c: addiu	$a2, $zero, 0x20
000c4860: move	$a3, $s1
000c4864: jal	0
000c4868: sw	$v0, 0x10($sp)
000c486c: beqz	$v0, 0xc4b3c
000c4870: lui	$a0, 0
000c4874: lui	$s3, 0x24
000c4878: addu	$s4, $s0, $s3
000c487c: lui	$a0, 0
000c4880: lui	$a1, 0
000c4884: addiu	$a0, $a0, 0
000c4888: jal	0
000c488c: addiu	$a1, $a1, 0x5fa0
000c4890: lbu	$v0, 0x6c4($s4)
000c4894: beqz	$v0, 0xc49f8
000c4898: lw	$a0, 0x28($sp)
000c489c: lui	$s7, 0
000c48a0: jal	0
000c48a4: addiu	$a1, $s7, 0
000c48a8: addiu	$s7, $s7, 0
000c48ac: addiu	$s3, $sp, 0x2c
000c48b0: j	0xc48cc
000c48b4: move	$s2, $zero
000c48b8: sw	$v0, ($s3)
000c48bc: move	$a1, $s7
000c48c0: jal	0
000c48c4: addiu	$s2, $s2, 1
000c48c8: addiu	$s3, $s3, 4
000c48cc: bnez	$v0, 0xc48b8
000c48d0: move	$a0, $zero
000c48d4: addiu	$v0, $zero, 2
000c48d8: beq	$s2, $v0, 0xc490c
000c48dc: lui	$s3, 0
000c48e0: lw	$v0, ($s3)
000c48e4: andi	$v0, $v0, 0x1000
000c48e8: beqz	$v0, 0xc4910
000c48ec: lui	$s6, 0x24
000c48f0: lui	$v0, 0
000c48f4: lw	$v0, 0x1b0($v0)
000c48f8: andi	$v0, $v0, 1
000c48fc: beqz	$v0, 0xc4910
000c4900: lui	$a0, 0
000c4904: jal	0
000c4908: addiu	$a0, $a0, 0
000c490c: lui	$s6, 0x24
000c4910: lui	$s2, 0
000c4914: lw	$a0, 0x2c($sp)
000c4918: ori	$s4, $s6, 0x4c7
000c491c: ori	$s7, $s6, 0x4ce
000c4920: jal	0
000c4924: addiu	$a1, $s2, 0
000c4928: addu	$s4, $s0, $s4
000c492c: addu	$s7, $s0, $s7
000c4930: addu	$s6, $s0, $s6
000c4934: j	0xc4970
000c4938: addiu	$s5, $s2, 0
000c493c: lbu	$v1, 0x4bf($s6)
000c4940: beqz	$v1, 0xc495c
000c4944: move	$a0, $v0
000c4948: move	$a1, $zero
000c494c: jal	0
000c4950: addiu	$a2, $zero, 0xa
000c4954: j	0xc4960
000c4958: sb	$v0, ($s4)
000c495c: sb	$zero, ($s4)
000c4960: move	$a0, $zero
000c4964: jal	0
000c4968: move	$a1, $s5
000c496c: addiu	$s4, $s4, 1
000c4970: beqz	$v0, 0xc4980
000c4974: nop	
000c4978: bne	$s4, $s7, 0xc493c
000c497c: nop	
000c4980: lui	$s5, 0x24
000c4984: lw	$a0, 0x30($sp)
000c4988: addiu	$a1, $s2, 0
000c498c: ori	$s4, $s5, 0x4c0
000c4990: jal	0
000c4994: ori	$s6, $s5, 0x4c7
000c4998: addu	$s4, $s0, $s4
000c499c: addu	$s6, $s0, $s6
000c49a0: addu	$s5, $s0, $s5
000c49a4: j	0xc49e0
000c49a8: addiu	$s2, $s2, 0
000c49ac: lbu	$v1, 0x4be($s5)
000c49b0: beqz	$v1, 0xc49cc
000c49b4: move	$a0, $v0
000c49b8: move	$a1, $zero
000c49bc: jal	0
000c49c0: addiu	$a2, $zero, 0xa
000c49c4: j	0xc49d0
000c49c8: sb	$v0, ($s4)
000c49cc: sb	$zero, ($s4)
000c49d0: move	$a0, $zero
000c49d4: jal	0
000c49d8: move	$a1, $s2
000c49dc: addiu	$s4, $s4, 1
000c49e0: beqz	$v0, 0xc4a64
000c49e4: nop	
000c49e8: bne	$s4, $s6, 0xc49ac
000c49ec: nop	
000c49f0: j	0xc4a68
000c49f4: lw	$v0, ($s3)
000c49f8: lui	$s2, 0
000c49fc: addiu	$a1, $s2, 0
000c4a00: ori	$s5, $s3, 0x4c7
000c4a04: jal	0
000c4a08: ori	$s3, $s3, 0x4c0
000c4a0c: addu	$s3, $s0, $s3
000c4a10: addu	$s5, $s0, $s5
000c4a14: j	0xc4a50
000c4a18: addiu	$s2, $s2, 0
000c4a1c: lbu	$v1, 0x4be($s4)
000c4a20: beqz	$v1, 0xc4a3c
000c4a24: move	$a0, $v0
000c4a28: move	$a1, $zero
000c4a2c: jal	0
000c4a30: addiu	$a2, $zero, 0xa
000c4a34: j	0xc4a40
000c4a38: sb	$v0, ($s3)
000c4a3c: sb	$zero, ($s3)
000c4a40: move	$a0, $zero
000c4a44: jal	0
000c4a48: move	$a1, $s2
000c4a4c: addiu	$s3, $s3, 1
000c4a50: beqz	$v0, 0xc4a60
000c4a54: nop	
000c4a58: bne	$s3, $s5, 0xc4a1c
000c4a5c: nop	
000c4a60: lui	$s3, 0
000c4a64: lw	$v0, ($s3)
000c4a68: andi	$v0, $v0, 0x1000
000c4a6c: beqz	$v0, 0xc4acc
000c4a70: lui	$v1, 0x24
000c4a74: lui	$v0, 0
000c4a78: lw	$v0, 0x1b0($v0)
000c4a7c: andi	$v0, $v0, 1
000c4a80: beqz	$v0, 0xc4ad0
000c4a84: addu	$v1, $s0, $v1
000c4a88: lui	$v1, 0x24
000c4a8c: addu	$v1, $s0, $v1
000c4a90: lui	$a0, 0
000c4a94: lb	$a1, 0x4dc($v1)
000c4a98: lb	$a2, 0x4dd($v1)
000c4a9c: lb	$a3, 0x4de($v1)
000c4aa0: lb	$v0, 0x4e2($v1)
000c4aa4: lb	$t1, 0x4df($v1)
000c4aa8: lb	$t0, 0x4e0($v1)
000c4aac: lb	$v1, 0x4e1($v1)
000c4ab0: addiu	$a0, $a0, 0
000c4ab4: sw	$t1, 0x10($sp)
000c4ab8: sw	$t0, 0x14($sp)
000c4abc: sw	$v1, 0x18($sp)
000c4ac0: jal	0
000c4ac4: sw	$v0, 0x1c($sp)
000c4ac8: lui	$v1, 0x24
000c4acc: addu	$v1, $s0, $v1
000c4ad0: lbu	$v0, 0x6c4($v1)
000c4ad4: beqz	$v0, 0xc4b3c
000c4ad8: lui	$a0, 0
000c4adc: lw	$v0, ($s3)
000c4ae0: andi	$v0, $v0, 0x1000
000c4ae4: beqz	$v0, 0xc4b40
000c4ae8: lw	$a1, 0x28($sp)
000c4aec: lui	$v0, 0
000c4af0: lw	$v0, 0x1b0($v0)
000c4af4: andi	$v0, $v0, 1
000c4af8: beqz	$v0, 0xc4b44
000c4afc: addiu	$v0, $zero, 1
000c4b00: lb	$a1, 0x4e3($v1)
000c4b04: lb	$a2, 0x4e4($v1)
000c4b08: lb	$a3, 0x4e5($v1)
000c4b0c: lb	$v0, 0x4e9($v1)
000c4b10: lb	$t1, 0x4e6($v1)
000c4b14: lb	$t0, 0x4e7($v1)
000c4b18: lui	$a0, 0
000c4b1c: lb	$v1, 0x4e8($v1)
000c4b20: addiu	$a0, $a0, 0
000c4b24: sw	$t1, 0x10($sp)
000c4b28: sw	$t0, 0x14($sp)
000c4b2c: sw	$v1, 0x18($sp)
000c4b30: jal	0
000c4b34: sw	$v0, 0x1c($sp)
000c4b38: lui	$a0, 0
000c4b3c: lw	$a1, 0x28($sp)
000c4b40: addiu	$v0, $zero, 1
000c4b44: addiu	$a0, $a0, 0
000c4b48: addiu	$a2, $zero, 0x20
000c4b4c: move	$a3, $s1
000c4b50: jal	0
000c4b54: sw	$v0, 0x10($sp)
000c4b58: beqz	$v0, 0xc4e28
000c4b5c: lui	$a0, 0
000c4b60: lui	$s3, 0x24
000c4b64: addu	$s4, $s0, $s3
000c4b68: lui	$a0, 0
000c4b6c: lui	$a1, 0
000c4b70: addiu	$a0, $a0, 0
000c4b74: jal	0
000c4b78: addiu	$a1, $a1, 0x5fa0
000c4b7c: lbu	$v0, 0x6c4($s4)
000c4b80: beqz	$v0, 0xc4ce4
000c4b84: lw	$a0, 0x28($sp)
000c4b88: lui	$s7, 0
000c4b8c: jal	0
000c4b90: addiu	$a1, $s7, 0
000c4b94: addiu	$s7, $s7, 0
000c4b98: addiu	$s3, $sp, 0x2c
000c4b9c: j	0xc4bb8
000c4ba0: move	$s2, $zero
000c4ba4: sw	$v0, ($s3)
000c4ba8: move	$a1, $s7
000c4bac: jal	0
000c4bb0: addiu	$s2, $s2, 1
000c4bb4: addiu	$s3, $s3, 4
000c4bb8: bnez	$v0, 0xc4ba4
000c4bbc: move	$a0, $zero
000c4bc0: addiu	$v0, $zero, 2
000c4bc4: beq	$s2, $v0, 0xc4bf8
000c4bc8: lui	$s3, 0
000c4bcc: lw	$v0, ($s3)
000c4bd0: andi	$v0, $v0, 0x1000
000c4bd4: beqz	$v0, 0xc4bfc
000c4bd8: lui	$s6, 0x24
000c4bdc: lui	$v0, 0
000c4be0: lw	$v0, 0x1b0($v0)
000c4be4: andi	$v0, $v0, 1
000c4be8: beqz	$v0, 0xc4bfc
000c4bec: lui	$a0, 0
000c4bf0: jal	0
000c4bf4: addiu	$a0, $a0, 0
000c4bf8: lui	$s6, 0x24
000c4bfc: lui	$s2, 0
000c4c00: lw	$a0, 0x2c($sp)
000c4c04: ori	$s4, $s6, 0x4c7
000c4c08: ori	$s7, $s6, 0x4ce
000c4c0c: jal	0
000c4c10: addiu	$a1, $s2, 0
000c4c14: addu	$s4, $s0, $s4
000c4c18: addu	$s7, $s0, $s7
000c4c1c: addu	$s6, $s0, $s6
000c4c20: j	0xc4c5c
000c4c24: addiu	$s5, $s2, 0
000c4c28: lbu	$v1, 0x4bf($s6)
000c4c2c: beqz	$v1, 0xc4c48
000c4c30: move	$a0, $v0
000c4c34: move	$a1, $zero
000c4c38: jal	0
000c4c3c: addiu	$a2, $zero, 0xa
000c4c40: j	0xc4c4c
000c4c44: sb	$v0, ($s4)
000c4c48: sb	$zero, ($s4)
000c4c4c: move	$a0, $zero
000c4c50: jal	0
000c4c54: move	$a1, $s5
000c4c58: addiu	$s4, $s4, 1
000c4c5c: beqz	$v0, 0xc4c6c
000c4c60: nop	
000c4c64: bne	$s4, $s7, 0xc4c28
000c4c68: nop	
000c4c6c: lui	$s5, 0x24
000c4c70: lw	$a0, 0x30($sp)
000c4c74: addiu	$a1, $s2, 0
000c4c78: ori	$s4, $s5, 0x4c0
000c4c7c: jal	0
000c4c80: ori	$s6, $s5, 0x4c7
000c4c84: addu	$s4, $s0, $s4
000c4c88: addu	$s6, $s0, $s6
000c4c8c: addu	$s5, $s0, $s5
000c4c90: j	0xc4ccc
000c4c94: addiu	$s2, $s2, 0
000c4c98: lbu	$v1, 0x4be($s5)
000c4c9c: beqz	$v1, 0xc4cb8
000c4ca0: move	$a0, $v0
000c4ca4: move	$a1, $zero
000c4ca8: jal	0
000c4cac: addiu	$a2, $zero, 0xa
000c4cb0: j	0xc4cbc
000c4cb4: sb	$v0, ($s4)
000c4cb8: sb	$zero, ($s4)
000c4cbc: move	$a0, $zero
000c4cc0: jal	0
000c4cc4: move	$a1, $s2
000c4cc8: addiu	$s4, $s4, 1
000c4ccc: beqz	$v0, 0xc4d50
000c4cd0: nop	
000c4cd4: bne	$s4, $s6, 0xc4c98
000c4cd8: nop	
000c4cdc: j	0xc4d54
000c4ce0: lw	$v0, ($s3)
000c4ce4: lui	$s2, 0
000c4ce8: addiu	$a1, $s2, 0
000c4cec: ori	$s5, $s3, 0x4c7
000c4cf0: jal	0
000c4cf4: ori	$s3, $s3, 0x4c0
000c4cf8: addu	$s3, $s0, $s3
000c4cfc: addu	$s5, $s0, $s5
000c4d00: j	0xc4d3c
000c4d04: addiu	$s2, $s2, 0
000c4d08: lbu	$v1, 0x4be($s4)
000c4d0c: beqz	$v1, 0xc4d28
000c4d10: move	$a0, $v0
000c4d14: move	$a1, $zero
000c4d18: jal	0
000c4d1c: addiu	$a2, $zero, 0xa
000c4d20: j	0xc4d2c
000c4d24: sb	$v0, ($s3)
000c4d28: sb	$zero, ($s3)
000c4d2c: move	$a0, $zero
000c4d30: jal	0
000c4d34: move	$a1, $s2
000c4d38: addiu	$s3, $s3, 1
000c4d3c: beqz	$v0, 0xc4d4c
000c4d40: nop	
000c4d44: bne	$s3, $s5, 0xc4d08
000c4d48: nop	
000c4d4c: lui	$s3, 0
000c4d50: lw	$v0, ($s3)
000c4d54: andi	$v0, $v0, 0x1000
000c4d58: beqz	$v0, 0xc4db8
000c4d5c: lui	$v1, 0x24
000c4d60: lui	$v0, 0
000c4d64: lw	$v0, 0x1b0($v0)
000c4d68: andi	$v0, $v0, 1
000c4d6c: beqz	$v0, 0xc4dbc
000c4d70: addu	$v1, $s0, $v1
000c4d74: lui	$v1, 0x24
000c4d78: addu	$v1, $s0, $v1
000c4d7c: lui	$a0, 0
000c4d80: lb	$a1, 0x4ea($v1)
000c4d84: lb	$a2, 0x4eb($v1)
000c4d88: lb	$a3, 0x4ec($v1)
000c4d8c: lb	$v0, 0x4f0($v1)
000c4d90: lb	$t1, 0x4ed($v1)
000c4d94: lb	$t0, 0x4ee($v1)
000c4d98: lb	$v1, 0x4ef($v1)
000c4d9c: addiu	$a0, $a0, 0
000c4da0: sw	$t1, 0x10($sp)
000c4da4: sw	$t0, 0x14($sp)
000c4da8: sw	$v1, 0x18($sp)
000c4dac: jal	0
000c4db0: sw	$v0, 0x1c($sp)
000c4db4: lui	$v1, 0x24
000c4db8: addu	$v1, $s0, $v1
000c4dbc: lbu	$v0, 0x6c4($v1)
000c4dc0: beqz	$v0, 0xc4e28
000c4dc4: lui	$a0, 0
000c4dc8: lw	$v0, ($s3)
000c4dcc: andi	$v0, $v0, 0x1000
000c4dd0: beqz	$v0, 0xc4e2c
000c4dd4: lw	$a1, 0x28($sp)
000c4dd8: lui	$v0, 0
000c4ddc: lw	$v0, 0x1b0($v0)
000c4de0: andi	$v0, $v0, 1
000c4de4: beqz	$v0, 0xc4e30
000c4de8: addiu	$v0, $zero, 1
000c4dec: lb	$a1, 0x4f1($v1)
000c4df0: lb	$a2, 0x4f2($v1)
000c4df4: lb	$a3, 0x4f3($v1)
000c4df8: lb	$v0, 0x4f7($v1)
000c4dfc: lb	$t1, 0x4f4($v1)
000c4e00: lb	$t0, 0x4f5($v1)
000c4e04: lui	$a0, 0
000c4e08: lb	$v1, 0x4f6($v1)
000c4e0c: addiu	$a0, $a0, 0
000c4e10: sw	$t1, 0x10($sp)
000c4e14: sw	$t0, 0x14($sp)
000c4e18: sw	$v1, 0x18($sp)
000c4e1c: jal	0
000c4e20: sw	$v0, 0x1c($sp)
000c4e24: lui	$a0, 0
000c4e28: lw	$a1, 0x28($sp)
000c4e2c: addiu	$v0, $zero, 1
000c4e30: addiu	$a0, $a0, 0
000c4e34: addiu	$a2, $zero, 0x20
000c4e38: move	$a3, $s1
000c4e3c: jal	0
000c4e40: sw	$v0, 0x10($sp)
000c4e44: beqz	$v0, 0xc5114
000c4e48: lui	$a0, 0
000c4e4c: lui	$s3, 0x24
000c4e50: addu	$s4, $s0, $s3
000c4e54: lui	$a0, 0
000c4e58: lui	$a1, 0
000c4e5c: addiu	$a0, $a0, 0
000c4e60: jal	0
000c4e64: addiu	$a1, $a1, 0x5fa0
000c4e68: lbu	$v0, 0x6c4($s4)
000c4e6c: beqz	$v0, 0xc4fd0
000c4e70: lw	$a0, 0x28($sp)
000c4e74: lui	$s7, 0
000c4e78: jal	0
000c4e7c: addiu	$a1, $s7, 0
000c4e80: addiu	$s7, $s7, 0
000c4e84: addiu	$s3, $sp, 0x2c
000c4e88: j	0xc4ea4
000c4e8c: move	$s2, $zero
000c4e90: sw	$v0, ($s3)
000c4e94: move	$a1, $s7
000c4e98: jal	0
000c4e9c: addiu	$s2, $s2, 1
000c4ea0: addiu	$s3, $s3, 4
000c4ea4: bnez	$v0, 0xc4e90
000c4ea8: move	$a0, $zero
000c4eac: addiu	$v0, $zero, 2
000c4eb0: beq	$s2, $v0, 0xc4ee4
000c4eb4: lui	$s3, 0
000c4eb8: lw	$v0, ($s3)
000c4ebc: andi	$v0, $v0, 0x1000
000c4ec0: beqz	$v0, 0xc4ee8
000c4ec4: lui	$s6, 0x24
000c4ec8: lui	$v0, 0
000c4ecc: lw	$v0, 0x1b0($v0)
000c4ed0: andi	$v0, $v0, 1
000c4ed4: beqz	$v0, 0xc4ee8
000c4ed8: lui	$a0, 0
000c4edc: jal	0
000c4ee0: addiu	$a0, $a0, 0
000c4ee4: lui	$s6, 0x24
000c4ee8: lui	$s2, 0
000c4eec: lw	$a0, 0x2c($sp)
000c4ef0: ori	$s4, $s6, 0x4c7
000c4ef4: ori	$s7, $s6, 0x4ce
000c4ef8: jal	0
000c4efc: addiu	$a1, $s2, 0
000c4f00: addu	$s4, $s0, $s4
000c4f04: addu	$s7, $s0, $s7
000c4f08: addu	$s6, $s0, $s6
000c4f0c: j	0xc4f48
000c4f10: addiu	$s5, $s2, 0
000c4f14: lbu	$v1, 0x4bf($s6)
000c4f18: beqz	$v1, 0xc4f34
000c4f1c: move	$a0, $v0
000c4f20: move	$a1, $zero
000c4f24: jal	0
000c4f28: addiu	$a2, $zero, 0xa
000c4f2c: j	0xc4f38
000c4f30: sb	$v0, ($s4)
000c4f34: sb	$zero, ($s4)
000c4f38: move	$a0, $zero
000c4f3c: jal	0
000c4f40: move	$a1, $s5
000c4f44: addiu	$s4, $s4, 1
000c4f48: beqz	$v0, 0xc4f58
000c4f4c: nop	
000c4f50: bne	$s4, $s7, 0xc4f14
000c4f54: nop	
000c4f58: lui	$s5, 0x24
000c4f5c: lw	$a0, 0x30($sp)
000c4f60: addiu	$a1, $s2, 0
000c4f64: ori	$s4, $s5, 0x4c0
000c4f68: jal	0
000c4f6c: ori	$s6, $s5, 0x4c7
000c4f70: addu	$s4, $s0, $s4
000c4f74: addu	$s6, $s0, $s6
000c4f78: addu	$s5, $s0, $s5
000c4f7c: j	0xc4fb8
000c4f80: addiu	$s2, $s2, 0
000c4f84: lbu	$v1, 0x4be($s5)
000c4f88: beqz	$v1, 0xc4fa4
000c4f8c: move	$a0, $v0
000c4f90: move	$a1, $zero
000c4f94: jal	0
000c4f98: addiu	$a2, $zero, 0xa
000c4f9c: j	0xc4fa8
000c4fa0: sb	$v0, ($s4)
000c4fa4: sb	$zero, ($s4)
000c4fa8: move	$a0, $zero
000c4fac: jal	0
000c4fb0: move	$a1, $s2
000c4fb4: addiu	$s4, $s4, 1
000c4fb8: beqz	$v0, 0xc503c
000c4fbc: nop	
000c4fc0: bne	$s4, $s6, 0xc4f84
000c4fc4: nop	
000c4fc8: j	0xc5040
000c4fcc: lw	$v0, ($s3)
000c4fd0: lui	$s2, 0
000c4fd4: addiu	$a1, $s2, 0
000c4fd8: ori	$s5, $s3, 0x4c7
000c4fdc: jal	0
000c4fe0: ori	$s3, $s3, 0x4c0
000c4fe4: addu	$s3, $s0, $s3
000c4fe8: addu	$s5, $s0, $s5
000c4fec: j	0xc5028
000c4ff0: addiu	$s2, $s2, 0
000c4ff4: lbu	$v1, 0x4be($s4)
000c4ff8: beqz	$v1, 0xc5014
000c4ffc: move	$a0, $v0
000c5000: move	$a1, $zero
000c5004: jal	0
000c5008: addiu	$a2, $zero, 0xa
000c500c: j	0xc5018
000c5010: sb	$v0, ($s3)
000c5014: sb	$zero, ($s3)
000c5018: move	$a0, $zero
000c501c: jal	0
000c5020: move	$a1, $s2
000c5024: addiu	$s3, $s3, 1
000c5028: beqz	$v0, 0xc5038
000c502c: nop	
000c5030: bne	$s3, $s5, 0xc4ff4
000c5034: nop	
000c5038: lui	$s3, 0
000c503c: lw	$v0, ($s3)
000c5040: andi	$v0, $v0, 0x1000
000c5044: beqz	$v0, 0xc50a4
000c5048: lui	$v1, 0x24
000c504c: lui	$v0, 0
000c5050: lw	$v0, 0x1b0($v0)
000c5054: andi	$v0, $v0, 1
000c5058: beqz	$v0, 0xc50a8
000c505c: addu	$v1, $s0, $v1
000c5060: lui	$v1, 0x24
000c5064: addu	$v1, $s0, $v1
000c5068: lui	$a0, 0
000c506c: lb	$a1, 0x4f8($v1)
000c5070: lb	$a2, 0x4f9($v1)
000c5074: lb	$a3, 0x4fa($v1)
000c5078: lb	$v0, 0x4fe($v1)
000c507c: lb	$t1, 0x4fb($v1)
000c5080: lb	$t0, 0x4fc($v1)
000c5084: lb	$v1, 0x4fd($v1)
000c5088: addiu	$a0, $a0, 0
000c508c: sw	$t1, 0x10($sp)
000c5090: sw	$t0, 0x14($sp)
000c5094: sw	$v1, 0x18($sp)
000c5098: jal	0
000c509c: sw	$v0, 0x1c($sp)
000c50a0: lui	$v1, 0x24
000c50a4: addu	$v1, $s0, $v1
000c50a8: lbu	$v0, 0x6c4($v1)
000c50ac: beqz	$v0, 0xc5114
000c50b0: lui	$a0, 0
000c50b4: lw	$v0, ($s3)
000c50b8: andi	$v0, $v0, 0x1000
000c50bc: beqz	$v0, 0xc5118
000c50c0: lw	$a1, 0x28($sp)
000c50c4: lui	$v0, 0
000c50c8: lw	$v0, 0x1b0($v0)
000c50cc: andi	$v0, $v0, 1
000c50d0: beqz	$v0, 0xc511c
000c50d4: addiu	$v0, $zero, 1
000c50d8: lb	$a1, 0x4ff($v1)
000c50dc: lb	$a2, 0x500($v1)
000c50e0: lb	$a3, 0x501($v1)
000c50e4: lb	$v0, 0x505($v1)
000c50e8: lb	$t1, 0x502($v1)
000c50ec: lb	$t0, 0x503($v1)
000c50f0: lui	$a0, 0
000c50f4: lb	$v1, 0x504($v1)
000c50f8: addiu	$a0, $a0, 0
000c50fc: sw	$t1, 0x10($sp)
000c5100: sw	$t0, 0x14($sp)
000c5104: sw	$v1, 0x18($sp)
000c5108: jal	0
000c510c: sw	$v0, 0x1c($sp)
000c5110: lui	$a0, 0
000c5114: lw	$a1, 0x28($sp)
000c5118: addiu	$v0, $zero, 1
000c511c: addiu	$a0, $a0, 0
000c5120: addiu	$a2, $zero, 0x20
000c5124: move	$a3, $s1
000c5128: jal	0
000c512c: sw	$v0, 0x10($sp)
000c5130: beqz	$v0, 0xc5400
000c5134: lui	$a0, 0
000c5138: lui	$s3, 0x24
000c513c: addu	$s4, $s0, $s3
000c5140: lui	$a0, 0
000c5144: lui	$a1, 0
000c5148: addiu	$a0, $a0, 0
000c514c: jal	0
000c5150: addiu	$a1, $a1, 0x5fa0
000c5154: lbu	$v0, 0x6c4($s4)
000c5158: beqz	$v0, 0xc52bc
000c515c: lw	$a0, 0x28($sp)
000c5160: lui	$s7, 0
000c5164: jal	0
000c5168: addiu	$a1, $s7, 0
000c516c: addiu	$s7, $s7, 0
000c5170: addiu	$s3, $sp, 0x2c
000c5174: j	0xc5190
000c5178: move	$s2, $zero
000c517c: sw	$v0, ($s3)
000c5180: move	$a1, $s7
000c5184: jal	0
000c5188: addiu	$s2, $s2, 1
000c518c: addiu	$s3, $s3, 4
000c5190: bnez	$v0, 0xc517c
000c5194: move	$a0, $zero
000c5198: addiu	$v0, $zero, 2
000c519c: beq	$s2, $v0, 0xc51d0
000c51a0: lui	$s3, 0
000c51a4: lw	$v0, ($s3)
000c51a8: andi	$v0, $v0, 0x1000
000c51ac: beqz	$v0, 0xc51d4
000c51b0: lui	$s6, 0x24
000c51b4: lui	$v0, 0
000c51b8: lw	$v0, 0x1b0($v0)
000c51bc: andi	$v0, $v0, 1
000c51c0: beqz	$v0, 0xc51d4
000c51c4: lui	$a0, 0
000c51c8: jal	0
000c51cc: addiu	$a0, $a0, 0
000c51d0: lui	$s6, 0x24
000c51d4: lui	$s2, 0
000c51d8: lw	$a0, 0x2c($sp)
000c51dc: ori	$s4, $s6, 0x4c7
000c51e0: ori	$s7, $s6, 0x4ce
000c51e4: jal	0
000c51e8: addiu	$a1, $s2, 0
000c51ec: addu	$s4, $s0, $s4
000c51f0: addu	$s7, $s0, $s7
000c51f4: addu	$s6, $s0, $s6
000c51f8: j	0xc5234
000c51fc: addiu	$s5, $s2, 0
000c5200: lbu	$v1, 0x4bf($s6)
000c5204: beqz	$v1, 0xc5220
000c5208: move	$a0, $v0
000c520c: move	$a1, $zero
000c5210: jal	0
000c5214: addiu	$a2, $zero, 0xa
000c5218: j	0xc5224
000c521c: sb	$v0, ($s4)
000c5220: sb	$zero, ($s4)
000c5224: move	$a0, $zero
000c5228: jal	0
000c522c: move	$a1, $s5
000c5230: addiu	$s4, $s4, 1
000c5234: beqz	$v0, 0xc5244
000c5238: nop	
000c523c: bne	$s4, $s7, 0xc5200
000c5240: nop	
000c5244: lui	$s5, 0x24
000c5248: lw	$a0, 0x30($sp)
000c524c: addiu	$a1, $s2, 0
000c5250: ori	$s4, $s5, 0x4c0
000c5254: jal	0
000c5258: ori	$s6, $s5, 0x4c7
000c525c: addu	$s4, $s0, $s4
000c5260: addu	$s6, $s0, $s6
000c5264: addu	$s5, $s0, $s5
000c5268: j	0xc52a4
000c526c: addiu	$s2, $s2, 0
000c5270: lbu	$v1, 0x4be($s5)
000c5274: beqz	$v1, 0xc5290
000c5278: move	$a0, $v0
000c527c: move	$a1, $zero
000c5280: jal	0
000c5284: addiu	$a2, $zero, 0xa
000c5288: j	0xc5294
000c528c: sb	$v0, ($s4)
000c5290: sb	$zero, ($s4)
000c5294: move	$a0, $zero
000c5298: jal	0
000c529c: move	$a1, $s2
000c52a0: addiu	$s4, $s4, 1
000c52a4: beqz	$v0, 0xc5328
000c52a8: nop	
000c52ac: bne	$s4, $s6, 0xc5270
000c52b0: nop	
000c52b4: j	0xc532c
000c52b8: lw	$v0, ($s3)
000c52bc: lui	$s2, 0
000c52c0: addiu	$a1, $s2, 0
000c52c4: ori	$s5, $s3, 0x4c7
000c52c8: jal	0
000c52cc: ori	$s3, $s3, 0x4c0
000c52d0: addu	$s3, $s0, $s3
000c52d4: addu	$s5, $s0, $s5
000c52d8: j	0xc5314
000c52dc: addiu	$s2, $s2, 0
000c52e0: lbu	$v1, 0x4be($s4)
000c52e4: beqz	$v1, 0xc5300
000c52e8: move	$a0, $v0
000c52ec: move	$a1, $zero
000c52f0: jal	0
000c52f4: addiu	$a2, $zero, 0xa
000c52f8: j	0xc5304
000c52fc: sb	$v0, ($s3)
000c5300: sb	$zero, ($s3)
000c5304: move	$a0, $zero
000c5308: jal	0
000c530c: move	$a1, $s2
000c5310: addiu	$s3, $s3, 1
000c5314: beqz	$v0, 0xc5324
000c5318: nop	
000c531c: bne	$s3, $s5, 0xc52e0
000c5320: nop	
000c5324: lui	$s3, 0
000c5328: lw	$v0, ($s3)
000c532c: andi	$v0, $v0, 0x1000
000c5330: beqz	$v0, 0xc5390
000c5334: lui	$v1, 0x24
000c5338: lui	$v0, 0
000c533c: lw	$v0, 0x1b0($v0)
000c5340: andi	$v0, $v0, 1
000c5344: beqz	$v0, 0xc5394
000c5348: addu	$v1, $s0, $v1
000c534c: lui	$v1, 0x24
000c5350: addu	$v1, $s0, $v1
000c5354: lui	$a0, 0
000c5358: lb	$a1, 0x506($v1)
000c535c: lb	$a2, 0x507($v1)
000c5360: lb	$a3, 0x508($v1)
000c5364: lb	$v0, 0x50c($v1)
000c5368: lb	$t1, 0x509($v1)
000c536c: lb	$t0, 0x50a($v1)
000c5370: lb	$v1, 0x50b($v1)
000c5374: addiu	$a0, $a0, 0
000c5378: sw	$t1, 0x10($sp)
000c537c: sw	$t0, 0x14($sp)
000c5380: sw	$v1, 0x18($sp)
000c5384: jal	0
000c5388: sw	$v0, 0x1c($sp)
000c538c: lui	$v1, 0x24
000c5390: addu	$v1, $s0, $v1
000c5394: lbu	$v0, 0x6c4($v1)
000c5398: beqz	$v0, 0xc5400
000c539c: lui	$a0, 0
000c53a0: lw	$v0, ($s3)
000c53a4: andi	$v0, $v0, 0x1000
000c53a8: beqz	$v0, 0xc5404
000c53ac: lw	$a1, 0x28($sp)
000c53b0: lui	$v0, 0
000c53b4: lw	$v0, 0x1b0($v0)
000c53b8: andi	$v0, $v0, 1
000c53bc: beqz	$v0, 0xc5408
000c53c0: addiu	$v0, $zero, 1
000c53c4: lb	$a1, 0x50d($v1)
000c53c8: lb	$a2, 0x50e($v1)
000c53cc: lb	$a3, 0x50f($v1)
000c53d0: lb	$v0, 0x513($v1)
000c53d4: lb	$t1, 0x510($v1)
000c53d8: lb	$t0, 0x511($v1)
000c53dc: lui	$a0, 0
000c53e0: lb	$v1, 0x512($v1)
000c53e4: addiu	$a0, $a0, 0
000c53e8: sw	$t1, 0x10($sp)
000c53ec: sw	$t0, 0x14($sp)
000c53f0: sw	$v1, 0x18($sp)
000c53f4: jal	0
000c53f8: sw	$v0, 0x1c($sp)
000c53fc: lui	$a0, 0
000c5400: lw	$a1, 0x28($sp)
000c5404: addiu	$v0, $zero, 1
000c5408: addiu	$a0, $a0, 0
000c540c: addiu	$a2, $zero, 0x20
000c5410: move	$a3, $s1
000c5414: jal	0
000c5418: sw	$v0, 0x10($sp)
000c541c: beqz	$v0, 0xc56ec
000c5420: lui	$a0, 0
000c5424: lui	$s3, 0x24
000c5428: addu	$s4, $s0, $s3
000c542c: lui	$a0, 0
000c5430: lui	$a1, 0
000c5434: addiu	$a0, $a0, 0
000c5438: jal	0
000c543c: addiu	$a1, $a1, 0x5fa0
000c5440: lbu	$v0, 0x6c4($s4)
000c5444: beqz	$v0, 0xc55a8
000c5448: lw	$a0, 0x28($sp)
000c544c: lui	$s7, 0
000c5450: jal	0
000c5454: addiu	$a1, $s7, 0
000c5458: addiu	$s7, $s7, 0
000c545c: addiu	$s3, $sp, 0x2c
000c5460: j	0xc547c
000c5464: move	$s2, $zero
000c5468: sw	$v0, ($s3)
000c546c: move	$a1, $s7
000c5470: jal	0
000c5474: addiu	$s2, $s2, 1
000c5478: addiu	$s3, $s3, 4
000c547c: bnez	$v0, 0xc5468
000c5480: move	$a0, $zero
000c5484: addiu	$v0, $zero, 2
000c5488: beq	$s2, $v0, 0xc54bc
000c548c: lui	$s3, 0
000c5490: lw	$v0, ($s3)
000c5494: andi	$v0, $v0, 0x1000
000c5498: beqz	$v0, 0xc54c0
000c549c: lui	$s6, 0x24
000c54a0: lui	$v0, 0
000c54a4: lw	$v0, 0x1b0($v0)
000c54a8: andi	$v0, $v0, 1
000c54ac: beqz	$v0, 0xc54c0
000c54b0: lui	$a0, 0
000c54b4: jal	0
000c54b8: addiu	$a0, $a0, 0
000c54bc: lui	$s6, 0x24
000c54c0: lui	$s2, 0
000c54c4: lw	$a0, 0x2c($sp)
000c54c8: ori	$s4, $s6, 0x4c7
000c54cc: ori	$s7, $s6, 0x4ce
000c54d0: jal	0
000c54d4: addiu	$a1, $s2, 0
000c54d8: addu	$s4, $s0, $s4
000c54dc: addu	$s7, $s0, $s7
000c54e0: addu	$s6, $s0, $s6
000c54e4: j	0xc5520
000c54e8: addiu	$s5, $s2, 0
000c54ec: lbu	$v1, 0x4bf($s6)
000c54f0: beqz	$v1, 0xc550c
000c54f4: move	$a0, $v0
000c54f8: move	$a1, $zero
000c54fc: jal	0
000c5500: addiu	$a2, $zero, 0xa
000c5504: j	0xc5510
000c5508: sb	$v0, ($s4)
000c550c: sb	$zero, ($s4)
000c5510: move	$a0, $zero
000c5514: jal	0
000c5518: move	$a1, $s5
000c551c: addiu	$s4, $s4, 1
000c5520: beqz	$v0, 0xc5530
000c5524: nop	
000c5528: bne	$s4, $s7, 0xc54ec
000c552c: nop	
000c5530: lui	$s5, 0x24
000c5534: lw	$a0, 0x30($sp)
000c5538: addiu	$a1, $s2, 0
000c553c: ori	$s4, $s5, 0x4c0
000c5540: jal	0
000c5544: ori	$s6, $s5, 0x4c7
000c5548: addu	$s4, $s0, $s4
000c554c: addu	$s6, $s0, $s6
000c5550: addu	$s5, $s0, $s5
000c5554: j	0xc5590
000c5558: addiu	$s2, $s2, 0
000c555c: lbu	$v1, 0x4be($s5)
000c5560: beqz	$v1, 0xc557c
000c5564: move	$a0, $v0
000c5568: move	$a1, $zero
000c556c: jal	0
000c5570: addiu	$a2, $zero, 0xa
000c5574: j	0xc5580
000c5578: sb	$v0, ($s4)
000c557c: sb	$zero, ($s4)
000c5580: move	$a0, $zero
000c5584: jal	0
000c5588: move	$a1, $s2
000c558c: addiu	$s4, $s4, 1
000c5590: beqz	$v0, 0xc5614
000c5594: nop	
000c5598: bne	$s4, $s6, 0xc555c
000c559c: nop	
000c55a0: j	0xc5618
000c55a4: lw	$v0, ($s3)
000c55a8: lui	$s2, 0
000c55ac: addiu	$a1, $s2, 0
000c55b0: ori	$s5, $s3, 0x4c7
000c55b4: jal	0
000c55b8: ori	$s3, $s3, 0x4c0
000c55bc: addu	$s3, $s0, $s3
000c55c0: addu	$s5, $s0, $s5
000c55c4: j	0xc5600
000c55c8: addiu	$s2, $s2, 0
000c55cc: lbu	$v1, 0x4be($s4)
000c55d0: beqz	$v1, 0xc55ec
000c55d4: move	$a0, $v0
000c55d8: move	$a1, $zero
000c55dc: jal	0
000c55e0: addiu	$a2, $zero, 0xa
000c55e4: j	0xc55f0
000c55e8: sb	$v0, ($s3)
000c55ec: sb	$zero, ($s3)
000c55f0: move	$a0, $zero
000c55f4: jal	0
000c55f8: move	$a1, $s2
000c55fc: addiu	$s3, $s3, 1
000c5600: beqz	$v0, 0xc5610
000c5604: nop	
000c5608: bne	$s3, $s5, 0xc55cc
000c560c: nop	
000c5610: lui	$s3, 0
000c5614: lw	$v0, ($s3)
000c5618: andi	$v0, $v0, 0x1000
000c561c: beqz	$v0, 0xc567c
000c5620: lui	$v1, 0x24
000c5624: lui	$v0, 0
000c5628: lw	$v0, 0x1b0($v0)
000c562c: andi	$v0, $v0, 1
000c5630: beqz	$v0, 0xc5680
000c5634: addu	$v1, $s0, $v1
000c5638: lui	$v1, 0x24
000c563c: addu	$v1, $s0, $v1
000c5640: lui	$a0, 0
000c5644: lb	$a1, 0x514($v1)
000c5648: lb	$a2, 0x515($v1)
000c564c: lb	$a3, 0x516($v1)
000c5650: lb	$v0, 0x51a($v1)
000c5654: lb	$t1, 0x517($v1)
000c5658: lb	$t0, 0x518($v1)
000c565c: lb	$v1, 0x519($v1)
000c5660: addiu	$a0, $a0, 0
000c5664: sw	$t1, 0x10($sp)
000c5668: sw	$t0, 0x14($sp)
000c566c: sw	$v1, 0x18($sp)
000c5670: jal	0
000c5674: sw	$v0, 0x1c($sp)
000c5678: lui	$v1, 0x24
000c567c: addu	$v1, $s0, $v1
000c5680: lbu	$v0, 0x6c4($v1)
000c5684: beqz	$v0, 0xc56ec
000c5688: lui	$a0, 0
000c568c: lw	$v0, ($s3)
000c5690: andi	$v0, $v0, 0x1000
000c5694: beqz	$v0, 0xc56f0
000c5698: lw	$a1, 0x28($sp)
000c569c: lui	$v0, 0
000c56a0: lw	$v0, 0x1b0($v0)
000c56a4: andi	$v0, $v0, 1
000c56a8: beqz	$v0, 0xc56f4
000c56ac: addiu	$v0, $zero, 1
000c56b0: lb	$a1, 0x51b($v1)
000c56b4: lb	$a2, 0x51c($v1)
000c56b8: lb	$a3, 0x51d($v1)
000c56bc: lb	$v0, 0x521($v1)
000c56c0: lb	$t1, 0x51e($v1)
000c56c4: lb	$t0, 0x51f($v1)
000c56c8: lui	$a0, 0
000c56cc: lb	$v1, 0x520($v1)
000c56d0: addiu	$a0, $a0, 0
000c56d4: sw	$t1, 0x10($sp)
000c56d8: sw	$t0, 0x14($sp)
000c56dc: sw	$v1, 0x18($sp)
000c56e0: jal	0
000c56e4: sw	$v0, 0x1c($sp)
000c56e8: lui	$a0, 0
000c56ec: lw	$a1, 0x28($sp)
000c56f0: addiu	$v0, $zero, 1
000c56f4: addiu	$a0, $a0, 0
000c56f8: addiu	$a2, $zero, 0x20
000c56fc: move	$a3, $s1
000c5700: jal	0
000c5704: sw	$v0, 0x10($sp)
000c5708: beqz	$v0, 0xc5830
000c570c: lui	$a0, 0
000c5710: lui	$s7, 0
000c5714: lw	$a0, 0x28($sp)
000c5718: addiu	$a1, $s7, 0
000c571c: jal	0
000c5720: lui	$s3, 0x24
000c5724: addu	$s3, $s0, $s3
000c5728: addiu	$s7, $s7, 0
000c572c: move	$s2, $zero
000c5730: j	0xc579c
000c5734: addiu	$s4, $zero, 1
000c5738: lbu	$v1, 0x6c4($s3)
000c573c: beqz	$v1, 0xc5770
000c5740: nop	
000c5744: beqz	$s2, 0xc575c
000c5748: move	$a0, $v0
000c574c: bne	$s2, $s4, 0xc578c
000c5750: move	$a1, $zero
000c5754: j	0xc5780
000c5758: nop	
000c575c: move	$a1, $zero
000c5760: jal	0
000c5764: addiu	$a2, $zero, 0xa
000c5768: j	0xc578c
000c576c: sb	$v0, 0x523($s3)
000c5770: bnez	$s2, 0xc5790
000c5774: move	$a0, $zero
000c5778: move	$a0, $v0
000c577c: move	$a1, $zero
000c5780: jal	0
000c5784: addiu	$a2, $zero, 0xa
000c5788: sb	$v0, 0x522($s3)
000c578c: move	$a0, $zero
000c5790: jal	0
000c5794: move	$a1, $s7
000c5798: addiu	$s2, $s2, 1
000c579c: bnez	$v0, 0xc5738
000c57a0: nop	
000c57a4: lui	$v0, 0x24
000c57a8: addu	$v0, $s0, $v0
000c57ac: lbu	$v1, 0x6c4($v0)
000c57b0: beqz	$v1, 0xc57f8
000c57b4: lui	$s3, 0
000c57b8: lw	$v1, ($s3)
000c57bc: andi	$v1, $v1, 0x1000
000c57c0: beqz	$v1, 0xc5830
000c57c4: lui	$a0, 0
000c57c8: lui	$v1, 0
000c57cc: lw	$v1, 0x1b0($v1)
000c57d0: andi	$v1, $v1, 1
000c57d4: beqz	$v1, 0xc5834
000c57d8: lw	$a1, 0x28($sp)
000c57dc: lbu	$a2, 0x523($v0)
000c57e0: lbu	$a1, 0x522($v0)
000c57e4: lui	$a0, 0
000c57e8: jal	0
000c57ec: addiu	$a0, $a0, 0
000c57f0: j	0xc5830
000c57f4: lui	$a0, 0
000c57f8: lw	$v1, ($s3)
000c57fc: andi	$v1, $v1, 0x1000
000c5800: beqz	$v1, 0xc5830
000c5804: lui	$a0, 0
000c5808: lui	$v1, 0
000c580c: lw	$v1, 0x1b0($v1)
000c5810: andi	$v1, $v1, 1
000c5814: beqz	$v1, 0xc5834
000c5818: lw	$a1, 0x28($sp)
000c581c: lui	$a0, 0
000c5820: lbu	$a1, 0x522($v0)
000c5824: jal	0
000c5828: addiu	$a0, $a0, 0
000c582c: lui	$a0, 0
000c5830: lw	$a1, 0x28($sp)
000c5834: addiu	$v0, $zero, 1
000c5838: addiu	$a0, $a0, 0
000c583c: addiu	$a2, $zero, 0x20
000c5840: move	$a3, $s1
000c5844: jal	0
000c5848: sw	$v0, 0x10($sp)
000c584c: beqz	$v0, 0xc5974
000c5850: lui	$a0, 0
000c5854: lui	$s7, 0
000c5858: lw	$a0, 0x28($sp)
000c585c: addiu	$a1, $s7, 0
000c5860: jal	0
000c5864: lui	$s3, 0x24
000c5868: addu	$s3, $s0, $s3
000c586c: addiu	$s7, $s7, 0
000c5870: move	$s2, $zero
000c5874: j	0xc58e0
000c5878: addiu	$s4, $zero, 1
000c587c: lbu	$v1, 0x6c4($s3)
000c5880: beqz	$v1, 0xc58b4
000c5884: nop	
000c5888: beqz	$s2, 0xc58a0
000c588c: move	$a0, $v0
000c5890: bne	$s2, $s4, 0xc58d0
000c5894: move	$a1, $zero
000c5898: j	0xc58c4
000c589c: nop	
000c58a0: move	$a1, $zero
000c58a4: jal	0
000c58a8: addiu	$a2, $zero, 0xa
000c58ac: j	0xc58d0
000c58b0: sb	$v0, 0x6b2($s3)
000c58b4: bnez	$s2, 0xc58d4
000c58b8: move	$a0, $zero
000c58bc: move	$a0, $v0
000c58c0: move	$a1, $zero
000c58c4: jal	0
000c58c8: addiu	$a2, $zero, 0xa
000c58cc: sb	$v0, 0x6b1($s3)
000c58d0: move	$a0, $zero
000c58d4: jal	0
000c58d8: move	$a1, $s7
000c58dc: addiu	$s2, $s2, 1
000c58e0: bnez	$v0, 0xc587c
000c58e4: nop	
000c58e8: lui	$v0, 0x24
000c58ec: addu	$v0, $s0, $v0
000c58f0: lbu	$v1, 0x6c4($v0)
000c58f4: beqz	$v1, 0xc593c
000c58f8: lui	$s3, 0
000c58fc: lw	$v1, ($s3)
000c5900: andi	$v1, $v1, 0x1000
000c5904: beqz	$v1, 0xc5974
000c5908: lui	$a0, 0
000c590c: lui	$v1, 0
000c5910: lw	$v1, 0x30($v1)
000c5914: andi	$v1, $v1, 1
000c5918: beqz	$v1, 0xc5978
000c591c: lw	$a1, 0x28($sp)
000c5920: lbu	$a2, 0x6b2($v0)
000c5924: lbu	$a1, 0x6b1($v0)
000c5928: lui	$a0, 0
000c592c: jal	0
000c5930: addiu	$a0, $a0, 0
000c5934: j	0xc5974
000c5938: lui	$a0, 0
000c593c: lw	$v1, ($s3)
000c5940: andi	$v1, $v1, 0x1000
000c5944: beqz	$v1, 0xc5974
000c5948: lui	$a0, 0
000c594c: lui	$v1, 0
000c5950: lw	$v1, 0x30($v1)
000c5954: andi	$v1, $v1, 1
000c5958: beqz	$v1, 0xc5978
000c595c: lw	$a1, 0x28($sp)
000c5960: lui	$a0, 0
000c5964: lbu	$a1, 0x6b1($v0)
000c5968: jal	0
000c596c: addiu	$a0, $a0, 0
000c5970: lui	$a0, 0
000c5974: lw	$a1, 0x28($sp)
000c5978: addiu	$v0, $zero, 1
000c597c: addiu	$a0, $a0, 0
000c5980: addiu	$a2, $zero, 0x20
000c5984: move	$a3, $s1
000c5988: jal	0
000c598c: sw	$v0, 0x10($sp)
000c5990: beqz	$v0, 0xc5ab8
000c5994: lui	$a0, 0
000c5998: lui	$s7, 0
000c599c: lw	$a0, 0x28($sp)
000c59a0: addiu	$a1, $s7, 0
000c59a4: jal	0
000c59a8: lui	$s3, 0x24
000c59ac: addu	$s3, $s0, $s3
000c59b0: addiu	$s7, $s7, 0
000c59b4: move	$s2, $zero
000c59b8: j	0xc5a24
000c59bc: addiu	$s4, $zero, 1
000c59c0: lbu	$v1, 0x6c4($s3)
000c59c4: beqz	$v1, 0xc59f8
000c59c8: nop	
000c59cc: beqz	$s2, 0xc59e4
000c59d0: move	$a0, $v0
000c59d4: bne	$s2, $s4, 0xc5a14
000c59d8: move	$a1, $zero
000c59dc: j	0xc5a08
000c59e0: nop	
000c59e4: move	$a1, $zero
000c59e8: jal	0
000c59ec: addiu	$a2, $zero, 0xa
000c59f0: j	0xc5a14
000c59f4: sb	$v0, 0x6ae($s3)
000c59f8: bnez	$s2, 0xc5a18
000c59fc: move	$a0, $zero
000c5a00: move	$a0, $v0
000c5a04: move	$a1, $zero
000c5a08: jal	0
000c5a0c: addiu	$a2, $zero, 0xa
000c5a10: sb	$v0, 0x6ad($s3)
000c5a14: move	$a0, $zero
000c5a18: jal	0
000c5a1c: move	$a1, $s7
000c5a20: addiu	$s2, $s2, 1
000c5a24: bnez	$v0, 0xc59c0
000c5a28: nop	
000c5a2c: lui	$v0, 0x24
000c5a30: addu	$v0, $s0, $v0
000c5a34: lbu	$v1, 0x6c4($v0)
000c5a38: beqz	$v1, 0xc5a80
000c5a3c: lui	$s3, 0
000c5a40: lw	$v1, ($s3)
000c5a44: andi	$v1, $v1, 0x1000
000c5a48: beqz	$v1, 0xc5ab8
000c5a4c: lui	$a0, 0
000c5a50: lui	$v1, 0
000c5a54: lw	$v1, 0x30($v1)
000c5a58: andi	$v1, $v1, 1
000c5a5c: beqz	$v1, 0xc5abc
000c5a60: lw	$a1, 0x28($sp)
000c5a64: lbu	$a2, 0x6ae($v0)
000c5a68: lbu	$a1, 0x6ad($v0)
000c5a6c: lui	$a0, 0
000c5a70: jal	0
000c5a74: addiu	$a0, $a0, 0
000c5a78: j	0xc5ab8
000c5a7c: lui	$a0, 0
000c5a80: lw	$v1, ($s3)
000c5a84: andi	$v1, $v1, 0x1000
000c5a88: beqz	$v1, 0xc5ab8
000c5a8c: lui	$a0, 0
000c5a90: lui	$v1, 0
000c5a94: lw	$v1, 0x30($v1)
000c5a98: andi	$v1, $v1, 1
000c5a9c: beqz	$v1, 0xc5abc
000c5aa0: lw	$a1, 0x28($sp)
000c5aa4: lui	$a0, 0
000c5aa8: lbu	$a1, 0x6ad($v0)
000c5aac: jal	0
000c5ab0: addiu	$a0, $a0, 0
000c5ab4: lui	$a0, 0
000c5ab8: lw	$a1, 0x28($sp)
000c5abc: addiu	$v0, $zero, 1
000c5ac0: addiu	$a0, $a0, 0
000c5ac4: addiu	$a2, $zero, 0x20
000c5ac8: move	$a3, $s1
000c5acc: jal	0
000c5ad0: sw	$v0, 0x10($sp)
000c5ad4: beqz	$v0, 0xc5bfc
000c5ad8: lui	$a0, 0
000c5adc: lui	$s7, 0
000c5ae0: lw	$a0, 0x28($sp)
000c5ae4: addiu	$a1, $s7, 0
000c5ae8: jal	0
000c5aec: lui	$s3, 0x24
000c5af0: addu	$s3, $s0, $s3
000c5af4: addiu	$s7, $s7, 0
000c5af8: move	$s2, $zero
000c5afc: j	0xc5b68
000c5b00: addiu	$s4, $zero, 1
000c5b04: lbu	$v1, 0x6c4($s3)
000c5b08: beqz	$v1, 0xc5b3c
000c5b0c: nop	
000c5b10: beqz	$s2, 0xc5b28
000c5b14: move	$a0, $v0
000c5b18: bne	$s2, $s4, 0xc5b58
000c5b1c: move	$a1, $zero
000c5b20: j	0xc5b4c
000c5b24: nop	
000c5b28: move	$a1, $zero
000c5b2c: jal	0
000c5b30: addiu	$a2, $zero, 0xa
000c5b34: j	0xc5b58
000c5b38: sb	$v0, 0x6b0($s3)
000c5b3c: bnez	$s2, 0xc5b5c
000c5b40: move	$a0, $zero
000c5b44: move	$a0, $v0
000c5b48: move	$a1, $zero
000c5b4c: jal	0
000c5b50: addiu	$a2, $zero, 0xa
000c5b54: sb	$v0, 0x6af($s3)
000c5b58: move	$a0, $zero
000c5b5c: jal	0
000c5b60: move	$a1, $s7
000c5b64: addiu	$s2, $s2, 1
000c5b68: bnez	$v0, 0xc5b04
000c5b6c: nop	
000c5b70: lui	$v0, 0x24
000c5b74: addu	$v0, $s0, $v0
000c5b78: lbu	$v1, 0x6c4($v0)
000c5b7c: beqz	$v1, 0xc5bc4
000c5b80: lui	$s3, 0
000c5b84: lw	$v1, ($s3)
000c5b88: andi	$v1, $v1, 0x1000
000c5b8c: beqz	$v1, 0xc5bfc
000c5b90: lui	$a0, 0
000c5b94: lui	$v1, 0
000c5b98: lw	$v1, 0x30($v1)
000c5b9c: andi	$v1, $v1, 1
000c5ba0: beqz	$v1, 0xc5c00
000c5ba4: lw	$a1, 0x28($sp)
000c5ba8: lbu	$a2, 0x6b0($v0)
000c5bac: lbu	$a1, 0x6af($v0)
000c5bb0: lui	$a0, 0
000c5bb4: jal	0
000c5bb8: addiu	$a0, $a0, 0
000c5bbc: j	0xc5bfc
000c5bc0: lui	$a0, 0
000c5bc4: lw	$v1, ($s3)
000c5bc8: andi	$v1, $v1, 0x1000
000c5bcc: beqz	$v1, 0xc5bfc
000c5bd0: lui	$a0, 0
000c5bd4: lui	$v1, 0
000c5bd8: lw	$v1, 0x30($v1)
000c5bdc: andi	$v1, $v1, 1
000c5be0: beqz	$v1, 0xc5c00
000c5be4: lw	$a1, 0x28($sp)
000c5be8: lui	$a0, 0
000c5bec: lbu	$a1, 0x6af($v0)
000c5bf0: jal	0
000c5bf4: addiu	$a0, $a0, 0
000c5bf8: lui	$a0, 0
000c5bfc: lw	$a1, 0x28($sp)
000c5c00: addiu	$v0, $zero, 1
000c5c04: addiu	$a0, $a0, 0
000c5c08: addiu	$a2, $zero, 0x20
000c5c0c: move	$a3, $s1
000c5c10: jal	0
000c5c14: sw	$v0, 0x10($sp)
000c5c18: beqz	$v0, 0xc5c78
000c5c1c: lui	$a0, 0
000c5c20: lw	$a0, 0x28($sp)
000c5c24: move	$a1, $zero
000c5c28: jal	0
000c5c2c: addiu	$a2, $zero, 0xa
000c5c30: lui	$v1, 0x24
000c5c34: addu	$v1, $s0, $v1
000c5c38: andi	$a1, $v0, 0xff
000c5c3c: lui	$s3, 0
000c5c40: sb	$a1, 0x6b5($v1)
000c5c44: lw	$v0, ($s3)
000c5c48: andi	$v0, $v0, 0x1000
000c5c4c: beqz	$v0, 0xc5c78
000c5c50: lui	$a0, 0
000c5c54: lui	$v0, 0
000c5c58: lw	$v0, 0x30($v0)
000c5c5c: andi	$v0, $v0, 1
000c5c60: beqz	$v0, 0xc5c78
000c5c64: nop	
000c5c68: lui	$a0, 0
000c5c6c: jal	0
000c5c70: addiu	$a0, $a0, 0
000c5c74: lui	$a0, 0
000c5c78: lw	$a1, 0x28($sp)
000c5c7c: addiu	$s2, $zero, 1
000c5c80: addiu	$a0, $a0, 0
000c5c84: addiu	$a2, $zero, 0xa
000c5c88: move	$a3, $s1
000c5c8c: jal	0
000c5c90: sw	$s2, 0x10($sp)
000c5c94: beqz	$v0, 0xc5d1c
000c5c98: lui	$a0, 0
000c5c9c: lw	$a0, 0x28($sp)
000c5ca0: move	$a1, $zero
000c5ca4: jal	0
000c5ca8: addiu	$a2, $zero, 0xa
000c5cac: beq	$v0, $s2, 0xc5cbc
000c5cb0: addiu	$v1, $zero, 2
000c5cb4: bne	$v0, $v1, 0xc5ccc
000c5cb8: nop	
000c5cbc: lui	$v1, 0x24
000c5cc0: addu	$v1, $s0, $v1
000c5cc4: j	0xc5cd8
000c5cc8: sw	$v0, 0x6e4($v1)
000c5ccc: lui	$v0, 0x24
000c5cd0: addu	$v0, $s0, $v0
000c5cd4: sw	$zero, 0x6e4($v0)
000c5cd8: lui	$s3, 0
000c5cdc: lw	$v0, ($s3)
000c5ce0: andi	$v0, $v0, 0x1000
000c5ce4: beqz	$v0, 0xc5d1c
000c5ce8: lui	$a0, 0
000c5cec: lui	$v0, 0
000c5cf0: lw	$v0, 0x1b0($v0)
000c5cf4: andi	$v0, $v0, 1
000c5cf8: beqz	$v0, 0xc5d20
000c5cfc: lw	$a1, 0x28($sp)
000c5d00: lui	$v0, 0x24
000c5d04: addu	$v0, $s0, $v0
000c5d08: lui	$a0, 0
000c5d0c: lw	$a1, 0x6e4($v0)
000c5d10: jal	0
000c5d14: addiu	$a0, $a0, 0
000c5d18: lui	$a0, 0
000c5d1c: lw	$a1, 0x28($sp)
000c5d20: addiu	$s2, $zero, 1
000c5d24: addiu	$a0, $a0, 0
000c5d28: addiu	$a2, $zero, 0xa
000c5d2c: move	$a3, $s1
000c5d30: jal	0
000c5d34: sw	$s2, 0x10($sp)
000c5d38: beqz	$v0, 0xc5dbc
000c5d3c: lui	$a0, 0
000c5d40: lw	$a0, 0x28($sp)
000c5d44: move	$a1, $zero
000c5d48: jal	0
000c5d4c: addiu	$a2, $zero, 0xa
000c5d50: beqz	$v0, 0xc5d6c
000c5d54: nop	
000c5d58: bne	$v0, $s2, 0xc5d6c
000c5d5c: lui	$v1, 0x24
000c5d60: addu	$v1, $s0, $v1
000c5d64: j	0xc5d78
000c5d68: sw	$v0, 0x6f0($v1)
000c5d6c: lui	$v0, 0x24
000c5d70: addu	$v0, $s0, $v0
000c5d74: sw	$zero, 0x6f0($v0)
000c5d78: lui	$s3, 0
000c5d7c: lw	$v0, ($s3)
000c5d80: andi	$v0, $v0, 0x1000
000c5d84: beqz	$v0, 0xc5dbc
000c5d88: lui	$a0, 0
000c5d8c: lui	$v0, 0
000c5d90: lw	$v0, 0x1b0($v0)
000c5d94: andi	$v0, $v0, 1
000c5d98: beqz	$v0, 0xc5dc0
000c5d9c: lw	$a1, 0x28($sp)
000c5da0: lui	$v0, 0x24
000c5da4: addu	$v0, $s0, $v0
000c5da8: lui	$a0, 0
000c5dac: lw	$a1, 0x6f0($v0)
000c5db0: jal	0
000c5db4: addiu	$a0, $a0, 0
000c5db8: lui	$a0, 0
000c5dbc: lw	$a1, 0x28($sp)
000c5dc0: addiu	$s2, $zero, 1
000c5dc4: addiu	$a0, $a0, 0
000c5dc8: addiu	$a2, $zero, 0xa
000c5dcc: move	$a3, $s1
000c5dd0: jal	0
000c5dd4: sw	$s2, 0x10($sp)
000c5dd8: beqz	$v0, 0xc5e54
000c5ddc: lw	$a0, 0x28($sp)
000c5de0: move	$a1, $zero
000c5de4: jal	0
000c5de8: addiu	$a2, $zero, 0xa
000c5dec: beq	$v0, $s2, 0xc5dfc
000c5df0: addiu	$v1, $zero, 2
000c5df4: bne	$v0, $v1, 0xc5e0c
000c5df8: nop	
000c5dfc: lui	$v1, 0x24
000c5e00: addu	$v1, $s0, $v1
000c5e04: j	0xc5e18
000c5e08: sw	$v0, 0x6dc($v1)
000c5e0c: lui	$v0, 0x24
000c5e10: addu	$v0, $s0, $v0
000c5e14: sw	$zero, 0x6dc($v0)
000c5e18: lui	$s3, 0
000c5e1c: lw	$v0, ($s3)
000c5e20: andi	$v0, $v0, 0x1000
000c5e24: beqz	$v0, 0xc5e58
000c5e28: lw	$s2, 0x28($sp)
000c5e2c: lui	$v0, 0
000c5e30: lw	$v0, 0x1b0($v0)
000c5e34: andi	$v0, $v0, 1
000c5e38: beqz	$v0, 0xc5e58
000c5e3c: lui	$v0, 0x24
000c5e40: addu	$v0, $s0, $v0
000c5e44: lui	$a0, 0
000c5e48: lw	$a1, 0x6dc($v0)
000c5e4c: jal	0
000c5e50: addiu	$a0, $a0, 0
000c5e54: lw	$s2, 0x28($sp)
000c5e58: lui	$a0, 0
000c5e5c: addiu	$a0, $a0, 0
000c5e60: move	$a1, $s2
000c5e64: addiu	$a2, $zero, 0x80
000c5e68: move	$a3, $s1
000c5e6c: jal	0
000c5e70: sw	$zero, 0x10($sp)
000c5e74: beqz	$v0, 0xc5f20
000c5e78: move	$a0, $s2
000c5e7c: lui	$s7, 0
000c5e80: addiu	$a1, $s7, 0
000c5e84: lui	$s6, 0
000c5e88: jal	0
000c5e8c: lui	$fp, 0
000c5e90: addiu	$s6, $s6, 0
000c5e94: addiu	$fp, $fp, 0
000c5e98: addiu	$s7, $s7, 0
000c5e9c: move	$s3, $zero
000c5ea0: addiu	$s5, $zero, 0xff
000c5ea4: j	0xc5f18
000c5ea8: lui	$s4, 0
000c5eac: move	$a1, $zero
000c5eb0: jal	0
000c5eb4: addiu	$a2, $zero, 0xa
000c5eb8: lw	$v1, ($s4)
000c5ebc: andi	$s2, $v0, 0xff
000c5ec0: andi	$v1, $v1, 0x1000
000c5ec4: beqz	$v1, 0xc5eec
000c5ec8: movz	$s2, $s5, $s2
000c5ecc: lw	$v0, 0x30($s6)
000c5ed0: andi	$v0, $v0, 1
000c5ed4: beqz	$v0, 0xc5ef0
000c5ed8: move	$a0, $s0
000c5edc: move	$a0, $fp
000c5ee0: move	$a1, $s3
000c5ee4: jal	0
000c5ee8: move	$a2, $s2
000c5eec: move	$a0, $s0
000c5ef0: jal	0xbe7c0
000c5ef4: andi	$a1, $s3, 0xff
000c5ef8: beqz	$v0, 0xc5f08
000c5efc: move	$a0, $v0
000c5f00: jal	0
000c5f04: move	$a1, $s2
000c5f08: move	$a0, $zero
000c5f0c: jal	0
000c5f10: move	$a1, $s7
000c5f14: addiu	$s3, $s3, 1
000c5f18: bnez	$v0, 0xc5eac
000c5f1c: move	$a0, $v0
000c5f20: lw	$s2, 0x28($sp)
000c5f24: lui	$a0, 0
000c5f28: addiu	$a0, $a0, 0
000c5f2c: move	$a1, $s2
000c5f30: addiu	$a2, $zero, 0x80
000c5f34: move	$a3, $s1
000c5f38: jal	0
000c5f3c: sw	$zero, 0x10($sp)
000c5f40: beqz	$v0, 0xc60bc
000c5f44: lui	$v0, 0x24
000c5f48: addu	$v0, $s0, $v0
000c5f4c: lbu	$v0, 0x6c4($v0)
000c5f50: beqz	$v0, 0xc6010
000c5f54: move	$a0, $s2
000c5f58: lui	$s7, 0
000c5f5c: addiu	$a1, $s7, 0
000c5f60: lui	$s4, 0xf
000c5f64: lui	$s6, 0
000c5f68: jal	0
000c5f6c: lui	$fp, 0
000c5f70: ori	$s4, $s4, 0xffff
000c5f74: addiu	$s6, $s6, 0
000c5f78: addiu	$fp, $fp, 0
000c5f7c: addiu	$s7, $s7, 0
000c5f80: move	$s3, $zero
000c5f84: j	0xc6000
000c5f88: lui	$s5, 0
000c5f8c: move	$a1, $zero
000c5f90: jal	0
000c5f94: addiu	$a2, $zero, 0xa
000c5f98: move	$s2, $v0
000c5f9c: lw	$v0, ($s5)
000c5fa0: addiu	$v1, $s2, -1
000c5fa4: sltu	$v1, $v1, $s4
000c5fa8: andi	$v0, $v0, 0x1000
000c5fac: beqz	$v0, 0xc5fd4
000c5fb0: movz	$s2, $s4, $v1
000c5fb4: lw	$v0, 0x1b0($s6)
000c5fb8: andi	$v0, $v0, 1
000c5fbc: beqz	$v0, 0xc5fd8
000c5fc0: move	$a0, $s0
000c5fc4: move	$a0, $fp
000c5fc8: move	$a1, $s3
000c5fcc: jal	0
000c5fd0: move	$a2, $s2
000c5fd4: move	$a0, $s0
000c5fd8: jal	0xbe7c0
000c5fdc: andi	$a1, $s3, 0xff
000c5fe0: beqz	$v0, 0xc5ff0
000c5fe4: move	$a0, $v0
000c5fe8: jal	0
000c5fec: move	$a1, $s2
000c5ff0: move	$a0, $zero
000c5ff4: jal	0
000c5ff8: move	$a1, $s7
000c5ffc: addiu	$s3, $s3, 1
000c6000: bnez	$v0, 0xc5f8c
000c6004: move	$a0, $v0
000c6008: j	0xc60c0
000c600c: lw	$s2, 0x28($sp)
000c6010: move	$a1, $zero
000c6014: jal	0
000c6018: addiu	$a2, $zero, 0xa
000c601c: move	$s3, $v0
000c6020: lui	$v0, 0xf
000c6024: ori	$v0, $v0, 0xffff
000c6028: addiu	$v1, $s3, -1
000c602c: lui	$s4, 0xd
000c6030: sltu	$v1, $v1, $v0
000c6034: lui	$fp, 0
000c6038: movz	$s3, $v0, $v1
000c603c: ori	$s7, $s4, 0x1db8
000c6040: addiu	$fp, $fp, 0
000c6044: move	$s2, $zero
000c6048: addu	$s4, $s0, $s4
000c604c: addiu	$s6, $zero, 0x1688
000c6050: j	0xc60ac
000c6054: lui	$s5, 0
000c6058: move	$a1, $s3
000c605c: addu	$a0, $v0, $s7
000c6060: jal	0
000c6064: addu	$a0, $s0, $a0
000c6068: lw	$v0, ($s5)
000c606c: andi	$v0, $v0, 0x1000
000c6070: beqz	$v0, 0xc60a4
000c6074: nop	
000c6078: lw	$v0, 0x1b0($fp)
000c607c: andi	$v0, $v0, 1
000c6080: beqz	$v0, 0xc60a8
000c6084: addiu	$s2, $s2, 1
000c6088: addiu	$s2, $s2, -1
000c608c: lui	$a0, 0
000c6090: addiu	$a0, $a0, 0
000c6094: move	$a1, $s2
000c6098: move	$a2, $s2
000c609c: jal	0
000c60a0: move	$a3, $s3
000c60a4: addiu	$s2, $s2, 1
000c60a8: andi	$s2, $s2, 0xff
000c60ac: lbu	$v0, 0x1db2($s4)
000c60b0: sltu	$v0, $s2, $v0
000c60b4: bnez	$v0, 0xc6058
000c60b8: mul	$v0, $s2, $s6
000c60bc: lw	$s2, 0x28($sp)
000c60c0: lui	$a0, 0
000c60c4: addiu	$a0, $a0, 0
000c60c8: move	$a1, $s2
000c60cc: addiu	$a2, $zero, 0x80
000c60d0: move	$a3, $s1
000c60d4: jal	0
000c60d8: sw	$zero, 0x10($sp)
000c60dc: beqz	$v0, 0xc61a8
000c60e0: lui	$a0, 0
000c60e4: lui	$s7, 0
000c60e8: addiu	$a1, $s7, 0
000c60ec: move	$a0, $s2
000c60f0: lui	$s5, 0
000c60f4: jal	0
000c60f8: lui	$s6, 0
000c60fc: addiu	$s5, $s5, 0
000c6100: addiu	$s6, $s6, 0
000c6104: addiu	$s7, $s7, 0
000c6108: move	$s3, $zero
000c610c: j	0xc619c
000c6110: lui	$s4, 0
000c6114: move	$a1, $zero
000c6118: jal	0
000c611c: addiu	$a2, $zero, 0xa
000c6120: move	$s2, $v0
000c6124: addiu	$v0, $v0, -0x100
000c6128: sltiu	$v0, $v0, 0x82b
000c612c: bnez	$v0, 0xc613c
000c6130: andi	$v1, $s2, 1
000c6134: j	0xc6144
000c6138: addiu	$s2, $zero, 0x92a
000c613c: addiu	$v0, $s2, -1
000c6140: movn	$s2, $v0, $v1
000c6144: lw	$v0, ($s4)
000c6148: andi	$v0, $v0, 0x1000
000c614c: beqz	$v0, 0xc6174
000c6150: move	$a0, $s0
000c6154: lw	$v0, 0x30($s5)
000c6158: andi	$v0, $v0, 1
000c615c: beqz	$v0, 0xc6170
000c6160: move	$a0, $s6
000c6164: move	$a1, $s3
000c6168: jal	0
000c616c: move	$a2, $s2
000c6170: move	$a0, $s0
000c6174: jal	0xbe7c0
000c6178: andi	$a1, $s3, 0xff
000c617c: beqz	$v0, 0xc618c
000c6180: move	$a0, $v0
000c6184: jal	0
000c6188: move	$a1, $s2
000c618c: move	$a0, $zero
000c6190: jal	0
000c6194: move	$a1, $s7
000c6198: addiu	$s3, $s3, 1
000c619c: bnez	$v0, 0xc6114
000c61a0: move	$a0, $v0
000c61a4: lui	$a0, 0
000c61a8: lw	$a1, 0x28($sp)
000c61ac: addiu	$s2, $zero, 1
000c61b0: addiu	$a0, $a0, 0
000c61b4: addiu	$a2, $zero, 0xa
000c61b8: move	$a3, $s1
000c61bc: jal	0
000c61c0: sw	$s2, 0x10($sp)
000c61c4: beqz	$v0, 0xc623c
000c61c8: lui	$a0, 0
000c61cc: lw	$a0, 0x28($sp)
000c61d0: move	$a1, $zero
000c61d4: jal	0
000c61d8: addiu	$a2, $zero, 0xa
000c61dc: beqz	$v0, 0xc61f0
000c61e0: lui	$v0, 0x24
000c61e4: addu	$v0, $s0, $v0
000c61e8: j	0xc61f8
000c61ec: sb	$s2, 0x6e9($v0)
000c61f0: addu	$v0, $s0, $v0
000c61f4: sb	$zero, 0x6e9($v0)
000c61f8: lui	$s3, 0
000c61fc: lw	$v0, ($s3)
000c6200: andi	$v0, $v0, 0x1000
000c6204: beqz	$v0, 0xc623c
000c6208: lui	$a0, 0
000c620c: lui	$v0, 0
000c6210: lw	$v0, 0x1b0($v0)
000c6214: andi	$v0, $v0, 1
000c6218: beqz	$v0, 0xc6240
000c621c: lw	$a1, 0x28($sp)
000c6220: lui	$v0, 0x24
000c6224: addu	$v0, $s0, $v0
000c6228: lui	$a0, 0
000c622c: lbu	$a1, 0x6e9($v0)
000c6230: jal	0
000c6234: addiu	$a0, $a0, 0
000c6238: lui	$a0, 0
000c623c: lw	$a1, 0x28($sp)
000c6240: addiu	$s2, $zero, 1
000c6244: addiu	$a0, $a0, 0
000c6248: addiu	$a2, $zero, 0xa
000c624c: move	$a3, $s1
000c6250: jal	0
000c6254: sw	$s2, 0x10($sp)
000c6258: beqz	$v0, 0xc62d8
000c625c: lw	$a1, 0x28($sp)
000c6260: lw	$a0, 0x28($sp)
000c6264: move	$a1, $zero
000c6268: jal	0
000c626c: addiu	$a2, $zero, 0xa
000c6270: beqz	$v0, 0xc6288
000c6274: lui	$v0, 0x24
000c6278: addu	$v0, $s0, $v0
000c627c: addiu	$v1, $zero, 1
000c6280: j	0xc6294
000c6284: sb	$s2, 0x6ea($v0)
000c6288: addu	$v0, $s0, $v0
000c628c: move	$v1, $zero
000c6290: sb	$zero, 0x6ea($v0)
000c6294: lui	$v0, 0x24
000c6298: addu	$v0, $s0, $v0
000c629c: lui	$s3, 0
000c62a0: sb	$v1, 0x6eb($v0)
000c62a4: lw	$v1, ($s3)
000c62a8: andi	$v1, $v1, 0x1000
000c62ac: beqz	$v1, 0xc62d8
000c62b0: lw	$a1, 0x28($sp)
000c62b4: lui	$v1, 0
000c62b8: lw	$v1, 0x1b0($v1)
000c62bc: andi	$v1, $v1, 1
000c62c0: beqz	$v1, 0xc62d8
000c62c4: lui	$a0, 0
000c62c8: lbu	$a1, 0x6ea($v0)
000c62cc: jal	0
000c62d0: addiu	$a0, $a0, 0
000c62d4: lw	$a1, 0x28($sp)
000c62d8: move	$a0, $s0
000c62dc: jal	0xc10d4
000c62e0: move	$a2, $s1
000c62e4: lui	$a0, 0
000c62e8: lw	$a1, 0x28($sp)
000c62ec: addiu	$v0, $zero, 1
000c62f0: addiu	$a0, $a0, 0
000c62f4: addiu	$a2, $zero, 0x20
000c62f8: move	$a3, $s1
000c62fc: jal	0
000c6300: sw	$v0, 0x10($sp)
000c6304: beqz	$v0, 0xc6368
000c6308: lui	$a0, 0
000c630c: lui	$s7, 0
000c6310: lw	$a0, 0x28($sp)
000c6314: addiu	$a1, $s7, 0
000c6318: jal	0
000c631c: lui	$s3, 0xd
000c6320: addu	$s3, $s0, $s3
000c6324: addiu	$s7, $s7, 0
000c6328: j	0xc635c
000c632c: move	$s2, $zero
000c6330: lbu	$v1, 0x1db2($s3)
000c6334: slt	$v1, $s2, $v1
000c6338: beqz	$v1, 0xc6364
000c633c: move	$a1, $s2
000c6340: move	$a2, $v0
000c6344: jal	0
000c6348: move	$a0, $s0
000c634c: move	$a0, $zero
000c6350: jal	0
000c6354: move	$a1, $s7
000c6358: addiu	$s2, $s2, 1
000c635c: bnez	$v0, 0xc6330
000c6360: nop	
000c6364: lui	$a0, 0
000c6368: lw	$a1, 0x28($sp)
000c636c: addiu	$v0, $zero, 1
000c6370: addiu	$a0, $a0, 0
000c6374: addiu	$a2, $zero, 0xa
000c6378: move	$a3, $s1
000c637c: jal	0
000c6380: sw	$v0, 0x10($sp)
000c6384: beqz	$v0, 0xc639c
000c6388: lui	$a0, 0
000c638c: lw	$a1, 0x28($sp)
000c6390: jal	0
000c6394: move	$a0, $s0
000c6398: lui	$a0, 0
000c639c: lw	$a1, 0x28($sp)
000c63a0: addiu	$v0, $zero, 1
000c63a4: addiu	$a0, $a0, 0
000c63a8: addiu	$a2, $zero, 0x20
000c63ac: move	$a3, $s1
000c63b0: jal	0
000c63b4: sw	$v0, 0x10($sp)
000c63b8: beqz	$v0, 0xc6474
000c63bc: lui	$a0, 0
000c63c0: lui	$s7, 0
000c63c4: lui	$s4, 0xd
000c63c8: lw	$a0, 0x28($sp)
000c63cc: addiu	$a1, $s7, 0
000c63d0: ori	$s3, $s4, 0x2bc4
000c63d4: jal	0
000c63d8: lui	$fp, 0
000c63dc: addu	$s3, $s0, $s3
000c63e0: addu	$s4, $s0, $s4
000c63e4: addiu	$fp, $fp, 0
000c63e8: addiu	$s7, $s7, 0
000c63ec: move	$s2, $zero
000c63f0: addiu	$s6, $zero, 1
000c63f4: j	0xc6468
000c63f8: lui	$s5, 0
000c63fc: lbu	$v1, 0x1db2($s4)
000c6400: slt	$v1, $s2, $v1
000c6404: beqz	$v1, 0xc6470
000c6408: move	$a0, $v0
000c640c: move	$a1, $zero
000c6410: jal	0
000c6414: addiu	$a2, $zero, 0xa
000c6418: move	$v1, $zero
000c641c: movn	$v1, $s6, $v0
000c6420: sw	$v1, ($s3)
000c6424: lw	$v0, ($s5)
000c6428: andi	$v0, $v0, 0x1000
000c642c: beqz	$v0, 0xc6458
000c6430: move	$a0, $zero
000c6434: lw	$v0, 0x1b0($fp)
000c6438: andi	$v0, $v0, 1
000c643c: beqz	$v0, 0xc6454
000c6440: lui	$a0, 0
000c6444: move	$a2, $v1
000c6448: addiu	$a0, $a0, 0
000c644c: jal	0
000c6450: move	$a1, $s2
000c6454: move	$a0, $zero
000c6458: jal	0
000c645c: move	$a1, $s7
000c6460: addiu	$s2, $s2, 1
000c6464: addiu	$s3, $s3, 0x1688
000c6468: bnez	$v0, 0xc63fc
000c646c: nop	
000c6470: lui	$a0, 0
000c6474: lw	$a1, 0x28($sp)
000c6478: addiu	$s2, $zero, 1
000c647c: addiu	$a0, $a0, 0
000c6480: addiu	$a2, $zero, 0xa
000c6484: move	$a3, $s1
000c6488: jal	0
000c648c: sw	$s2, 0x10($sp)
000c6490: beqz	$v0, 0xc6508
000c6494: lui	$a0, 0
000c6498: lw	$a0, 0x28($sp)
000c649c: move	$a1, $zero
000c64a0: jal	0
000c64a4: addiu	$a2, $zero, 0xa
000c64a8: beqz	$v0, 0xc64bc
000c64ac: lui	$v0, 0xf
000c64b0: addu	$v0, $s0, $v0
000c64b4: j	0xc64c4
000c64b8: sw	$s2, -0x79c8($v0)
000c64bc: addu	$v0, $s0, $v0
000c64c0: sw	$zero, -0x79c8($v0)
000c64c4: lui	$s3, 0
000c64c8: lw	$v0, ($s3)
000c64cc: andi	$v0, $v0, 0x1000
000c64d0: beqz	$v0, 0xc6508
000c64d4: lui	$a0, 0
000c64d8: lui	$v0, 0
000c64dc: lw	$v0, 0x1b0($v0)
000c64e0: andi	$v0, $v0, 1
000c64e4: beqz	$v0, 0xc650c
000c64e8: lw	$a1, 0x28($sp)
000c64ec: lui	$v0, 0xf
000c64f0: addu	$v0, $s0, $v0
000c64f4: lui	$a0, 0
000c64f8: lw	$a1, -0x79c8($v0)
000c64fc: jal	0
000c6500: addiu	$a0, $a0, 0
000c6504: lui	$a0, 0
000c6508: lw	$a1, 0x28($sp)
000c650c: addiu	$v0, $zero, 1
000c6510: addiu	$a0, $a0, 0
000c6514: addiu	$a2, $zero, 0x20
000c6518: move	$a3, $s1
000c651c: jal	0
000c6520: sw	$v0, 0x10($sp)
000c6524: beqz	$v0, 0xc65e8
000c6528: lui	$a0, 0
000c652c: lui	$s7, 0
000c6530: lui	$s4, 0xd
000c6534: lw	$a0, 0x28($sp)
000c6538: addiu	$a1, $s7, 0
000c653c: ori	$s3, $s4, 0x2bc8
000c6540: jal	0
000c6544: lui	$fp, 0
000c6548: addu	$s3, $s0, $s3
000c654c: addu	$s4, $s0, $s4
000c6550: addiu	$fp, $fp, 0
000c6554: addiu	$s7, $s7, 0
000c6558: move	$s2, $zero
000c655c: addiu	$s6, $zero, 1
000c6560: j	0xc65dc
000c6564: lui	$s5, 0
000c6568: lbu	$v1, 0x1db2($s4)
000c656c: slt	$v1, $s2, $v1
000c6570: beqz	$v1, 0xc65e4
000c6574: move	$a0, $v0
000c6578: move	$a1, $zero
000c657c: jal	0
000c6580: addiu	$a2, $zero, 0xa
000c6584: beqz	$v0, 0xc6594
000c6588: nop	
000c658c: j	0xc6598
000c6590: sb	$s6, ($s3)
000c6594: sb	$zero, ($s3)
000c6598: lw	$v0, ($s5)
000c659c: andi	$v0, $v0, 0x1000
000c65a0: beqz	$v0, 0xc65cc
000c65a4: move	$a0, $zero
000c65a8: lw	$v0, 0x30($fp)
000c65ac: andi	$v0, $v0, 8
000c65b0: beqz	$v0, 0xc65c8
000c65b4: lui	$a0, 0
000c65b8: lbu	$a2, ($s3)
000c65bc: addiu	$a0, $a0, 0
000c65c0: jal	0
000c65c4: move	$a1, $s2
000c65c8: move	$a0, $zero
000c65cc: jal	0
000c65d0: move	$a1, $s7
000c65d4: addiu	$s2, $s2, 1
000c65d8: addiu	$s3, $s3, 0x1688
000c65dc: bnez	$v0, 0xc6568
000c65e0: nop	
000c65e4: lui	$a0, 0
000c65e8: lw	$a1, 0x28($sp)
000c65ec: addiu	$v0, $zero, 1
000c65f0: addiu	$a0, $a0, 0
000c65f4: addiu	$a2, $zero, 0x20
000c65f8: move	$a3, $s1
000c65fc: jal	0
000c6600: sw	$v0, 0x10($sp)
000c6604: beqz	$v0, 0xc66c8
000c6608: lui	$a0, 0
000c660c: lui	$s7, 0
000c6610: lui	$s4, 0xd
000c6614: lw	$a0, 0x28($sp)
000c6618: addiu	$a1, $s7, 0
000c661c: ori	$s3, $s4, 0x2836
000c6620: jal	0
000c6624: lui	$fp, 0
000c6628: addu	$s3, $s0, $s3
000c662c: addu	$s4, $s0, $s4
000c6630: addiu	$fp, $fp, 0
000c6634: addiu	$s7, $s7, 0
000c6638: move	$s2, $zero
000c663c: addiu	$s6, $zero, 1
000c6640: j	0xc66bc
000c6644: lui	$s5, 0
000c6648: lbu	$v1, 0x1db2($s4)
000c664c: slt	$v1, $s2, $v1
000c6650: beqz	$v1, 0xc66c4
000c6654: move	$a0, $v0
000c6658: move	$a1, $zero
000c665c: jal	0
000c6660: addiu	$a2, $zero, 0xa
000c6664: beqz	$v0, 0xc6674
000c6668: nop	
000c666c: j	0xc6678
000c6670: sb	$s6, ($s3)
000c6674: sb	$zero, ($s3)
000c6678: lw	$v0, ($s5)
000c667c: andi	$v0, $v0, 0x1000
000c6680: beqz	$v0, 0xc66ac
000c6684: move	$a0, $zero
000c6688: lw	$v0, 0x1b0($fp)
000c668c: andi	$v0, $v0, 1
000c6690: beqz	$v0, 0xc66a8
000c6694: lui	$a0, 0
000c6698: lbu	$a2, ($s3)
000c669c: addiu	$a0, $a0, 0
000c66a0: jal	0
000c66a4: move	$a1, $s2
000c66a8: move	$a0, $zero
000c66ac: jal	0
000c66b0: move	$a1, $s7
000c66b4: addiu	$s2, $s2, 1
000c66b8: addiu	$s3, $s3, 0x1688
000c66bc: bnez	$v0, 0xc6648
000c66c0: nop	
000c66c4: lui	$a0, 0
000c66c8: lw	$a1, 0x28($sp)
000c66cc: addiu	$v0, $zero, 1
000c66d0: addiu	$a0, $a0, 0
000c66d4: addiu	$a2, $zero, 0x20
000c66d8: move	$a3, $s1
000c66dc: jal	0
000c66e0: sw	$v0, 0x10($sp)
000c66e4: beqz	$v0, 0xc679c
000c66e8: lui	$a0, 0
000c66ec: lui	$s7, 0
000c66f0: lui	$s4, 0xd
000c66f4: lw	$a0, 0x28($sp)
000c66f8: addiu	$a1, $s7, 0
000c66fc: ori	$s3, $s4, 0x283e
000c6700: lui	$s6, 0
000c6704: jal	0
000c6708: lui	$fp, 0
000c670c: addu	$s3, $s0, $s3
000c6710: addu	$s4, $s0, $s4
000c6714: addiu	$s6, $s6, 0
000c6718: addiu	$fp, $fp, 0
000c671c: addiu	$s7, $s7, 0
000c6720: move	$s2, $zero
000c6724: j	0xc6790
000c6728: lui	$s5, 0
000c672c: lbu	$v1, 0x1db2($s4)
000c6730: slt	$v1, $s2, $v1
000c6734: beqz	$v1, 0xc6798
000c6738: move	$a0, $v0
000c673c: move	$a1, $zero
000c6740: jal	0
000c6744: addiu	$a2, $zero, 0xa
000c6748: andi	$v0, $v0, 0xffff
000c674c: sh	$v0, ($s3)
000c6750: lw	$v1, ($s5)
000c6754: andi	$v1, $v1, 0x1000
000c6758: beqz	$v1, 0xc6780
000c675c: move	$a0, $zero
000c6760: lw	$v1, 0x1b0($s6)
000c6764: andi	$v1, $v1, 1
000c6768: beqz	$v1, 0xc6780
000c676c: move	$a2, $v0
000c6770: move	$a0, $fp
000c6774: jal	0
000c6778: move	$a1, $s2
000c677c: move	$a0, $zero
000c6780: jal	0
000c6784: move	$a1, $s7
000c6788: addiu	$s2, $s2, 1
000c678c: addiu	$s3, $s3, 0x1688
000c6790: bnez	$v0, 0xc672c
000c6794: nop	
000c6798: lui	$a0, 0
000c679c: lw	$a1, 0x28($sp)
000c67a0: addiu	$a0, $a0, 0
000c67a4: addiu	$a2, $zero, 0x80
000c67a8: move	$a3, $s1
000c67ac: jal	0
000c67b0: sw	$zero, 0x10($sp)
000c67b4: beqz	$v0, 0xc6884
000c67b8: lui	$a0, 0
000c67bc: lui	$s7, 0
000c67c0: lw	$a0, 0x28($sp)
000c67c4: addiu	$a1, $s7, 0
000c67c8: jal	0
000c67cc: lui	$s4, 0x24
000c67d0: addu	$s4, $s0, $s4
000c67d4: addiu	$v0, $v0, 1
000c67d8: lw	$a0, 0x28($sp)
000c67dc: lui	$s3, 0x23
000c67e0: addiu	$a1, $s7, 0
000c67e4: sb	$v0, -0x404a($s4)
000c67e8: ori	$s3, $s3, 0xbfb7
000c67ec: lui	$s6, 0
000c67f0: jal	0
000c67f4: lui	$fp, 0
000c67f8: addu	$s3, $s0, $s3
000c67fc: addiu	$s6, $s6, 0
000c6800: addiu	$fp, $fp, 0
000c6804: addiu	$s7, $s7, 0
000c6808: move	$s2, $zero
000c680c: j	0xc6878
000c6810: lui	$s5, 0
000c6814: lbu	$v1, -0x404a($s4)
000c6818: slt	$v1, $s2, $v1
000c681c: beqz	$v1, 0xc6880
000c6820: move	$a0, $v0
000c6824: move	$a1, $zero
000c6828: jal	0
000c682c: addiu	$a2, $zero, 0xa
000c6830: andi	$v0, $v0, 0xff
000c6834: sb	$v0, ($s3)
000c6838: lw	$v1, ($s5)
000c683c: andi	$v1, $v1, 0x1000
000c6840: beqz	$v1, 0xc6868
000c6844: move	$a0, $zero
000c6848: lw	$v1, 0x1b0($s6)
000c684c: andi	$v1, $v1, 1
000c6850: beqz	$v1, 0xc6868
000c6854: move	$a2, $v0
000c6858: move	$a0, $fp
000c685c: jal	0
000c6860: move	$a1, $s2
000c6864: move	$a0, $zero
000c6868: jal	0
000c686c: move	$a1, $s7
000c6870: addiu	$s2, $s2, 1
000c6874: addiu	$s3, $s3, 1
000c6878: bnez	$v0, 0xc6814
000c687c: nop	
000c6880: lui	$a0, 0
000c6884: lw	$a1, 0x28($sp)
000c6888: addiu	$a0, $a0, 0
000c688c: addiu	$a2, $zero, 0x32
000c6890: move	$a3, $s1
000c6894: jal	0
000c6898: sw	$zero, 0x10($sp)
000c689c: beqz	$v0, 0xc6918
000c68a0: lui	$a0, 0
000c68a4: lw	$a0, 0x28($sp)
000c68a8: move	$a1, $zero
000c68ac: jal	0
000c68b0: addiu	$a2, $zero, 0xa
000c68b4: andi	$a1, $v0, 0xff
000c68b8: addiu	$v0, $zero, 1
000c68bc: bne	$a1, $v0, 0xc68d0
000c68c0: lui	$v0, 0x36
000c68c4: addu	$v0, $s0, $v0
000c68c8: j	0xc68d8
000c68cc: sb	$a1, 0x6a89($v0)
000c68d0: addu	$v0, $s0, $v0
000c68d4: sb	$zero, 0x6a89($v0)
000c68d8: lui	$s3, 0
000c68dc: lw	$v0, ($s3)
000c68e0: andi	$v0, $v0, 0x1000
000c68e4: beqz	$v0, 0xc6918
000c68e8: lui	$a0, 0
000c68ec: lui	$v0, 0
000c68f0: lw	$v0, 0x30($v0)
000c68f4: andi	$v0, $v0, 1
000c68f8: beqz	$v0, 0xc6918
000c68fc: lui	$v0, 0x36
000c6900: addu	$v0, $s0, $v0
000c6904: lui	$a0, 0
000c6908: lbu	$a2, 0x6a89($v0)
000c690c: jal	0
000c6910: addiu	$a0, $a0, 0
000c6914: lui	$a0, 0
000c6918: lw	$a1, 0x28($sp)
000c691c: addiu	$a0, $a0, 0
000c6920: addiu	$a2, $zero, 0x32
000c6924: move	$a3, $s1
000c6928: jal	0
000c692c: sw	$zero, 0x10($sp)
000c6930: beqz	$v0, 0xc69fc
000c6934: lui	$a0, 0
000c6938: lui	$s7, 0
000c693c: lw	$a0, 0x28($sp)
000c6940: addiu	$a1, $s7, 0
000c6944: jal	0
000c6948: lui	$s3, 0x36
000c694c: addu	$s4, $s0, $s3
000c6950: addiu	$v0, $v0, 1
000c6954: lw	$a0, 0x28($sp)
000c6958: addiu	$a1, $s7, 0
000c695c: sb	$v0, 0x6b0d($s4)
000c6960: ori	$s3, $s3, 0x6b0e
000c6964: lui	$s6, 0
000c6968: jal	0
000c696c: lui	$fp, 0
000c6970: addu	$s3, $s0, $s3
000c6974: addiu	$s6, $s6, 0
000c6978: addiu	$fp, $fp, 0
000c697c: addiu	$s7, $s7, 0
000c6980: move	$s2, $zero
000c6984: j	0xc69f0
000c6988: lui	$s5, 0
000c698c: lbu	$v1, 0x6b0d($s4)
000c6990: slt	$v1, $s2, $v1
000c6994: beqz	$v1, 0xc69f8
000c6998: move	$a0, $v0
000c699c: move	$a1, $zero
000c69a0: jal	0
000c69a4: addiu	$a2, $zero, 0xa
000c69a8: andi	$v0, $v0, 0xff
000c69ac: sb	$v0, ($s3)
000c69b0: lw	$v1, ($s5)
000c69b4: andi	$v1, $v1, 0x1000
000c69b8: beqz	$v1, 0xc69e0
000c69bc: move	$a0, $zero
000c69c0: lw	$v1, 0x1b0($s6)
000c69c4: andi	$v1, $v1, 1
000c69c8: beqz	$v1, 0xc69e0
000c69cc: move	$a2, $v0
000c69d0: move	$a0, $fp
000c69d4: jal	0
000c69d8: move	$a1, $s2
000c69dc: move	$a0, $zero
000c69e0: jal	0
000c69e4: move	$a1, $s7
000c69e8: addiu	$s2, $s2, 1
000c69ec: addiu	$s3, $s3, 1
000c69f0: bnez	$v0, 0xc698c
000c69f4: nop	
000c69f8: lui	$a0, 0
000c69fc: lw	$a1, 0x28($sp)
000c6a00: addiu	$a0, $a0, 0
000c6a04: addiu	$a2, $zero, 0xa
000c6a08: move	$a3, $s1
000c6a0c: jal	0
000c6a10: sw	$zero, 0x10($sp)
000c6a14: beqz	$v0, 0xc6b0c
000c6a18: lui	$a0, 0
000c6a1c: lui	$s7, 0
000c6a20: lw	$a0, 0x28($sp)
000c6a24: addiu	$a1, $s7, 0
000c6a28: lui	$s3, 0x24
000c6a2c: jal	0
000c6a30: lui	$fp, 0
000c6a34: addu	$s3, $s0, $s3
000c6a38: addiu	$fp, $fp, 0
000c6a3c: addiu	$s7, $s7, 0
000c6a40: move	$s2, $zero
000c6a44: addiu	$s4, $zero, 2
000c6a48: lui	$s5, 0
000c6a4c: j	0xc6b04
000c6a50: addiu	$s6, $zero, 1
000c6a54: beq	$s2, $s4, 0xc6b10
000c6a58: lw	$a1, 0x28($sp)
000c6a5c: bnez	$s2, 0xc6ab4
000c6a60: move	$a0, $v0
000c6a64: lbu	$v1, 0x6c4($s3)
000c6a68: bne	$v1, $s6, 0xc6ab8
000c6a6c: move	$a1, $zero
000c6a70: move	$a0, $v0
000c6a74: jal	0
000c6a78: addiu	$a2, $zero, 0xa
000c6a7c: andi	$a1, $v0, 0xff
000c6a80: sb	$a1, 0x6b4($s3)
000c6a84: lw	$v0, ($s5)
000c6a88: andi	$v0, $v0, 0x1000
000c6a8c: beqz	$v0, 0xc6af8
000c6a90: move	$a0, $zero
000c6a94: lw	$v0, 0x1b0($fp)
000c6a98: andi	$v0, $v0, 1
000c6a9c: beqz	$v0, 0xc6af4
000c6aa0: lui	$a0, 0
000c6aa4: jal	0
000c6aa8: addiu	$a0, $a0, 0
000c6aac: j	0xc6af8
000c6ab0: move	$a0, $zero
000c6ab4: move	$a1, $zero
000c6ab8: jal	0
000c6abc: addiu	$a2, $zero, 0xa
000c6ac0: andi	$v0, $v0, 0xff
000c6ac4: sb	$v0, 0x6b3($s3)
000c6ac8: lw	$v1, ($s5)
000c6acc: andi	$v1, $v1, 0x1000
000c6ad0: beqz	$v1, 0xc6af4
000c6ad4: nop	
000c6ad8: lw	$v1, 0x1b0($fp)
000c6adc: andi	$v1, $v1, 1
000c6ae0: beqz	$v1, 0xc6af4
000c6ae4: lui	$a0, 0
000c6ae8: move	$a1, $v0
000c6aec: jal	0
000c6af0: addiu	$a0, $a0, 0
000c6af4: move	$a0, $zero
000c6af8: jal	0
000c6afc: move	$a1, $s7
000c6b00: addiu	$s2, $s2, 1
000c6b04: bnez	$v0, 0xc6a54
000c6b08: lui	$a0, 0
000c6b0c: lw	$a1, 0x28($sp)
000c6b10: addiu	$v0, $zero, 1
000c6b14: addiu	$a0, $a0, 0
000c6b18: addiu	$a2, $zero, 0x20
000c6b1c: move	$a3, $s1
000c6b20: jal	0
000c6b24: sw	$v0, 0x10($sp)
000c6b28: beqz	$v0, 0xc6c88
000c6b2c: lui	$s7, 0
000c6b30: lw	$a0, 0x28($sp)
000c6b34: lui	$s3, 0x23
000c6b38: addiu	$a1, $s7, 0
000c6b3c: ori	$s3, $s3, 0xbf9c
000c6b40: lui	$s5, 0x24
000c6b44: jal	0
000c6b48: lui	$s6, 0xd
000c6b4c: addu	$s3, $s0, $s3
000c6b50: addu	$s5, $s0, $s5
000c6b54: addu	$s6, $s0, $s6
000c6b58: addiu	$s7, $s7, 0
000c6b5c: move	$s2, $zero
000c6b60: addiu	$s4, $zero, 2
000c6b64: j	0xc6c44
000c6b68: addiu	$fp, $zero, 1
000c6b6c: bne	$s2, $s4, 0xc6bd8
000c6b70: move	$a0, $v0
000c6b74: lui	$s3, 0
000c6b78: lw	$v0, ($s3)
000c6b7c: andi	$v0, $v0, 0x1000
000c6b80: beqz	$v0, 0xc6bc4
000c6b84: lw	$v0, ($s3)
000c6b88: lui	$v0, 0
000c6b8c: lw	$v0, 0x30($v0)
000c6b90: andi	$v0, $v0, 1
000c6b94: beqz	$v0, 0xc6bc4
000c6b98: lw	$v0, ($s3)
000c6b9c: lui	$v0, 0x24
000c6ba0: addu	$v0, $s0, $v0
000c6ba4: lui	$a0, 0
000c6ba8: lui	$a1, 0
000c6bac: lw	$a3, -0x4064($v0)
000c6bb0: addiu	$a0, $a0, 0
000c6bb4: addiu	$a1, $a1, 0x5fa0
000c6bb8: jal	0
000c6bbc: move	$a2, $zero
000c6bc0: lw	$v0, ($s3)
000c6bc4: andi	$v0, $v0, 0x1000
000c6bc8: bnez	$v0, 0xc6c54
000c6bcc: lui	$v0, 0x24
000c6bd0: j	0xc6c90
000c6bd4: addu	$v0, $s0, $v0
000c6bd8: move	$a1, $zero
000c6bdc: jal	0
000c6be0: addiu	$a2, $zero, 0xa
000c6be4: lw	$v1, 0x6c8($s5)
000c6be8: sll	$v0, $v0, 4
000c6bec: beq	$v1, $s4, 0xc6c28
000c6bf0: andi	$v0, $v0, 0xf0
000c6bf4: lbu	$v1, 0x1dd0($s6)
000c6bf8: andi	$v1, $v1, 0x31
000c6bfc: beqz	$v1, 0xc6c28
000c6c00: nop	
000c6c04: bnez	$s2, 0xc6c20
000c6c08: nop	
000c6c0c: lbu	$v1, 0x6c4($s5)
000c6c10: bne	$v1, $fp, 0xc6c20
000c6c14: nop	
000c6c18: j	0xc6c2c
000c6c1c: sw	$v0, -0x4060($s5)
000c6c20: j	0xc6c2c
000c6c24: sw	$v0, -0x4064($s5)
000c6c28: sw	$v0, ($s3)
000c6c2c: move	$a0, $zero
000c6c30: move	$a1, $s7
000c6c34: jal	0
000c6c38: addiu	$s2, $s2, 1
000c6c3c: andi	$s2, $s2, 0xff
000c6c40: addiu	$s3, $s3, 4
000c6c44: bnez	$v0, 0xc6b6c
000c6c48: nop	
000c6c4c: j	0xc6b78
000c6c50: lui	$s3, 0
000c6c54: lui	$v0, 0
000c6c58: lw	$v0, 0x30($v0)
000c6c5c: andi	$v0, $v0, 1
000c6c60: beqz	$v0, 0xc6c8c
000c6c64: lui	$v0, 0x24
000c6c68: addu	$v0, $s0, $v0
000c6c6c: lui	$a0, 0
000c6c70: lui	$a1, 0
000c6c74: lw	$a3, -0x4060($v0)
000c6c78: addiu	$a0, $a0, 0
000c6c7c: addiu	$a1, $a1, 0x5fa0
000c6c80: jal	0
000c6c84: addiu	$a2, $zero, 1
000c6c88: lui	$v0, 0x24
000c6c8c: addu	$v0, $s0, $v0
000c6c90: addiu	$s2, $zero, 1
000c6c94: lbu	$v0, 0x6c4($v0)
000c6c98: beq	$v0, $s2, 0xc6de0
000c6c9c: lui	$a0, 0
000c6ca0: lw	$a1, 0x28($sp)
000c6ca4: addiu	$a0, $a0, 0
000c6ca8: addiu	$a2, $zero, 0xa
000c6cac: move	$a3, $s1
000c6cb0: jal	0
000c6cb4: sw	$s2, 0x10($sp)
000c6cb8: beqz	$v0, 0xc6d30
000c6cbc: lui	$a0, 0
000c6cc0: lw	$a0, 0x28($sp)
000c6cc4: move	$a1, $zero
000c6cc8: jal	0
000c6ccc: addiu	$a2, $zero, 0xa
000c6cd0: blez	$v0, 0xc6ce4
000c6cd4: lui	$v0, 0x2d
000c6cd8: addu	$v0, $s0, $v0
000c6cdc: j	0xc6cec
000c6ce0: sb	$s2, 0x40dc($v0)
000c6ce4: addu	$v0, $s0, $v0
000c6ce8: sb	$zero, 0x40dc($v0)
000c6cec: lui	$s3, 0
000c6cf0: lw	$v0, ($s3)
000c6cf4: andi	$v0, $v0, 0x1000
000c6cf8: beqz	$v0, 0xc6d30
000c6cfc: lui	$a0, 0
000c6d00: lui	$v0, 0
000c6d04: lw	$v0, 0x1b0($v0)
000c6d08: andi	$v0, $v0, 1
000c6d0c: beqz	$v0, 0xc6d34
000c6d10: lw	$a1, 0x28($sp)
000c6d14: lui	$v0, 0x2d
000c6d18: addu	$v0, $s0, $v0
000c6d1c: lui	$a0, 0
000c6d20: lbu	$a1, 0x40dc($v0)
000c6d24: jal	0
000c6d28: addiu	$a0, $a0, 0
000c6d2c: lui	$a0, 0
000c6d30: lw	$a1, 0x28($sp)
000c6d34: addiu	$v0, $zero, 1
000c6d38: addiu	$a0, $a0, 0
000c6d3c: addiu	$a2, $zero, 0xa
000c6d40: move	$a3, $s1
000c6d44: jal	0
000c6d48: sw	$v0, 0x10($sp)
000c6d4c: beqz	$v0, 0xc6de4
000c6d50: lui	$a0, 0
000c6d54: lw	$a0, 0x28($sp)
000c6d58: move	$a1, $zero
000c6d5c: jal	0
000c6d60: addiu	$a2, $zero, 0xa
000c6d64: andi	$v0, $v0, 0xff
000c6d68: beqz	$v0, 0xc6d94
000c6d6c: addiu	$v1, $zero, 0xbb8
000c6d70: sll	$v1, $v0, 5
000c6d74: sll	$v0, $v0, 3
000c6d78: addu	$v0, $v0, $v1
000c6d7c: lui	$v1, 0x2d
000c6d80: addu	$v1, $s0, $v1
000c6d84: sll	$a0, $v0, 4
000c6d88: subu	$v0, $a0, $v0
000c6d8c: j	0xc6da0
000c6d90: sw	$v0, 0x40e0($v1)
000c6d94: lui	$v0, 0x2d
000c6d98: addu	$v0, $s0, $v0
000c6d9c: sw	$v1, 0x40e0($v0)
000c6da0: lui	$s3, 0
000c6da4: lw	$v0, ($s3)
000c6da8: andi	$v0, $v0, 0x1000
000c6dac: beqz	$v0, 0xc6de4
000c6db0: lui	$a0, 0
000c6db4: lui	$v0, 0
000c6db8: lw	$v0, 0x1b0($v0)
000c6dbc: andi	$v0, $v0, 1
000c6dc0: beqz	$v0, 0xc6de8
000c6dc4: lw	$a1, 0x28($sp)
000c6dc8: lui	$v0, 0x2d
000c6dcc: addu	$v0, $s0, $v0
000c6dd0: lui	$a0, 0
000c6dd4: lbu	$a1, 0x40dc($v0)
000c6dd8: jal	0
000c6ddc: addiu	$a0, $a0, 0
000c6de0: lui	$a0, 0
000c6de4: lw	$a1, 0x28($sp)
000c6de8: addiu	$v0, $zero, 1
000c6dec: addiu	$a0, $a0, 0
000c6df0: addiu	$a2, $zero, 0xa
000c6df4: move	$a3, $s1
000c6df8: jal	0
000c6dfc: sw	$v0, 0x10($sp)
000c6e00: beqz	$v0, 0xc6e50
000c6e04: lui	$a0, 0
000c6e08: lw	$a1, 0x28($sp)
000c6e0c: lui	$s3, 0
000c6e10: jal	0
000c6e14: move	$a0, $s0
000c6e18: lw	$v0, ($s3)
000c6e1c: andi	$v0, $v0, 0x1000
000c6e20: beqz	$v0, 0xc6e4c
000c6e24: lui	$v0, 0
000c6e28: lw	$v0, 0x1b0($v0)
000c6e2c: andi	$v0, $v0, 1
000c6e30: beqz	$v0, 0xc6e4c
000c6e34: lui	$v0, 0x24
000c6e38: addu	$v0, $s0, $v0
000c6e3c: lui	$a0, 0
000c6e40: lbu	$a1, 0x6e8($v0)
000c6e44: jal	0
000c6e48: addiu	$a0, $a0, 0
000c6e4c: lui	$a0, 0
000c6e50: lw	$a1, 0x28($sp)
000c6e54: addiu	$v0, $zero, 1
000c6e58: addiu	$a0, $a0, 0
000c6e5c: addiu	$a2, $zero, 0xa
000c6e60: move	$a3, $s1
000c6e64: jal	0
000c6e68: sw	$v0, 0x10($sp)
000c6e6c: beqz	$v0, 0xc6f30
000c6e70: lw	$a0, 0x54($sp)
000c6e74: lui	$s7, 0
000c6e78: lui	$s4, 0xd
000c6e7c: lw	$a0, 0x28($sp)
000c6e80: addiu	$a1, $s7, 0
000c6e84: jal	0
000c6e88: ori	$s2, $s4, 0x280d
000c6e8c: addu	$s2, $s0, $s2
000c6e90: addu	$s4, $s0, $s4
000c6e94: addiu	$s7, $s7, 0
000c6e98: move	$s3, $zero
000c6e9c: addiu	$s5, $zero, 1
000c6ea0: addiu	$fp, $zero, 9
000c6ea4: j	0xc6f24
000c6ea8: addiu	$s6, $zero, 9
000c6eac: lbu	$v1, 0x1db2($s4)
000c6eb0: slt	$v1, $s3, $v1
000c6eb4: beqz	$v1, 0xc6f2c
000c6eb8: move	$a0, $v0
000c6ebc: move	$a1, $zero
000c6ec0: jal	0
000c6ec4: addiu	$a2, $zero, 0xa
000c6ec8: andi	$v0, $v0, 0xff
000c6ecc: addiu	$v1, $v0, -9
000c6ed0: andi	$v1, $v1, 0xff
000c6ed4: sltiu	$v1, $v1, 0x11
000c6ed8: beqz	$v1, 0xc6ee8
000c6edc: nop	
000c6ee0: bne	$v0, $fp, 0xc6ef4
000c6ee4: nop	
000c6ee8: sb	$s5, -1($s2)
000c6eec: j	0xc6ef8
000c6ef0: addiu	$v0, $zero, 9
000c6ef4: sb	$zero, -1($s2)
000c6ef8: lbu	$v1, -0xa3c($s2)
000c6efc: sb	$v0, ($s2)
000c6f00: sltiu	$v0, $v1, 0xf
000c6f04: bnez	$v0, 0xc6f14
000c6f08: move	$a0, $zero
000c6f0c: sb	$s6, ($s2)
000c6f10: sb	$s5, -1($s2)
000c6f14: jal	0
000c6f18: move	$a1, $s7
000c6f1c: addiu	$s3, $s3, 1
000c6f20: addiu	$s2, $s2, 0x1688
000c6f24: bnez	$v0, 0xc6eac
000c6f28: nop	
000c6f2c: lw	$a0, 0x54($sp)
000c6f30: lbu	$v0, 0x7b($a0)
000c6f34: beqz	$v0, 0xc7534
000c6f38: lui	$a0, 0
000c6f3c: lui	$a0, 0
000c6f40: lw	$a1, 0x28($sp)
000c6f44: addiu	$v0, $zero, 1
000c6f48: addiu	$a0, $a0, 0
000c6f4c: addiu	$a2, $zero, 0x20
000c6f50: move	$a3, $s1
000c6f54: jal	0
000c6f58: sw	$v0, 0x10($sp)
000c6f5c: beqz	$v0, 0xc6fc4
000c6f60: lui	$a0, 0
000c6f64: lw	$a0, 0x28($sp)
000c6f68: move	$a1, $zero
000c6f6c: jal	0
000c6f70: addiu	$a2, $zero, 0xa
000c6f74: lui	$v1, 0x24
000c6f78: addu	$v1, $s0, $v1
000c6f7c: sltu	$a1, $zero, $v0
000c6f80: lw	$v0, 0x4b0($v1)
000c6f84: lui	$s3, 0
000c6f88: ins	$v0, $a1, 0xa, 1
000c6f8c: sw	$v0, 0x4b0($v1)
000c6f90: lw	$v0, ($s3)
000c6f94: andi	$v0, $v0, 0x1000
000c6f98: beqz	$v0, 0xc6fc4
000c6f9c: lui	$a0, 0
000c6fa0: lui	$v0, 0
000c6fa4: lw	$v0, 0x1b0($v0)
000c6fa8: andi	$v0, $v0, 1
000c6fac: beqz	$v0, 0xc6fc4
000c6fb0: nop	
000c6fb4: lui	$a0, 0
000c6fb8: jal	0
000c6fbc: addiu	$a0, $a0, 0
000c6fc0: lui	$a0, 0
000c6fc4: lw	$a1, 0x28($sp)
000c6fc8: addiu	$v0, $zero, 1
000c6fcc: addiu	$a0, $a0, 0
000c6fd0: addiu	$a2, $zero, 0x20
000c6fd4: move	$a3, $s1
000c6fd8: jal	0
000c6fdc: sw	$v0, 0x10($sp)
000c6fe0: beqz	$v0, 0xc7038
000c6fe4: lw	$a0, 0x28($sp)
000c6fe8: move	$a1, $zero
000c6fec: jal	0
000c6ff0: addiu	$a2, $zero, 0xa
000c6ff4: lui	$v1, 0x24
000c6ff8: addu	$v1, $s0, $v1
000c6ffc: lui	$s3, 0
000c7000: sw	$v0, 0xaf8($v1)
000c7004: lw	$v1, ($s3)
000c7008: andi	$v1, $v1, 0x1000
000c700c: beqz	$v1, 0xc703c
000c7010: lw	$s2, 0x28($sp)
000c7014: lui	$v1, 0
000c7018: lw	$v1, 0x1b0($v1)
000c701c: andi	$v1, $v1, 1
000c7020: beqz	$v1, 0xc7040
000c7024: lui	$a1, 0
000c7028: lui	$a0, 0
000c702c: addiu	$a0, $a0, 0
000c7030: jal	0
000c7034: move	$a1, $v0
000c7038: lw	$s2, 0x28($sp)
000c703c: lui	$a1, 0
000c7040: addiu	$a0, $a1, 0
000c7044: addiu	$a2, $zero, 0x80
000c7048: move	$a1, $s2
000c704c: move	$a3, $s1
000c7050: jal	0
000c7054: sw	$zero, 0x10($sp)
000c7058: beqz	$v0, 0xc7270
000c705c: lui	$v1, 0
000c7060: lui	$s7, 0
000c7064: move	$a0, $s2
000c7068: jal	0
000c706c: addiu	$a1, $s7, 0
000c7070: lui	$s6, 0x24
000c7074: lui	$v1, 0xd
000c7078: lui	$fp, 0
000c707c: addu	$s6, $s0, $s6
000c7080: addiu	$fp, $fp, 0
000c7084: move	$s2, $zero
000c7088: move	$s3, $zero
000c708c: move	$s5, $zero
000c7090: lui	$s4, 0
000c7094: j	0xc71a4
000c7098: addu	$s7, $s0, $v1
000c709c: move	$a1, $zero
000c70a0: jal	0
000c70a4: addiu	$a2, $zero, 0xa
000c70a8: lw	$v1, 0xb00($s6)
000c70ac: andi	$s3, $v0, 0xff
000c70b0: or	$v1, $s3, $v1
000c70b4: sw	$v1, 0xb00($s6)
000c70b8: lw	$v0, ($s4)
000c70bc: andi	$v0, $v0, 0x1000
000c70c0: beqz	$v0, 0xc70ec
000c70c4: nop	
000c70c8: lw	$v0, 0xb0($fp)
000c70cc: andi	$v0, $v0, 1
000c70d0: beqz	$v0, 0xc70ec
000c70d4: lui	$a0, 0
000c70d8: lui	$a1, 0
000c70dc: addiu	$a0, $a0, 0
000c70e0: addiu	$a1, $a1, 0x5fcc
000c70e4: jal	0
000c70e8: move	$a2, $s3
000c70ec: lbu	$v0, 0x1db2($s7)
000c70f0: slt	$v0, $s2, $v0
000c70f4: beqz	$v0, 0xc7148
000c70f8: lw	$v0, ($s4)
000c70fc: andi	$v0, $v0, 0x1000
000c7100: beqz	$v0, 0xc7134
000c7104: addiu	$v0, $zero, 0x1688
000c7108: lw	$v0, 0xb0($fp)
000c710c: andi	$v0, $v0, 1
000c7110: beqz	$v0, 0xc7134
000c7114: addiu	$v0, $zero, 0x1688
000c7118: lui	$a0, 0
000c711c: lui	$a1, 0
000c7120: addiu	$a0, $a0, 0
000c7124: addiu	$a1, $a1, 0x5fcc
000c7128: jal	0
000c712c: move	$a2, $s2
000c7130: addiu	$v0, $zero, 0x1688
000c7134: mul	$a0, $s2, $v0
000c7138: lui	$v1, 0xd
000c713c: ori	$v1, $v1, 0x1db8
000c7140: addu	$s5, $a0, $v1
000c7144: addu	$s5, $s0, $s5
000c7148: beqz	$s5, 0xc7190
000c714c: move	$a0, $s5
000c7150: jal	0
000c7154: move	$a1, $s3
000c7158: lw	$v0, ($s4)
000c715c: andi	$v0, $v0, 0x1000
000c7160: beqz	$v0, 0xc7190
000c7164: nop	
000c7168: lw	$v0, 0xb0($fp)
000c716c: andi	$v0, $v0, 1
000c7170: beqz	$v0, 0xc7190
000c7174: lui	$a0, 0
000c7178: lui	$a1, 0
000c717c: addiu	$a0, $a0, 0
000c7180: addiu	$a1, $a1, 0x5fcc
000c7184: move	$a2, $s2
000c7188: jal	0
000c718c: move	$a3, $s3
000c7190: lui	$a1, 0
000c7194: move	$a0, $zero
000c7198: jal	0
000c719c: addiu	$a1, $a1, 0
000c71a0: addiu	$s2, $s2, 1
000c71a4: bnez	$v0, 0xc709c
000c71a8: move	$a0, $v0
000c71ac: j	0xc7244
000c71b0: lui	$s5, 0xd
000c71b4: andi	$v0, $v0, 0x1000
000c71b8: beqz	$v0, 0xc71ec
000c71bc: mul	$v0, $s2, $s6
000c71c0: lw	$v0, 0xb0($fp)
000c71c4: andi	$v0, $v0, 1
000c71c8: beqz	$v0, 0xc71ec
000c71cc: mul	$v0, $s2, $s6
000c71d0: lui	$a0, 0
000c71d4: lui	$a1, 0
000c71d8: addiu	$a0, $a0, 0
000c71dc: addiu	$a1, $a1, 0x5fcc
000c71e0: jal	0
000c71e4: move	$a2, $s2
000c71e8: mul	$v0, $s2, $s6
000c71ec: addu	$a0, $v0, $s7
000c71f0: addu	$a0, $s0, $a0
000c71f4: beqz	$a0, 0xc723c
000c71f8: nop	
000c71fc: jal	0
000c7200: move	$a1, $s3
000c7204: lw	$v0, ($s4)
000c7208: andi	$v0, $v0, 0x1000
000c720c: beqz	$v0, 0xc723c
000c7210: nop	
000c7214: lw	$v0, 0xb0($fp)
000c7218: andi	$v0, $v0, 1
000c721c: beqz	$v0, 0xc723c
000c7220: lui	$a0, 0
000c7224: lui	$a1, 0
000c7228: addiu	$a0, $a0, 0
000c722c: addiu	$a1, $a1, 0x5fcc
000c7230: move	$a2, $s2
000c7234: jal	0
000c7238: move	$a3, $s3
000c723c: j	0xc725c
000c7240: addiu	$s2, $s2, 1
000c7244: lui	$fp, 0
000c7248: ori	$s7, $s5, 0x1db8
000c724c: addiu	$fp, $fp, 0
000c7250: addu	$s5, $s0, $s5
000c7254: lui	$s4, 0
000c7258: addiu	$s6, $zero, 0x1688
000c725c: lbu	$v0, 0x1db2($s5)
000c7260: slt	$v0, $s2, $v0
000c7264: bnez	$v0, 0xc71b4
000c7268: lw	$v0, ($s4)
000c726c: lui	$v1, 0
000c7270: lw	$a1, 0x28($sp)
000c7274: addiu	$v0, $zero, 1
000c7278: addiu	$a0, $v1, 0
000c727c: addiu	$a2, $zero, 0x20
000c7280: move	$a3, $s1
000c7284: jal	0
000c7288: sw	$v0, 0x10($sp)
000c728c: beqz	$v0, 0xc73c0
000c7290: lui	$a0, 0
000c7294: lui	$s3, 0
000c7298: lw	$v0, ($s3)
000c729c: andi	$v0, $v0, 0x1000
000c72a0: beqz	$v0, 0xc72d4
000c72a4: lui	$v0, 0x24
000c72a8: lui	$v0, 0
000c72ac: lw	$v0, 0x1b0($v0)
000c72b0: andi	$v0, $v0, 1
000c72b4: beqz	$v0, 0xc72d4
000c72b8: lui	$v0, 0x24
000c72bc: addu	$v0, $s0, $v0
000c72c0: lui	$a0, 0
000c72c4: lw	$a1, 0xb00($v0)
000c72c8: jal	0
000c72cc: addiu	$a0, $a0, 0
000c72d0: lui	$v0, 0x24
000c72d4: addu	$v0, $s0, $v0
000c72d8: lw	$v1, 0xb00($v0)
000c72dc: beqz	$v1, 0xc72f4
000c72e0: addiu	$a0, $zero, 1
000c72e4: lw	$v1, 0x4b0($v0)
000c72e8: ins	$v1, $a0, 0xb, 1
000c72ec: j	0xc7300
000c72f0: sw	$v1, 0x4b0($v0)
000c72f4: lw	$v1, 0x4b0($v0)
000c72f8: ins	$v1, $zero, 0xb, 1
000c72fc: sw	$v1, 0x4b0($v0)
000c7300: lui	$a0, 0
000c7304: lw	$a1, 0x28($sp)
000c7308: addiu	$v0, $zero, 1
000c730c: addiu	$a0, $a0, 0
000c7310: addiu	$a2, $zero, 0x20
000c7314: move	$a3, $s1
000c7318: jal	0
000c731c: sw	$v0, 0x10($sp)
000c7320: beqz	$v0, 0xc737c
000c7324: lui	$a0, 0
000c7328: lw	$a0, 0x28($sp)
000c732c: move	$a1, $zero
000c7330: jal	0
000c7334: addiu	$a2, $zero, 0xa
000c7338: lui	$v1, 0x24
000c733c: addu	$v1, $s0, $v1
000c7340: sw	$v0, 0xb04($v1)
000c7344: lw	$v1, ($s3)
000c7348: andi	$v1, $v1, 0x1000
000c734c: beqz	$v1, 0xc737c
000c7350: lui	$a0, 0
000c7354: lui	$v1, 0
000c7358: lw	$v1, 0x1b0($v1)
000c735c: andi	$v1, $v1, 1
000c7360: beqz	$v1, 0xc7380
000c7364: lw	$a1, 0x28($sp)
000c7368: lui	$a0, 0
000c736c: addiu	$a0, $a0, 0
000c7370: jal	0
000c7374: move	$a1, $v0
000c7378: lui	$a0, 0
000c737c: lw	$a1, 0x28($sp)
000c7380: addiu	$v0, $zero, 1
000c7384: addiu	$a0, $a0, 0
000c7388: addiu	$a2, $zero, 0xa
000c738c: move	$a3, $s1
000c7390: jal	0
000c7394: sw	$v0, 0x10($sp)
000c7398: beqz	$v0, 0xc73c0
000c739c: lui	$a0, 0
000c73a0: lw	$a0, 0x28($sp)
000c73a4: move	$a1, $zero
000c73a8: jal	0
000c73ac: addiu	$a2, $zero, 0xa
000c73b0: lui	$v1, 0xd
000c73b4: addu	$v1, $s0, $v1
000c73b8: sb	$v0, -0x7a74($v1)
000c73bc: lui	$a0, 0
000c73c0: lw	$a1, 0x28($sp)
000c73c4: addiu	$v0, $zero, 1
000c73c8: addiu	$a0, $a0, 0
000c73cc: addiu	$a2, $zero, 0x20
000c73d0: move	$a3, $s1
000c73d4: jal	0
000c73d8: sw	$v0, 0x10($sp)
000c73dc: beqz	$v0, 0xc743c
000c73e0: lui	$a0, 0
000c73e4: lw	$a0, 0x28($sp)
000c73e8: move	$a1, $zero
000c73ec: jal	0
000c73f0: addiu	$a2, $zero, 0xa
000c73f4: lui	$v1, 0x24
000c73f8: addu	$v1, $s0, $v1
000c73fc: lui	$s3, 0
000c7400: sw	$v0, 0xafc($v1)
000c7404: lw	$v1, ($s3)
000c7408: andi	$v1, $v1, 0x1000
000c740c: beqz	$v1, 0xc743c
000c7410: lui	$a0, 0
000c7414: lui	$v1, 0
000c7418: lw	$v1, 0x1b0($v1)
000c741c: andi	$v1, $v1, 1
000c7420: beqz	$v1, 0xc7440
000c7424: lw	$a1, 0x28($sp)
000c7428: lui	$a0, 0
000c742c: addiu	$a0, $a0, 0
000c7430: jal	0
000c7434: move	$a1, $v0
000c7438: lui	$a0, 0
000c743c: lw	$a1, 0x28($sp)
000c7440: addiu	$v0, $zero, 1
000c7444: addiu	$a0, $a0, 0
000c7448: addiu	$a2, $zero, 0x20
000c744c: move	$a3, $s1
000c7450: jal	0
000c7454: sw	$v0, 0x10($sp)
000c7458: beqz	$v0, 0xc74b8
000c745c: lui	$a0, 0
000c7460: lw	$a0, 0x28($sp)
000c7464: move	$a1, $zero
000c7468: jal	0
000c746c: addiu	$a2, $zero, 0xa
000c7470: lui	$v1, 0x24
000c7474: addu	$v1, $s0, $v1
000c7478: andi	$a1, $v0, 0xff
000c747c: lui	$s3, 0
000c7480: sb	$a1, 0xb08($v1)
000c7484: lw	$v0, ($s3)
000c7488: andi	$v0, $v0, 0x1000
000c748c: beqz	$v0, 0xc74b8
000c7490: lui	$a0, 0
000c7494: lui	$v0, 0
000c7498: lw	$v0, 0x1b0($v0)
000c749c: andi	$v0, $v0, 1
000c74a0: beqz	$v0, 0xc74b8
000c74a4: nop	
000c74a8: lui	$a0, 0
000c74ac: jal	0
000c74b0: addiu	$a0, $a0, 0
000c74b4: lui	$a0, 0
000c74b8: lw	$a1, 0x28($sp)
000c74bc: addiu	$v0, $zero, 1
000c74c0: addiu	$a0, $a0, 0
000c74c4: addiu	$a2, $zero, 0x20
000c74c8: move	$a3, $s1
000c74cc: jal	0
000c74d0: sw	$v0, 0x10($sp)
000c74d4: beqz	$v0, 0xc7534
000c74d8: lui	$a0, 0
000c74dc: lw	$a0, 0x28($sp)
000c74e0: move	$a1, $zero
000c74e4: jal	0
000c74e8: addiu	$a2, $zero, 0xa
000c74ec: lui	$v1, 0x24
000c74f0: addu	$v1, $s0, $v1
000c74f4: andi	$a1, $v0, 0xff
000c74f8: lui	$s3, 0
000c74fc: sb	$a1, 0xb09($v1)
000c7500: lw	$v0, ($s3)
000c7504: andi	$v0, $v0, 0x1000
000c7508: beqz	$v0, 0xc7534
000c750c: lui	$a0, 0
000c7510: lui	$v0, 0
000c7514: lw	$v0, 0x1b0($v0)
000c7518: andi	$v0, $v0, 1
000c751c: beqz	$v0, 0xc7534
000c7520: nop	
000c7524: lui	$a0, 0
000c7528: jal	0
000c752c: addiu	$a0, $a0, 0
000c7530: lui	$a0, 0
000c7534: lw	$a1, 0x28($sp)
000c7538: addiu	$v0, $zero, 1
000c753c: addiu	$a0, $a0, 0
000c7540: addiu	$a2, $zero, 0xa
000c7544: move	$a3, $s1
000c7548: jal	0
000c754c: sw	$v0, 0x10($sp)
000c7550: beqz	$v0, 0xc7600
000c7554: lui	$a0, 0
000c7558: lui	$s7, 0
000c755c: lw	$a0, 0x28($sp)
000c7560: addiu	$a1, $s7, 0
000c7564: lui	$s3, 0x24
000c7568: lui	$s6, 0x36
000c756c: lui	$s5, 0
000c7570: jal	0
000c7574: lui	$fp, 0
000c7578: addu	$s3, $s0, $s3
000c757c: addu	$s6, $s0, $s6
000c7580: addiu	$s5, $s5, 0
000c7584: addiu	$fp, $fp, 0
000c7588: addiu	$s7, $s7, 0
000c758c: addiu	$s4, $zero, 1
000c7590: j	0xc75f4
000c7594: lui	$s2, 0
000c7598: move	$a1, $zero
000c759c: jal	0
000c75a0: addiu	$a2, $zero, 0xa
000c75a4: beqz	$v0, 0xc75b4
000c75a8: nop	
000c75ac: j	0xc75bc
000c75b0: sb	$s4, 0x6ec($s3)
000c75b4: sb	$zero, 0x6ec($s3)
000c75b8: sb	$zero, 0x6a89($s6)
000c75bc: lw	$v0, ($s2)
000c75c0: andi	$v0, $v0, 0x1000
000c75c4: beqz	$v0, 0xc75ec
000c75c8: move	$a0, $zero
000c75cc: lw	$v0, 0x1b0($s5)
000c75d0: andi	$v0, $v0, 1
000c75d4: beqz	$v0, 0xc75e8
000c75d8: nop	
000c75dc: lbu	$a1, 0x6ec($s3)
000c75e0: jal	0
000c75e4: move	$a0, $fp
000c75e8: move	$a0, $zero
000c75ec: jal	0
000c75f0: move	$a1, $s7
000c75f4: bnez	$v0, 0xc7598
000c75f8: move	$a0, $v0
000c75fc: lui	$a0, 0
000c7600: lw	$a1, 0x28($sp)
000c7604: addiu	$v0, $zero, 1
000c7608: addiu	$a0, $a0, 0
000c760c: addiu	$a2, $zero, 0x80
000c7610: move	$a3, $s1
000c7614: jal	0
000c7618: sw	$v0, 0x10($sp)
000c761c: beqz	$v0, 0xc7930
000c7620: lui	$v0, 0x24
000c7624: lw	$a1, 0x28($sp)
000c7628: addiu	$a2, $zero, 7
000c762c: lui	$v1, 0
000c7630: addiu	$v1, $v1, 0
000c7634: move	$v0, $a1
000c7638: move	$a0, $a2
000c763c: lbu	$a3, ($v0)
000c7640: beqz	$a0, 0xc765c
000c7644: lbu	$at, ($v1)
000c7648: addiu	$a0, $a0, -1
000c764c: bne	$at, $a3, 0xc7660
000c7650: addiu	$v0, $v0, 1
000c7654: bnez	$a3, 0xc763c
000c7658: addiu	$v1, $v1, 1
000c765c: move	$a3, $at
000c7660: subu	$a3, $a3, $at
000c7664: beqz	$a3, 0xc76b0
000c7668: lui	$v0, 0x24
000c766c: lui	$v1, 0
000c7670: addiu	$v1, $v1, 0
000c7674: move	$v0, $a1
000c7678: move	$a0, $a2
000c767c: lbu	$a3, ($v0)
000c7680: beqz	$a0, 0xc769c
000c7684: lbu	$at, ($v1)
000c7688: addiu	$a0, $a0, -1
000c768c: bne	$at, $a3, 0xc76a0
000c7690: addiu	$v0, $v0, 1
000c7694: bnez	$a3, 0xc767c
000c7698: addiu	$v1, $v1, 1
000c769c: move	$a3, $at
000c76a0: subu	$a3, $a3, $at
000c76a4: bnez	$a3, 0xc76c0
000c76a8: lui	$v1, 0
000c76ac: lui	$v0, 0x24
000c76b0: addu	$v0, $s0, $v0
000c76b4: addiu	$v1, $zero, 3
000c76b8: j	0xc78ec
000c76bc: sb	$v1, 0x6ed($v0)
000c76c0: addiu	$v1, $v1, 0
000c76c4: move	$v0, $a1
000c76c8: move	$a0, $a2
000c76cc: lbu	$a3, ($v0)
000c76d0: beqz	$a0, 0xc76ec
000c76d4: lbu	$at, ($v1)
000c76d8: addiu	$a0, $a0, -1
000c76dc: bne	$at, $a3, 0xc76f0
000c76e0: addiu	$v0, $v0, 1
000c76e4: bnez	$a3, 0xc76cc
000c76e8: addiu	$v1, $v1, 1
000c76ec: move	$a3, $at
000c76f0: subu	$a3, $a3, $at
000c76f4: beqz	$a3, 0xc773c
000c76f8: lui	$v0, 0x24
000c76fc: lui	$v1, 0
000c7700: addiu	$v1, $v1, 0
000c7704: move	$v0, $a1
000c7708: lbu	$a0, ($v0)
000c770c: beqz	$a2, 0xc7728
000c7710: lbu	$at, ($v1)
000c7714: addiu	$a2, $a2, -1
000c7718: bne	$at, $a0, 0xc772c
000c771c: addiu	$v0, $v0, 1
000c7720: bnez	$a0, 0xc7708
000c7724: addiu	$v1, $v1, 1
000c7728: move	$a0, $at
000c772c: subu	$a0, $a0, $at
000c7730: bnez	$a0, 0xc774c
000c7734: addiu	$a0, $zero, 3
000c7738: lui	$v0, 0x24
000c773c: addu	$v0, $s0, $v0
000c7740: addiu	$v1, $zero, 4
000c7744: j	0xc78ec
000c7748: sb	$v1, 0x6ed($v0)
000c774c: lui	$v1, 0
000c7750: addiu	$v1, $v1, 0
000c7754: move	$v0, $a1
000c7758: move	$a2, $a0
000c775c: lbu	$a3, ($v0)
000c7760: beqz	$a2, 0xc777c
000c7764: lbu	$at, ($v1)
000c7768: addiu	$a2, $a2, -1
000c776c: bne	$at, $a3, 0xc7780
000c7770: addiu	$v0, $v0, 1
000c7774: bnez	$a3, 0xc775c
000c7778: addiu	$v1, $v1, 1
000c777c: move	$a3, $at
000c7780: subu	$a3, $a3, $at
000c7784: beqz	$a3, 0xc77d0
000c7788: lui	$v0, 0x24
000c778c: lui	$v1, 0
000c7790: addiu	$v1, $v1, 0
000c7794: move	$v0, $a1
000c7798: move	$a2, $a0
000c779c: lbu	$a3, ($v0)
000c77a0: beqz	$a2, 0xc77bc
000c77a4: lbu	$at, ($v1)
000c77a8: addiu	$a2, $a2, -1
000c77ac: bne	$at, $a3, 0xc77c0
000c77b0: addiu	$v0, $v0, 1
000c77b4: bnez	$a3, 0xc779c
000c77b8: addiu	$v1, $v1, 1
000c77bc: move	$a3, $at
000c77c0: subu	$a3, $a3, $at
000c77c4: bnez	$a3, 0xc77e0
000c77c8: lui	$v1, 0
000c77cc: lui	$v0, 0x24
000c77d0: addu	$v0, $s0, $v0
000c77d4: addiu	$v1, $zero, 2
000c77d8: j	0xc78ec
000c77dc: sb	$v1, 0x6ed($v0)
000c77e0: addiu	$v1, $v1, 0
000c77e4: move	$v0, $a1
000c77e8: move	$a2, $a0
000c77ec: lbu	$a3, ($v0)
000c77f0: beqz	$a2, 0xc780c
000c77f4: lbu	$at, ($v1)
000c77f8: addiu	$a2, $a2, -1
000c77fc: bne	$at, $a3, 0xc7810
000c7800: addiu	$v0, $v0, 1
000c7804: bnez	$a3, 0xc77ec
000c7808: addiu	$v1, $v1, 1
000c780c: move	$a3, $at
000c7810: subu	$a3, $a3, $at
000c7814: beqz	$a3, 0xc785c
000c7818: lui	$v0, 0x24
000c781c: lui	$v1, 0
000c7820: addiu	$v1, $v1, 0
000c7824: move	$v0, $a1
000c7828: lbu	$a2, ($v0)
000c782c: beqz	$a0, 0xc7848
000c7830: lbu	$at, ($v1)
000c7834: addiu	$a0, $a0, -1
000c7838: bne	$at, $a2, 0xc784c
000c783c: addiu	$v0, $v0, 1
000c7840: bnez	$a2, 0xc7828
000c7844: addiu	$v1, $v1, 1
000c7848: move	$a2, $at
000c784c: subu	$a2, $a2, $at
000c7850: bnez	$a2, 0xc786c
000c7854: lui	$v1, 0
000c7858: lui	$v0, 0x24
000c785c: addu	$v0, $s0, $v0
000c7860: addiu	$v1, $zero, 1
000c7864: j	0xc78ec
000c7868: sb	$v1, 0x6ed($v0)
000c786c: addiu	$v1, $v1, 0
000c7870: addiu	$a0, $zero, 2
000c7874: move	$v0, $a1
000c7878: lbu	$a2, ($v0)
000c787c: beqz	$a0, 0xc7898
000c7880: lbu	$at, ($v1)
000c7884: addiu	$a0, $a0, -1
000c7888: bne	$at, $a2, 0xc789c
000c788c: addiu	$v0, $v0, 1
000c7890: bnez	$a2, 0xc7878
000c7894: addiu	$v1, $v1, 1
000c7898: move	$a2, $at
000c789c: subu	$a2, $a2, $at
000c78a0: beqz	$a2, 0xc78e4
000c78a4: lui	$v0, 0x24
000c78a8: lui	$v1, 0
000c78ac: addiu	$v1, $v1, 0
000c78b0: addiu	$a0, $zero, 2
000c78b4: move	$v0, $a1
000c78b8: lbu	$a2, ($v0)
000c78bc: beqz	$a0, 0xc78d8
000c78c0: lbu	$at, ($v1)
000c78c4: addiu	$a0, $a0, -1
000c78c8: bne	$at, $a2, 0xc78dc
000c78cc: addiu	$v0, $v0, 1
000c78d0: bnez	$a2, 0xc78b8
000c78d4: addiu	$v1, $v1, 1
000c78d8: move	$a2, $at
000c78dc: subu	$a2, $a2, $at
000c78e0: lui	$v0, 0x24
000c78e4: addu	$v0, $s0, $v0
000c78e8: sb	$zero, 0x6ed($v0)
000c78ec: lui	$s3, 0
000c78f0: lw	$v0, ($s3)
000c78f4: andi	$v0, $v0, 0x1000
000c78f8: beqz	$v0, 0xc7940
000c78fc: move	$a2, $s1
000c7900: lui	$v0, 0
000c7904: lw	$v0, 0x1b0($v0)
000c7908: andi	$v0, $v0, 1
000c790c: beqz	$v0, 0xc7940
000c7910: lui	$v0, 0x24
000c7914: addu	$v0, $s0, $v0
000c7918: lui	$a0, 0
000c791c: lbu	$a1, 0x6ed($v0)
000c7920: jal	0
000c7924: addiu	$a0, $a0, 0
000c7928: j	0xc793c
000c792c: lw	$a1, 0x28($sp)
000c7930: addu	$v0, $s0, $v0
000c7934: lw	$a1, 0x28($sp)
000c7938: sb	$zero, 0x6ed($v0)
000c793c: move	$a2, $s1
000c7940: jal	0
000c7944: move	$a0, $s0
000c7948: lw	$a1, 0x28($sp)
000c794c: move	$a0, $s0
000c7950: jal	0xc2888
000c7954: move	$a2, $s1
000c7958: lui	$v1, 0xf
000c795c: lui	$v0, 0x19
000c7960: lw	$s2, 0x28($sp)
000c7964: addu	$v0, $s0, $v0
000c7968: addu	$v1, $s0, $v1
000c796c: lui	$a0, 0
000c7970: sb	$zero, -0x75b3($v1)
000c7974: sb	$zero, -0x75b7($v1)
000c7978: sb	$zero, -0x75b5($v1)
000c797c: addiu	$a0, $a0, 0
000c7980: sb	$zero, 0x79d($v0)
000c7984: sb	$zero, 0x799($v0)
000c7988: sb	$zero, 0x79b($v0)
000c798c: move	$a1, $s2
000c7990: addiu	$v0, $zero, 1
000c7994: addiu	$a2, $zero, 0x80
000c7998: move	$a3, $s1
000c799c: jal	0
000c79a0: sw	$v0, 0x10($sp)
000c79a4: beqz	$v0, 0xc7acc
000c79a8: lui	$a0, 0
000c79ac: lui	$s7, 0
000c79b0: lui	$s4, 0xe
000c79b4: addiu	$a1, $s7, 0
000c79b8: move	$a0, $s2
000c79bc: ori	$s4, $s4, 0x9099
000c79c0: jal	0
000c79c4: lui	$s7, 0xa
000c79c8: addu	$s4, $s0, $s4
000c79cc: ori	$s7, $s7, 0x7d50
000c79d0: move	$s3, $zero
000c79d4: addiu	$s6, $zero, 2
000c79d8: addiu	$s5, $zero, 1
000c79dc: j	0xc7ab8
000c79e0: lui	$fp, 0
000c79e4: move	$v1, $v0
000c79e8: addiu	$a0, $a0, 0
000c79ec: move	$a1, $s5
000c79f0: lbu	$a2, ($v1)
000c79f4: beqz	$a1, 0xc7a10
000c79f8: lbu	$at, ($a0)
000c79fc: addiu	$a1, $a1, -1
000c7a00: bne	$at, $a2, 0xc7a14
000c7a04: addiu	$v1, $v1, 1
000c7a08: bnez	$a2, 0xc79f0
000c7a0c: addiu	$a0, $a0, 1
000c7a10: move	$a2, $at
000c7a14: subu	$a2, $a2, $at
000c7a18: beqz	$a2, 0xc7a60
000c7a1c: lui	$v1, 0
000c7a20: addiu	$v1, $v1, 0
000c7a24: move	$a0, $s5
000c7a28: lbu	$a1, ($v0)
000c7a2c: beqz	$a0, 0xc7a48
000c7a30: lbu	$at, ($v1)
000c7a34: addiu	$a0, $a0, -1
000c7a38: bne	$at, $a1, 0xc7a4c
000c7a3c: addiu	$v0, $v0, 1
000c7a40: bnez	$a1, 0xc7a28
000c7a44: addiu	$v1, $v1, 1
000c7a48: move	$a1, $at
000c7a4c: subu	$a1, $a1, $at
000c7a50: bnez	$a1, 0xc7a60
000c7a54: nop	
000c7a58: j	0xc7a64
000c7a5c: sb	$s5, ($s4)
000c7a60: sb	$zero, ($s4)
000c7a64: lw	$v0, ($fp)
000c7a68: andi	$v0, $v0, 0x1000
000c7a6c: beqz	$v0, 0xc7aa4
000c7a70: lui	$a1, 0
000c7a74: lui	$a0, 0
000c7a78: addiu	$a0, $a0, 0
000c7a7c: lw	$v0, 0x1b0($a0)
000c7a80: andi	$v0, $v0, 1
000c7a84: beqz	$v0, 0xc7aa8
000c7a88: move	$a0, $zero
000c7a8c: lui	$a0, 0
000c7a90: lbu	$a2, ($s4)
000c7a94: addiu	$a0, $a0, 0
000c7a98: jal	0
000c7a9c: move	$a1, $s3
000c7aa0: lui	$a1, 0
000c7aa4: move	$a0, $zero
000c7aa8: jal	0
000c7aac: addiu	$a1, $a1, 0
000c7ab0: addiu	$s3, $s3, 1
000c7ab4: addu	$s4, $s4, $s7
000c7ab8: beqz	$v0, 0xc7acc
000c7abc: lui	$a0, 0
000c7ac0: bne	$s3, $s6, 0xc79e4
000c7ac4: lui	$a0, 0
000c7ac8: lui	$a0, 0
000c7acc: addiu	$a0, $a0, 0
000c7ad0: move	$a1, $s2
000c7ad4: addiu	$a2, $zero, 0x800
000c7ad8: move	$a3, $s1
000c7adc: jal	0
000c7ae0: sw	$zero, 0x10($sp)
000c7ae4: beqz	$v0, 0xc7c4c
000c7ae8: nop	
000c7aec: lui	$s7, 0
000c7af0: addiu	$a1, $s7, 0
000c7af4: jal	0
000c7af8: move	$a0, $s2
000c7afc: lui	$s4, 0x19
000c7b00: lui	$s6, 0xa
000c7b04: move	$a1, $v0
000c7b08: ori	$s6, $s6, 0x7d50
000c7b0c: addiu	$s7, $s7, 0
000c7b10: move	$s3, $zero
000c7b14: addiu	$s5, $zero, 2
000c7b18: j	0xc7c3c
000c7b1c: ori	$fp, $s4, 0x60
000c7b20: beqz	$s3, 0xc7b3c
000c7b24: xor	$v0, $s2, $a1
000c7b28: addiu	$a2, $zero, 1
000c7b2c: addiu	$s3, $zero, 2
000c7b30: addiu	$a3, $zero, 1
000c7b34: j	0xc7b4c
000c7b38: sw	$a2, 0x48($sp)
000c7b3c: sltu	$v0, $zero, $v0
000c7b40: sw	$v0, 0x48($sp)
000c7b44: move	$a3, $v0
000c7b48: addiu	$s3, $v0, 1
000c7b4c: move	$a0, $a1
000c7b50: sw	$a1, 0x5c($sp)
000c7b54: jal	0
000c7b58: sw	$a3, 0x58($sp)
000c7b5c: lw	$a3, 0x58($sp)
000c7b60: andi	$a2, $v0, 0xff
000c7b64: mul	$a3, $a3, $s6
000c7b68: sltiu	$v0, $a2, 0x21
000c7b6c: addu	$t0, $s0, $a3
000c7b70: addu	$v1, $s4, $t0
000c7b74: sb	$a2, 0x60($v1)
000c7b78: bnez	$v0, 0xc7b88
000c7b7c: lw	$a1, 0x5c($sp)
000c7b80: j	0xc7c2c
000c7b84: sb	$zero, 0x60($v1)
000c7b88: beqz	$a2, 0xc7be0
000c7b8c: nop	
000c7b90: addu	$a3, $a3, $fp
000c7b94: addu	$a3, $s0, $a3
000c7b98: addiu	$a3, $a3, 1
000c7b9c: move	$a0, $a3
000c7ba0: sw	$v1, 0x60($sp)
000c7ba4: sw	$a3, 0x58($sp)
000c7ba8: jal	0
000c7bac: sw	$t0, 0x5c($sp)
000c7bb0: lw	$t0, 0x5c($sp)
000c7bb4: lui	$v0, 0xf
000c7bb8: addu	$t0, $v0, $t0
000c7bbc: lui	$a0, 0
000c7bc0: sb	$zero, -0x6f66($t0)
000c7bc4: lw	$v0, ($a0)
000c7bc8: lw	$v1, 0x60($sp)
000c7bcc: andi	$v0, $v0, 0x1000
000c7bd0: bnez	$v0, 0xc7c00
000c7bd4: lw	$a3, 0x58($sp)
000c7bd8: j	0xc7c30
000c7bdc: move	$a1, $s7
000c7be0: addu	$a3, $a3, $fp
000c7be4: addu	$a0, $s0, $a3
000c7be8: addiu	$a0, $a0, 1
000c7bec: move	$a1, $zero
000c7bf0: jal	0
000c7bf4: addiu	$a2, $zero, 0x20
000c7bf8: j	0xc7c30
000c7bfc: move	$a1, $s7
000c7c00: lui	$a1, 0
000c7c04: addiu	$a1, $a1, 0
000c7c08: lw	$v0, 0x1b0($a1)
000c7c0c: andi	$v0, $v0, 1
000c7c10: beqz	$v0, 0xc7c30
000c7c14: move	$a1, $s7
000c7c18: lui	$a0, 0
000c7c1c: lbu	$a2, 0x60($v1)
000c7c20: lw	$a1, 0x48($sp)
000c7c24: jal	0
000c7c28: addiu	$a0, $a0, 0
000c7c2c: move	$a1, $s7
000c7c30: jal	0
000c7c34: move	$a0, $zero
000c7c38: move	$a1, $v0
000c7c3c: beqz	$a1, 0xc7c4c
000c7c40: nop	
000c7c44: bne	$s3, $s5, 0xc7b20
000c7c48: nop	
000c7c4c: lui	$a0, 0
000c7c50: addiu	$a0, $a0, 0
000c7c54: move	$a1, $s2
000c7c58: addiu	$a2, $zero, 0x800
000c7c5c: move	$a3, $s1
000c7c60: jal	0
000c7c64: sw	$zero, 0x10($sp)
000c7c68: beqz	$v0, 0xc7d18
000c7c6c: lui	$s4, 0xe
000c7c70: lui	$s7, 0
000c7c74: addiu	$a1, $s7, 0
000c7c78: move	$a0, $s2
000c7c7c: ori	$s4, $s4, 0x8658
000c7c80: jal	0
000c7c84: lui	$fp, 0xa
000c7c88: addu	$s4, $s0, $s4
000c7c8c: addiu	$s7, $s7, 0
000c7c90: ori	$fp, $fp, 0x7d50
000c7c94: move	$s3, $zero
000c7c98: addiu	$s5, $zero, 2
000c7c9c: j	0xc7d08
000c7ca0: lui	$s6, 0
000c7ca4: move	$a1, $zero
000c7ca8: jal	0
000c7cac: addiu	$a2, $zero, 0xa
000c7cb0: jal	0
000c7cb4: andi	$a0, $v0, 0xff
000c7cb8: sb	$v0, ($s4)
000c7cbc: lw	$v1, ($s6)
000c7cc0: andi	$v1, $v1, 0x1000
000c7cc4: beqz	$v1, 0xc7cf8
000c7cc8: move	$a0, $zero
000c7ccc: lui	$a2, 0
000c7cd0: addiu	$a2, $a2, 0
000c7cd4: lw	$v1, 0x1b0($a2)
000c7cd8: andi	$v1, $v1, 1
000c7cdc: beqz	$v1, 0xc7cf4
000c7ce0: lui	$a0, 0
000c7ce4: move	$a2, $v0
000c7ce8: addiu	$a0, $a0, 0
000c7cec: jal	0
000c7cf0: move	$a1, $s3
000c7cf4: move	$a0, $zero
000c7cf8: jal	0
000c7cfc: move	$a1, $s7
000c7d00: addiu	$s3, $s3, 1
000c7d04: addu	$s4, $s4, $fp
000c7d08: beqz	$v0, 0xc7d18
000c7d0c: nop	
000c7d10: bne	$s3, $s5, 0xc7ca4
000c7d14: move	$a0, $v0
000c7d18: lui	$v0, 0x24
000c7d1c: addu	$v0, $s0, $v0
000c7d20: lbu	$v1, 0x6c4($v0)
000c7d24: addiu	$v0, $zero, 1
000c7d28: sh	$zero, 0x20($sp)
000c7d2c: bne	$v1, $v0, 0xc7dd4
000c7d30: sh	$zero, 0x24($sp)
000c7d34: jal	0
000c7d38: move	$a0, $s0
000c7d3c: lui	$s3, 0
000c7d40: move	$a0, $s0
000c7d44: jal	0
000c7d48: move	$s4, $v0
000c7d4c: move	$s5, $v0
000c7d50: lw	$v0, ($s3)
000c7d54: andi	$v0, $v0, 0x1000
000c7d58: beqz	$v0, 0xc7d94
000c7d5c: nop	
000c7d60: lui	$v0, 0
000c7d64: lw	$v0, 0x30($v0)
000c7d68: andi	$v0, $v0, 1
000c7d6c: beqz	$v0, 0xc7d98
000c7d70: addu	$s5, $s5, $s4
000c7d74: subu	$s5, $s5, $s4
000c7d78: lui	$a0, 0
000c7d7c: lui	$a1, 0
000c7d80: addiu	$a0, $a0, 0
000c7d84: addiu	$a1, $a1, 0x5fd8
000c7d88: move	$a2, $s4
000c7d8c: jal	0
000c7d90: move	$a3, $s5
000c7d94: addu	$s5, $s5, $s4
000c7d98: sb	$s5, 0x25($sp)
000c7d9c: sb	$zero, 0x20($sp)
000c7da0: sb	$s4, 0x21($sp)
000c7da4: sb	$s4, 0x24($sp)
000c7da8: lui	$a2, 0xe
000c7dac: ori	$a2, $a2, 0x8658
000c7db0: lui	$t2, 0xa
000c7db4: addu	$a2, $s0, $a2
000c7db8: ori	$t2, $t2, 0x7d50
000c7dbc: move	$s3, $zero
000c7dc0: addiu	$t0, $zero, 0x1688
000c7dc4: lui	$a3, 0xd
000c7dc8: addiu	$t1, $zero, 1
000c7dcc: j	0xc7dfc
000c7dd0: addiu	$t3, $sp, 0x25
000c7dd4: lui	$v0, 0xd
000c7dd8: addu	$v0, $s0, $v0
000c7ddc: sb	$zero, 0x20($sp)
000c7de0: lbu	$s4, 0x1db2($v0)
000c7de4: sb	$zero, 0x21($sp)
000c7de8: sb	$s4, 0x24($sp)
000c7dec: j	0xc7da8
000c7df0: sb	$s4, 0x25($sp)
000c7df4: lbu	$s4, ($t3)
000c7df8: addiu	$s3, $zero, 1
000c7dfc: addiu	$v1, $sp, 0x20
000c7e00: addu	$v0, $v1, $s3
000c7e04: move	$v1, $zero
000c7e08: j	0xc7e38
000c7e0c: lbu	$v0, ($v0)
000c7e10: addu	$a0, $a1, $s0
000c7e14: addu	$a0, $a3, $a0
000c7e18: lbu	$a1, ($a2)
000c7e1c: lbu	$a0, 0x1dd0($a0)
000c7e20: beq	$a0, $a1, 0xc7e48
000c7e24: nop	
000c7e28: addiu	$v0, $v0, 1
000c7e2c: sltu	$a1, $v1, $a0
000c7e30: movn	$v1, $a0, $a1
000c7e34: andi	$v0, $v0, 0xff
000c7e38: sltu	$a0, $v0, $s4
000c7e3c: bnez	$a0, 0xc7e10
000c7e40: mul	$a1, $v0, $t0
000c7e44: move	$a1, $v1
000c7e48: sb	$a1, ($a2)
000c7e4c: bne	$s3, $t1, 0xc7df4
000c7e50: addu	$a2, $a2, $t2
000c7e54: lui	$a0, 0
000c7e58: addiu	$a0, $a0, 0
000c7e5c: move	$a1, $s2
000c7e60: addiu	$a2, $zero, 0x800
000c7e64: move	$a3, $s1
000c7e68: jal	0
000c7e6c: sw	$s3, 0x10($sp)
000c7e70: beqz	$v0, 0xc7fa0
000c7e74: lui	$a0, 0
000c7e78: lui	$s7, 0
000c7e7c: addiu	$a1, $s7, 0
000c7e80: jal	0
000c7e84: move	$a0, $s2
000c7e88: addiu	$a2, $sp, 0x32
000c7e8c: move	$s4, $v0
000c7e90: move	$s5, $zero
000c7e94: addiu	$fp, $zero, 2
000c7e98: addiu	$s7, $zero, 0x11
000c7e9c: j	0xc7f90
000c7ea0: sw	$a2, 0x68($sp)
000c7ea4: beqz	$s5, 0xc7eb4
000c7ea8: addiu	$s5, $zero, 2
000c7eac: j	0xc7ec0
000c7eb0: addiu	$s6, $zero, 1
000c7eb4: xor	$s6, $s2, $s4
000c7eb8: sltu	$s6, $zero, $s6
000c7ebc: addiu	$s5, $s6, 1
000c7ec0: jal	0
000c7ec4: move	$a0, $s4
000c7ec8: bne	$v0, $s7, 0xc7f80
000c7ecc: lui	$a1, 0
000c7ed0: lui	$v1, 0
000c7ed4: move	$v0, $s4
000c7ed8: addiu	$v1, $v1, 0
000c7edc: lbu	$a0, ($v0)
000c7ee0: lbu	$at, ($v1)
000c7ee4: addiu	$v0, $v0, 1
000c7ee8: bne	$at, $a0, 0xc7efc
000c7eec: addiu	$v1, $v1, 1
000c7ef0: bnez	$a0, 0xc7ee0
000c7ef4: lbu	$a0, ($v0)
000c7ef8: move	$a0, $at
000c7efc: subu	$a0, $a0, $at
000c7f00: beqz	$a0, 0xc7f80
000c7f04: lui	$a1, 0
000c7f08: addiu	$v0, $sp, 0x2c
000c7f0c: move	$a0, $s4
000c7f10: move	$a1, $v0
000c7f14: addiu	$a2, $zero, 1
000c7f18: addiu	$v0, $v0, 1
000c7f1c: jal	0
000c7f20: sw	$v0, 0x58($sp)
000c7f24: lw	$v0, 0x58($sp)
000c7f28: lw	$v1, 0x68($sp)
000c7f2c: bne	$v0, $v1, 0xc7f0c
000c7f30: addiu	$s4, $s4, 3
000c7f34: lui	$v0, 0xa
000c7f38: ori	$v0, $v0, 0x7d50
000c7f3c: mul	$s6, $s6, $v0
000c7f40: lui	$a2, 0x19
000c7f44: ori	$a2, $a2, 0x80
000c7f48: lw	$v1, 0x2c($sp)
000c7f4c: lbu	$a0, 0x30($sp)
000c7f50: addu	$v0, $s6, $a2
000c7f54: addu	$v0, $s0, $v0
000c7f58: addu	$s6, $s0, $s6
000c7f5c: lui	$a2, 0xf
000c7f60: lbu	$a1, 0x31($sp)
000c7f64: addu	$s6, $a2, $s6
000c7f68: swl	$v1, 4($v0)
000c7f6c: swr	$v1, 1($v0)
000c7f70: sb	$a1, 6($v0)
000c7f74: sb	$a0, 5($v0)
000c7f78: sb	$zero, -0x6f66($s6)
000c7f7c: lui	$a1, 0
000c7f80: move	$a0, $zero
000c7f84: jal	0
000c7f88: addiu	$a1, $a1, 0
000c7f8c: move	$s4, $v0
000c7f90: beqz	$s4, 0xc7fa0
000c7f94: lui	$a0, 0
000c7f98: bne	$s5, $fp, 0xc7ea4
000c7f9c: nop	
000c7fa0: addiu	$v0, $zero, 1
000c7fa4: addiu	$a0, $a0, 0
000c7fa8: move	$a1, $s2
000c7fac: addiu	$a2, $zero, 0x19
000c7fb0: move	$a3, $s1
000c7fb4: jal	0
000c7fb8: sw	$v0, 0x10($sp)
000c7fbc: beqz	$v0, 0xc808c
000c7fc0: lui	$a0, 0
000c7fc4: lui	$s7, 0
000c7fc8: addiu	$a1, $s7, 0
000c7fcc: jal	0
000c7fd0: move	$a0, $s2
000c7fd4: addiu	$s7, $s7, 0
000c7fd8: move	$s4, $zero
000c7fdc: addiu	$s5, $zero, 2
000c7fe0: lui	$fp, 0xf
000c7fe4: j	0xc807c
000c7fe8: lui	$s6, 0
000c7fec: beqz	$s4, 0xc7ffc
000c7ff0: move	$a1, $s3
000c7ff4: j	0xc8008
000c7ff8: addiu	$s4, $zero, 2
000c7ffc: xor	$a1, $s2, $v0
000c8000: sltu	$a1, $zero, $a1
000c8004: addiu	$s4, $a1, 1
000c8008: move	$a0, $v0
000c800c: jal	0
000c8010: sw	$a1, 0x5c($sp)
000c8014: lw	$a1, 0x5c($sp)
000c8018: lui	$a0, 0xa
000c801c: ori	$a0, $a0, 0x7d50
000c8020: mul	$a2, $a1, $a0
000c8024: andi	$v0, $v0, 7
000c8028: addu	$v1, $a2, $s0
000c802c: addu	$v1, $fp, $v1
000c8030: lw	$a0, -0x71b0($v1)
000c8034: ins	$a0, $v0, 0x1b, 3
000c8038: sw	$a0, -0x71b0($v1)
000c803c: lw	$v1, ($s6)
000c8040: andi	$v1, $v1, 0x1000
000c8044: beqz	$v1, 0xc8074
000c8048: move	$a0, $zero
000c804c: lui	$a0, 0
000c8050: addiu	$a0, $a0, 0
000c8054: lw	$v1, 0x1b0($a0)
000c8058: andi	$v1, $v1, 1
000c805c: beqz	$v1, 0xc8070
000c8060: lui	$a0, 0
000c8064: move	$a2, $v0
000c8068: jal	0
000c806c: addiu	$a0, $a0, 0
000c8070: move	$a0, $zero
000c8074: jal	0
000c8078: move	$a1, $s7
000c807c: beqz	$v0, 0xc808c
000c8080: lui	$a0, 0
000c8084: bne	$s4, $s5, 0xc7fec
000c8088: nop	
000c808c: addiu	$v0, $zero, 1
000c8090: addiu	$a0, $a0, 0
000c8094: move	$a1, $s2
000c8098: addiu	$a2, $zero, 0x32
000c809c: move	$a3, $s1
000c80a0: jal	0
000c80a4: sw	$v0, 0x10($sp)
000c80a8: beqz	$v0, 0xc81bc
000c80ac: lui	$a0, 0
000c80b0: lui	$s7, 0
000c80b4: addiu	$a1, $s7, 0
000c80b8: jal	0
000c80bc: move	$a0, $s2
000c80c0: addiu	$s7, $s7, 0
000c80c4: move	$s4, $zero
000c80c8: addiu	$s5, $zero, 2
000c80cc: lui	$fp, 0xf
000c80d0: j	0xc81ac
000c80d4: lui	$s6, 0
000c80d8: beqz	$s4, 0xc80e8
000c80dc: addiu	$s4, $zero, 2
000c80e0: j	0xc80f4
000c80e4: move	$t0, $s3
000c80e8: xor	$t0, $s2, $v0
000c80ec: sltu	$t0, $zero, $t0
000c80f0: addiu	$s4, $t0, 1
000c80f4: lui	$a0, 0xa
000c80f8: ori	$a0, $a0, 0x7d50
000c80fc: mul	$v1, $t0, $a0
000c8100: lui	$a2, 0xe
000c8104: ori	$a2, $a2, 0x8e50
000c8108: move	$a0, $v0
000c810c: sw	$t0, 0x5c($sp)
000c8110: addu	$a1, $v1, $a2
000c8114: addu	$a1, $s0, $a1
000c8118: addiu	$a1, $a1, 4
000c811c: jal	0
000c8120: sw	$v1, 0x60($sp)
000c8124: lw	$v1, 0x60($sp)
000c8128: andi	$v0, $v0, 0x7f
000c812c: addu	$v1, $s0, $v1
000c8130: addu	$v1, $fp, $v1
000c8134: lw	$a0, -0x71b0($v1)
000c8138: ins	$a0, $v0, 0x10, 7
000c813c: sw	$a0, -0x71b0($v1)
000c8140: lw	$v1, ($s6)
000c8144: andi	$v1, $v1, 0x1000
000c8148: beqz	$v1, 0xc81a0
000c814c: lw	$t0, 0x5c($sp)
000c8150: lui	$a1, 0
000c8154: addiu	$a1, $a1, 0
000c8158: lw	$v1, 0x1b0($a1)
000c815c: andi	$v1, $v1, 1
000c8160: beqz	$v1, 0xc81a0
000c8164: lui	$v1, 0x7f
000c8168: and	$a2, $a0, $v1
000c816c: lui	$a1, 0
000c8170: lui	$a0, 0x21
000c8174: lui	$v1, 0
000c8178: xor	$a2, $a2, $a0
000c817c: addiu	$a1, $a1, 0
000c8180: addiu	$v1, $v1, 0
000c8184: movz	$a1, $v1, $a2
000c8188: lui	$a0, 0
000c818c: move	$a2, $a1
000c8190: move	$a3, $v0
000c8194: move	$a1, $t0
000c8198: jal	0
000c819c: addiu	$a0, $a0, 0
000c81a0: move	$a0, $zero
000c81a4: jal	0
000c81a8: move	$a1, $s7
000c81ac: beqz	$v0, 0xc81bc
000c81b0: lui	$a0, 0
000c81b4: bne	$s4, $s5, 0xc80d8
000c81b8: nop	
000c81bc: addiu	$s4, $zero, 1
000c81c0: addiu	$a0, $a0, 0
000c81c4: move	$a1, $s2
000c81c8: addiu	$a2, $zero, 0xa
000c81cc: move	$a3, $s1
000c81d0: jal	0
000c81d4: sw	$s4, 0x10($sp)
000c81d8: beqz	$v0, 0xc82b4
000c81dc: lui	$a0, 0
000c81e0: lui	$v0, 0xf
000c81e4: addu	$v0, $s0, $v0
000c81e8: lui	$s7, 0
000c81ec: sb	$s4, -0x79c2($v0)
000c81f0: addiu	$a1, $s7, 0
000c81f4: jal	0
000c81f8: move	$a0, $s2
000c81fc: move	$s4, $zero
000c8200: addiu	$fp, $zero, 2
000c8204: j	0xc82a4
000c8208: lui	$s7, 0
000c820c: beqz	$s4, 0xc8220
000c8210: move	$s5, $s3
000c8214: addiu	$s4, $zero, 2
000c8218: j	0xc8230
000c821c: addiu	$s6, $zero, 1
000c8220: xor	$s5, $s2, $v0
000c8224: sltu	$s5, $zero, $s5
000c8228: move	$s6, $s5
000c822c: addiu	$s4, $s5, 1
000c8230: move	$a0, $v0
000c8234: move	$a1, $zero
000c8238: jal	0
000c823c: addiu	$a2, $zero, 0xa
000c8240: lui	$v1, 0xa
000c8244: ori	$v1, $v1, 0x7d50
000c8248: mul	$a0, $s6, $v1
000c824c: lui	$a1, 0xf
000c8250: andi	$v0, $v0, 0xff
000c8254: addu	$s6, $a0, $s0
000c8258: addu	$s6, $a1, $s6
000c825c: sb	$v0, -0x71a2($s6)
000c8260: lw	$v1, ($s7)
000c8264: andi	$v1, $v1, 0x1000
000c8268: beqz	$v1, 0xc8294
000c826c: lui	$a2, 0
000c8270: addiu	$a2, $a2, 0
000c8274: lw	$v1, 0xb0($a2)
000c8278: andi	$v1, $v1, 1
000c827c: beqz	$v1, 0xc8294
000c8280: lui	$a0, 0
000c8284: move	$a1, $s5
000c8288: move	$a2, $v0
000c828c: jal	0
000c8290: addiu	$a0, $a0, 0
000c8294: lui	$a1, 0
000c8298: move	$a0, $zero
000c829c: jal	0
000c82a0: addiu	$a1, $a1, 0
000c82a4: beqz	$v0, 0xc82b4
000c82a8: lui	$a0, 0
000c82ac: bne	$s4, $fp, 0xc820c
000c82b0: nop	
000c82b4: addiu	$v0, $zero, 1
000c82b8: addiu	$a0, $a0, 0
000c82bc: move	$a1, $s2
000c82c0: addiu	$a2, $zero, 0xa
000c82c4: move	$a3, $s1
000c82c8: jal	0
000c82cc: sw	$v0, 0x10($sp)
000c82d0: beqz	$v0, 0xc8354
000c82d4: lui	$v1, 0x24
000c82d8: move	$a0, $s2
000c82dc: move	$a1, $zero
000c82e0: jal	0
000c82e4: addiu	$a2, $zero, 0xa
000c82e8: slti	$v0, $v0, 3
000c82ec: beqz	$v0, 0xc8314
000c82f0: lui	$s3, 0
000c82f4: move	$a0, $s2
000c82f8: move	$a1, $zero
000c82fc: jal	0
000c8300: addiu	$a2, $zero, 0xa
000c8304: lui	$v1, 0xf
000c8308: addu	$v1, $s0, $v1
000c830c: sb	$v0, -0x79c3($v1)
000c8310: lui	$s3, 0
000c8314: lw	$v0, ($s3)
000c8318: andi	$v0, $v0, 0x1000
000c831c: beqz	$v0, 0xc8354
000c8320: lui	$v1, 0x24
000c8324: lui	$v0, 0
000c8328: lw	$v0, 0x1b0($v0)
000c832c: andi	$v0, $v0, 1
000c8330: beqz	$v0, 0xc8358
000c8334: addu	$v1, $s0, $v1
000c8338: lui	$v0, 0xf
000c833c: addu	$v0, $s0, $v0
000c8340: lui	$a0, 0
000c8344: lbu	$a1, -0x79c3($v0)
000c8348: jal	0
000c834c: addiu	$a0, $a0, 0
000c8350: lui	$v1, 0x24
000c8354: addu	$v1, $s0, $v1
000c8358: addiu	$v0, $zero, 1
000c835c: lbu	$v1, 0x6c4($v1)
000c8360: bne	$v1, $v0, 0xc837c
000c8364: lui	$v1, 0xf
000c8368: lui	$v0, 0xf
000c836c: addu	$v0, $s0, $v0
000c8370: addiu	$v1, $zero, 2
000c8374: j	0xc8384
000c8378: sb	$v1, -0x79c3($v0)
000c837c: addu	$v1, $s0, $v1
000c8380: sb	$v0, -0x79c3($v1)
000c8384: lui	$a0, 0
000c8388: addiu	$v0, $zero, 1
000c838c: addiu	$a0, $a0, 0
000c8390: move	$a1, $s2
000c8394: addiu	$a2, $zero, 0x20
000c8398: move	$a3, $s1
000c839c: jal	0
000c83a0: sw	$v0, 0x10($sp)
000c83a4: beqz	$v0, 0xc8580
000c83a8: lui	$a0, 0
000c83ac: lui	$s7, 0
000c83b0: lui	$fp, 0xe
000c83b4: addiu	$a1, $s7, 0
000c83b8: ori	$s3, $fp, 0x8a48
000c83bc: move	$a0, $s2
000c83c0: jal	0
000c83c4: lui	$s5, 0xa
000c83c8: ori	$s5, $s5, 0x7d50
000c83cc: ori	$fp, $fp, 0x8640
000c83d0: addu	$s3, $s0, $s3
000c83d4: move	$s4, $zero
000c83d8: addiu	$s7, $zero, 2
000c83dc: j	0xc856c
000c83e0: lui	$s6, 0
000c83e4: lui	$v1, 0xe
000c83e8: ori	$v1, $v1, 0x8a48
000c83ec: addu	$a2, $a3, $v1
000c83f0: addu	$a2, $s0, $a2
000c83f4: addu	$a3, $a3, $fp
000c83f8: beqz	$a2, 0xc8608
000c83fc: addu	$a3, $s0, $a3
000c8400: beqz	$a3, 0xc8608
000c8404: move	$a0, $v0
000c8408: move	$a1, $zero
000c840c: jal	0
000c8410: addiu	$a2, $zero, 0xa
000c8414: beqz	$v0, 0xc8424
000c8418: addiu	$a0, $zero, 1
000c841c: j	0xc8430
000c8420: sb	$a0, 1($s3)
000c8424: sb	$zero, 1($s3)
000c8428: sb	$zero, ($s3)
000c842c: sb	$zero, 2($s3)
000c8430: lw	$v0, ($s6)
000c8434: andi	$v0, $v0, 0x1000
000c8438: beqz	$v0, 0xc8474
000c843c: mul	$v1, $s4, $s5
000c8440: lui	$a1, 0
000c8444: addiu	$a1, $a1, 0
000c8448: lw	$v0, 0xb0($a1)
000c844c: andi	$v0, $v0, 1
000c8450: beqz	$v0, 0xc8478
000c8454: lui	$a0, 0xf
000c8458: lui	$a0, 0
000c845c: lui	$a1, 0
000c8460: lbu	$a2, 1($s3)
000c8464: addiu	$a0, $a0, 0
000c8468: jal	0
000c846c: addiu	$a1, $a1, 0x5fd8
000c8470: mul	$v1, $s4, $s5
000c8474: lui	$a0, 0xf
000c8478: addu	$v0, $v1, $s0
000c847c: addu	$v0, $a0, $v0
000c8480: lw	$v0, -0x7998($v0)
000c8484: andi	$v0, $v0, 0xc0
000c8488: beqz	$v0, 0xc84cc
000c848c: nop	
000c8490: lw	$v0, -0x298($s3)
000c8494: andi	$v0, $v0, 0x20
000c8498: beqz	$v0, 0xc84cc
000c849c: nop	
000c84a0: lbu	$v1, 5($s3)
000c84a4: lbu	$v0, 1($s3)
000c84a8: beqz	$v0, 0xc8510
000c84ac: sb	$v1, 4($s3)
000c84b0: lbu	$v0, 3($s3)
000c84b4: addiu	$a1, $zero, 1
000c84b8: sb	$a1, ($s3)
000c84bc: beqz	$v0, 0xc8510
000c84c0: sb	$v0, 2($s3)
000c84c4: j	0xc8510
000c84c8: sb	$a1, 4($s3)
000c84cc: lbu	$v0, 1($s3)
000c84d0: beqz	$v0, 0xc8514
000c84d4: lw	$v0, ($s6)
000c84d8: andi	$v0, $v0, 0x1000
000c84dc: beqz	$v0, 0xc8558
000c84e0: lui	$a1, 0
000c84e4: lui	$a2, 0
000c84e8: addiu	$a2, $a2, 0
000c84ec: lw	$v0, 0xb0($a2)
000c84f0: andi	$v0, $v0, 1
000c84f4: beqz	$v0, 0xc855c
000c84f8: move	$a0, $zero
000c84fc: lui	$a0, 0
000c8500: lui	$a1, 0
000c8504: addiu	$a0, $a0, 0
000c8508: jal	0
000c850c: addiu	$a1, $a1, 0x5fd8
000c8510: lw	$v0, ($s6)
000c8514: andi	$v0, $v0, 0x1000
000c8518: beqz	$v0, 0xc8554
000c851c: lui	$v1, 0
000c8520: addiu	$v1, $v1, 0
000c8524: lw	$v0, 0xb0($v1)
000c8528: andi	$v0, $v0, 1
000c852c: beqz	$v0, 0xc8554
000c8530: lui	$a0, 0
000c8534: lbu	$a3, 2($s3)
000c8538: lbu	$a2, ($s3)
000c853c: lbu	$v0, 4($s3)
000c8540: lui	$a1, 0
000c8544: addiu	$a0, $a0, 0
000c8548: addiu	$a1, $a1, 0x5fd8
000c854c: jal	0
000c8550: sw	$v0, 0x10($sp)
000c8554: lui	$a1, 0
000c8558: move	$a0, $zero
000c855c: jal	0
000c8560: addiu	$a1, $a1, 0
000c8564: addiu	$s4, $s4, 1
000c8568: addu	$s3, $s3, $s5
000c856c: beqz	$v0, 0xc8580
000c8570: lui	$a0, 0
000c8574: bne	$s4, $s7, 0xc83e4
000c8578: mul	$a3, $s4, $s5
000c857c: lui	$a0, 0
000c8580: addiu	$v0, $zero, 1
000c8584: addiu	$a0, $a0, 0
000c8588: move	$a1, $s2
000c858c: addiu	$a2, $zero, 0x20
000c8590: move	$a3, $s1
000c8594: jal	0
000c8598: sw	$v0, 0x10($sp)
000c859c: beqz	$v0, 0xc87b4
000c85a0: lui	$a0, 0
000c85a4: lui	$s7, 0
000c85a8: addiu	$a1, $s7, 0
000c85ac: jal	0
000c85b0: move	$a0, $s2
000c85b4: lui	$v1, 0xe
000c85b8: ori	$s3, $v1, 0x8a48
000c85bc: lui	$s5, 0xa
000c85c0: ori	$s5, $s5, 0x7d50
000c85c4: addiu	$s7, $s7, 0
000c85c8: addu	$s3, $s0, $s3
000c85cc: move	$s4, $zero
000c85d0: addiu	$fp, $zero, 2
000c85d4: j	0xc87a0
000c85d8: lui	$s6, 0
000c85dc: lui	$v1, 0xe
000c85e0: ori	$v1, $v1, 0x8a48
000c85e4: lui	$a0, 0xe
000c85e8: ori	$a0, $a0, 0x8640
000c85ec: addu	$a2, $a3, $v1
000c85f0: addu	$a2, $s0, $a2
000c85f4: addu	$a3, $a3, $a0
000c85f8: beqz	$a2, 0xc8608
000c85fc: addu	$a3, $s0, $a3
000c8600: bnez	$a3, 0xc8644
000c8604: move	$a0, $v0
000c8608: lui	$s3, 0
000c860c: lw	$v0, ($s3)
000c8610: andi	$v0, $v0, 0x1000
000c8614: beqz	$v0, 0xc88e0
000c8618: lui	$v0, 0
000c861c: lw	$v0, 0xb0($v0)
000c8620: andi	$v0, $v0, 1
000c8624: beqz	$v0, 0xc88e0
000c8628: lui	$a0, 0
000c862c: lui	$a1, 0
000c8630: addiu	$a0, $a0, 0
000c8634: jal	0
000c8638: addiu	$a1, $a1, 0x5fd8
000c863c: j	0xc88e4
000c8640: lw	$a1, 0x28($sp)
000c8644: move	$a1, $zero
000c8648: jal	0
000c864c: addiu	$a2, $zero, 0xa
000c8650: beqz	$v0, 0xc8660
000c8654: addiu	$a1, $zero, 1
000c8658: j	0xc8668
000c865c: sb	$a1, 3($s3)
000c8660: sb	$zero, 3($s3)
000c8664: sb	$zero, 2($s3)
000c8668: lw	$v0, ($s6)
000c866c: andi	$v0, $v0, 0x1000
000c8670: beqz	$v0, 0xc86ac
000c8674: mul	$v1, $s4, $s5
000c8678: lui	$a2, 0
000c867c: addiu	$a2, $a2, 0
000c8680: lw	$v0, 0xb0($a2)
000c8684: andi	$v0, $v0, 1
000c8688: beqz	$v0, 0xc86b0
000c868c: lui	$a0, 0xf
000c8690: lui	$a0, 0
000c8694: lui	$a1, 0
000c8698: lbu	$a2, 3($s3)
000c869c: addiu	$a0, $a0, 0
000c86a0: jal	0
000c86a4: addiu	$a1, $a1, 0x5fd8
000c86a8: mul	$v1, $s4, $s5
000c86ac: lui	$a0, 0xf
000c86b0: addu	$v0, $v1, $s0
000c86b4: addu	$v0, $a0, $v0
000c86b8: lw	$v0, -0x7998($v0)
000c86bc: andi	$v0, $v0, 0xc0
000c86c0: beqz	$v0, 0xc8704
000c86c4: nop	
000c86c8: lw	$v0, -0x298($s3)
000c86cc: andi	$v0, $v0, 0x20
000c86d0: beqz	$v0, 0xc8704
000c86d4: nop	
000c86d8: lbu	$v1, 5($s3)
000c86dc: lbu	$v0, 1($s3)
000c86e0: beqz	$v0, 0xc8744
000c86e4: sb	$v1, 4($s3)
000c86e8: lbu	$v0, 3($s3)
000c86ec: addiu	$a1, $zero, 1
000c86f0: sb	$a1, ($s3)
000c86f4: beqz	$v0, 0xc8744
000c86f8: sb	$v0, 2($s3)
000c86fc: j	0xc8744
000c8700: sb	$a1, 4($s3)
000c8704: lbu	$v0, 1($s3)
000c8708: beqz	$v0, 0xc8748
000c870c: lw	$v0, ($s6)
000c8710: andi	$v0, $v0, 0x1000
000c8714: beqz	$v0, 0xc8790
000c8718: move	$a0, $zero
000c871c: lui	$a2, 0
000c8720: addiu	$a2, $a2, 0
000c8724: lw	$v0, 0xb0($a2)
000c8728: andi	$v0, $v0, 1
000c872c: beqz	$v0, 0xc878c
000c8730: lui	$a0, 0
000c8734: lui	$a1, 0
000c8738: addiu	$a0, $a0, 0
000c873c: jal	0
000c8740: addiu	$a1, $a1, 0x5fd8
000c8744: lw	$v0, ($s6)
000c8748: andi	$v0, $v0, 0x1000
000c874c: beqz	$v0, 0xc8790
000c8750: move	$a0, $zero
000c8754: lui	$v1, 0
000c8758: addiu	$v1, $v1, 0
000c875c: lw	$v0, 0xb0($v1)
000c8760: andi	$v0, $v0, 1
000c8764: beqz	$v0, 0xc878c
000c8768: lui	$a0, 0
000c876c: lbu	$a3, 2($s3)
000c8770: lbu	$a2, ($s3)
000c8774: lbu	$v0, 4($s3)
000c8778: lui	$a1, 0
000c877c: addiu	$a0, $a0, 0
000c8780: addiu	$a1, $a1, 0x5fd8
000c8784: jal	0
000c8788: sw	$v0, 0x10($sp)
000c878c: move	$a0, $zero
000c8790: jal	0
000c8794: move	$a1, $s7
000c8798: addiu	$s4, $s4, 1
000c879c: addu	$s3, $s3, $s5
000c87a0: beqz	$v0, 0xc87b4
000c87a4: lui	$a0, 0
000c87a8: bne	$s4, $fp, 0xc85dc
000c87ac: mul	$a3, $s4, $s5
000c87b0: lui	$a0, 0
000c87b4: addiu	$v0, $zero, 1
000c87b8: addiu	$a0, $a0, 0
000c87bc: move	$a1, $s2
000c87c0: addiu	$a2, $zero, 0x20
000c87c4: move	$a3, $s1
000c87c8: jal	0
000c87cc: sw	$v0, 0x10($sp)
000c87d0: beqz	$v0, 0xc88e0
000c87d4: move	$a0, $s2
000c87d8: lui	$s7, 0
000c87dc: lui	$s6, 0xe
000c87e0: addiu	$a1, $s7, 0
000c87e4: ori	$s3, $s6, 0x8a4d
000c87e8: jal	0
000c87ec: lui	$s4, 0xa
000c87f0: addu	$s3, $s0, $s3
000c87f4: ori	$s4, $s4, 0x7d50
000c87f8: ori	$s6, $s6, 0x8a48
000c87fc: addiu	$s7, $s7, 0
000c8800: move	$s2, $zero
000c8804: addiu	$s5, $zero, 2
000c8808: j	0xc88d0
000c880c: lui	$fp, 0
000c8810: addu	$v1, $a0, $s6
000c8814: addu	$v1, $s0, $v1
000c8818: bnez	$v1, 0xc8860
000c881c: move	$a1, $zero
000c8820: lui	$s3, 0
000c8824: lw	$v0, ($s3)
000c8828: andi	$v0, $v0, 0x1000
000c882c: beqz	$v0, 0xc88e0
000c8830: lui	$v0, 0
000c8834: lw	$v0, 0xb0($v0)
000c8838: andi	$v0, $v0, 1
000c883c: beqz	$v0, 0xc88e0
000c8840: lui	$a0, 0
000c8844: lui	$a1, 0
000c8848: addiu	$a0, $a0, 0
000c884c: addiu	$a1, $a1, 0x5fd8
000c8850: jal	0
000c8854: move	$a2, $zero
000c8858: j	0xc88e4
000c885c: lw	$a1, 0x28($sp)
000c8860: move	$a0, $v0
000c8864: jal	0
000c8868: addiu	$a2, $zero, 0xa
000c886c: beqz	$v0, 0xc887c
000c8870: addiu	$a1, $zero, 1
000c8874: j	0xc8880
000c8878: sb	$a1, ($s3)
000c887c: sb	$zero, ($s3)
000c8880: lw	$v0, ($fp)
000c8884: andi	$v0, $v0, 0x1000
000c8888: beqz	$v0, 0xc88c0
000c888c: move	$a0, $zero
000c8890: lui	$a2, 0
000c8894: addiu	$a2, $a2, 0
000c8898: lw	$v0, 0xb0($a2)
000c889c: andi	$v0, $v0, 1
000c88a0: beqz	$v0, 0xc88bc
000c88a4: lui	$a0, 0
000c88a8: lui	$a1, 0
000c88ac: lbu	$a2, ($s3)
000c88b0: addiu	$a0, $a0, 0
000c88b4: jal	0
000c88b8: addiu	$a1, $a1, 0x5fd8
000c88bc: move	$a0, $zero
000c88c0: jal	0
000c88c4: move	$a1, $s7
000c88c8: addiu	$s2, $s2, 1
000c88cc: addu	$s3, $s3, $s4
000c88d0: beqz	$v0, 0xc88e0
000c88d4: nop	
000c88d8: bne	$s2, $s5, 0xc8810
000c88dc: mul	$a0, $s2, $s4
000c88e0: lw	$a1, 0x28($sp)
000c88e4: move	$a2, $s1
000c88e8: jal	0
000c88ec: move	$a0, $s0
000c88f0: lw	$a1, 0x28($sp)
000c88f4: move	$a0, $s0
000c88f8: jal	0
000c88fc: move	$a2, $s1
000c8900: lui	$a0, 0
000c8904: lw	$a1, 0x28($sp)
000c8908: addiu	$a0, $a0, 0
000c890c: addiu	$a2, $zero, 0xa
000c8910: move	$a3, $s1
000c8914: jal	0
000c8918: sw	$zero, 0x10($sp)
000c891c: beqz	$v0, 0xc8984
000c8920: lui	$a0, 0
000c8924: lw	$a0, 0x28($sp)
000c8928: move	$a1, $zero
000c892c: jal	0
000c8930: addiu	$a2, $zero, 0xa
000c8934: lui	$s3, 0
000c8938: move	$a0, $s0
000c893c: jal	0
000c8940: sltu	$a1, $zero, $v0
000c8944: lw	$v0, ($s3)
000c8948: andi	$v0, $v0, 0x1000
000c894c: beqz	$v0, 0xc8984
000c8950: lui	$a0, 0
000c8954: lui	$v0, 0
000c8958: lw	$v0, 0x1b0($v0)
000c895c: andi	$v0, $v0, 1
000c8960: beqz	$v0, 0xc8988
000c8964: lw	$a1, 0x28($sp)
000c8968: lui	$v0, 0x24
000c896c: addu	$v0, $s0, $v0
000c8970: lui	$a0, 0
000c8974: lbu	$a1, -0x7f00($v0)
000c8978: jal	0
000c897c: addiu	$a0, $a0, 0
000c8980: lui	$a0, 0
000c8984: lw	$a1, 0x28($sp)
000c8988: addiu	$a0, $a0, 0
000c898c: addiu	$a2, $zero, 0xa
000c8990: move	$a3, $s1
000c8994: jal	0
000c8998: sw	$zero, 0x10($sp)
000c899c: beqz	$v0, 0xc8a28
000c89a0: lui	$a0, 0
000c89a4: lw	$a0, 0x28($sp)
000c89a8: move	$a1, $zero
000c89ac: jal	0
000c89b0: addiu	$a2, $zero, 0xa
000c89b4: addiu	$v1, $zero, 1
000c89b8: beq	$v0, $v1, 0xc89c8
000c89bc: addiu	$v1, $zero, 2
000c89c0: bne	$v0, $v1, 0xc89d8
000c89c4: nop	
000c89c8: lui	$v1, 0x24
000c89cc: addu	$v1, $s0, $v1
000c89d0: j	0xc89e4
000c89d4: sb	$v0, -0x7eff($v1)
000c89d8: lui	$v0, 0x24
000c89dc: addu	$v0, $s0, $v0
000c89e0: sb	$zero, -0x7eff($v0)
000c89e4: lui	$s3, 0
000c89e8: lw	$v0, ($s3)
000c89ec: andi	$v0, $v0, 0x1000
000c89f0: beqz	$v0, 0xc8a28
000c89f4: lui	$a0, 0
000c89f8: lui	$v0, 0
000c89fc: lw	$v0, 0x1b0($v0)
000c8a00: andi	$v0, $v0, 1
000c8a04: beqz	$v0, 0xc8a2c
000c8a08: lw	$a1, 0x28($sp)
000c8a0c: lui	$v0, 0x24
000c8a10: addu	$v0, $s0, $v0
000c8a14: lui	$a0, 0
000c8a18: lbu	$a1, -0x7eff($v0)
000c8a1c: jal	0
000c8a20: addiu	$a0, $a0, 0
000c8a24: lui	$a0, 0
000c8a28: lw	$a1, 0x28($sp)
000c8a2c: addiu	$v0, $zero, 1
000c8a30: addiu	$a0, $a0, 0
000c8a34: addiu	$a2, $zero, 0x19
000c8a38: move	$a3, $s1
000c8a3c: jal	0
000c8a40: sw	$v0, 0x10($sp)
000c8a44: beqz	$v0, 0xc8aa8
000c8a48: lui	$a0, 0
000c8a4c: lw	$a0, 0x28($sp)
000c8a50: addiu	$a2, $zero, 0xa
000c8a54: jal	0
000c8a58: move	$a1, $zero
000c8a5c: lui	$v1, 0x24
000c8a60: addu	$v1, $s0, $v1
000c8a64: sltu	$a2, $zero, $v0
000c8a68: lui	$s3, 0
000c8a6c: sb	$a2, 0xaa7($v1)
000c8a70: lw	$v0, ($s3)
000c8a74: andi	$v0, $v0, 0x1000
000c8a78: beqz	$v0, 0xc8aa8
000c8a7c: lui	$a0, 0
000c8a80: lui	$v0, 0
000c8a84: lw	$v0, 0x30($v0)
000c8a88: andi	$v0, $v0, 1
000c8a8c: beqz	$v0, 0xc8aa8
000c8a90: lui	$a1, 0
000c8a94: lui	$a0, 0
000c8a98: addiu	$a0, $a0, 0
000c8a9c: jal	0
000c8aa0: addiu	$a1, $a1, 0x5fa0
000c8aa4: lui	$a0, 0
000c8aa8: lw	$a1, 0x28($sp)
000c8aac: addiu	$v0, $zero, 1
000c8ab0: addiu	$a0, $a0, 0
000c8ab4: addiu	$a2, $zero, 0x19
000c8ab8: move	$a3, $s1
000c8abc: jal	0
000c8ac0: sw	$v0, 0x10($sp)
000c8ac4: beqz	$v0, 0xc8b4c
000c8ac8: lw	$s2, 0x28($sp)
000c8acc: lw	$a0, 0x28($sp)
000c8ad0: move	$a1, $zero
000c8ad4: jal	0
000c8ad8: addiu	$a2, $zero, 0xa
000c8adc: sltiu	$v1, $v0, 0x1d
000c8ae0: bnez	$v1, 0xc8af0
000c8ae4: addiu	$v1, $v0, -0x18
000c8ae8: j	0xc8afc
000c8aec: move	$v0, $zero
000c8af0: sltiu	$v1, $v1, 2
000c8af4: bnez	$v1, 0xc8b00
000c8af8: move	$a2, $zero
000c8afc: andi	$a2, $v0, 0xff
000c8b00: lui	$v0, 0x24
000c8b04: addu	$v0, $s0, $v0
000c8b08: lui	$s3, 0
000c8b0c: sb	$a2, 0xaa8($v0)
000c8b10: lw	$v0, ($s3)
000c8b14: andi	$v0, $v0, 0x1000
000c8b18: beqz	$v0, 0xc8b4c
000c8b1c: lw	$s2, 0x28($sp)
000c8b20: lui	$v0, 0
000c8b24: lw	$v0, 0x30($v0)
000c8b28: andi	$v0, $v0, 1
000c8b2c: beqz	$v0, 0xc8b50
000c8b30: lui	$a0, 0
000c8b34: lui	$a0, 0
000c8b38: lui	$a1, 0
000c8b3c: addiu	$a0, $a0, 0
000c8b40: jal	0
000c8b44: addiu	$a1, $a1, 0x5fa0
000c8b48: lw	$s2, 0x28($sp)
000c8b4c: lui	$a0, 0
000c8b50: addiu	$s4, $zero, 1
000c8b54: addiu	$a0, $a0, 0
000c8b58: move	$a1, $s2
000c8b5c: addiu	$a2, $zero, 0x19
000c8b60: move	$a3, $s1
000c8b64: jal	0
000c8b68: sw	$s4, 0x10($sp)
000c8b6c: beqz	$v0, 0xc8c70
000c8b70: lui	$v0, 0x36
000c8b74: move	$a0, $s2
000c8b78: move	$a1, $zero
000c8b7c: jal	0
000c8b80: addiu	$a2, $zero, 0xa
000c8b84: lui	$a0, 0x36
000c8b88: andi	$s5, $v0, 0xff
000c8b8c: lui	$s3, 0
000c8b90: ori	$a0, $a0, 0xb088
000c8b94: addu	$a0, $s0, $a0
000c8b98: jal	0
000c8b9c: move	$a1, $s5
000c8ba0: lw	$v0, ($s3)
000c8ba4: andi	$v0, $v0, 0x1000
000c8ba8: beqz	$v0, 0xc8bec
000c8bac: lui	$s7, 0
000c8bb0: lui	$v0, 0
000c8bb4: lw	$v0, 0x1b0($v0)
000c8bb8: andi	$v0, $v0, 1
000c8bbc: beqz	$v0, 0xc8bec
000c8bc0: nop	
000c8bc4: beq	$s5, $s4, 0xc8bd4
000c8bc8: lui	$a1, 0
000c8bcc: j	0xc8bdc
000c8bd0: addiu	$a1, $a1, 0
000c8bd4: lui	$a1, 0
000c8bd8: addiu	$a1, $a1, 0
000c8bdc: lui	$a0, 0
000c8be0: jal	0
000c8be4: addiu	$a0, $a0, 0
000c8be8: lui	$s7, 0
000c8bec: addiu	$a1, $s7, 0
000c8bf0: jal	0
000c8bf4: move	$a0, $s2
000c8bf8: lui	$s4, 0x36
000c8bfc: lui	$s6, 0xd
000c8c00: move	$fp, $v0
000c8c04: addu	$s4, $s0, $s4
000c8c08: ori	$s6, $s6, 0x1db8
000c8c0c: addiu	$s7, $s7, 0
000c8c10: move	$s3, $zero
000c8c14: j	0xc8c50
000c8c18: addiu	$s5, $zero, 0x1688
000c8c1c: addiu	$a2, $zero, 0xa
000c8c20: jal	0
000c8c24: move	$a1, $zero
000c8c28: mul	$v1, $s3, $s5
000c8c2c: andi	$a1, $v0, 0xff
000c8c30: addiu	$s3, $s3, 1
000c8c34: addu	$a0, $v1, $s6
000c8c38: jal	0
000c8c3c: addu	$a0, $s0, $a0
000c8c40: move	$a0, $zero
000c8c44: jal	0
000c8c48: move	$a1, $s7
000c8c4c: move	$fp, $v0
000c8c50: beqz	$fp, 0xc8c70
000c8c54: lui	$v0, 0x36
000c8c58: jal	0
000c8c5c: lw	$a0, 0x6b54($s4)
000c8c60: slt	$v0, $s3, $v0
000c8c64: bnez	$v0, 0xc8c1c
000c8c68: move	$a0, $fp
000c8c6c: lui	$v0, 0x36
000c8c70: addu	$v0, $s0, $v0
000c8c74: jal	0
000c8c78: lw	$a0, 0x6b54($v0)
000c8c7c: lui	$a0, 0
000c8c80: move	$s3, $v0
000c8c84: addiu	$a0, $a0, 0
000c8c88: addiu	$v0, $zero, 1
000c8c8c: move	$a1, $s2
000c8c90: addiu	$a2, $zero, 0x80
000c8c94: move	$a3, $s1
000c8c98: jal	0
000c8c9c: sw	$v0, 0x10($sp)
000c8ca0: beqz	$v0, 0xc8d7c
000c8ca4: lui	$a0, 0
000c8ca8: lui	$s7, 0
000c8cac: addiu	$a1, $s7, 0
000c8cb0: jal	0
000c8cb4: move	$a0, $s2
000c8cb8: addiu	$s7, $s7, 0
000c8cbc: move	$s4, $zero
000c8cc0: j	0xc8d10
000c8cc4: move	$s5, $zero
000c8cc8: move	$a1, $zero
000c8ccc: jal	0
000c8cd0: addiu	$a2, $zero, 0xa
000c8cd4: move	$a0, $s0
000c8cd8: andi	$a1, $s4, 0xff
000c8cdc: jal	0xbe7c0
000c8ce0: andi	$s5, $v0, 0xff
000c8ce4: beqz	$v0, 0xc8d00
000c8ce8: move	$a1, $s5
000c8cec: lbu	$v1, 0x89($s3)
000c8cf0: sltu	$a0, $v1, $s5
000c8cf4: movn	$a1, $v1, $a0
000c8cf8: jal	0
000c8cfc: move	$a0, $v0
000c8d00: move	$a0, $zero
000c8d04: jal	0
000c8d08: move	$a1, $s7
000c8d0c: addiu	$s4, $s4, 1
000c8d10: bnez	$v0, 0xc8cc8
000c8d14: move	$a0, $v0
000c8d18: lui	$s6, 0xd
000c8d1c: addu	$s6, $s0, $s6
000c8d20: lbu	$v0, 0x1db2($s6)
000c8d24: sltiu	$v1, $v0, 2
000c8d28: bnez	$v1, 0xc8d78
000c8d2c: slt	$v0, $s4, $v0
000c8d30: bnez	$v0, 0xc8d70
000c8d34: lui	$a0, 0
000c8d38: j	0xc8d80
000c8d3c: addiu	$v0, $zero, 1
000c8d40: jal	0xbe7c0
000c8d44: andi	$a1, $s4, 0xff
000c8d48: beqz	$v0, 0xc8d64
000c8d4c: move	$a0, $v0
000c8d50: lbu	$v1, 0x89($s3)
000c8d54: sltu	$a1, $v1, $s5
000c8d58: movz	$v1, $s5, $a1
000c8d5c: jal	0
000c8d60: move	$a1, $v1
000c8d64: lbu	$v0, 0x1db2($s6)
000c8d68: addiu	$s4, $s4, 1
000c8d6c: slt	$v0, $s4, $v0
000c8d70: bnez	$v0, 0xc8d40
000c8d74: move	$a0, $s0
000c8d78: lui	$a0, 0
000c8d7c: addiu	$v0, $zero, 1
000c8d80: addiu	$a0, $a0, 0
000c8d84: move	$a1, $s2
000c8d88: addiu	$a2, $zero, 0xa
000c8d8c: move	$a3, $s1
000c8d90: jal	0
000c8d94: sw	$v0, 0x10($sp)
000c8d98: beqz	$v0, 0xc8e74
000c8d9c: lui	$a0, 0
000c8da0: lui	$s7, 0
000c8da4: addiu	$a1, $s7, 0
000c8da8: jal	0
000c8dac: move	$a0, $s2
000c8db0: addiu	$s7, $s7, 0
000c8db4: move	$s4, $zero
000c8db8: j	0xc8e08
000c8dbc: move	$s5, $zero
000c8dc0: move	$a1, $zero
000c8dc4: jal	0
000c8dc8: addiu	$a2, $zero, 0xa
000c8dcc: move	$a0, $s0
000c8dd0: andi	$a1, $s4, 0xff
000c8dd4: jal	0xbe7c0
000c8dd8: andi	$s5, $v0, 0xff
000c8ddc: beqz	$v0, 0xc8df8
000c8de0: move	$a1, $s5
000c8de4: lbu	$v1, 0x89($s3)
000c8de8: sltu	$a0, $v1, $s5
000c8dec: movn	$a1, $v1, $a0
000c8df0: jal	0
000c8df4: move	$a0, $v0
000c8df8: move	$a0, $zero
000c8dfc: jal	0
000c8e00: move	$a1, $s7
000c8e04: addiu	$s4, $s4, 1
000c8e08: bnez	$v0, 0xc8dc0
000c8e0c: move	$a0, $v0
000c8e10: lui	$s6, 0xd
000c8e14: addu	$s6, $s0, $s6
000c8e18: lbu	$v0, 0x1db2($s6)
000c8e1c: sltiu	$v1, $v0, 2
000c8e20: bnez	$v1, 0xc8e70
000c8e24: slt	$v0, $s4, $v0
000c8e28: bnez	$v0, 0xc8e68
000c8e2c: lui	$a0, 0
000c8e30: j	0xc8e78
000c8e34: addiu	$v0, $zero, 1
000c8e38: jal	0xbe7c0
000c8e3c: andi	$a1, $s4, 0xff
000c8e40: beqz	$v0, 0xc8e5c
000c8e44: move	$a0, $v0
000c8e48: lbu	$v1, 0x89($s3)
000c8e4c: sltu	$a1, $v1, $s5
000c8e50: movz	$v1, $s5, $a1
000c8e54: jal	0
000c8e58: move	$a1, $v1
000c8e5c: lbu	$v0, 0x1db2($s6)
000c8e60: addiu	$s4, $s4, 1
000c8e64: slt	$v0, $s4, $v0
000c8e68: bnez	$v0, 0xc8e38
000c8e6c: move	$a0, $s0
000c8e70: lui	$a0, 0
000c8e74: addiu	$v0, $zero, 1
000c8e78: addiu	$a0, $a0, 0
000c8e7c: move	$a1, $s2
000c8e80: addiu	$a2, $zero, 0x80
000c8e84: move	$a3, $s1
000c8e88: jal	0
000c8e8c: sw	$v0, 0x10($sp)
000c8e90: beqz	$v0, 0xc8efc
000c8e94: lui	$a0, 0
000c8e98: lui	$s7, 0
000c8e9c: addiu	$a1, $s7, 0
000c8ea0: jal	0
000c8ea4: move	$a0, $s2
000c8ea8: addiu	$s7, $s7, 0
000c8eac: j	0xc8ef0
000c8eb0: move	$s3, $zero
000c8eb4: move	$a1, $zero
000c8eb8: jal	0
000c8ebc: addiu	$a2, $zero, 0xa
000c8ec0: move	$a0, $s0
000c8ec4: andi	$a1, $s3, 0xff
000c8ec8: jal	0xbe7c0
000c8ecc: move	$s4, $v0
000c8ed0: beqz	$v0, 0xc8ee0
000c8ed4: move	$a0, $v0
000c8ed8: jal	0
000c8edc: andi	$a1, $s4, 0xff
000c8ee0: move	$a0, $zero
000c8ee4: jal	0
000c8ee8: move	$a1, $s7
000c8eec: addiu	$s3, $s3, 1
000c8ef0: bnez	$v0, 0xc8eb4
000c8ef4: move	$a0, $v0
000c8ef8: lui	$a0, 0
000c8efc: addiu	$a0, $a0, 0
000c8f00: move	$a1, $s2
000c8f04: addiu	$a2, $zero, 0x80
000c8f08: move	$a3, $s1
000c8f0c: jal	0
000c8f10: sw	$zero, 0x10($sp)
000c8f14: beqz	$v0, 0xc8fd0
000c8f18: lui	$a0, 0
000c8f1c: lui	$s7, 0
000c8f20: addiu	$a1, $s7, 0
000c8f24: move	$a0, $s2
000c8f28: lui	$s5, 0
000c8f2c: lui	$fp, 0
000c8f30: jal	0
000c8f34: lui	$s6, 0
000c8f38: addiu	$s5, $s5, 0
000c8f3c: addiu	$fp, $fp, 0
000c8f40: addiu	$s6, $s6, 0
000c8f44: addiu	$s7, $s7, 0
000c8f48: move	$s3, $zero
000c8f4c: j	0xc8fc4
000c8f50: lui	$s4, 0
000c8f54: move	$a1, $zero
000c8f58: jal	0
000c8f5c: addiu	$a2, $zero, 0xa
000c8f60: lw	$v1, ($s4)
000c8f64: andi	$v0, $v0, 0xff
000c8f68: andi	$v1, $v1, 0x1000
000c8f6c: beqz	$v1, 0xc8f98
000c8f70: sw	$v0, 0x48($sp)
000c8f74: lw	$v0, 0x1b0($s5)
000c8f78: andi	$v0, $v0, 1
000c8f7c: beqz	$v0, 0xc8f98
000c8f80: lw	$a0, 0x48($sp)
000c8f84: move	$a1, $s6
000c8f88: movn	$a1, $fp, $a0
000c8f8c: lui	$a0, 0
000c8f90: jal	0
000c8f94: addiu	$a0, $a0, 0
000c8f98: move	$a0, $s0
000c8f9c: jal	0xbe7c0
000c8fa0: andi	$a1, $s3, 0xff
000c8fa4: beqz	$v0, 0xc8fb4
000c8fa8: lw	$a1, 0x48($sp)
000c8fac: jal	0
000c8fb0: move	$a0, $v0
000c8fb4: move	$a0, $zero
000c8fb8: jal	0
000c8fbc: move	$a1, $s7
000c8fc0: addiu	$s3, $s3, 1
000c8fc4: bnez	$v0, 0xc8f54
000c8fc8: move	$a0, $v0
000c8fcc: lui	$a0, 0
000c8fd0: addiu	$a0, $a0, 0
000c8fd4: move	$a1, $s2
000c8fd8: addiu	$a2, $zero, 0x80
000c8fdc: move	$a3, $s1
000c8fe0: jal	0
000c8fe4: sw	$zero, 0x10($sp)
000c8fe8: beqz	$v0, 0xc90ac
000c8fec: lui	$a0, 0
000c8ff0: lui	$s7, 0
000c8ff4: addiu	$a1, $s7, 0
000c8ff8: move	$a0, $s2
000c8ffc: lui	$s5, 0
000c9000: jal	0
000c9004: lui	$fp, 0
000c9008: addiu	$s5, $s5, 0
000c900c: addiu	$fp, $fp, 0
000c9010: addiu	$s7, $s7, 0
000c9014: move	$s3, $zero
000c9018: lui	$s4, 0
000c901c: j	0xc90a0
000c9020: addiu	$s6, $zero, 1
000c9024: move	$a1, $zero
000c9028: jal	0
000c902c: addiu	$a2, $zero, 0xa
000c9030: lw	$v1, ($s4)
000c9034: andi	$v0, $v0, 0xff
000c9038: andi	$v1, $v1, 0x1000
000c903c: beqz	$v1, 0xc9074
000c9040: sw	$v0, 0x48($sp)
000c9044: lw	$v0, 0x1b0($s5)
000c9048: andi	$v0, $v0, 1
000c904c: beqz	$v0, 0xc9074
000c9050: lw	$a2, 0x48($sp)
000c9054: lui	$v0, 0
000c9058: xor	$a1, $a2, $s6
000c905c: addiu	$v0, $v0, 0
000c9060: movn	$v0, $fp, $a1
000c9064: lui	$a0, 0
000c9068: move	$a1, $v0
000c906c: jal	0
000c9070: addiu	$a0, $a0, 0
000c9074: move	$a0, $s0
000c9078: jal	0xbe7c0
000c907c: andi	$a1, $s3, 0xff
000c9080: beqz	$v0, 0xc9090
000c9084: lw	$a1, 0x48($sp)
000c9088: jal	0
000c908c: move	$a0, $v0
000c9090: move	$a0, $zero
000c9094: jal	0
000c9098: move	$a1, $s7
000c909c: addiu	$s3, $s3, 1
000c90a0: bnez	$v0, 0xc9024
000c90a4: move	$a0, $v0
000c90a8: lui	$a0, 0
000c90ac: addiu	$v0, $zero, 1
000c90b0: addiu	$a0, $a0, 0
000c90b4: move	$a1, $s2
000c90b8: addiu	$a2, $zero, 0x80
000c90bc: move	$a3, $s1
000c90c0: jal	0
000c90c4: sw	$v0, 0x10($sp)
000c90c8: beqz	$v0, 0xc9134
000c90cc: lui	$a0, 0
000c90d0: lui	$s7, 0
000c90d4: addiu	$a1, $s7, 0
000c90d8: jal	0
000c90dc: move	$a0, $s2
000c90e0: addiu	$s7, $s7, 0
000c90e4: j	0xc9128
000c90e8: move	$s3, $zero
000c90ec: move	$a1, $zero
000c90f0: jal	0
000c90f4: addiu	$a2, $zero, 0xa
000c90f8: move	$a0, $s0
000c90fc: andi	$a1, $s3, 0xff
000c9100: jal	0xbe7c0
000c9104: move	$s4, $v0
000c9108: beqz	$v0, 0xc9118
000c910c: move	$a0, $v0
000c9110: jal	0
000c9114: andi	$a1, $s4, 0xff
000c9118: move	$a0, $zero
000c911c: jal	0
000c9120: move	$a1, $s7
000c9124: addiu	$s3, $s3, 1
000c9128: bnez	$v0, 0xc90ec
000c912c: move	$a0, $v0
000c9130: lui	$a0, 0
000c9134: addiu	$v0, $zero, 1
000c9138: addiu	$a0, $a0, 0
000c913c: move	$a1, $s2
000c9140: addiu	$a2, $zero, 0x80
000c9144: move	$a3, $s1
000c9148: jal	0
000c914c: sw	$v0, 0x10($sp)
000c9150: beqz	$v0, 0xc91bc
000c9154: lui	$a0, 0
000c9158: lui	$s7, 0
000c915c: addiu	$a1, $s7, 0
000c9160: jal	0
000c9164: move	$a0, $s2
000c9168: addiu	$s7, $s7, 0
000c916c: j	0xc91b0
000c9170: move	$s3, $zero
000c9174: move	$a1, $zero
000c9178: jal	0
000c917c: addiu	$a2, $zero, 0xa
000c9180: move	$a0, $s0
000c9184: andi	$a1, $s3, 0xff
000c9188: jal	0xbe7c0
000c918c: move	$s4, $v0
000c9190: beqz	$v0, 0xc91a0
000c9194: move	$a0, $v0
000c9198: jal	0
000c919c: andi	$a1, $s4, 0xff
000c91a0: move	$a0, $zero
000c91a4: jal	0
000c91a8: move	$a1, $s7
000c91ac: addiu	$s3, $s3, 1
000c91b0: bnez	$v0, 0xc9174
000c91b4: move	$a0, $v0
000c91b8: lui	$a0, 0
000c91bc: addiu	$v0, $zero, 1
000c91c0: addiu	$a0, $a0, 0
000c91c4: move	$a1, $s2
000c91c8: addiu	$a2, $zero, 0x80
000c91cc: move	$a3, $s1
000c91d0: jal	0
000c91d4: sw	$v0, 0x10($sp)
000c91d8: beqz	$v0, 0xc929c
000c91dc: lui	$a0, 0
000c91e0: lui	$s7, 0
000c91e4: addiu	$a1, $s7, 0
000c91e8: move	$a0, $s2
000c91ec: lui	$s6, 0
000c91f0: jal	0
000c91f4: lui	$fp, 0
000c91f8: addiu	$s6, $s6, 0
000c91fc: addiu	$fp, $fp, 0
000c9200: addiu	$s7, $s7, 0
000c9204: move	$s3, $zero
000c9208: addiu	$s5, $zero, 4
000c920c: j	0xc9290
000c9210: lui	$s4, 0
000c9214: move	$a1, $zero
000c9218: jal	0
000c921c: addiu	$a2, $zero, 0xa
000c9220: lw	$a0, ($s4)
000c9224: andi	$v1, $v0, 0xff
000c9228: sltiu	$v0, $v1, 8
000c922c: andi	$a0, $a0, 0x1000
000c9230: beqz	$a0, 0xc925c
000c9234: movz	$v1, $s5, $v0
000c9238: lw	$v0, 0x1b0($s6)
000c923c: andi	$v0, $v0, 1
000c9240: beqz	$v0, 0xc9260
000c9244: move	$a0, $s0
000c9248: move	$a1, $v1
000c924c: move	$a0, $fp
000c9250: jal	0
000c9254: sw	$v1, 0x60($sp)
000c9258: lw	$v1, 0x60($sp)
000c925c: move	$a0, $s0
000c9260: andi	$a1, $s3, 0xff
000c9264: jal	0xbe7c0
000c9268: sw	$v1, 0x60($sp)
000c926c: beqz	$v0, 0xc9280
000c9270: lw	$v1, 0x60($sp)
000c9274: move	$a0, $v0
000c9278: jal	0
000c927c: move	$a1, $v1
000c9280: move	$a0, $zero
000c9284: jal	0
000c9288: move	$a1, $s7
000c928c: addiu	$s3, $s3, 1
000c9290: bnez	$v0, 0xc9214
000c9294: move	$a0, $s2
000c9298: lui	$a0, 0
000c929c: addiu	$a0, $a0, 0
000c92a0: move	$a1, $s2
000c92a4: addiu	$a2, $zero, 0x80
000c92a8: move	$a3, $s1
000c92ac: jal	0
000c92b0: sw	$zero, 0x10($sp)
000c92b4: beqz	$v0, 0xc935c
000c92b8: lui	$a0, 0
000c92bc: lui	$s7, 0
000c92c0: addiu	$a1, $s7, 0
000c92c4: move	$a0, $s2
000c92c8: lui	$s5, 0
000c92cc: jal	0
000c92d0: lui	$s6, 0
000c92d4: addiu	$s5, $s5, 0
000c92d8: addiu	$s6, $s6, 0
000c92dc: addiu	$s7, $s7, 0
000c92e0: move	$s3, $zero
000c92e4: j	0xc9350
000c92e8: lui	$s4, 0
000c92ec: move	$a1, $zero
000c92f0: jal	0
000c92f4: addiu	$a2, $zero, 0xa
000c92f8: lw	$v1, ($s4)
000c92fc: andi	$v1, $v1, 0x1000
000c9300: beqz	$v1, 0xc9324
000c9304: andi	$fp, $v0, 0xff
000c9308: lw	$v0, 0x1b0($s5)
000c930c: andi	$v0, $v0, 1
000c9310: beqz	$v0, 0xc9328
000c9314: move	$a0, $s0
000c9318: move	$a0, $s6
000c931c: jal	0
000c9320: move	$a1, $fp
000c9324: move	$a0, $s0
000c9328: jal	0xbe7c0
000c932c: andi	$a1, $s3, 0xff
000c9330: beqz	$v0, 0xc9340
000c9334: move	$a0, $v0
000c9338: jal	0
000c933c: move	$a1, $fp
000c9340: move	$a0, $zero
000c9344: jal	0
000c9348: move	$a1, $s7
000c934c: addiu	$s3, $s3, 1
000c9350: bnez	$v0, 0xc92ec
000c9354: move	$a0, $v0
000c9358: lui	$a0, 0
000c935c: addiu	$v0, $zero, 1
000c9360: addiu	$a0, $a0, 0
000c9364: move	$a1, $s2
000c9368: addiu	$a2, $zero, 0x19
000c936c: move	$a3, $s1
000c9370: jal	0
000c9374: sw	$v0, 0x10($sp)
000c9378: beqz	$v0, 0xc93e4
000c937c: lui	$a0, 0
000c9380: lui	$s7, 0
000c9384: addiu	$a1, $s7, 0
000c9388: jal	0
000c938c: move	$a0, $s2
000c9390: addiu	$s7, $s7, 0
000c9394: j	0xc93d8
000c9398: move	$s3, $zero
000c939c: move	$a0, $s2
000c93a0: jal	0
000c93a4: addiu	$a2, $zero, 0xa
000c93a8: move	$a0, $s0
000c93ac: andi	$a1, $s3, 0xff
000c93b0: jal	0xbe7c0
000c93b4: move	$s4, $v0
000c93b8: beqz	$v0, 0xc93c8
000c93bc: move	$a0, $v0
000c93c0: jal	0
000c93c4: andi	$a1, $s4, 0xff
000c93c8: move	$a0, $zero
000c93cc: jal	0
000c93d0: move	$a1, $s7
000c93d4: addiu	$s3, $s3, 1
000c93d8: bnez	$v0, 0xc939c
000c93dc: move	$a1, $zero
000c93e0: lui	$a0, 0
000c93e4: addiu	$v0, $zero, 1
000c93e8: addiu	$a0, $a0, 0
000c93ec: move	$a1, $s2
000c93f0: addiu	$a2, $zero, 0x19
000c93f4: move	$a3, $s1
000c93f8: jal	0
000c93fc: sw	$v0, 0x10($sp)
000c9400: beqz	$v0, 0xc9584
000c9404: lui	$a0, 0
000c9408: lui	$s7, 0
000c940c: lui	$s3, 0xd
000c9410: move	$a0, $s2
000c9414: jal	0
000c9418: addiu	$a1, $s7, 0
000c941c: ori	$v1, $s3, 0x1dd0
000c9420: addu	$v1, $s0, $v1
000c9424: lui	$s4, 0x24
000c9428: ori	$s6, $s3, 0x1db8
000c942c: sw	$v1, 0x50($sp)
000c9430: addu	$s4, $s0, $s4
000c9434: move	$fp, $zero
000c9438: addu	$s3, $s0, $s3
000c943c: j	0xc9578
000c9440: addiu	$s5, $zero, 0x1688
000c9444: beq	$fp, $v1, 0xc9580
000c9448: move	$a0, $s2
000c944c: move	$a1, $zero
000c9450: jal	0
000c9454: addiu	$a2, $zero, 0xa
000c9458: lui	$a0, 0
000c945c: andi	$v0, $v0, 0xff
000c9460: lw	$v1, ($a0)
000c9464: andi	$v1, $v1, 0x1000
000c9468: beqz	$v1, 0xc9498
000c946c: sw	$v0, 0x48($sp)
000c9470: lui	$a1, 0
000c9474: addiu	$a1, $a1, 0
000c9478: lw	$v0, 0x1b0($a1)
000c947c: andi	$v0, $v0, 1
000c9480: beqz	$v0, 0xc949c
000c9484: andi	$v0, $fp, 0xff
000c9488: lui	$a0, 0
000c948c: lw	$a1, 0x48($sp)
000c9490: jal	0
000c9494: addiu	$a0, $a0, 0
000c9498: andi	$v0, $fp, 0xff
000c949c: lw	$a2, 0x50($sp)
000c94a0: move	$v1, $zero
000c94a4: j	0xc955c
000c94a8: sw	$v0, 0x4c($sp)
000c94ac: lbu	$v0, 0x6c4($s4)
000c94b0: beqz	$v0, 0xc9534
000c94b4: mul	$v0, $v1, $s5
000c94b8: move	$a0, $s0
000c94bc: sw	$v1, 0x60($sp)
000c94c0: jal	0
000c94c4: sw	$a2, 0x58($sp)
000c94c8: lw	$v1, 0x60($sp)
000c94cc: beqz	$v0, 0xc94f4
000c94d0: lw	$a2, 0x58($sp)
000c94d4: lw	$a0, 0x4c($sp)
000c94d8: beqz	$a0, 0xc9524
000c94dc: lw	$a1, 0x4c($sp)
000c94e0: addiu	$v0, $zero, 1
000c94e4: bne	$a1, $v0, 0xc9554
000c94e8: nop	
000c94ec: j	0xc9504
000c94f0: lbu	$v0, ($a2)
000c94f4: lw	$a0, 0x4c($sp)
000c94f8: bnez	$a0, 0xc9518
000c94fc: lw	$a1, 0x4c($sp)
000c9500: lbu	$v0, ($a2)
000c9504: andi	$v0, $v0, 0xe
000c9508: bnez	$v0, 0xc9534
000c950c: mul	$v0, $v1, $s5
000c9510: j	0xc9558
000c9514: addiu	$v1, $v1, 1
000c9518: addiu	$v0, $zero, 1
000c951c: bne	$a1, $v0, 0xc9554
000c9520: nop	
000c9524: lbu	$v0, ($a2)
000c9528: andi	$v0, $v0, 0x31
000c952c: beqz	$v0, 0xc9554
000c9530: mul	$v0, $v1, $s5
000c9534: lw	$a1, 0x48($sp)
000c9538: sw	$v1, 0x60($sp)
000c953c: sw	$a2, 0x58($sp)
000c9540: addu	$a0, $v0, $s6
000c9544: jal	0
000c9548: addu	$a0, $s0, $a0
000c954c: lw	$a2, 0x58($sp)
000c9550: lw	$v1, 0x60($sp)
000c9554: addiu	$v1, $v1, 1
000c9558: addiu	$a2, $a2, 0x1688
000c955c: lbu	$v0, 0x1db2($s3)
000c9560: slt	$v0, $v1, $v0
000c9564: bnez	$v0, 0xc94ac
000c9568: move	$a0, $zero
000c956c: jal	0
000c9570: addiu	$a1, $s7, 0
000c9574: addiu	$fp, $fp, 1
000c9578: bnez	$v0, 0xc9444
000c957c: addiu	$v1, $zero, 3
000c9580: lui	$a0, 0
000c9584: addiu	$s3, $zero, 1
000c9588: addiu	$a0, $a0, 0
000c958c: move	$a1, $s2
000c9590: addiu	$a2, $zero, 0x19
000c9594: move	$a3, $s1
000c9598: jal	0
000c959c: sw	$s3, 0x10($sp)
000c95a0: beqz	$v0, 0xc9624
000c95a4: lui	$a0, 0
000c95a8: move	$a0, $s2
000c95ac: move	$a1, $zero
000c95b0: jal	0
000c95b4: addiu	$a2, $zero, 0xa
000c95b8: bnez	$v0, 0xc95cc
000c95bc: lui	$v1, 0x24
000c95c0: addu	$v1, $s0, $v1
000c95c4: j	0xc95d4
000c95c8: sb	$zero, 0xaaa($v1)
000c95cc: addu	$v1, $s0, $v1
000c95d0: sb	$s3, 0xaaa($v1)
000c95d4: lui	$s3, 0
000c95d8: lw	$v1, ($s3)
000c95dc: andi	$v1, $v1, 0x1000
000c95e0: beqz	$v1, 0xc9624
000c95e4: lui	$a0, 0
000c95e8: lui	$v1, 0
000c95ec: lw	$v1, 0x1b0($v1)
000c95f0: andi	$v1, $v1, 1
000c95f4: beqz	$v1, 0xc9628
000c95f8: addiu	$s3, $zero, 1
000c95fc: beqz	$v0, 0xc960c
000c9600: lui	$a1, 0
000c9604: j	0xc9614
000c9608: addiu	$a1, $a1, 0
000c960c: lui	$a1, 0
000c9610: addiu	$a1, $a1, 0
000c9614: lui	$a0, 0
000c9618: jal	0
000c961c: addiu	$a0, $a0, 0
000c9620: lui	$a0, 0
000c9624: addiu	$s3, $zero, 1
000c9628: addiu	$a0, $a0, 0
000c962c: move	$a1, $s2
000c9630: addiu	$a2, $zero, 0x19
000c9634: move	$a3, $s1
000c9638: jal	0
000c963c: sw	$s3, 0x10($sp)
000c9640: beqz	$v0, 0xc9704
000c9644: lui	$a0, 0
000c9648: move	$a0, $s2
000c964c: move	$a1, $zero
000c9650: jal	0
000c9654: addiu	$a2, $zero, 0xa
000c9658: bnez	$v0, 0xc9680
000c965c: lui	$v1, 0x24
000c9660: addu	$v1, $s0, $v1
000c9664: addiu	$a1, $zero, 2
000c9668: lw	$a0, 0x6bc($v1)
000c966c: move	$a2, $zero
000c9670: ins	$a0, $zero, 0x10, 1
000c9674: ins	$a0, $a1, 0x11, 2
000c9678: j	0xc9698
000c967c: sw	$a0, 0x6bc($v1)
000c9680: addu	$v1, $s0, $v1
000c9684: addiu	$a2, $zero, 1
000c9688: lw	$a0, 0x6bc($v1)
000c968c: ins	$a0, $s3, 0x10, 1
000c9690: ins	$a0, $s3, 0x11, 2
000c9694: sw	$a0, 0x6bc($v1)
000c9698: lui	$v1, 0x24
000c969c: addu	$v1, $s0, $v1
000c96a0: lui	$s3, 0
000c96a4: lw	$a0, 0x6c0($v1)
000c96a8: lw	$a1, 0x6bc($v1)
000c96ac: ins	$a0, $a2, 0x10, 1
000c96b0: ext	$a1, $a1, 0x11, 2
000c96b4: ins	$a0, $a1, 0x11, 2
000c96b8: sw	$a0, 0x6c0($v1)
000c96bc: lw	$v1, ($s3)
000c96c0: andi	$v1, $v1, 0x1000
000c96c4: beqz	$v1, 0xc9700
000c96c8: lui	$v1, 0
000c96cc: lw	$v1, 0x1b0($v1)
000c96d0: andi	$v1, $v1, 1
000c96d4: beqz	$v1, 0xc9700
000c96d8: nop	
000c96dc: beqz	$v0, 0xc96ec
000c96e0: lui	$a1, 0
000c96e4: j	0xc96f4
000c96e8: addiu	$a1, $a1, 0
000c96ec: lui	$a1, 0
000c96f0: addiu	$a1, $a1, 0
000c96f4: lui	$a0, 0
000c96f8: jal	0
000c96fc: addiu	$a0, $a0, 0
000c9700: lui	$a0, 0
000c9704: addiu	$s3, $zero, 1
000c9708: addiu	$a0, $a0, 0
000c970c: move	$a1, $s2
000c9710: addiu	$a2, $zero, 0x19
000c9714: move	$a3, $s1
000c9718: jal	0
000c971c: sw	$s3, 0x10($sp)
000c9720: beqz	$v0, 0xc97c4
000c9724: lui	$a0, 0
000c9728: move	$a0, $s2
000c972c: move	$a1, $zero
000c9730: jal	0
000c9734: addiu	$a2, $zero, 0xa
000c9738: beqz	$v0, 0xc9768
000c973c: move	$s4, $v0
000c9740: lui	$v0, 0x36
000c9744: addu	$v0, $s0, $v0
000c9748: jal	0
000c974c: lw	$a0, 0x6b54($v0)
000c9750: andi	$v0, $v0, 0x4000
000c9754: beqz	$v0, 0xc976c
000c9758: lui	$v0, 0x24
000c975c: addu	$v0, $s0, $v0
000c9760: j	0xc9774
000c9764: sb	$s3, 0x6f5($v0)
000c9768: lui	$v0, 0x24
000c976c: addu	$v0, $s0, $v0
000c9770: sb	$zero, 0x6f5($v0)
000c9774: lui	$s3, 0
000c9778: lw	$v0, ($s3)
000c977c: andi	$v0, $v0, 0x1000
000c9780: beqz	$v0, 0xc97c4
000c9784: lui	$a0, 0
000c9788: lui	$v0, 0
000c978c: lw	$v0, 0x1b0($v0)
000c9790: andi	$v0, $v0, 1
000c9794: beqz	$v0, 0xc97c8
000c9798: addiu	$v0, $zero, 1
000c979c: beqz	$s4, 0xc97ac
000c97a0: lui	$a1, 0
000c97a4: j	0xc97b4
000c97a8: addiu	$a1, $a1, 0
000c97ac: lui	$a1, 0
000c97b0: addiu	$a1, $a1, 0
000c97b4: lui	$a0, 0
000c97b8: jal	0
000c97bc: addiu	$a0, $a0, 0
000c97c0: lui	$a0, 0
000c97c4: addiu	$v0, $zero, 1
000c97c8: addiu	$a0, $a0, 0
000c97cc: move	$a1, $s2
000c97d0: addiu	$a2, $zero, 0x19
000c97d4: move	$a3, $s1
000c97d8: jal	0
000c97dc: sw	$v0, 0x10($sp)
000c97e0: beqz	$v0, 0xc9928
000c97e4: lui	$a0, 0
000c97e8: lui	$v0, 0x36
000c97ec: addu	$v0, $s0, $v0
000c97f0: jal	0
000c97f4: lw	$a0, 0x6b54($v0)
000c97f8: move	$a0, $s2
000c97fc: move	$a1, $zero
000c9800: addiu	$a2, $zero, 0xa
000c9804: jal	0
000c9808: move	$s4, $v0
000c980c: addiu	$v1, $v0, -1
000c9810: sltiu	$v1, $v1, 0x40
000c9814: beqz	$v1, 0xc9890
000c9818: andi	$v0, $v0, 0xff
000c981c: lbu	$a0, 0x15b($s4)
000c9820: lui	$v1, 0x24
000c9824: addu	$v1, $s0, $v1
000c9828: sltu	$a1, $v0, $a0
000c982c: movn	$a0, $v0, $a1
000c9830: lui	$s3, 0
000c9834: sb	$a0, 0x6c0($v1)
000c9838: lbu	$a0, 0x15b($s4)
000c983c: sltu	$a1, $v0, $a0
000c9840: movn	$a0, $v0, $a1
000c9844: sb	$a0, 0x6bc($v1)
000c9848: lw	$v1, ($s3)
000c984c: andi	$v1, $v1, 0x1000
000c9850: beqz	$v1, 0xc9928
000c9854: lui	$a0, 0
000c9858: lui	$v1, 0
000c985c: lw	$v1, 0x1b0($v1)
000c9860: andi	$v1, $v1, 1
000c9864: beqz	$v1, 0xc9928
000c9868: nop	
000c986c: lbu	$v1, 0x15b($s4)
000c9870: lui	$a0, 0
000c9874: sltu	$a1, $v0, $v1
000c9878: movz	$v0, $v1, $a1
000c987c: addiu	$a0, $a0, 0
000c9880: jal	0
000c9884: move	$a1, $v0
000c9888: j	0xc9928
000c988c: lui	$a0, 0
000c9890: lbu	$v0, 0x15b($s4)
000c9894: sltiu	$v1, $v0, 0x41
000c9898: bnez	$v1, 0xc98a8
000c989c: nop	
000c98a0: j	0xc98ac
000c98a4: addiu	$v0, $zero, 0x40
000c98a8: andi	$v0, $v0, 0xff
000c98ac: lui	$v1, 0x24
000c98b0: addu	$v1, $s0, $v1
000c98b4: sb	$v0, 0x6c0($v1)
000c98b8: lbu	$v0, 0x15b($s4)
000c98bc: sltiu	$v1, $v0, 0x41
000c98c0: bnez	$v1, 0xc98d0
000c98c4: nop	
000c98c8: j	0xc98d4
000c98cc: addiu	$v0, $zero, 0x40
000c98d0: andi	$v0, $v0, 0xff
000c98d4: lui	$v1, 0x24
000c98d8: addu	$v1, $s0, $v1
000c98dc: lui	$s3, 0
000c98e0: sb	$v0, 0x6bc($v1)
000c98e4: lw	$v0, ($s3)
000c98e8: andi	$v0, $v0, 0x1000
000c98ec: beqz	$v0, 0xc9928
000c98f0: lui	$a0, 0
000c98f4: lui	$v0, 0
000c98f8: lw	$v0, 0x1b0($v0)
000c98fc: andi	$v0, $v0, 1
000c9900: beqz	$v0, 0xc992c
000c9904: addiu	$v0, $zero, 1
000c9908: lbu	$v0, 0x15b($s4)
000c990c: addiu	$a1, $zero, 0x40
000c9910: sltiu	$v1, $v0, 0x41
000c9914: lui	$a0, 0
000c9918: movn	$a1, $v0, $v1
000c991c: jal	0
000c9920: addiu	$a0, $a0, 0
000c9924: lui	$a0, 0
000c9928: addiu	$v0, $zero, 1
000c992c: addiu	$a0, $a0, 0
000c9930: move	$a1, $s2
000c9934: addiu	$a2, $zero, 0x19
000c9938: move	$a3, $s1
000c993c: jal	0
000c9940: sw	$v0, 0x10($sp)
000c9944: beqz	$v0, 0xc9a14
000c9948: lui	$a0, 0
000c994c: lui	$s7, 0
000c9950: addiu	$a1, $s7, 0
000c9954: jal	0
000c9958: move	$a0, $s2
000c995c: lui	$s4, 0x36
000c9960: move	$v1, $v0
000c9964: addu	$s4, $s0, $s4
000c9968: addiu	$s7, $s7, 0
000c996c: move	$s3, $zero
000c9970: addiu	$fp, $zero, 0x1688
000c9974: lui	$s6, 0xd
000c9978: j	0xc99f0
000c997c: lui	$s5, 0
000c9980: jal	0
000c9984: move	$a0, $v1
000c9988: mul	$a0, $s3, $fp
000c998c: andi	$v0, $v0, 7
000c9990: addu	$v1, $a0, $s0
000c9994: addu	$v1, $s6, $v1
000c9998: lw	$a0, 0x25c8($v1)
000c999c: ins	$a0, $v0, 0x1b, 3
000c99a0: sw	$a0, 0x25c8($v1)
000c99a4: lw	$v1, ($s5)
000c99a8: andi	$v1, $v1, 0x1000
000c99ac: beqz	$v1, 0xc99e0
000c99b0: move	$a0, $zero
000c99b4: lui	$a1, 0
000c99b8: addiu	$a1, $a1, 0
000c99bc: lw	$v1, 0x1b0($a1)
000c99c0: andi	$v1, $v1, 1
000c99c4: beqz	$v1, 0xc99dc
000c99c8: lui	$a0, 0
000c99cc: move	$a2, $v0
000c99d0: addiu	$a0, $a0, 0
000c99d4: jal	0
000c99d8: move	$a1, $s3
000c99dc: move	$a0, $zero
000c99e0: jal	0
000c99e4: move	$a1, $s7
000c99e8: move	$v1, $v0
000c99ec: addiu	$s3, $s3, 1
000c99f0: beqz	$v1, 0xc9a14
000c99f4: lui	$a0, 0
000c99f8: lw	$a0, 0x6b54($s4)
000c99fc: jal	0
000c9a00: sw	$v1, 0x60($sp)
000c9a04: slt	$v0, $s3, $v0
000c9a08: bnez	$v0, 0xc9980
000c9a0c: lw	$v1, 0x60($sp)
000c9a10: lui	$a0, 0
000c9a14: addiu	$v0, $zero, 1
000c9a18: addiu	$a0, $a0, 0
000c9a1c: move	$a1, $s2
000c9a20: addiu	$a2, $zero, 0x19
000c9a24: move	$a3, $s1
000c9a28: jal	0
000c9a2c: sw	$v0, 0x10($sp)
000c9a30: beqz	$v0, 0xc9b88
000c9a34: lui	$a0, 0
000c9a38: lui	$s7, 0
000c9a3c: addiu	$a1, $s7, 0
000c9a40: jal	0
000c9a44: move	$a0, $s2
000c9a48: lui	$s4, 0x36
000c9a4c: move	$v1, $v0
000c9a50: addu	$s4, $s0, $s4
000c9a54: move	$s3, $zero
000c9a58: addiu	$s7, $zero, 3
000c9a5c: addiu	$fp, $zero, 1
000c9a60: addiu	$s6, $zero, 0x1688
000c9a64: j	0xc9b00
000c9a68: lui	$s5, 0
000c9a6c: move	$a0, $v1
000c9a70: move	$a1, $zero
000c9a74: jal	0
000c9a78: addiu	$a2, $zero, 0xa
000c9a7c: mul	$a1, $s3, $s6
000c9a80: lui	$v1, 0xd
000c9a84: ori	$v1, $v1, 0x1db8
000c9a88: sw	$v0, 0x58($sp)
000c9a8c: addu	$a0, $a1, $v1
000c9a90: move	$a1, $fp
000c9a94: movz	$a1, $s7, $v0
000c9a98: jal	0
000c9a9c: addu	$a0, $s0, $a0
000c9aa0: lw	$v1, ($s5)
000c9aa4: andi	$v1, $v1, 0x1000
000c9aa8: beqz	$v1, 0xc9ae8
000c9aac: lw	$v0, 0x58($sp)
000c9ab0: lui	$a2, 0
000c9ab4: addiu	$a2, $a2, 0
000c9ab8: lw	$v1, 0x30($a2)
000c9abc: andi	$v1, $v1, 1
000c9ac0: beqz	$v1, 0xc9ae8
000c9ac4: lui	$a2, 0
000c9ac8: lui	$v1, 0
000c9acc: addiu	$a2, $a2, 0
000c9ad0: addiu	$v1, $v1, 0
000c9ad4: lui	$a0, 0
000c9ad8: movz	$a2, $v1, $v0
000c9adc: addiu	$a0, $a0, 0
000c9ae0: jal	0
000c9ae4: move	$a1, $s3
000c9ae8: lui	$a1, 0
000c9aec: move	$a0, $zero
000c9af0: jal	0
000c9af4: addiu	$a1, $a1, 0
000c9af8: move	$v1, $v0
000c9afc: addiu	$s3, $s3, 1
000c9b00: beqz	$v1, 0xc9b20
000c9b04: nop	
000c9b08: lw	$a0, 0x6b54($s4)
000c9b0c: jal	0
000c9b10: sw	$v1, 0x60($sp)
000c9b14: slt	$v0, $s3, $v0
000c9b18: bnez	$v0, 0xc9a6c
000c9b1c: lw	$v1, 0x60($sp)
000c9b20: lui	$s4, 0xd
000c9b24: ori	$s7, $s4, 0x1db8
000c9b28: jal	0
000c9b2c: addu	$a0, $s0, $s7
000c9b30: addu	$s4, $s0, $s4
000c9b34: move	$fp, $v0
000c9b38: move	$s3, $zero
000c9b3c: addiu	$s6, $zero, 0x1688
000c9b40: j	0xc9b74
000c9b44: addiu	$s5, $zero, 0xf
000c9b48: addu	$v1, $v0, $s7
000c9b4c: addu	$v1, $s0, $v1
000c9b50: move	$a0, $v1
000c9b54: jal	0
000c9b58: sw	$v1, 0x60($sp)
000c9b5c: bne	$v0, $s5, 0xc9b70
000c9b60: lw	$v1, 0x60($sp)
000c9b64: move	$a0, $v1
000c9b68: jal	0
000c9b6c: move	$a1, $fp
000c9b70: addiu	$s3, $s3, 1
000c9b74: lbu	$v0, 0x1db2($s4)
000c9b78: slt	$v0, $s3, $v0
000c9b7c: bnez	$v0, 0xc9b48
000c9b80: mul	$v0, $s3, $s6
000c9b84: lui	$a0, 0
000c9b88: addiu	$v0, $zero, 1
000c9b8c: addiu	$a0, $a0, 0
000c9b90: move	$a1, $s2
000c9b94: addiu	$a2, $zero, 0x32
000c9b98: move	$a3, $s1
000c9b9c: jal	0
000c9ba0: sw	$v0, 0x10($sp)
000c9ba4: beqz	$v0, 0xc9ce0
000c9ba8: lui	$a0, 0
000c9bac: lui	$s7, 0
000c9bb0: addiu	$a1, $s7, 0
000c9bb4: jal	0
000c9bb8: move	$a0, $s2
000c9bbc: lui	$s4, 0x36
000c9bc0: move	$v1, $v0
000c9bc4: addu	$s4, $s0, $s4
000c9bc8: addiu	$s7, $s7, 0
000c9bcc: move	$s3, $zero
000c9bd0: addiu	$s6, $zero, 0x1688
000c9bd4: lui	$s5, 0xd
000c9bd8: j	0xc9cbc
000c9bdc: lui	$fp, 0
000c9be0: move	$a0, $v1
000c9be4: move	$a1, $zero
000c9be8: jal	0
000c9bec: addiu	$a2, $zero, 0xa
000c9bf0: sltiu	$v1, $v0, 0x21
000c9bf4: beqz	$v1, 0xc9c18
000c9bf8: mul	$v1, $s3, $s6
000c9bfc: mul	$a0, $s3, $s6
000c9c00: addu	$v1, $a0, $s0
000c9c04: addu	$v1, $s5, $v1
000c9c08: lw	$a0, 0x25c8($v1)
000c9c0c: ins	$a0, $v0, 0x10, 7
000c9c10: j	0xc9c30
000c9c14: sw	$a0, 0x25c8($v1)
000c9c18: addiu	$a0, $zero, 0x21
000c9c1c: addu	$v0, $v1, $s0
000c9c20: addu	$v0, $s5, $v0
000c9c24: lw	$v1, 0x25c8($v0)
000c9c28: ins	$v1, $a0, 0x10, 7
000c9c2c: sw	$v1, 0x25c8($v0)
000c9c30: lw	$v0, ($fp)
000c9c34: andi	$v0, $v0, 0x1000
000c9c38: beqz	$v0, 0xc9cac
000c9c3c: move	$a0, $zero
000c9c40: lui	$a1, 0
000c9c44: addiu	$a1, $a1, 0
000c9c48: lw	$v0, 0x1b0($a1)
000c9c4c: andi	$v0, $v0, 1
000c9c50: beqz	$v0, 0xc9cac
000c9c54: mul	$v0, $s3, $s6
000c9c58: lui	$a1, 0x7f
000c9c5c: lui	$a0, 0
000c9c60: addiu	$a0, $a0, 0
000c9c64: addu	$v1, $v0, $s0
000c9c68: addu	$v1, $s5, $v1
000c9c6c: move	$v0, $v1
000c9c70: lw	$a2, 0x25c8($v1)
000c9c74: lui	$v1, 0x21
000c9c78: and	$a2, $a2, $a1
000c9c7c: lui	$a1, 0
000c9c80: xor	$a2, $a2, $v1
000c9c84: addiu	$a1, $a1, 0
000c9c88: movz	$a0, $a1, $a2
000c9c8c: lw	$a3, 0x25c8($v0)
000c9c90: move	$a2, $a0
000c9c94: lui	$a0, 0
000c9c98: ext	$a3, $a3, 0x10, 7
000c9c9c: addiu	$a0, $a0, 0
000c9ca0: jal	0
000c9ca4: move	$a1, $s3
000c9ca8: move	$a0, $zero
000c9cac: jal	0
000c9cb0: move	$a1, $s7
000c9cb4: move	$v1, $v0
000c9cb8: addiu	$s3, $s3, 1
000c9cbc: beqz	$v1, 0xc9ce0
000c9cc0: lui	$a0, 0
000c9cc4: lw	$a0, 0x6b54($s4)
000c9cc8: jal	0
000c9ccc: sw	$v1, 0x60($sp)
000c9cd0: slt	$v0, $s3, $v0
000c9cd4: bnez	$v0, 0xc9be0
000c9cd8: lw	$v1, 0x60($sp)
000c9cdc: lui	$a0, 0
000c9ce0: addiu	$s3, $zero, 1
000c9ce4: addiu	$a0, $a0, 0
000c9ce8: move	$a1, $s2
000c9cec: addiu	$a2, $zero, 0x19
000c9cf0: move	$a3, $s1
000c9cf4: jal	0
000c9cf8: sw	$s3, 0x10($sp)
000c9cfc: beqz	$v0, 0xc9d94
000c9d00: lui	$a0, 0
000c9d04: move	$a0, $s2
000c9d08: move	$a1, $zero
000c9d0c: jal	0
000c9d10: addiu	$a2, $zero, 0xa
000c9d14: bne	$v0, $s3, 0xc9d28
000c9d18: lui	$v1, 0x24
000c9d1c: addu	$v1, $s0, $v1
000c9d20: j	0xc9d34
000c9d24: sb	$v0, 0xaec($v1)
000c9d28: lui	$v0, 0x24
000c9d2c: addu	$v0, $s0, $v0
000c9d30: sb	$zero, 0xaec($v0)
000c9d34: lui	$s3, 0
000c9d38: lw	$v0, ($s3)
000c9d3c: andi	$v0, $v0, 0x1000
000c9d40: beqz	$v0, 0xc9d94
000c9d44: lui	$a0, 0
000c9d48: lui	$v0, 0
000c9d4c: lw	$v0, 0x1b0($v0)
000c9d50: andi	$v0, $v0, 1
000c9d54: beqz	$v0, 0xc9d98
000c9d58: addiu	$v0, $zero, 1
000c9d5c: lui	$v0, 0x24
000c9d60: addu	$v0, $s0, $v0
000c9d64: lbu	$v1, 0xaec($v0)
000c9d68: addiu	$v0, $zero, 1
000c9d6c: beq	$v1, $v0, 0xc9d7c
000c9d70: lui	$a1, 0
000c9d74: j	0xc9d84
000c9d78: addiu	$a1, $a1, 0
000c9d7c: lui	$a1, 0
000c9d80: addiu	$a1, $a1, 0
000c9d84: lui	$a0, 0
000c9d88: jal	0
000c9d8c: addiu	$a0, $a0, 0
000c9d90: lui	$a0, 0
000c9d94: addiu	$v0, $zero, 1
000c9d98: addiu	$a0, $a0, 0
000c9d9c: move	$a1, $s2
000c9da0: addiu	$a2, $zero, 0x20
000c9da4: move	$a3, $s1
000c9da8: jal	0
000c9dac: sw	$v0, 0x10($sp)
000c9db0: beqz	$v0, 0xca19c
000c9db4: lui	$a0, 0
000c9db8: lui	$s7, 0
000c9dbc: move	$a0, $s2
000c9dc0: addiu	$a1, $s7, 0
000c9dc4: lui	$s5, 0
000c9dc8: lui	$s6, 0
000c9dcc: jal	0
000c9dd0: lui	$fp, 0
000c9dd4: addiu	$s5, $s5, 0x5f10
000c9dd8: addiu	$s6, $s6, 0
000c9ddc: addiu	$fp, $fp, 0
000c9de0: move	$s4, $zero
000c9de4: j	0xca0c4
000c9de8: lui	$s3, 0
000c9dec: move	$a1, $zero
000c9df0: jal	0
000c9df4: addiu	$a2, $zero, 0xa
000c9df8: sltiu	$v1, $s4, 7
000c9dfc: beqz	$v1, 0xca0b8
000c9e00: move	$a0, $zero
000c9e04: sll	$v1, $s4, 2
000c9e08: addu	$v1, $s5, $v1
000c9e0c: lw	$v1, ($v1)
000c9e10: jr	$v1
000c9e14: nop	
000c9e18: addiu	$v1, $v0, -5
000c9e1c: sltiu	$v1, $v1, 0x3e4
000c9e20: bnez	$v1, 0xc9e5c
000c9e24: lui	$v1, 0x24
000c9e28: lw	$v1, ($s3)
000c9e2c: andi	$v1, $v1, 0x1000
000c9e30: beqz	$v1, 0xca0b8
000c9e34: move	$a0, $zero
000c9e38: lw	$v1, 0xb0($s6)
000c9e3c: andi	$v1, $v1, 1
000c9e40: beqz	$v1, 0xca0b4
000c9e44: lui	$a0, 0
000c9e48: addiu	$a0, $a0, 0
000c9e4c: jal	0
000c9e50: move	$a1, $v0
000c9e54: j	0xca0b8
000c9e58: move	$a0, $zero
000c9e5c: addu	$v1, $s0, $v1
000c9e60: sh	$v0, 0x802($v1)
000c9e64: lw	$v1, ($s3)
000c9e68: andi	$v1, $v1, 0x1000
000c9e6c: beqz	$v1, 0xca0b8
000c9e70: move	$a0, $zero
000c9e74: lw	$v1, 0x1b0($s6)
000c9e78: andi	$v1, $v1, 1
000c9e7c: beqz	$v1, 0xca0b8
000c9e80: lui	$a2, 0
000c9e84: move	$a1, $v0
000c9e88: jal	0
000c9e8c: addiu	$a0, $a2, 0
000c9e90: j	0xca0b8
000c9e94: move	$a0, $zero
000c9e98: addiu	$v1, $v0, -0xa
000c9e9c: sltiu	$v1, $v1, 0x3df
000c9ea0: bnez	$v1, 0xc9edc
000c9ea4: lui	$v1, 0x24
000c9ea8: lw	$v1, ($s3)
000c9eac: andi	$v1, $v1, 0x1000
000c9eb0: beqz	$v1, 0xca0b8
000c9eb4: move	$a0, $zero
000c9eb8: lw	$v1, 0xb0($s6)
000c9ebc: andi	$v1, $v1, 1
000c9ec0: beqz	$v1, 0xca0b4
000c9ec4: lui	$a0, 0
000c9ec8: move	$a1, $v0
000c9ecc: jal	0
000c9ed0: addiu	$a0, $a0, 0
000c9ed4: j	0xca0b8
000c9ed8: move	$a0, $zero
000c9edc: addu	$v1, $s0, $v1
000c9ee0: sh	$v0, 0x804($v1)
000c9ee4: lw	$v1, ($s3)
000c9ee8: andi	$v1, $v1, 0x1000
000c9eec: beqz	$v1, 0xca0b8
000c9ef0: move	$a0, $zero
000c9ef4: lw	$v1, 0x1b0($s6)
000c9ef8: andi	$v1, $v1, 1
000c9efc: beqz	$v1, 0xca0b4
000c9f00: lui	$a0, 0
000c9f04: move	$a1, $v0
000c9f08: jal	0
000c9f0c: addiu	$a0, $a0, 0
000c9f10: j	0xca0b8
000c9f14: move	$a0, $zero
000c9f18: lui	$v1, 0x24
000c9f1c: addu	$v1, $s0, $v1
000c9f20: sh	$v0, 0x806($v1)
000c9f24: lw	$v1, ($s3)
000c9f28: andi	$v1, $v1, 0x1000
000c9f2c: beqz	$v1, 0xca0b8
000c9f30: move	$a0, $zero
000c9f34: lw	$v1, 0x1b0($s6)
000c9f38: andi	$v1, $v1, 1
000c9f3c: beqz	$v1, 0xca0b4
000c9f40: lui	$a0, 0
000c9f44: move	$a1, $v0
000c9f48: jal	0
000c9f4c: addiu	$a0, $a0, 0
000c9f50: j	0xca0b8
000c9f54: move	$a0, $zero
000c9f58: addiu	$v1, $v0, -0xc8
000c9f5c: sltiu	$v1, $v1, 0x2649
000c9f60: bnez	$v1, 0xc9f9c
000c9f64: lui	$v1, 0x24
000c9f68: lw	$v1, ($s3)
000c9f6c: andi	$v1, $v1, 0x1000
000c9f70: beqz	$v1, 0xca0b8
000c9f74: move	$a0, $zero
000c9f78: lw	$v1, 0xb0($s6)
000c9f7c: andi	$v1, $v1, 1
000c9f80: beqz	$v1, 0xca0b4
000c9f84: lui	$a0, 0
000c9f88: move	$a1, $v0
000c9f8c: jal	0
000c9f90: addiu	$a0, $a0, 0
000c9f94: j	0xca0b8
000c9f98: move	$a0, $zero
000c9f9c: addu	$v1, $s0, $v1
000c9fa0: sh	$v0, 0x808($v1)
000c9fa4: lw	$v1, ($s3)
000c9fa8: andi	$v1, $v1, 0x1000
000c9fac: beqz	$v1, 0xca0b8
000c9fb0: move	$a0, $zero
000c9fb4: lw	$v1, 0x1b0($s6)
000c9fb8: andi	$v1, $v1, 1
000c9fbc: beqz	$v1, 0xca0b4
000c9fc0: lui	$a0, 0
000c9fc4: move	$a1, $v0
000c9fc8: jal	0
000c9fcc: addiu	$a0, $a0, 0
000c9fd0: j	0xca0b8
000c9fd4: move	$a0, $zero
000c9fd8: addiu	$v1, $v0, -0x14
000c9fdc: sltiu	$v1, $v1, 0x26fd
000c9fe0: bnez	$v1, 0xca01c
000c9fe4: lui	$v1, 0x24
000c9fe8: lw	$v1, ($s3)
000c9fec: andi	$v1, $v1, 0x1000
000c9ff0: beqz	$v1, 0xca0b8
000c9ff4: move	$a0, $zero
000c9ff8: lw	$v1, 0xb0($s6)
000c9ffc: andi	$v1, $v1, 1
000ca000: beqz	$v1, 0xca0b4
000ca004: lui	$a0, 0
000ca008: move	$a1, $v0
000ca00c: jal	0
000ca010: addiu	$a0, $a0, 0
000ca014: j	0xca0b8
000ca018: move	$a0, $zero
000ca01c: addu	$v1, $s0, $v1
000ca020: sh	$v0, 0x80a($v1)
000ca024: lw	$v1, ($s3)
000ca028: andi	$v1, $v1, 0x1000
000ca02c: beqz	$v1, 0xca0b8
000ca030: move	$a0, $zero
000ca034: lw	$v1, 0x1b0($s6)
000ca038: andi	$v1, $v1, 1
000ca03c: beqz	$v1, 0xca0b4
000ca040: lui	$a0, 0
000ca044: move	$a1, $v0
000ca048: jal	0
000ca04c: addiu	$a0, $a0, 0
000ca050: j	0xca0b8
000ca054: move	$a0, $zero
000ca058: lui	$v1, 0x24
000ca05c: addu	$v1, $s0, $v1
000ca060: sh	$v0, 0x80c($v1)
000ca064: lw	$v1, ($s3)
000ca068: andi	$v1, $v1, 0x1000
000ca06c: beqz	$v1, 0xca0b8
000ca070: move	$a0, $zero
000ca074: j	0xca09c
000ca078: lw	$v1, 0x1b0($s6)
000ca07c: lui	$v1, 0x24
000ca080: addu	$v1, $s0, $v1
000ca084: sh	$v0, 0x80e($v1)
000ca088: lw	$v1, ($s3)
000ca08c: andi	$v1, $v1, 0x1000
000ca090: beqz	$v1, 0xca0b8
000ca094: move	$a0, $zero
000ca098: lw	$v1, 0x1b0($s6)
000ca09c: andi	$v1, $v1, 1
000ca0a0: beqz	$v1, 0xca0b8
000ca0a4: move	$a0, $zero
000ca0a8: move	$a1, $v0
000ca0ac: jal	0
000ca0b0: move	$a0, $fp
000ca0b4: move	$a0, $zero
000ca0b8: jal	0
000ca0bc: addiu	$a1, $s7, 0
000ca0c0: addiu	$s4, $s4, 1
000ca0c4: bnez	$v0, 0xc9dec
000ca0c8: move	$a0, $v0
000ca0cc: addiu	$v0, $zero, 7
000ca0d0: bne	$s4, $v0, 0xca0f0
000ca0d4: lw	$v0, ($s3)
000ca0d8: lui	$v0, 0x24
000ca0dc: addu	$v0, $s0, $v0
000ca0e0: lhu	$v1, 0x80c($v0)
000ca0e4: lhu	$a1, 0x806($v0)
000ca0e8: j	0xca15c
000ca0ec: mul	$a1, $a1, $v1
000ca0f0: andi	$v0, $v0, 0x1000
000ca0f4: beqz	$v0, 0xca120
000ca0f8: lui	$v0, 0x24
000ca0fc: lui	$v0, 0
000ca100: lw	$v0, 0xb0($v0)
000ca104: andi	$v0, $v0, 1
000ca108: beqz	$v0, 0xca120
000ca10c: lui	$v0, 0x24
000ca110: lui	$a0, 0
000ca114: jal	0
000ca118: addiu	$a0, $a0, 0
000ca11c: lui	$v0, 0x24
000ca120: addu	$v0, $s0, $v0
000ca124: addiu	$a0, $zero, 0x19
000ca128: sh	$a0, 0x80e($v0)
000ca12c: addiu	$a0, $zero, 0xa
000ca130: sh	$a0, 0x804($v0)
000ca134: addiu	$a0, $zero, 0x12c
000ca138: sh	$a0, 0x806($v0)
000ca13c: addiu	$a0, $zero, 0xc8
000ca140: addiu	$v1, $zero, 0x14
000ca144: sh	$a0, 0x808($v0)
000ca148: addiu	$a0, $zero, 5
000ca14c: sh	$v1, 0x80a($v0)
000ca150: sh	$a0, 0x80c($v0)
000ca154: sh	$v1, 0x802($v0)
000ca158: addiu	$a1, $zero, 0x5dc
000ca15c: lui	$v0, 0x24
000ca160: addu	$v0, $s0, $v0
000ca164: sw	$a1, 0x810($v0)
000ca168: lw	$v0, ($s3)
000ca16c: andi	$v0, $v0, 0x1000
000ca170: beqz	$v0, 0xca19c
000ca174: lui	$a0, 0
000ca178: lui	$v0, 0
000ca17c: lw	$v0, 0x1b0($v0)
000ca180: andi	$v0, $v0, 1
000ca184: beqz	$v0, 0xca1a0
000ca188: addiu	$s3, $zero, 1
000ca18c: lui	$a0, 0
000ca190: jal	0
000ca194: addiu	$a0, $a0, 0
000ca198: lui	$a0, 0
000ca19c: addiu	$s3, $zero, 1
000ca1a0: addiu	$a0, $a0, 0
000ca1a4: move	$a1, $s2
000ca1a8: addiu	$a2, $zero, 0x19
000ca1ac: move	$a3, $s1
000ca1b0: jal	0
000ca1b4: sw	$s3, 0x10($sp)
000ca1b8: beqz	$v0, 0xca234
000ca1bc: lui	$a0, 0
000ca1c0: move	$a0, $s2
000ca1c4: move	$a1, $zero
000ca1c8: jal	0
000ca1cc: addiu	$a2, $zero, 0xa
000ca1d0: lui	$v1, 0x24
000ca1d4: addu	$v1, $s0, $v1
000ca1d8: xori	$v0, $v0, 1
000ca1dc: sltiu	$v0, $v0, 1
000ca1e0: sb	$v0, 0x7c8($v1)
000ca1e4: lui	$v1, 0
000ca1e8: lw	$v1, ($v1)
000ca1ec: andi	$v1, $v1, 0x1000
000ca1f0: beqz	$v1, 0xca234
000ca1f4: lui	$a0, 0
000ca1f8: lui	$v1, 0
000ca1fc: lw	$v1, 0x1b0($v1)
000ca200: andi	$v1, $v1, 1
000ca204: beqz	$v1, 0xca234
000ca208: nop	
000ca20c: beq	$v0, $s3, 0xca21c
000ca210: lui	$a1, 0
000ca214: j	0xca224
000ca218: addiu	$a1, $a1, 0
000ca21c: lui	$a1, 0
000ca220: addiu	$a1, $a1, 0
000ca224: lui	$a0, 0
000ca228: jal	0
000ca22c: addiu	$a0, $a0, 0
000ca230: lui	$a0, 0
000ca234: addiu	$v0, $zero, 1
000ca238: addiu	$a0, $a0, 0
000ca23c: move	$a1, $s2
000ca240: addiu	$a2, $zero, 0x19
000ca244: move	$a3, $s1
000ca248: jal	0
000ca24c: sw	$v0, 0x10($sp)
000ca250: beqz	$v0, 0xca2b0
000ca254: lui	$a0, 0
000ca258: move	$a1, $zero
000ca25c: move	$a0, $s2
000ca260: jal	0
000ca264: addiu	$a2, $zero, 0xa
000ca268: lui	$v1, 0x24
000ca26c: addu	$v1, $s0, $v1
000ca270: andi	$a1, $v0, 0xff
000ca274: lui	$v0, 0
000ca278: sb	$a1, 0x7c9($v1)
000ca27c: lw	$v0, ($v0)
000ca280: andi	$v0, $v0, 0x1000
000ca284: beqz	$v0, 0xca2b0
000ca288: lui	$a0, 0
000ca28c: lui	$v0, 0
000ca290: lw	$v0, 0x1b0($v0)
000ca294: andi	$v0, $v0, 1
000ca298: beqz	$v0, 0xca2b4
000ca29c: addiu	$v0, $zero, 1
000ca2a0: lui	$a0, 0
000ca2a4: jal	0
000ca2a8: addiu	$a0, $a0, 0
000ca2ac: lui	$a0, 0
000ca2b0: addiu	$v0, $zero, 1
000ca2b4: addiu	$a0, $a0, 0
000ca2b8: move	$a1, $s2
000ca2bc: addiu	$a2, $zero, 0x19
000ca2c0: move	$a3, $s1
000ca2c4: jal	0
000ca2c8: sw	$v0, 0x10($sp)
000ca2cc: beqz	$v0, 0xca330
000ca2d0: lui	$a0, 0
000ca2d4: move	$a1, $zero
000ca2d8: move	$a0, $s2
000ca2dc: jal	0
000ca2e0: addiu	$a2, $zero, 0xa
000ca2e4: lui	$v1, 0x24
000ca2e8: xori	$v0, $v0, 1
000ca2ec: addu	$v1, $s0, $v1
000ca2f0: sltiu	$a1, $v0, 1
000ca2f4: lui	$v0, 0
000ca2f8: sb	$a1, 0xab5($v1)
000ca2fc: lw	$v0, ($v0)
000ca300: andi	$v0, $v0, 0x1000
000ca304: beqz	$v0, 0xca330
000ca308: lui	$a0, 0
000ca30c: lui	$v0, 0
000ca310: lw	$v0, 0x1b0($v0)
000ca314: andi	$v0, $v0, 1
000ca318: beqz	$v0, 0xca334
000ca31c: addiu	$s3, $zero, 1
000ca320: lui	$a0, 0
000ca324: jal	0
000ca328: addiu	$a0, $a0, 0
000ca32c: lui	$a0, 0
000ca330: addiu	$s3, $zero, 1
000ca334: addiu	$a0, $a0, 0
000ca338: move	$a1, $s2
000ca33c: addiu	$a2, $zero, 0x19
000ca340: move	$a3, $s1
000ca344: jal	0
000ca348: sw	$s3, 0x10($sp)
000ca34c: beqz	$v0, 0xca3b4
000ca350: move	$a0, $s2
000ca354: move	$a1, $zero
000ca358: jal	0
000ca35c: addiu	$a2, $zero, 0xa
000ca360: lui	$v1, 0x24
000ca364: addu	$v1, $s0, $v1
000ca368: sb	$v0, 0xb0d($v1)
000ca36c: lui	$v1, 0
000ca370: lw	$v1, ($v1)
000ca374: andi	$v1, $v1, 0x1000
000ca378: beqz	$v1, 0xca3b4
000ca37c: lui	$v1, 0
000ca380: lw	$v1, 0x1b0($v1)
000ca384: andi	$v1, $v1, 1
000ca388: beqz	$v1, 0xca3b8
000ca38c: lw	$s2, 0x28($sp)
000ca390: beq	$v0, $s3, 0xca3a0
000ca394: lui	$a1, 0
000ca398: j	0xca3a8
000ca39c: addiu	$a1, $a1, 0
000ca3a0: lui	$a1, 0
000ca3a4: addiu	$a1, $a1, 0
000ca3a8: lui	$a0, 0
000ca3ac: jal	0
000ca3b0: addiu	$a0, $a0, 0
000ca3b4: lw	$s2, 0x28($sp)
000ca3b8: lui	$a0, 0
000ca3bc: addiu	$v0, $zero, 1
000ca3c0: addiu	$a0, $a0, 0
000ca3c4: move	$a1, $s2
000ca3c8: addiu	$a2, $zero, 0x19
000ca3cc: move	$a3, $s1
000ca3d0: jal	0
000ca3d4: sw	$v0, 0x10($sp)
000ca3d8: beqz	$v0, 0xca57c
000ca3dc: lui	$a0, 0
000ca3e0: lui	$v0, 0x24
000ca3e4: addu	$v0, $s0, $v0
000ca3e8: lbu	$v0, 0x6c4($v0)
000ca3ec: beqz	$v0, 0xca4cc
000ca3f0: move	$a0, $s2
000ca3f4: lui	$s7, 0
000ca3f8: addiu	$a1, $s7, 0
000ca3fc: lui	$s6, 0
000ca400: jal	0
000ca404: lui	$fp, 0
000ca408: addiu	$s6, $s6, 0
000ca40c: addiu	$fp, $fp, 0
000ca410: addiu	$s7, $s7, 0
000ca414: move	$s3, $zero
000ca418: addiu	$s5, $zero, 1
000ca41c: j	0xca4bc
000ca420: lui	$s4, 0
000ca424: move	$a0, $v0
000ca428: jal	0
000ca42c: addiu	$a2, $zero, 0xa
000ca430: slti	$v1, $v0, 4
000ca434: bnez	$v1, 0xca444
000ca438: andi	$v0, $v0, 0xff
000ca43c: j	0xca458
000ca440: sw	$zero, 0x48($sp)
000ca444: sw	$v0, 0x48($sp)
000ca448: lw	$v1, 0x48($sp)
000ca44c: sltiu	$v0, $v0, 2
000ca450: movz	$v1, $s5, $v0
000ca454: sw	$v1, 0x48($sp)
000ca458: move	$a0, $s0
000ca45c: jal	0xbe7c0
000ca460: andi	$a1, $s3, 0xff
000ca464: beqz	$v0, 0xca474
000ca468: lw	$a1, 0x48($sp)
000ca46c: jal	0
000ca470: move	$a0, $v0
000ca474: lw	$v0, ($s4)
000ca478: andi	$v0, $v0, 0x1000
000ca47c: beqz	$v0, 0xca4b0
000ca480: move	$a0, $zero
000ca484: lw	$v0, 0x1b0($s6)
000ca488: andi	$v0, $v0, 1
000ca48c: beqz	$v0, 0xca4ac
000ca490: nop	
000ca494: jal	0
000ca498: lw	$a0, 0x48($sp)
000ca49c: move	$a2, $v0
000ca4a0: move	$a0, $fp
000ca4a4: jal	0
000ca4a8: move	$a1, $s3
000ca4ac: move	$a0, $zero
000ca4b0: jal	0
000ca4b4: move	$a1, $s7
000ca4b8: addiu	$s3, $s3, 1
000ca4bc: bnez	$v0, 0xca424
000ca4c0: move	$a1, $zero
000ca4c4: j	0xca57c
000ca4c8: lui	$a0, 0
000ca4cc: move	$a1, $zero
000ca4d0: jal	0
000ca4d4: addiu	$a2, $zero, 0xa
000ca4d8: slti	$v1, $v0, 4
000ca4dc: bnez	$v1, 0xca4ec
000ca4e0: nop	
000ca4e4: j	0xca4f0
000ca4e8: move	$s5, $zero
000ca4ec: andi	$s5, $v0, 0xff
000ca4f0: lui	$s4, 0xd
000ca4f4: ori	$fp, $s4, 0x1db8
000ca4f8: move	$s3, $zero
000ca4fc: addu	$s4, $s0, $s4
000ca500: addiu	$s7, $zero, 0x1688
000ca504: j	0xca568
000ca508: lui	$s6, 0
000ca50c: move	$a1, $s5
000ca510: addu	$a0, $v0, $fp
000ca514: jal	0
000ca518: addu	$a0, $s0, $a0
000ca51c: lw	$v0, ($s6)
000ca520: andi	$v0, $v0, 0x1000
000ca524: beqz	$v0, 0xca560
000ca528: lui	$v1, 0
000ca52c: addiu	$v1, $v1, 0
000ca530: lw	$v0, 0x1b0($v1)
000ca534: andi	$v0, $v0, 1
000ca538: beqz	$v0, 0xca564
000ca53c: addiu	$s3, $s3, 1
000ca540: addiu	$s3, $s3, -1
000ca544: jal	0
000ca548: move	$a0, $s5
000ca54c: lui	$a0, 0
000ca550: addiu	$a0, $a0, 0
000ca554: move	$a1, $s3
000ca558: jal	0
000ca55c: move	$a2, $v0
000ca560: addiu	$s3, $s3, 1
000ca564: andi	$s3, $s3, 0xff
000ca568: lbu	$v0, 0x1db2($s4)
000ca56c: sltu	$v0, $s3, $v0
000ca570: bnez	$v0, 0xca50c
000ca574: mul	$v0, $s3, $s7
000ca578: lui	$a0, 0
000ca57c: addiu	$v0, $zero, 1
000ca580: addiu	$a0, $a0, 0
000ca584: move	$a1, $s2
000ca588: addiu	$a2, $zero, 0x80
000ca58c: move	$a3, $s1
000ca590: jal	0
000ca594: sw	$v0, 0x10($sp)
000ca598: beqz	$v0, 0xca658
000ca59c: lui	$a0, 0
000ca5a0: lui	$s7, 0
000ca5a4: addiu	$a1, $s7, 0
000ca5a8: move	$a0, $s2
000ca5ac: lui	$s5, 0
000ca5b0: lui	$fp, 0
000ca5b4: jal	0
000ca5b8: lui	$s6, 0
000ca5bc: addiu	$s5, $s5, 0
000ca5c0: addiu	$fp, $fp, 0
000ca5c4: addiu	$s6, $s6, 0
000ca5c8: addiu	$s7, $s7, 0
000ca5cc: move	$s3, $zero
000ca5d0: j	0xca64c
000ca5d4: lui	$s4, 0
000ca5d8: move	$a1, $zero
000ca5dc: jal	0
000ca5e0: addiu	$a2, $zero, 0xa
000ca5e4: move	$a0, $s0
000ca5e8: andi	$a1, $s3, 0xff
000ca5ec: jal	0xbe7c0
000ca5f0: sw	$v0, 0x48($sp)
000ca5f4: beqz	$v0, 0xca63c
000ca5f8: lw	$a2, 0x48($sp)
000ca5fc: move	$a0, $v0
000ca600: jal	0
000ca604: andi	$a1, $a2, 0xff
000ca608: lw	$v0, ($s4)
000ca60c: andi	$v0, $v0, 0x1000
000ca610: beqz	$v0, 0xca640
000ca614: move	$a0, $zero
000ca618: lw	$v0, 0x1b0($s5)
000ca61c: andi	$v0, $v0, 1
000ca620: beqz	$v0, 0xca640
000ca624: lw	$v0, 0x48($sp)
000ca628: move	$a1, $s6
000ca62c: lui	$a0, 0
000ca630: movz	$a1, $fp, $v0
000ca634: jal	0
000ca638: addiu	$a0, $a0, 0
000ca63c: move	$a0, $zero
000ca640: jal	0
000ca644: move	$a1, $s7
000ca648: addiu	$s3, $s3, 1
000ca64c: bnez	$v0, 0xca5d8
000ca650: move	$a0, $v0
000ca654: lui	$a0, 0
000ca658: addiu	$v0, $zero, 1
000ca65c: addiu	$a0, $a0, 0
000ca660: move	$a1, $s2
000ca664: addiu	$a2, $zero, 0x80
000ca668: move	$a3, $s1
000ca66c: jal	0
000ca670: sw	$v0, 0x10($sp)
000ca674: beqz	$v0, 0xca71c
000ca678: lui	$a0, 0
000ca67c: lui	$s7, 0
000ca680: addiu	$a1, $s7, 0
000ca684: move	$a0, $s2
000ca688: lui	$s5, 0
000ca68c: jal	0
000ca690: lui	$s6, 0
000ca694: addiu	$s5, $s5, 0
000ca698: addiu	$s6, $s6, 0
000ca69c: addiu	$s7, $s7, 0
000ca6a0: move	$s3, $zero
000ca6a4: j	0xca710
000ca6a8: lui	$s4, 0
000ca6ac: move	$a1, $zero
000ca6b0: jal	0
000ca6b4: addiu	$a2, $zero, 0xa
000ca6b8: move	$a0, $s0
000ca6bc: andi	$a1, $s3, 0xff
000ca6c0: jal	0xbe7c0
000ca6c4: move	$fp, $v0
000ca6c8: beqz	$v0, 0xca700
000ca6cc: move	$a0, $v0
000ca6d0: jal	0
000ca6d4: andi	$a1, $fp, 0xff
000ca6d8: lw	$v0, ($s4)
000ca6dc: andi	$v0, $v0, 0x1000
000ca6e0: beqz	$v0, 0xca704
000ca6e4: move	$a0, $zero
000ca6e8: lw	$v0, 0x1b0($s5)
000ca6ec: andi	$v0, $v0, 1
000ca6f0: beqz	$v0, 0xca704
000ca6f4: move	$a1, $fp
000ca6f8: jal	0
000ca6fc: move	$a0, $s6
000ca700: move	$a0, $zero
000ca704: jal	0
000ca708: move	$a1, $s7
000ca70c: addiu	$s3, $s3, 1
000ca710: bnez	$v0, 0xca6ac
000ca714: move	$a0, $v0
000ca718: lui	$a0, 0
000ca71c: addiu	$v0, $zero, 1
000ca720: addiu	$a0, $a0, 0
000ca724: move	$a1, $s2
000ca728: addiu	$a2, $zero, 0x80
000ca72c: move	$a3, $s1
000ca730: jal	0
000ca734: sw	$v0, 0x10($sp)
000ca738: beqz	$v0, 0xca7d8
000ca73c: move	$a0, $s2
000ca740: lui	$s7, 0
000ca744: addiu	$a1, $s7, 0
000ca748: lui	$s5, 0
000ca74c: jal	0
000ca750: lui	$s6, 0
000ca754: addiu	$s5, $s5, 0
000ca758: addiu	$s6, $s6, 0
000ca75c: addiu	$s7, $s7, 0
000ca760: move	$s3, $zero
000ca764: j	0xca7d0
000ca768: lui	$s4, 0
000ca76c: move	$a1, $zero
000ca770: jal	0
000ca774: addiu	$a2, $zero, 0xa
000ca778: move	$a0, $s0
000ca77c: andi	$a1, $s3, 0xff
000ca780: jal	0xbe7c0
000ca784: move	$fp, $v0
000ca788: beqz	$v0, 0xca7c0
000ca78c: move	$a0, $v0
000ca790: jal	0
000ca794: andi	$a1, $fp, 0xff
000ca798: lw	$v0, ($s4)
000ca79c: andi	$v0, $v0, 0x1000
000ca7a0: beqz	$v0, 0xca7c4
000ca7a4: move	$a0, $zero
000ca7a8: lw	$v0, 0x1b0($s5)
000ca7ac: andi	$v0, $v0, 1
000ca7b0: beqz	$v0, 0xca7c4
000ca7b4: move	$a1, $fp
000ca7b8: jal	0
000ca7bc: move	$a0, $s6
000ca7c0: move	$a0, $zero
000ca7c4: jal	0
000ca7c8: move	$a1, $s7
000ca7cc: addiu	$s3, $s3, 1
000ca7d0: bnez	$v0, 0xca76c
000ca7d4: move	$a0, $v0
000ca7d8: lui	$v0, 0
000ca7dc: addiu	$v0, $v0, 0
000ca7e0: sw	$v0, 0x2c($sp)
000ca7e4: lui	$v0, 0
000ca7e8: addiu	$v0, $v0, 0
000ca7ec: sw	$v0, 0x30($sp)
000ca7f0: lui	$v0, 0
000ca7f4: addiu	$v0, $v0, 0
000ca7f8: lui	$a0, 0
000ca7fc: sw	$v0, 0x34($sp)
000ca800: addiu	$a0, $a0, 0
000ca804: addiu	$v0, $zero, 1
000ca808: move	$a1, $s2
000ca80c: addiu	$a2, $zero, 0x80
000ca810: move	$a3, $s1
000ca814: jal	0
000ca818: sw	$v0, 0x10($sp)
000ca81c: beqz	$v0, 0xca8d0
000ca820: lui	$a0, 0
000ca824: lui	$s7, 0
000ca828: addiu	$a1, $s7, 0
000ca82c: move	$a0, $s2
000ca830: lui	$s5, 0
000ca834: jal	0
000ca838: lui	$s6, 0
000ca83c: addiu	$s5, $s5, 0
000ca840: addiu	$s6, $s6, 0
000ca844: addiu	$s7, $s7, 0
000ca848: move	$s3, $zero
000ca84c: j	0xca8c4
000ca850: lui	$s4, 0
000ca854: move	$a1, $zero
000ca858: jal	0
000ca85c: addiu	$a2, $zero, 0xa
000ca860: move	$a0, $s0
000ca864: andi	$a1, $s3, 0xff
000ca868: jal	0xbe7c0
000ca86c: move	$fp, $v0
000ca870: beqz	$v0, 0xca8b4
000ca874: move	$a0, $v0
000ca878: jal	0
000ca87c: andi	$a1, $fp, 0xff
000ca880: lw	$v0, ($s4)
000ca884: andi	$v0, $v0, 0x1000
000ca888: beqz	$v0, 0xca8b8
000ca88c: move	$a0, $zero
000ca890: lw	$v0, 0x1b0($s5)
000ca894: andi	$v0, $v0, 1
000ca898: beqz	$v0, 0xca8b8
000ca89c: addiu	$v1, $sp, 0x20
000ca8a0: sll	$fp, $fp, 2
000ca8a4: addu	$fp, $v1, $fp
000ca8a8: move	$a0, $s6
000ca8ac: jal	0
000ca8b0: lw	$a1, 0xc($fp)
000ca8b4: move	$a0, $zero
000ca8b8: jal	0
000ca8bc: move	$a1, $s7
000ca8c0: addiu	$s3, $s3, 1
000ca8c4: bnez	$v0, 0xca854
000ca8c8: move	$a0, $v0
000ca8cc: lui	$a0, 0
000ca8d0: addiu	$s3, $zero, 1
000ca8d4: addiu	$a0, $a0, 0
000ca8d8: move	$a1, $s2
000ca8dc: addiu	$a2, $zero, 0x19
000ca8e0: move	$a3, $s1
000ca8e4: jal	0
000ca8e8: sw	$s3, 0x10($sp)
000ca8ec: beqz	$v0, 0xca964
000ca8f0: lui	$a0, 0
000ca8f4: move	$a0, $s2
000ca8f8: move	$a1, $zero
000ca8fc: jal	0
000ca900: addiu	$a2, $zero, 0xa
000ca904: bnez	$v0, 0xca918
000ca908: lui	$v0, 0x24
000ca90c: addu	$v0, $s0, $v0
000ca910: j	0xca920
000ca914: sb	$zero, 0xad0($v0)
000ca918: addu	$v0, $s0, $v0
000ca91c: sb	$s3, 0xad0($v0)
000ca920: lui	$v0, 0
000ca924: lw	$v0, ($v0)
000ca928: andi	$v0, $v0, 0x1000
000ca92c: beqz	$v0, 0xca964
000ca930: lui	$a0, 0
000ca934: lui	$v0, 0
000ca938: lw	$v0, 0x1b0($v0)
000ca93c: andi	$v0, $v0, 1
000ca940: beqz	$v0, 0xca968
000ca944: addiu	$v0, $zero, 1
000ca948: lui	$v0, 0x24
000ca94c: addu	$v0, $s0, $v0
000ca950: lui	$a0, 0
000ca954: lbu	$a1, 0xad0($v0)
000ca958: jal	0
000ca95c: addiu	$a0, $a0, 0
000ca960: lui	$a0, 0
000ca964: addiu	$v0, $zero, 1
000ca968: addiu	$a0, $a0, 0
000ca96c: move	$a1, $s2
000ca970: addiu	$a2, $zero, 0x19
000ca974: move	$a3, $s1
000ca978: jal	0
000ca97c: sw	$v0, 0x10($sp)
000ca980: beqz	$v0, 0xcaa40
000ca984: lui	$a0, 0
000ca988: lui	$s7, 0
000ca98c: addiu	$a1, $s7, 0
000ca990: move	$a0, $s2
000ca994: lui	$s5, 0
000ca998: jal	0
000ca99c: lui	$s6, 0
000ca9a0: addiu	$s5, $s5, 0
000ca9a4: addiu	$s6, $s6, 0
000ca9a8: addiu	$s7, $s7, 0
000ca9ac: move	$s3, $zero
000ca9b0: j	0xcaa34
000ca9b4: lui	$s4, 0
000ca9b8: move	$a0, $s2
000ca9bc: jal	0
000ca9c0: move	$a1, $zero
000ca9c4: andi	$a0, $v0, 0xff
000ca9c8: addiu	$a1, $zero, 1
000ca9cc: jal	0
000ca9d0: sw	$v0, 0x48($sp)
000ca9d4: move	$a0, $s0
000ca9d8: andi	$a1, $s3, 0xff
000ca9dc: jal	0xbe7c0
000ca9e0: move	$fp, $v0
000ca9e4: beqz	$v0, 0xca9f4
000ca9e8: move	$a0, $v0
000ca9ec: jal	0
000ca9f0: move	$a1, $fp
000ca9f4: lw	$v0, ($s4)
000ca9f8: andi	$v0, $v0, 0x1000
000ca9fc: beqz	$v0, 0xcaa28
000caa00: move	$a0, $zero
000caa04: lw	$v0, 0x1b0($s5)
000caa08: andi	$v0, $v0, 1
000caa0c: beqz	$v0, 0xcaa28
000caa10: lw	$a2, 0x48($sp)
000caa14: move	$a3, $fp
000caa18: move	$a0, $s6
000caa1c: jal	0
000caa20: move	$a1, $s3
000caa24: move	$a0, $zero
000caa28: jal	0
000caa2c: move	$a1, $s7
000caa30: addiu	$s3, $s3, 1
000caa34: bnez	$v0, 0xca9b8
000caa38: addiu	$a2, $zero, 0xa
000caa3c: lui	$a0, 0
000caa40: addiu	$v0, $zero, 1
000caa44: addiu	$a0, $a0, 0
000caa48: move	$a1, $s2
000caa4c: addiu	$a2, $zero, 0x19
000caa50: move	$a3, $s1
000caa54: jal	0
000caa58: sw	$v0, 0x10($sp)
000caa5c: beqz	$v0, 0xcaabc
000caa60: lui	$a0, 0
000caa64: move	$a0, $s2
000caa68: move	$a1, $zero
000caa6c: jal	0
000caa70: addiu	$a2, $zero, 0xa
000caa74: lui	$v1, 0x24
000caa78: addu	$v1, $s0, $v1
000caa7c: sltu	$a0, $zero, $v0
000caa80: sb	$a0, 0x6d7($v1)
000caa84: lui	$v1, 0
000caa88: lw	$v1, ($v1)
000caa8c: andi	$v1, $v1, 0x1000
000caa90: beqz	$v1, 0xcaab8
000caa94: lui	$v1, 0
000caa98: lw	$v1, 0x1b0($v1)
000caa9c: andi	$v1, $v1, 1
000caaa0: beqz	$v1, 0xcaabc
000caaa4: lui	$a0, 0
000caaa8: lui	$a0, 0
000caaac: addiu	$a0, $a0, 0
000caab0: jal	0
000caab4: move	$a1, $v0
000caab8: lui	$a0, 0
000caabc: lw	$a1, 0x28($sp)
000caac0: addiu	$v0, $zero, 1
000caac4: addiu	$a0, $a0, 0
000caac8: addiu	$a2, $zero, 0x80
000caacc: move	$a3, $s1
000caad0: jal	0
000caad4: sw	$v0, 0x10($sp)
000caad8: beqz	$v0, 0xcab00
000caadc: lui	$a0, 0
000caae0: lw	$a0, 0x28($sp)
000caae4: move	$a1, $zero
000caae8: jal	0
000caaec: addiu	$a2, $zero, 0xa
000caaf0: lui	$v1, 0x24
000caaf4: addu	$v1, $s0, $v1
000caaf8: sb	$v0, -0x7f13($v1)
000caafc: lui	$a0, 0
000cab00: lw	$a1, 0x28($sp)
000cab04: addiu	$v0, $zero, 1
000cab08: addiu	$a0, $a0, 0
000cab0c: addiu	$a2, $zero, 0x20
000cab10: move	$a3, $s1
000cab14: jal	0
000cab18: sw	$v0, 0x10($sp)
000cab1c: beqz	$v0, 0xcad98
000cab20: lui	$a0, 0
000cab24: lw	$a0, 0x28($sp)
000cab28: lui	$s7, 0
000cab2c: jal	0
000cab30: addiu	$a1, $s7, 0
000cab34: move	$v1, $v0
000cab38: lui	$v0, 0xd
000cab3c: ori	$s3, $v0, 0x1dd1
000cab40: addiu	$a0, $s0, 0x484
000cab44: addu	$s3, $s0, $s3
000cab48: sw	$a0, 0x48($sp)
000cab4c: move	$s2, $zero
000cab50: addu	$s6, $s0, $v0
000cab54: j	0xcad8c
000cab58: ori	$fp, $v0, 0x1db8
000cab5c: lbu	$v0, 0x1db2($s6)
000cab60: slt	$v0, $s2, $v0
000cab64: beqz	$v0, 0xcad94
000cab68: addiu	$v0, $zero, 0x1688
000cab6c: mul	$s4, $s2, $v0
000cab70: sw	$v1, 0x60($sp)
000cab74: addu	$a0, $s4, $fp
000cab78: jal	0
000cab7c: addu	$a0, $s0, $a0
000cab80: lw	$v1, 0x60($sp)
000cab84: move	$a1, $zero
000cab88: move	$a0, $v1
000cab8c: addiu	$a2, $zero, 0xa
000cab90: jal	0
000cab94: move	$s5, $v0
000cab98: lbu	$v1, ($s3)
000cab9c: sltiu	$v1, $v1, 0xf
000caba0: bnez	$v1, 0xcabc0
000caba4: andi	$v0, $v0, 0xff
000caba8: lui	$v1, 0xd
000cabac: ori	$v1, $v1, 0x2778
000cabb0: addu	$s4, $s4, $v1
000cabb4: addu	$s4, $s0, $s4
000cabb8: j	0xcabd4
000cabbc: addiu	$s4, $s4, 2
000cabc0: lui	$a0, 0xd
000cabc4: ori	$a0, $a0, 0x2770
000cabc8: addu	$s4, $s4, $a0
000cabcc: addu	$s4, $s0, $s4
000cabd0: addiu	$s4, $s4, 8
000cabd4: lhu	$v1, ($s4)
000cabd8: sltiu	$a0, $v0, 5
000cabdc: ins	$v1, $s5, 7, 2
000cabe0: sh	$v1, ($s4)
000cabe4: beqz	$a0, 0xcacfc
000cabe8: move	$a1, $v1
000cabec: lui	$a2, 0
000cabf0: sll	$v0, $v0, 2
000cabf4: addiu	$a2, $a2, 0x5f2c
000cabf8: addu	$v0, $a2, $v0
000cabfc: lw	$v0, ($v0)
000cac00: jr	$v0
000cac04: nop	
000cac08: lw	$v1, 0x48($sp)
000cac0c: lhu	$v0, ($v1)
000cac10: sh	$v0, ($s4)
000cac14: lbu	$v1, ($s3)
000cac18: sltiu	$v1, $v1, 0xf
000cac1c: beqz	$v1, 0xcac38
000cac20: addiu	$v1, $zero, 1
000cac24: ins	$v0, $zero, 0xd, 3
000cac28: ins	$v0, $zero, 7, 2
000cac2c: ins	$v0, $zero, 0, 6
000cac30: j	0xcad74
000cac34: sh	$v0, ($s4)
000cac38: ins	$v0, $v1, 0xd, 3
000cac3c: lui	$a0, 0
000cac40: ins	$v0, $zero, 7, 2
000cac44: addiu	$a0, $a0, 0
000cac48: sh	$v0, ($s4)
000cac4c: lbu	$v1, 4($a0)
000cac50: ins	$v0, $v1, 0, 6
000cac54: j	0xcad74
000cac58: sh	$v0, ($s4)
000cac5c: lbu	$v0, ($s3)
000cac60: sltiu	$v0, $v0, 0xf
000cac64: beqz	$v0, 0xcac7c
000cac68: lui	$a2, 0
000cac6c: ins	$v1, $zero, 0xd, 3
000cac70: ins	$v1, $zero, 7, 2
000cac74: j	0xcad74
000cac78: sh	$v1, ($s4)
000cac7c: lw	$v0, ($a2)
000cac80: andi	$v0, $v0, 0x1000
000cac84: beqz	$v0, 0xcacb8
000cac88: addiu	$v0, $zero, 1
000cac8c: lui	$v1, 0
000cac90: addiu	$v1, $v1, 0
000cac94: lw	$v0, 0x30($v1)
000cac98: andi	$v0, $v0, 1
000cac9c: beqz	$v0, 0xcacb8
000caca0: addiu	$v0, $zero, 1
000caca4: lui	$a0, 0
000caca8: jal	0
000cacac: addiu	$a0, $a0, 0
000cacb0: lhu	$a1, ($s4)
000cacb4: addiu	$v0, $zero, 1
000cacb8: ins	$a1, $v0, 0xd, 3
000cacbc: ins	$a1, $zero, 7, 2
000cacc0: j	0xcad74
000cacc4: sh	$a1, ($s4)
000cacc8: addiu	$v0, $zero, 1
000caccc: ins	$v1, $v0, 0xd, 3
000cacd0: ins	$v1, $zero, 7, 2
000cacd4: j	0xcad74
000cacd8: sh	$v1, ($s4)
000cacdc: addiu	$a0, $zero, 2
000cace0: ins	$v1, $a0, 0xd, 3
000cace4: j	0xcad74
000cace8: sh	$v1, ($s4)
000cacec: addiu	$a1, $zero, 4
000cacf0: ins	$v1, $a1, 0xd, 3
000cacf4: j	0xcad74
000cacf8: sh	$v1, ($s4)
000cacfc: lui	$a2, 0
000cad00: lw	$v1, ($a2)
000cad04: andi	$v1, $v1, 0x1000
000cad08: beqz	$v1, 0xcad68
000cad0c: lui	$a0, 0
000cad10: addiu	$a0, $a0, 0
000cad14: lw	$v1, 0x30($a0)
000cad18: andi	$v1, $v1, 1
000cad1c: beqz	$v1, 0xcad6c
000cad20: ins	$a1, $zero, 0xd, 3
000cad24: lui	$a0, 0
000cad28: move	$a1, $v0
000cad2c: jal	0
000cad30: addiu	$a0, $a0, 0
000cad34: lui	$a1, 0
000cad38: lw	$v0, ($a1)
000cad3c: andi	$v0, $v0, 0x1000
000cad40: beqz	$v0, 0xcad64
000cad44: lui	$a2, 0
000cad48: addiu	$a2, $a2, 0
000cad4c: lw	$v0, 0x30($a2)
000cad50: andi	$v0, $v0, 1
000cad54: beqz	$v0, 0xcad64
000cad58: lui	$a0, 0
000cad5c: jal	0
000cad60: addiu	$a0, $a0, 0
000cad64: lhu	$a1, ($s4)
000cad68: ins	$a1, $zero, 0xd, 3
000cad6c: ins	$a1, $zero, 7, 2
000cad70: sh	$a1, ($s4)
000cad74: move	$a0, $zero
000cad78: jal	0
000cad7c: addiu	$a1, $s7, 0
000cad80: move	$v1, $v0
000cad84: addiu	$s2, $s2, 1
000cad88: addiu	$s3, $s3, 0x1688
000cad8c: bnez	$v1, 0xcab5c
000cad90: nop	
000cad94: lui	$a0, 0
000cad98: lw	$a1, 0x28($sp)
000cad9c: addiu	$v0, $zero, 1
000cada0: addiu	$a0, $a0, 0
000cada4: addiu	$a2, $zero, 0x20
000cada8: move	$a3, $s1
000cadac: jal	0
000cadb0: sw	$v0, 0x10($sp)
000cadb4: beqz	$v0, 0xcaf70
000cadb8: lui	$a0, 0
000cadbc: lui	$fp, 0xd
000cadc0: lui	$s7, 0
000cadc4: lw	$a0, 0x28($sp)
000cadc8: addiu	$a1, $s7, 0
000cadcc: ori	$s3, $fp, 0x1dd1
000cadd0: jal	0
000cadd4: addu	$s4, $s0, $fp
000cadd8: addu	$s3, $s0, $s3
000caddc: addiu	$s7, $s7, 0
000cade0: move	$s2, $zero
000cade4: addiu	$s5, $zero, 0x1688
000cade8: ori	$fp, $fp, 0x2770
000cadec: j	0xcaf64
000cadf0: addiu	$s6, $zero, 1
000cadf4: lbu	$v1, 0x1db2($s4)
000cadf8: slt	$v1, $s2, $v1
000cadfc: beqz	$v1, 0xcaf6c
000cae00: move	$a0, $v0
000cae04: move	$a1, $zero
000cae08: jal	0
000cae0c: addiu	$a2, $zero, 0xa
000cae10: lbu	$v1, ($s3)
000cae14: sltiu	$v1, $v1, 0xf
000cae18: bnez	$v1, 0xcae3c
000cae1c: andi	$v0, $v0, 0xff
000cae20: mul	$a2, $s2, $s5
000cae24: lui	$a1, 0xd
000cae28: ori	$a1, $a1, 0x2778
000cae2c: addu	$a0, $a2, $a1
000cae30: addu	$a0, $s0, $a0
000cae34: j	0xcae4c
000cae38: addiu	$a0, $a0, 2
000cae3c: mul	$a1, $s2, $s5
000cae40: addu	$a0, $a1, $fp
000cae44: addu	$a0, $s0, $a0
000cae48: addiu	$a0, $a0, 8
000cae4c: lhu	$a1, ($a0)
000cae50: ext	$a2, $a1, 0xd, 3
000cae54: beqz	$a2, 0xcae6c
000cae58: nop	
000cae5c: bne	$a2, $s6, 0xcaf48
000cae60: sltiu	$v1, $v0, 8
000cae64: j	0xcaf0c
000cae68: nop	
000cae6c: bnez	$v1, 0xcaeac
000cae70: sltiu	$v1, $v0, 4
000cae74: lui	$a2, 0
000cae78: lw	$v0, ($a2)
000cae7c: andi	$v0, $v0, 0x1000
000cae80: beqz	$v0, 0xcaf50
000cae84: lui	$v1, 0
000cae88: addiu	$v1, $v1, 0
000cae8c: lw	$v0, 0x30($v1)
000cae90: andi	$v0, $v0, 1
000cae94: beqz	$v0, 0xcaf50
000cae98: lui	$a0, 0
000cae9c: jal	0
000caea0: addiu	$a0, $a0, 0
000caea4: j	0xcaf54
000caea8: move	$a0, $zero
000caeac: bnez	$v1, 0xcaec4
000caeb0: addiu	$v1, $v0, -8
000caeb4: andi	$v1, $v1, 0xff
000caeb8: sltiu	$v1, $v1, 4
000caebc: beqz	$v1, 0xcaed4
000caec0: nop	
000caec4: lhu	$v1, ($a0)
000caec8: ins	$v1, $v0, 0, 6
000caecc: j	0xcaf50
000caed0: sh	$v1, ($a0)
000caed4: lui	$a0, 0
000caed8: lw	$v0, ($a0)
000caedc: andi	$v0, $v0, 0x1000
000caee0: beqz	$v0, 0xcaf50
000caee4: lui	$a1, 0
000caee8: addiu	$a1, $a1, 0
000caeec: lw	$v0, 0x30($a1)
000caef0: andi	$v0, $v0, 1
000caef4: beqz	$v0, 0xcaf50
000caef8: lui	$a0, 0
000caefc: jal	0
000caf00: addiu	$a0, $a0, 0
000caf04: j	0xcaf54
000caf08: move	$a0, $zero
000caf0c: bnez	$v1, 0xcaf48
000caf10: lui	$a2, 0
000caf14: lw	$v0, ($a2)
000caf18: andi	$v0, $v0, 0x1000
000caf1c: beqz	$v0, 0xcaf50
000caf20: lui	$v1, 0
000caf24: addiu	$v1, $v1, 0
000caf28: lw	$v0, 0x30($v1)
000caf2c: andi	$v0, $v0, 1
000caf30: beqz	$v0, 0xcaf50
000caf34: lui	$a0, 0
000caf38: jal	0
000caf3c: addiu	$a0, $a0, 0
000caf40: j	0xcaf54
000caf44: move	$a0, $zero
000caf48: ins	$a1, $v0, 0, 6
000caf4c: sh	$a1, ($a0)
000caf50: move	$a0, $zero
000caf54: jal	0
000caf58: move	$a1, $s7
000caf5c: addiu	$s2, $s2, 1
000caf60: addiu	$s3, $s3, 0x1688
000caf64: bnez	$v0, 0xcadf4
000caf68: nop	
000caf6c: lui	$a0, 0
000caf70: lw	$a1, 0x28($sp)
000caf74: addiu	$v0, $zero, 1
000caf78: addiu	$a0, $a0, 0
000caf7c: addiu	$a2, $zero, 0x100
000caf80: move	$a3, $s1
000caf84: jal	0
000caf88: sw	$v0, 0x10($sp)
000caf8c: beqz	$v0, 0xcb01c
000caf90: lui	$a0, 0
000caf94: lw	$a0, 0x28($sp)
000caf98: move	$a1, $zero
000caf9c: jal	0
000cafa0: addiu	$a2, $zero, 0xa
000cafa4: lui	$v1, 1
000cafa8: slt	$v1, $v0, $v1
000cafac: beqz	$v1, 0xcafc8
000cafb0: nop	
000cafb4: beqz	$v0, 0xcafc8
000cafb8: lui	$v1, 0x24
000cafbc: addu	$v1, $s0, $v1
000cafc0: j	0xcafd8
000cafc4: sw	$v0, -0x3fc0($v1)
000cafc8: lui	$v0, 0x24
000cafcc: addu	$v0, $s0, $v0
000cafd0: addiu	$v1, $zero, 0x400
000cafd4: sw	$v1, -0x3fc0($v0)
000cafd8: lui	$v0, 0
000cafdc: lw	$v0, ($v0)
000cafe0: andi	$v0, $v0, 0x1000
000cafe4: beqz	$v0, 0xcb01c
000cafe8: lui	$a0, 0
000cafec: lui	$v0, 0
000caff0: lw	$v0, 0xb0($v0)
000caff4: andi	$v0, $v0, 1
000caff8: beqz	$v0, 0xcb020
000caffc: lw	$a1, 0x28($sp)
000cb000: lui	$v0, 0x24
000cb004: addu	$v0, $s0, $v0
000cb008: lui	$a0, 0
000cb00c: lw	$a1, -0x3fc0($v0)
000cb010: jal	0
000cb014: addiu	$a0, $a0, 0
000cb018: lui	$a0, 0
000cb01c: lw	$a1, 0x28($sp)
000cb020: addiu	$v0, $zero, 1
000cb024: addiu	$a0, $a0, 0
000cb028: addiu	$a2, $zero, 0xa
000cb02c: move	$a3, $s1
000cb030: jal	0
000cb034: sw	$v0, 0x10($sp)
000cb038: beqz	$v0, 0xcb098
000cb03c: lui	$a0, 0
000cb040: lw	$a0, 0x28($sp)
000cb044: move	$a1, $zero
000cb048: jal	0
000cb04c: addiu	$a2, $zero, 0xa
000cb050: lui	$v1, 0x36
000cb054: addu	$v1, $s0, $v1
000cb058: sb	$v0, 0x5bb6($v1)
000cb05c: lui	$v1, 0
000cb060: lw	$v1, ($v1)
000cb064: andi	$v1, $v1, 0x1000
000cb068: beqz	$v1, 0xcb098
000cb06c: lui	$a0, 0
000cb070: lui	$v1, 0
000cb074: lw	$v1, 0x30($v1)
000cb078: andi	$v1, $v1, 1
000cb07c: beqz	$v1, 0xcb09c
000cb080: lw	$a1, 0x28($sp)
000cb084: lui	$a0, 0
000cb088: addiu	$a0, $a0, 0
000cb08c: jal	0
000cb090: move	$a1, $v0
000cb094: lui	$a0, 0
000cb098: lw	$a1, 0x28($sp)
000cb09c: addiu	$v0, $zero, 1
000cb0a0: addiu	$a0, $a0, 0
000cb0a4: addiu	$a2, $zero, 0xa
000cb0a8: move	$a3, $s1
000cb0ac: jal	0
000cb0b0: sw	$v0, 0x10($sp)
000cb0b4: beqz	$v0, 0xcb110
000cb0b8: lw	$a1, 0x28($sp)
000cb0bc: lw	$a0, 0x28($sp)
000cb0c0: move	$a1, $zero
000cb0c4: jal	0
000cb0c8: addiu	$a2, $zero, 0xa
000cb0cc: lui	$v1, 0x36
000cb0d0: addu	$v1, $s0, $v1
000cb0d4: andi	$a1, $v0, 0xff
000cb0d8: lui	$v0, 0
000cb0dc: sb	$a1, 0x5c64($v1)
000cb0e0: lw	$v0, ($v0)
000cb0e4: andi	$v0, $v0, 0x1000
000cb0e8: beqz	$v0, 0xcb10c
000cb0ec: lui	$v0, 0
000cb0f0: lw	$v0, 0x30($v0)
000cb0f4: andi	$v0, $v0, 1
000cb0f8: beqz	$v0, 0xcb10c
000cb0fc: nop	
000cb100: lui	$a0, 0
000cb104: jal	0
000cb108: addiu	$a0, $a0, 0
000cb10c: lw	$a1, 0x28($sp)
000cb110: move	$a2, $s1
000cb114: jal	0
000cb118: move	$a0, $s0
000cb11c: lw	$a1, 0x28($sp)
000cb120: move	$a0, $s0
000cb124: jal	0
000cb128: move	$a2, $s1
000cb12c: lw	$a1, 0x28($sp)
000cb130: move	$a0, $s0
000cb134: jal	0
000cb138: move	$a2, $s1
000cb13c: jal	0
000cb140: lw	$a0, 0x28($sp)
000cb144: move	$v0, $zero
000cb148: lw	$ra, 0x94($sp)
000cb14c: lw	$fp, 0x90($sp)
000cb150: lw	$s7, 0x8c($sp)
000cb154: lw	$s6, 0x88($sp)
000cb158: lw	$s5, 0x84($sp)
000cb15c: lw	$s4, 0x80($sp)
000cb160: lw	$s3, 0x7c($sp)
000cb164: lw	$s2, 0x78($sp)
000cb168: lw	$s1, 0x74($sp)
000cb16c: lw	$s0, 0x70($sp)
000cb170: jr	$ra
000cb174: addiu	$sp, $sp, 0x98
