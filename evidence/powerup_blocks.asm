===== PowerUpCckOfdm (0xc4154 - 0xc4298) =====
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

===== PowerUpHT20 (0xc4298 - 0xc4584) =====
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

===== PowerUpHT40 (0xc4584 - 0xc4870) =====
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

===== PowerUpVHT20 (0xc4870 - 0xc4b5c) =====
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

===== PowerUpVHT40 (0xc4b5c - 0xc4e48) =====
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

===== PowerUpVHT80 (0xc4e48 - 0xc5134) =====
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

===== PowerUpVHT160 (0xc5134 - 0xc5400) =====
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

