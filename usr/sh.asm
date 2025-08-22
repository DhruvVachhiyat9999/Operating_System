
_sh:     file format elf32-littlearm


Disassembly of section .text:

00000000 <runcmd>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24dd028 	sub	sp, sp, #40	; 0x28
       c:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
      10:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
      14:	e3530000 	cmp	r3, #0
      18:	1a000000 	bne	20 <runcmd+0x20>
      1c:	eb00080e 	bl	205c <exit>
      20:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
      24:	e5933000 	ldr	r3, [r3]
      28:	e2433001 	sub	r3, r3, #1
      2c:	e3530004 	cmp	r3, #4
      30:	979ff103 	ldrls	pc, [pc, r3, lsl #2]
      34:	ea000004 	b	4c <runcmd+0x4c>
      38:	00000054 	.word	0x00000054
      3c:	000000a8 	.word	0x000000a8
      40:	00000168 	.word	0x00000168
      44:	00000114 	.word	0x00000114
      48:	0000024c 	.word	0x0000024c
      4c:	e59f0228 	ldr	r0, [pc, #552]	; 27c <runcmd+0x27c>
      50:	eb0003b5 	bl	f2c <panic>
      54:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
      58:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
      5c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
      60:	e5933004 	ldr	r3, [r3, #4]
      64:	e3530000 	cmp	r3, #0
      68:	1a000000 	bne	70 <runcmd+0x70>
      6c:	eb0007fa 	bl	205c <exit>
      70:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
      74:	e5932004 	ldr	r2, [r3, #4]
      78:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
      7c:	e2833004 	add	r3, r3, #4
      80:	e1a01003 	mov	r1, r3
      84:	e1a00002 	mov	r0, r2
      88:	eb000832 	bl	2158 <exec>
      8c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
      90:	e5933004 	ldr	r3, [r3, #4]
      94:	e1a02003 	mov	r2, r3
      98:	e59f11e0 	ldr	r1, [pc, #480]	; 280 <runcmd+0x280>
      9c:	e3a00002 	mov	r0, #2
      a0:	eb00090c 	bl	24d8 <printf>
      a4:	ea000073 	b	278 <runcmd+0x278>
      a8:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
      ac:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
      b0:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
      b4:	e5933014 	ldr	r3, [r3, #20]
      b8:	e1a00003 	mov	r0, r3
      bc:	eb000813 	bl	2110 <close>
      c0:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
      c4:	e5932008 	ldr	r2, [r3, #8]
      c8:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
      cc:	e5933010 	ldr	r3, [r3, #16]
      d0:	e1a01003 	mov	r1, r3
      d4:	e1a00002 	mov	r0, r2
      d8:	eb000827 	bl	217c <open>
      dc:	e1a03000 	mov	r3, r0
      e0:	e3530000 	cmp	r3, #0
      e4:	aa000006 	bge	104 <runcmd+0x104>
      e8:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
      ec:	e5933008 	ldr	r3, [r3, #8]
      f0:	e1a02003 	mov	r2, r3
      f4:	e59f1188 	ldr	r1, [pc, #392]	; 284 <runcmd+0x284>
      f8:	e3a00002 	mov	r0, #2
      fc:	eb0008f5 	bl	24d8 <printf>
     100:	eb0007d5 	bl	205c <exit>
     104:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     108:	e5933004 	ldr	r3, [r3, #4]
     10c:	e1a00003 	mov	r0, r3
     110:	ebffffba 	bl	0 <runcmd>
     114:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
     118:	e50b300c 	str	r3, [fp, #-12]
     11c:	eb00038c 	bl	f54 <fork1>
     120:	e1a03000 	mov	r3, r0
     124:	e3530000 	cmp	r3, #0
     128:	1a000003 	bne	13c <runcmd+0x13c>
     12c:	e51b300c 	ldr	r3, [fp, #-12]
     130:	e5933004 	ldr	r3, [r3, #4]
     134:	e1a00003 	mov	r0, r3
     138:	ebffffb0 	bl	0 <runcmd>
     13c:	eb000384 	bl	f54 <fork1>
     140:	e1a03000 	mov	r3, r0
     144:	e3530000 	cmp	r3, #0
     148:	1a000003 	bne	15c <runcmd+0x15c>
     14c:	e51b300c 	ldr	r3, [fp, #-12]
     150:	e5933008 	ldr	r3, [r3, #8]
     154:	e1a00003 	mov	r0, r3
     158:	ebffffa8 	bl	0 <runcmd>
     15c:	eb0007c7 	bl	2080 <wait>
     160:	eb0007c6 	bl	2080 <wait>
     164:	ea000043 	b	278 <runcmd+0x278>
     168:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
     16c:	e50b3010 	str	r3, [fp, #-16]
     170:	e24b3020 	sub	r3, fp, #32
     174:	e1a00003 	mov	r0, r3
     178:	eb0007c9 	bl	20a4 <pipe>
     17c:	e1a03000 	mov	r3, r0
     180:	e3530000 	cmp	r3, #0
     184:	aa000001 	bge	190 <runcmd+0x190>
     188:	e59f00f8 	ldr	r0, [pc, #248]	; 288 <runcmd+0x288>
     18c:	eb000366 	bl	f2c <panic>
     190:	eb00036f 	bl	f54 <fork1>
     194:	e1a03000 	mov	r3, r0
     198:	e3530000 	cmp	r3, #0
     19c:	1a00000e 	bne	1dc <runcmd+0x1dc>
     1a0:	e3a00001 	mov	r0, #1
     1a4:	eb0007d9 	bl	2110 <close>
     1a8:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     1ac:	e1a00003 	mov	r0, r3
     1b0:	eb000830 	bl	2278 <dup>
     1b4:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     1b8:	e1a00003 	mov	r0, r3
     1bc:	eb0007d3 	bl	2110 <close>
     1c0:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     1c4:	e1a00003 	mov	r0, r3
     1c8:	eb0007d0 	bl	2110 <close>
     1cc:	e51b3010 	ldr	r3, [fp, #-16]
     1d0:	e5933004 	ldr	r3, [r3, #4]
     1d4:	e1a00003 	mov	r0, r3
     1d8:	ebffff88 	bl	0 <runcmd>
     1dc:	eb00035c 	bl	f54 <fork1>
     1e0:	e1a03000 	mov	r3, r0
     1e4:	e3530000 	cmp	r3, #0
     1e8:	1a00000e 	bne	228 <runcmd+0x228>
     1ec:	e3a00000 	mov	r0, #0
     1f0:	eb0007c6 	bl	2110 <close>
     1f4:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     1f8:	e1a00003 	mov	r0, r3
     1fc:	eb00081d 	bl	2278 <dup>
     200:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     204:	e1a00003 	mov	r0, r3
     208:	eb0007c0 	bl	2110 <close>
     20c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     210:	e1a00003 	mov	r0, r3
     214:	eb0007bd 	bl	2110 <close>
     218:	e51b3010 	ldr	r3, [fp, #-16]
     21c:	e5933008 	ldr	r3, [r3, #8]
     220:	e1a00003 	mov	r0, r3
     224:	ebffff75 	bl	0 <runcmd>
     228:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     22c:	e1a00003 	mov	r0, r3
     230:	eb0007b6 	bl	2110 <close>
     234:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     238:	e1a00003 	mov	r0, r3
     23c:	eb0007b3 	bl	2110 <close>
     240:	eb00078e 	bl	2080 <wait>
     244:	eb00078d 	bl	2080 <wait>
     248:	ea00000a 	b	278 <runcmd+0x278>
     24c:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
     250:	e50b3008 	str	r3, [fp, #-8]
     254:	eb00033e 	bl	f54 <fork1>
     258:	e1a03000 	mov	r3, r0
     25c:	e3530000 	cmp	r3, #0
     260:	1a000003 	bne	274 <runcmd+0x274>
     264:	e51b3008 	ldr	r3, [fp, #-8]
     268:	e5933004 	ldr	r3, [r3, #4]
     26c:	e1a00003 	mov	r0, r3
     270:	ebffff62 	bl	0 <runcmd>
     274:	e1a00000 	nop			; (mov r0, r0)
     278:	eb000777 	bl	205c <exit>
     27c:	00002cf0 	.word	0x00002cf0
     280:	00002cf8 	.word	0x00002cf8
     284:	00002d08 	.word	0x00002d08
     288:	00002d18 	.word	0x00002d18

0000028c <backspace_n>:
     28c:	e92d4800 	push	{fp, lr}
     290:	e28db004 	add	fp, sp, #4
     294:	e24dd008 	sub	sp, sp, #8
     298:	e50b0008 	str	r0, [fp, #-8]
     29c:	ea000002 	b	2ac <backspace_n+0x20>
     2a0:	e59f1028 	ldr	r1, [pc, #40]	; 2d0 <backspace_n+0x44>
     2a4:	e3a00001 	mov	r0, #1
     2a8:	eb00088a 	bl	24d8 <printf>
     2ac:	e51b3008 	ldr	r3, [fp, #-8]
     2b0:	e2432001 	sub	r2, r3, #1
     2b4:	e50b2008 	str	r2, [fp, #-8]
     2b8:	e3530000 	cmp	r3, #0
     2bc:	cafffff7 	bgt	2a0 <backspace_n+0x14>
     2c0:	e1a00000 	nop			; (mov r0, r0)
     2c4:	e1a00000 	nop			; (mov r0, r0)
     2c8:	e24bd004 	sub	sp, fp, #4
     2cc:	e8bd8800 	pop	{fp, pc}
     2d0:	00002d20 	.word	0x00002d20

000002d4 <is_prefix_n>:
     2d4:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     2d8:	e28db000 	add	fp, sp, #0
     2dc:	e24dd01c 	sub	sp, sp, #28
     2e0:	e50b0010 	str	r0, [fp, #-16]
     2e4:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     2e8:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     2ec:	e3a03000 	mov	r3, #0
     2f0:	e50b3008 	str	r3, [fp, #-8]
     2f4:	ea00000e 	b	334 <is_prefix_n+0x60>
     2f8:	e51b3008 	ldr	r3, [fp, #-8]
     2fc:	e51b2010 	ldr	r2, [fp, #-16]
     300:	e0823003 	add	r3, r2, r3
     304:	e5d32000 	ldrb	r2, [r3]
     308:	e51b3008 	ldr	r3, [fp, #-8]
     30c:	e51b1018 	ldr	r1, [fp, #-24]	; 0xffffffe8
     310:	e0813003 	add	r3, r1, r3
     314:	e5d33000 	ldrb	r3, [r3]
     318:	e1520003 	cmp	r2, r3
     31c:	0a000001 	beq	328 <is_prefix_n+0x54>
     320:	e3a03000 	mov	r3, #0
     324:	ea000007 	b	348 <is_prefix_n+0x74>
     328:	e51b3008 	ldr	r3, [fp, #-8]
     32c:	e2833001 	add	r3, r3, #1
     330:	e50b3008 	str	r3, [fp, #-8]
     334:	e51b2008 	ldr	r2, [fp, #-8]
     338:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     33c:	e1520003 	cmp	r2, r3
     340:	baffffec 	blt	2f8 <is_prefix_n+0x24>
     344:	e3a03001 	mov	r3, #1
     348:	e1a00003 	mov	r0, r3
     34c:	e28bd000 	add	sp, fp, #0
     350:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     354:	e12fff1e 	bx	lr

00000358 <lcp_beyond>:
     358:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     35c:	e28db000 	add	fp, sp, #0
     360:	e24dd024 	sub	sp, sp, #36	; 0x24
     364:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
     368:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
     36c:	e50b2020 	str	r2, [fp, #-32]	; 0xffffffe0
     370:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     374:	e3530000 	cmp	r3, #0
     378:	1a000001 	bne	384 <lcp_beyond+0x2c>
     37c:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     380:	ea00002f 	b	444 <lcp_beyond+0xec>
     384:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     388:	e50b3008 	str	r3, [fp, #-8]
     38c:	e3a03000 	mov	r3, #0
     390:	e54b3009 	strb	r3, [fp, #-9]
     394:	e3a03000 	mov	r3, #0
     398:	e50b3010 	str	r3, [fp, #-16]
     39c:	ea00001d 	b	418 <lcp_beyond+0xc0>
     3a0:	e51b2010 	ldr	r2, [fp, #-16]
     3a4:	e1a03002 	mov	r3, r2
     3a8:	e1a03203 	lsl	r3, r3, #4
     3ac:	e0433002 	sub	r3, r3, r2
     3b0:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
     3b4:	e0822003 	add	r2, r2, r3
     3b8:	e51b3008 	ldr	r3, [fp, #-8]
     3bc:	e0823003 	add	r3, r2, r3
     3c0:	e5d33000 	ldrb	r3, [r3]
     3c4:	e54b3011 	strb	r3, [fp, #-17]	; 0xffffffef
     3c8:	e55b3011 	ldrb	r3, [fp, #-17]	; 0xffffffef
     3cc:	e3530000 	cmp	r3, #0
     3d0:	1a000001 	bne	3dc <lcp_beyond+0x84>
     3d4:	e51b3008 	ldr	r3, [fp, #-8]
     3d8:	ea000019 	b	444 <lcp_beyond+0xec>
     3dc:	e51b3010 	ldr	r3, [fp, #-16]
     3e0:	e3530000 	cmp	r3, #0
     3e4:	1a000002 	bne	3f4 <lcp_beyond+0x9c>
     3e8:	e55b3011 	ldrb	r3, [fp, #-17]	; 0xffffffef
     3ec:	e54b3009 	strb	r3, [fp, #-9]
     3f0:	ea000005 	b	40c <lcp_beyond+0xb4>
     3f4:	e55b2011 	ldrb	r2, [fp, #-17]	; 0xffffffef
     3f8:	e55b3009 	ldrb	r3, [fp, #-9]
     3fc:	e1520003 	cmp	r2, r3
     400:	0a000001 	beq	40c <lcp_beyond+0xb4>
     404:	e51b3008 	ldr	r3, [fp, #-8]
     408:	ea00000d 	b	444 <lcp_beyond+0xec>
     40c:	e51b3010 	ldr	r3, [fp, #-16]
     410:	e2833001 	add	r3, r3, #1
     414:	e50b3010 	str	r3, [fp, #-16]
     418:	e51b2010 	ldr	r2, [fp, #-16]
     41c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     420:	e1520003 	cmp	r2, r3
     424:	baffffdd 	blt	3a0 <lcp_beyond+0x48>
     428:	e51b3008 	ldr	r3, [fp, #-8]
     42c:	e2833001 	add	r3, r3, #1
     430:	e50b3008 	str	r3, [fp, #-8]
     434:	e51b3008 	ldr	r3, [fp, #-8]
     438:	e353000d 	cmp	r3, #13
     43c:	daffffd2 	ble	38c <lcp_beyond+0x34>
     440:	e51b3008 	ldr	r3, [fp, #-8]
     444:	e1a00003 	mov	r0, r3
     448:	e28bd000 	add	sp, fp, #0
     44c:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     450:	e12fff1e 	bx	lr

00000454 <print_columns>:
     454:	e92d4800 	push	{fp, lr}
     458:	e28db004 	add	fp, sp, #4
     45c:	e24dd028 	sub	sp, sp, #40	; 0x28
     460:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
     464:	e50b102c 	str	r1, [fp, #-44]	; 0xffffffd4
     468:	e3a03000 	mov	r3, #0
     46c:	e50b3008 	str	r3, [fp, #-8]
     470:	e3a03000 	mov	r3, #0
     474:	e50b300c 	str	r3, [fp, #-12]
     478:	ea000011 	b	4c4 <print_columns+0x70>
     47c:	e51b200c 	ldr	r2, [fp, #-12]
     480:	e1a03002 	mov	r3, r2
     484:	e1a03203 	lsl	r3, r3, #4
     488:	e0433002 	sub	r3, r3, r2
     48c:	e51b2028 	ldr	r2, [fp, #-40]	; 0xffffffd8
     490:	e0823003 	add	r3, r2, r3
     494:	e1a00003 	mov	r0, r3
     498:	eb000680 	bl	1ea0 <strlen>
     49c:	e50b0020 	str	r0, [fp, #-32]	; 0xffffffe0
     4a0:	e51b2020 	ldr	r2, [fp, #-32]	; 0xffffffe0
     4a4:	e51b3008 	ldr	r3, [fp, #-8]
     4a8:	e1520003 	cmp	r2, r3
     4ac:	da000001 	ble	4b8 <print_columns+0x64>
     4b0:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     4b4:	e50b3008 	str	r3, [fp, #-8]
     4b8:	e51b300c 	ldr	r3, [fp, #-12]
     4bc:	e2833001 	add	r3, r3, #1
     4c0:	e50b300c 	str	r3, [fp, #-12]
     4c4:	e51b200c 	ldr	r2, [fp, #-12]
     4c8:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     4cc:	e1520003 	cmp	r2, r3
     4d0:	baffffe9 	blt	47c <print_columns+0x28>
     4d4:	e51b3008 	ldr	r3, [fp, #-8]
     4d8:	e3530000 	cmp	r3, #0
     4dc:	ca000001 	bgt	4e8 <print_columns+0x94>
     4e0:	e3a03001 	mov	r3, #1
     4e4:	e50b3008 	str	r3, [fp, #-8]
     4e8:	e51b3008 	ldr	r3, [fp, #-8]
     4ec:	e3530010 	cmp	r3, #16
     4f0:	da000001 	ble	4fc <print_columns+0xa8>
     4f4:	e3a03010 	mov	r3, #16
     4f8:	e50b3008 	str	r3, [fp, #-8]
     4fc:	e51b3008 	ldr	r3, [fp, #-8]
     500:	e2833002 	add	r3, r3, #2
     504:	e1a01003 	mov	r1, r3
     508:	e3a00050 	mov	r0, #80	; 0x50
     50c:	eb0009a4 	bl	2ba4 <__divsi3>
     510:	e1a03000 	mov	r3, r0
     514:	e50b3010 	str	r3, [fp, #-16]
     518:	e51b3010 	ldr	r3, [fp, #-16]
     51c:	e3530000 	cmp	r3, #0
     520:	ca000001 	bgt	52c <print_columns+0xd8>
     524:	e3a03001 	mov	r3, #1
     528:	e50b3010 	str	r3, [fp, #-16]
     52c:	e3a03000 	mov	r3, #0
     530:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     534:	ea000031 	b	600 <print_columns+0x1ac>
     538:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     53c:	e1a03002 	mov	r3, r2
     540:	e1a03203 	lsl	r3, r3, #4
     544:	e0433002 	sub	r3, r3, r2
     548:	e51b2028 	ldr	r2, [fp, #-40]	; 0xffffffd8
     54c:	e0823003 	add	r3, r2, r3
     550:	e1a02003 	mov	r2, r3
     554:	e59f10e8 	ldr	r1, [pc, #232]	; 644 <print_columns+0x1f0>
     558:	e3a00001 	mov	r0, #1
     55c:	eb0007dd 	bl	24d8 <printf>
     560:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     564:	e1a03002 	mov	r3, r2
     568:	e1a03203 	lsl	r3, r3, #4
     56c:	e0433002 	sub	r3, r3, r2
     570:	e51b2028 	ldr	r2, [fp, #-40]	; 0xffffffd8
     574:	e0823003 	add	r3, r2, r3
     578:	e1a00003 	mov	r0, r3
     57c:	eb000647 	bl	1ea0 <strlen>
     580:	e1a02000 	mov	r2, r0
     584:	e51b3008 	ldr	r3, [fp, #-8]
     588:	e0433002 	sub	r3, r3, r2
     58c:	e2833002 	add	r3, r3, #2
     590:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
     594:	e3a03000 	mov	r3, #0
     598:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     59c:	ea000005 	b	5b8 <print_columns+0x164>
     5a0:	e59f10a0 	ldr	r1, [pc, #160]	; 648 <print_columns+0x1f4>
     5a4:	e3a00001 	mov	r0, #1
     5a8:	eb0007ca 	bl	24d8 <printf>
     5ac:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     5b0:	e2833001 	add	r3, r3, #1
     5b4:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     5b8:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
     5bc:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     5c0:	e1520003 	cmp	r2, r3
     5c4:	bafffff5 	blt	5a0 <print_columns+0x14c>
     5c8:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     5cc:	e2833001 	add	r3, r3, #1
     5d0:	e51b1010 	ldr	r1, [fp, #-16]
     5d4:	e1a00003 	mov	r0, r3
     5d8:	eb0009bb 	bl	2ccc <__aeabi_idivmod>
     5dc:	e1a03001 	mov	r3, r1
     5e0:	e3530000 	cmp	r3, #0
     5e4:	1a000002 	bne	5f4 <print_columns+0x1a0>
     5e8:	e59f105c 	ldr	r1, [pc, #92]	; 64c <print_columns+0x1f8>
     5ec:	e3a00001 	mov	r0, #1
     5f0:	eb0007b8 	bl	24d8 <printf>
     5f4:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     5f8:	e2833001 	add	r3, r3, #1
     5fc:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     600:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     604:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     608:	e1520003 	cmp	r2, r3
     60c:	baffffc9 	blt	538 <print_columns+0xe4>
     610:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     614:	e51b1010 	ldr	r1, [fp, #-16]
     618:	e1a00003 	mov	r0, r3
     61c:	eb0009aa 	bl	2ccc <__aeabi_idivmod>
     620:	e1a03001 	mov	r3, r1
     624:	e3530000 	cmp	r3, #0
     628:	0a000002 	beq	638 <print_columns+0x1e4>
     62c:	e59f1018 	ldr	r1, [pc, #24]	; 64c <print_columns+0x1f8>
     630:	e3a00001 	mov	r0, #1
     634:	eb0007a7 	bl	24d8 <printf>
     638:	e1a00000 	nop			; (mov r0, r0)
     63c:	e24bd004 	sub	sp, fp, #4
     640:	e8bd8800 	pop	{fp, pc}
     644:	00002d24 	.word	0x00002d24
     648:	00002d28 	.word	0x00002d28
     64c:	00002d2c 	.word	0x00002d2c

00000650 <do_tab_completion>:
     650:	e92d4800 	push	{fp, lr}
     654:	e28db004 	add	fp, sp, #4
     658:	e24dde7f 	sub	sp, sp, #2032	; 0x7f0
     65c:	e50b07e8 	str	r0, [fp, #-2024]	; 0xfffff818
     660:	e50b17ec 	str	r1, [fp, #-2028]	; 0xfffff814
     664:	e50b27f0 	str	r2, [fp, #-2032]	; 0xfffff810
     668:	e51b37ec 	ldr	r3, [fp, #-2028]	; 0xfffff814
     66c:	e5933000 	ldr	r3, [r3]
     670:	e50b3008 	str	r3, [fp, #-8]
     674:	e51b3008 	ldr	r3, [fp, #-8]
     678:	e2833002 	add	r3, r3, #2
     67c:	e2033007 	and	r3, r3, #7
     680:	e2633008 	rsb	r3, r3, #8
     684:	e50b300c 	str	r3, [fp, #-12]
     688:	e51b300c 	ldr	r3, [fp, #-12]
     68c:	e3530000 	cmp	r3, #0
     690:	1a000001 	bne	69c <do_tab_completion+0x4c>
     694:	e3a03008 	mov	r3, #8
     698:	e50b300c 	str	r3, [fp, #-12]
     69c:	e51b000c 	ldr	r0, [fp, #-12]
     6a0:	ebfffef9 	bl	28c <backspace_n>
     6a4:	e51b3008 	ldr	r3, [fp, #-8]
     6a8:	e2433001 	sub	r3, r3, #1
     6ac:	e50b3010 	str	r3, [fp, #-16]
     6b0:	ea000002 	b	6c0 <do_tab_completion+0x70>
     6b4:	e51b3010 	ldr	r3, [fp, #-16]
     6b8:	e2433001 	sub	r3, r3, #1
     6bc:	e50b3010 	str	r3, [fp, #-16]
     6c0:	e51b3010 	ldr	r3, [fp, #-16]
     6c4:	e3530000 	cmp	r3, #0
     6c8:	ba00000b 	blt	6fc <do_tab_completion+0xac>
     6cc:	e51b3010 	ldr	r3, [fp, #-16]
     6d0:	e51b27e8 	ldr	r2, [fp, #-2024]	; 0xfffff818
     6d4:	e0823003 	add	r3, r2, r3
     6d8:	e5d33000 	ldrb	r3, [r3]
     6dc:	e3530020 	cmp	r3, #32
     6e0:	0a000005 	beq	6fc <do_tab_completion+0xac>
     6e4:	e51b3010 	ldr	r3, [fp, #-16]
     6e8:	e51b27e8 	ldr	r2, [fp, #-2024]	; 0xfffff818
     6ec:	e0823003 	add	r3, r2, r3
     6f0:	e5d33000 	ldrb	r3, [r3]
     6f4:	e3530009 	cmp	r3, #9
     6f8:	1affffed 	bne	6b4 <do_tab_completion+0x64>
     6fc:	e51b3010 	ldr	r3, [fp, #-16]
     700:	e2833001 	add	r3, r3, #1
     704:	e50b3010 	str	r3, [fp, #-16]
     708:	e51b2008 	ldr	r2, [fp, #-8]
     70c:	e51b3010 	ldr	r3, [fp, #-16]
     710:	e0423003 	sub	r3, r2, r3
     714:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     718:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     71c:	e3530000 	cmp	r3, #0
     720:	aa000001 	bge	72c <do_tab_completion+0xdc>
     724:	e3a03000 	mov	r3, #0
     728:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     72c:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     730:	e353000d 	cmp	r3, #13
     734:	da000001 	ble	740 <do_tab_completion+0xf0>
     738:	e3a0300d 	mov	r3, #13
     73c:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     740:	e51b3010 	ldr	r3, [fp, #-16]
     744:	e51b27e8 	ldr	r2, [fp, #-2024]	; 0xfffff818
     748:	e0821003 	add	r1, r2, r3
     74c:	e24b3044 	sub	r3, fp, #68	; 0x44
     750:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     754:	e1a00003 	mov	r0, r3
     758:	eb0005e5 	bl	1ef4 <memmove>
     75c:	e24b2044 	sub	r2, fp, #68	; 0x44
     760:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     764:	e0823003 	add	r3, r2, r3
     768:	e3a02000 	mov	r2, #0
     76c:	e5c32000 	strb	r2, [r3]
     770:	e3a03000 	mov	r3, #0
     774:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     778:	e3a01000 	mov	r1, #0
     77c:	e59f0458 	ldr	r0, [pc, #1112]	; bdc <do_tab_completion+0x58c>
     780:	eb00067d 	bl	217c <open>
     784:	e50b002c 	str	r0, [fp, #-44]	; 0xffffffd4
     788:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     78c:	e3530000 	cmp	r3, #0
     790:	aa00005f 	bge	914 <do_tab_completion+0x2c4>
     794:	e59f1444 	ldr	r1, [pc, #1092]	; be0 <do_tab_completion+0x590>
     798:	e3a00001 	mov	r0, #1
     79c:	eb00074d 	bl	24d8 <printf>
     7a0:	ea00010b 	b	bd4 <do_tab_completion+0x584>
     7a4:	e24b3004 	sub	r3, fp, #4
     7a8:	e2433e7d 	sub	r3, r3, #2000	; 0x7d0
     7ac:	e1d330b0 	ldrh	r3, [r3]
     7b0:	e3530000 	cmp	r3, #0
     7b4:	1a000000 	bne	7bc <do_tab_completion+0x16c>
     7b8:	ea000055 	b	914 <do_tab_completion+0x2c4>
     7bc:	e3a03000 	mov	r3, #0
     7c0:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
     7c4:	ea00000e 	b	804 <do_tab_completion+0x1b4>
     7c8:	e24b3d1f 	sub	r3, fp, #1984	; 0x7c0
     7cc:	e2433004 	sub	r3, r3, #4
     7d0:	e243300e 	sub	r3, r3, #14
     7d4:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
     7d8:	e0833002 	add	r3, r3, r2
     7dc:	e5d31000 	ldrb	r1, [r3]
     7e0:	e24b2e7e 	sub	r2, fp, #2016	; 0x7e0
     7e4:	e2422004 	sub	r2, r2, #4
     7e8:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     7ec:	e0823003 	add	r3, r2, r3
     7f0:	e1a02001 	mov	r2, r1
     7f4:	e5c32000 	strb	r2, [r3]
     7f8:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     7fc:	e2833001 	add	r3, r3, #1
     800:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
     804:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     808:	e353000d 	cmp	r3, #13
     80c:	ca000007 	bgt	830 <do_tab_completion+0x1e0>
     810:	e24b3d1f 	sub	r3, fp, #1984	; 0x7c0
     814:	e2433004 	sub	r3, r3, #4
     818:	e243300e 	sub	r3, r3, #14
     81c:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
     820:	e0833002 	add	r3, r3, r2
     824:	e5d33000 	ldrb	r3, [r3]
     828:	e3530000 	cmp	r3, #0
     82c:	1affffe5 	bne	7c8 <do_tab_completion+0x178>
     830:	e24b2e7e 	sub	r2, fp, #2016	; 0x7e0
     834:	e2422004 	sub	r2, r2, #4
     838:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     83c:	e0823003 	add	r3, r2, r3
     840:	e3a02000 	mov	r2, #0
     844:	e5c32000 	strb	r2, [r3]
     848:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     84c:	e3530000 	cmp	r3, #0
     850:	0a000008 	beq	878 <do_tab_completion+0x228>
     854:	e24b2e7e 	sub	r2, fp, #2016	; 0x7e0
     858:	e2422004 	sub	r2, r2, #4
     85c:	e24b3044 	sub	r3, fp, #68	; 0x44
     860:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
     864:	e1a00003 	mov	r0, r3
     868:	ebfffe99 	bl	2d4 <is_prefix_n>
     86c:	e1a03000 	mov	r3, r0
     870:	e3530000 	cmp	r3, #0
     874:	0a000026 	beq	914 <do_tab_completion+0x2c4>
     878:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     87c:	e353007f 	cmp	r3, #127	; 0x7f
     880:	ca000023 	bgt	914 <do_tab_completion+0x2c4>
     884:	e24b3e7e 	sub	r3, fp, #2016	; 0x7e0
     888:	e2433004 	sub	r3, r3, #4
     88c:	e1a00003 	mov	r0, r3
     890:	eb000582 	bl	1ea0 <strlen>
     894:	e50b0020 	str	r0, [fp, #-32]	; 0xffffffe0
     898:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     89c:	e353000e 	cmp	r3, #14
     8a0:	da000001 	ble	8ac <do_tab_completion+0x25c>
     8a4:	e3a0300e 	mov	r3, #14
     8a8:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
     8ac:	e24b1d1f 	sub	r1, fp, #1984	; 0x7c0
     8b0:	e2411004 	sub	r1, r1, #4
     8b4:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
     8b8:	e1a03002 	mov	r3, r2
     8bc:	e1a03203 	lsl	r3, r3, #4
     8c0:	e0433002 	sub	r3, r3, r2
     8c4:	e0813003 	add	r3, r1, r3
     8c8:	e24b1e7e 	sub	r1, fp, #2016	; 0x7e0
     8cc:	e2411004 	sub	r1, r1, #4
     8d0:	e51b2020 	ldr	r2, [fp, #-32]	; 0xffffffe0
     8d4:	e1a00003 	mov	r0, r3
     8d8:	eb000585 	bl	1ef4 <memmove>
     8dc:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
     8e0:	e1a03002 	mov	r3, r2
     8e4:	e1a03203 	lsl	r3, r3, #4
     8e8:	e0433002 	sub	r3, r3, r2
     8ec:	e2433004 	sub	r3, r3, #4
     8f0:	e083200b 	add	r2, r3, fp
     8f4:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     8f8:	e0823003 	add	r3, r2, r3
     8fc:	e2433d1f 	sub	r3, r3, #1984	; 0x7c0
     900:	e3a02000 	mov	r2, #0
     904:	e5c32000 	strb	r2, [r3]
     908:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     90c:	e2833001 	add	r3, r3, #1
     910:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     914:	e24b3e7d 	sub	r3, fp, #2000	; 0x7d0
     918:	e2433004 	sub	r3, r3, #4
     91c:	e3a02010 	mov	r2, #16
     920:	e1a01003 	mov	r1, r3
     924:	e51b002c 	ldr	r0, [fp, #-44]	; 0xffffffd4
     928:	eb0005e6 	bl	20c8 <read>
     92c:	e1a03000 	mov	r3, r0
     930:	e3530010 	cmp	r3, #16
     934:	0affff9a 	beq	7a4 <do_tab_completion+0x154>
     938:	e51b002c 	ldr	r0, [fp, #-44]	; 0xffffffd4
     93c:	eb0005f3 	bl	2110 <close>
     940:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     944:	e3530000 	cmp	r3, #0
     948:	1a000003 	bne	95c <do_tab_completion+0x30c>
     94c:	e59f128c 	ldr	r1, [pc, #652]	; be0 <do_tab_completion+0x590>
     950:	e3a00001 	mov	r0, #1
     954:	eb0006df 	bl	24d8 <printf>
     958:	ea00009d 	b	bd4 <do_tab_completion+0x584>
     95c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     960:	e3530001 	cmp	r3, #1
     964:	1a000054 	bne	abc <do_tab_completion+0x46c>
     968:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     96c:	e3530000 	cmp	r3, #0
     970:	da000001 	ble	97c <do_tab_completion+0x32c>
     974:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
     978:	ebfffe43 	bl	28c <backspace_n>
     97c:	e24b3d1f 	sub	r3, fp, #1984	; 0x7c0
     980:	e2433004 	sub	r3, r3, #4
     984:	e1a02003 	mov	r2, r3
     988:	e59f1254 	ldr	r1, [pc, #596]	; be4 <do_tab_completion+0x594>
     98c:	e3a00001 	mov	r0, #1
     990:	eb0006d0 	bl	24d8 <printf>
     994:	e24b3d1f 	sub	r3, fp, #1984	; 0x7c0
     998:	e2433004 	sub	r3, r3, #4
     99c:	e1a00003 	mov	r0, r3
     9a0:	eb00053e 	bl	1ea0 <strlen>
     9a4:	e1a02000 	mov	r2, r0
     9a8:	e51b3010 	ldr	r3, [fp, #-16]
     9ac:	e0823003 	add	r3, r2, r3
     9b0:	e2833001 	add	r3, r3, #1
     9b4:	e51b27f0 	ldr	r2, [fp, #-2032]	; 0xfffff810
     9b8:	e1520003 	cmp	r2, r3
     9bc:	da000002 	ble	9cc <do_tab_completion+0x37c>
     9c0:	e59f1220 	ldr	r1, [pc, #544]	; be8 <do_tab_completion+0x598>
     9c4:	e3a00001 	mov	r0, #1
     9c8:	eb0006c2 	bl	24d8 <printf>
     9cc:	e24b3d1f 	sub	r3, fp, #1984	; 0x7c0
     9d0:	e2433004 	sub	r3, r3, #4
     9d4:	e1a00003 	mov	r0, r3
     9d8:	eb000530 	bl	1ea0 <strlen>
     9dc:	e50b0024 	str	r0, [fp, #-36]	; 0xffffffdc
     9e0:	e51b2010 	ldr	r2, [fp, #-16]
     9e4:	e51b3024 	ldr	r3, [fp, #-36]	; 0xffffffdc
     9e8:	e0823003 	add	r3, r2, r3
     9ec:	e2833001 	add	r3, r3, #1
     9f0:	e51b27f0 	ldr	r2, [fp, #-2032]	; 0xfffff810
     9f4:	e1520003 	cmp	r2, r3
     9f8:	ca00000a 	bgt	a28 <do_tab_completion+0x3d8>
     9fc:	e51b2010 	ldr	r2, [fp, #-16]
     a00:	e51b3024 	ldr	r3, [fp, #-36]	; 0xffffffdc
     a04:	e0823003 	add	r3, r2, r3
     a08:	e51b27f0 	ldr	r2, [fp, #-2032]	; 0xfffff810
     a0c:	e1520003 	cmp	r2, r3
     a10:	ca000004 	bgt	a28 <do_tab_completion+0x3d8>
     a14:	e51b27f0 	ldr	r2, [fp, #-2032]	; 0xfffff810
     a18:	e51b3010 	ldr	r3, [fp, #-16]
     a1c:	e0423003 	sub	r3, r2, r3
     a20:	e2433001 	sub	r3, r3, #1
     a24:	e50b3024 	str	r3, [fp, #-36]	; 0xffffffdc
     a28:	e51b3010 	ldr	r3, [fp, #-16]
     a2c:	e51b27e8 	ldr	r2, [fp, #-2024]	; 0xfffff818
     a30:	e0823003 	add	r3, r2, r3
     a34:	e24b1d1f 	sub	r1, fp, #1984	; 0x7c0
     a38:	e2411004 	sub	r1, r1, #4
     a3c:	e51b2024 	ldr	r2, [fp, #-36]	; 0xffffffdc
     a40:	e1a00003 	mov	r0, r3
     a44:	eb00052a 	bl	1ef4 <memmove>
     a48:	e51b2010 	ldr	r2, [fp, #-16]
     a4c:	e51b3024 	ldr	r3, [fp, #-36]	; 0xffffffdc
     a50:	e0823003 	add	r3, r2, r3
     a54:	e50b3008 	str	r3, [fp, #-8]
     a58:	e51b37f0 	ldr	r3, [fp, #-2032]	; 0xfffff810
     a5c:	e2433001 	sub	r3, r3, #1
     a60:	e51b2008 	ldr	r2, [fp, #-8]
     a64:	e1520003 	cmp	r2, r3
     a68:	aa00000d 	bge	aa4 <do_tab_completion+0x454>
     a6c:	e51b3008 	ldr	r3, [fp, #-8]
     a70:	e2832001 	add	r2, r3, #1
     a74:	e50b2008 	str	r2, [fp, #-8]
     a78:	e1a02003 	mov	r2, r3
     a7c:	e51b37e8 	ldr	r3, [fp, #-2024]	; 0xfffff818
     a80:	e0833002 	add	r3, r3, r2
     a84:	e3a02020 	mov	r2, #32
     a88:	e5c32000 	strb	r2, [r3]
     a8c:	e51b3008 	ldr	r3, [fp, #-8]
     a90:	e51b27e8 	ldr	r2, [fp, #-2024]	; 0xfffff818
     a94:	e0823003 	add	r3, r2, r3
     a98:	e3a02000 	mov	r2, #0
     a9c:	e5c32000 	strb	r2, [r3]
     aa0:	ea000048 	b	bc8 <do_tab_completion+0x578>
     aa4:	e51b3008 	ldr	r3, [fp, #-8]
     aa8:	e51b27e8 	ldr	r2, [fp, #-2024]	; 0xfffff818
     aac:	e0823003 	add	r3, r2, r3
     ab0:	e3a02000 	mov	r2, #0
     ab4:	e5c32000 	strb	r2, [r3]
     ab8:	ea000042 	b	bc8 <do_tab_completion+0x578>
     abc:	e24b3d1f 	sub	r3, fp, #1984	; 0x7c0
     ac0:	e2433004 	sub	r3, r3, #4
     ac4:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     ac8:	e51b1018 	ldr	r1, [fp, #-24]	; 0xffffffe8
     acc:	e1a00003 	mov	r0, r3
     ad0:	ebfffe20 	bl	358 <lcp_beyond>
     ad4:	e50b0030 	str	r0, [fp, #-48]	; 0xffffffd0
     ad8:	e51b2030 	ldr	r2, [fp, #-48]	; 0xffffffd0
     adc:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     ae0:	e1520003 	cmp	r2, r3
     ae4:	da00002b 	ble	b98 <do_tab_completion+0x548>
     ae8:	e51b2030 	ldr	r2, [fp, #-48]	; 0xffffffd0
     aec:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     af0:	e0423003 	sub	r3, r2, r3
     af4:	e50b3034 	str	r3, [fp, #-52]	; 0xffffffcc
     af8:	e3a03000 	mov	r3, #0
     afc:	e50b3028 	str	r3, [fp, #-40]	; 0xffffffd8
     b00:	ea00001b 	b	b74 <do_tab_completion+0x524>
     b04:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     b08:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
     b0c:	e0823003 	add	r3, r2, r3
     b10:	e2433004 	sub	r3, r3, #4
     b14:	e083300b 	add	r3, r3, fp
     b18:	e55337c0 	ldrb	r3, [r3, #-1984]	; 0xfffff840
     b1c:	e54b3035 	strb	r3, [fp, #-53]	; 0xffffffcb
     b20:	e51b3008 	ldr	r3, [fp, #-8]
     b24:	e2832001 	add	r2, r3, #1
     b28:	e50b2008 	str	r2, [fp, #-8]
     b2c:	e1a02003 	mov	r2, r3
     b30:	e51b37e8 	ldr	r3, [fp, #-2024]	; 0xfffff818
     b34:	e0833002 	add	r3, r3, r2
     b38:	e55b2035 	ldrb	r2, [fp, #-53]	; 0xffffffcb
     b3c:	e5c32000 	strb	r2, [r3]
     b40:	e51b3008 	ldr	r3, [fp, #-8]
     b44:	e51b27e8 	ldr	r2, [fp, #-2024]	; 0xfffff818
     b48:	e0823003 	add	r3, r2, r3
     b4c:	e3a02000 	mov	r2, #0
     b50:	e5c32000 	strb	r2, [r3]
     b54:	e55b3035 	ldrb	r3, [fp, #-53]	; 0xffffffcb
     b58:	e1a02003 	mov	r2, r3
     b5c:	e59f1088 	ldr	r1, [pc, #136]	; bec <do_tab_completion+0x59c>
     b60:	e3a00001 	mov	r0, #1
     b64:	eb00065b 	bl	24d8 <printf>
     b68:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
     b6c:	e2833001 	add	r3, r3, #1
     b70:	e50b3028 	str	r3, [fp, #-40]	; 0xffffffd8
     b74:	e51b2028 	ldr	r2, [fp, #-40]	; 0xffffffd8
     b78:	e51b3034 	ldr	r3, [fp, #-52]	; 0xffffffcc
     b7c:	e1520003 	cmp	r2, r3
     b80:	aa000004 	bge	b98 <do_tab_completion+0x548>
     b84:	e51b37f0 	ldr	r3, [fp, #-2032]	; 0xfffff810
     b88:	e2433001 	sub	r3, r3, #1
     b8c:	e51b2008 	ldr	r2, [fp, #-8]
     b90:	e1520003 	cmp	r2, r3
     b94:	baffffda 	blt	b04 <do_tab_completion+0x4b4>
     b98:	e24b3d1f 	sub	r3, fp, #1984	; 0x7c0
     b9c:	e2433004 	sub	r3, r3, #4
     ba0:	e51b1018 	ldr	r1, [fp, #-24]	; 0xffffffe8
     ba4:	e1a00003 	mov	r0, r3
     ba8:	ebfffe29 	bl	454 <print_columns>
     bac:	e59f103c 	ldr	r1, [pc, #60]	; bf0 <do_tab_completion+0x5a0>
     bb0:	e3a00002 	mov	r0, #2
     bb4:	eb000647 	bl	24d8 <printf>
     bb8:	e51b27e8 	ldr	r2, [fp, #-2024]	; 0xfffff818
     bbc:	e59f1020 	ldr	r1, [pc, #32]	; be4 <do_tab_completion+0x594>
     bc0:	e3a00001 	mov	r0, #1
     bc4:	eb000643 	bl	24d8 <printf>
     bc8:	e51b37ec 	ldr	r3, [fp, #-2028]	; 0xfffff814
     bcc:	e51b2008 	ldr	r2, [fp, #-8]
     bd0:	e5832000 	str	r2, [r3]
     bd4:	e24bd004 	sub	sp, fp, #4
     bd8:	e8bd8800 	pop	{fp, pc}
     bdc:	00002d30 	.word	0x00002d30
     be0:	00002d34 	.word	0x00002d34
     be4:	00002d24 	.word	0x00002d24
     be8:	00002d28 	.word	0x00002d28
     bec:	00002d38 	.word	0x00002d38
     bf0:	00002d3c 	.word	0x00002d3c

00000bf4 <getcmd>:
     bf4:	e92d4800 	push	{fp, lr}
     bf8:	e28db004 	add	fp, sp, #4
     bfc:	e24dd018 	sub	sp, sp, #24
     c00:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
     c04:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
     c08:	e59f11f4 	ldr	r1, [pc, #500]	; e04 <getcmd+0x210>
     c0c:	e3a00001 	mov	r0, #1
     c10:	eb000630 	bl	24d8 <printf>
     c14:	e3a03000 	mov	r3, #0
     c18:	e50b3008 	str	r3, [fp, #-8]
     c1c:	ea000007 	b	c40 <getcmd+0x4c>
     c20:	e51b3008 	ldr	r3, [fp, #-8]
     c24:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
     c28:	e0823003 	add	r3, r2, r3
     c2c:	e3a02000 	mov	r2, #0
     c30:	e5c32000 	strb	r2, [r3]
     c34:	e51b3008 	ldr	r3, [fp, #-8]
     c38:	e2833001 	add	r3, r3, #1
     c3c:	e50b3008 	str	r3, [fp, #-8]
     c40:	e51b2008 	ldr	r2, [fp, #-8]
     c44:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     c48:	e1520003 	cmp	r2, r3
     c4c:	bafffff3 	blt	c20 <getcmd+0x2c>
     c50:	e3a03000 	mov	r3, #0
     c54:	e50b3010 	str	r3, [fp, #-16]
     c58:	e24b3011 	sub	r3, fp, #17
     c5c:	e3a02001 	mov	r2, #1
     c60:	e1a01003 	mov	r1, r3
     c64:	e3a00000 	mov	r0, #0
     c68:	eb000516 	bl	20c8 <read>
     c6c:	e50b000c 	str	r0, [fp, #-12]
     c70:	e51b300c 	ldr	r3, [fp, #-12]
     c74:	e3530000 	cmp	r3, #0
     c78:	ca000001 	bgt	c84 <getcmd+0x90>
     c7c:	e3e03000 	mvn	r3, #0
     c80:	ea00005c 	b	df8 <getcmd+0x204>
     c84:	e55b3011 	ldrb	r3, [fp, #-17]	; 0xffffffef
     c88:	e353000a 	cmp	r3, #10
     c8c:	0a000002 	beq	c9c <getcmd+0xa8>
     c90:	e55b3011 	ldrb	r3, [fp, #-17]	; 0xffffffef
     c94:	e353000d 	cmp	r3, #13
     c98:	1a00000a 	bne	cc8 <getcmd+0xd4>
     c9c:	e51b3010 	ldr	r3, [fp, #-16]
     ca0:	e1a02003 	mov	r2, r3
     ca4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     ca8:	e0833002 	add	r3, r3, r2
     cac:	e3a02000 	mov	r2, #0
     cb0:	e5c32000 	strb	r2, [r3]
     cb4:	e59f114c 	ldr	r1, [pc, #332]	; e08 <getcmd+0x214>
     cb8:	e3a00001 	mov	r0, #1
     cbc:	eb000605 	bl	24d8 <printf>
     cc0:	e3a03000 	mov	r3, #0
     cc4:	ea00004b 	b	df8 <getcmd+0x204>
     cc8:	e55b3011 	ldrb	r3, [fp, #-17]	; 0xffffffef
     ccc:	e3530009 	cmp	r3, #9
     cd0:	1a000005 	bne	cec <getcmd+0xf8>
     cd4:	e24b3010 	sub	r3, fp, #16
     cd8:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
     cdc:	e1a01003 	mov	r1, r3
     ce0:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
     ce4:	ebfffe59 	bl	650 <do_tab_completion>
     ce8:	eaffffda 	b	c58 <getcmd+0x64>
     cec:	e55b3011 	ldrb	r3, [fp, #-17]	; 0xffffffef
     cf0:	e353007f 	cmp	r3, #127	; 0x7f
     cf4:	0a000002 	beq	d04 <getcmd+0x110>
     cf8:	e55b3011 	ldrb	r3, [fp, #-17]	; 0xffffffef
     cfc:	e3530008 	cmp	r3, #8
     d00:	1a00000f 	bne	d44 <getcmd+0x150>
     d04:	e51b3010 	ldr	r3, [fp, #-16]
     d08:	e3530000 	cmp	r3, #0
     d0c:	da000038 	ble	df4 <getcmd+0x200>
     d10:	e51b3010 	ldr	r3, [fp, #-16]
     d14:	e2433001 	sub	r3, r3, #1
     d18:	e50b3010 	str	r3, [fp, #-16]
     d1c:	e51b3010 	ldr	r3, [fp, #-16]
     d20:	e1a02003 	mov	r2, r3
     d24:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     d28:	e0833002 	add	r3, r3, r2
     d2c:	e3a02000 	mov	r2, #0
     d30:	e5c32000 	strb	r2, [r3]
     d34:	e59f10d0 	ldr	r1, [pc, #208]	; e0c <getcmd+0x218>
     d38:	e3a00001 	mov	r0, #1
     d3c:	eb0005e5 	bl	24d8 <printf>
     d40:	ea00002b 	b	df4 <getcmd+0x200>
     d44:	e55b3011 	ldrb	r3, [fp, #-17]	; 0xffffffef
     d48:	e3530015 	cmp	r3, #21
     d4c:	1a000010 	bne	d94 <getcmd+0x1a0>
     d50:	ea00000b 	b	d84 <getcmd+0x190>
     d54:	e51b3010 	ldr	r3, [fp, #-16]
     d58:	e2433001 	sub	r3, r3, #1
     d5c:	e50b3010 	str	r3, [fp, #-16]
     d60:	e51b3010 	ldr	r3, [fp, #-16]
     d64:	e1a02003 	mov	r2, r3
     d68:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     d6c:	e0833002 	add	r3, r3, r2
     d70:	e3a02000 	mov	r2, #0
     d74:	e5c32000 	strb	r2, [r3]
     d78:	e59f108c 	ldr	r1, [pc, #140]	; e0c <getcmd+0x218>
     d7c:	e3a00001 	mov	r0, #1
     d80:	eb0005d4 	bl	24d8 <printf>
     d84:	e51b3010 	ldr	r3, [fp, #-16]
     d88:	e3530000 	cmp	r3, #0
     d8c:	cafffff0 	bgt	d54 <getcmd+0x160>
     d90:	eaffffb0 	b	c58 <getcmd+0x64>
     d94:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     d98:	e2432001 	sub	r2, r3, #1
     d9c:	e51b3010 	ldr	r3, [fp, #-16]
     da0:	e1520003 	cmp	r2, r3
     da4:	daffffab 	ble	c58 <getcmd+0x64>
     da8:	e51b3010 	ldr	r3, [fp, #-16]
     dac:	e2832001 	add	r2, r3, #1
     db0:	e50b2010 	str	r2, [fp, #-16]
     db4:	e1a02003 	mov	r2, r3
     db8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     dbc:	e0833002 	add	r3, r3, r2
     dc0:	e55b2011 	ldrb	r2, [fp, #-17]	; 0xffffffef
     dc4:	e5c32000 	strb	r2, [r3]
     dc8:	e51b3010 	ldr	r3, [fp, #-16]
     dcc:	e1a02003 	mov	r2, r3
     dd0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     dd4:	e0833002 	add	r3, r3, r2
     dd8:	e3a02000 	mov	r2, #0
     ddc:	e5c32000 	strb	r2, [r3]
     de0:	e55b3011 	ldrb	r3, [fp, #-17]	; 0xffffffef
     de4:	e1a02003 	mov	r2, r3
     de8:	e59f1020 	ldr	r1, [pc, #32]	; e10 <getcmd+0x21c>
     dec:	e3a00001 	mov	r0, #1
     df0:	eb0005b8 	bl	24d8 <printf>
     df4:	eaffff97 	b	c58 <getcmd+0x64>
     df8:	e1a00003 	mov	r0, r3
     dfc:	e24bd004 	sub	sp, fp, #4
     e00:	e8bd8800 	pop	{fp, pc}
     e04:	00002d3c 	.word	0x00002d3c
     e08:	00002d2c 	.word	0x00002d2c
     e0c:	00002d20 	.word	0x00002d20
     e10:	00002d38 	.word	0x00002d38

00000e14 <main>:
     e14:	e92d4800 	push	{fp, lr}
     e18:	e28db004 	add	fp, sp, #4
     e1c:	e24dd008 	sub	sp, sp, #8
     e20:	ea000005 	b	e3c <main+0x28>
     e24:	e51b3008 	ldr	r3, [fp, #-8]
     e28:	e3530002 	cmp	r3, #2
     e2c:	da000002 	ble	e3c <main+0x28>
     e30:	e51b0008 	ldr	r0, [fp, #-8]
     e34:	eb0004b5 	bl	2110 <close>
     e38:	ea000006 	b	e58 <main+0x44>
     e3c:	e3a01002 	mov	r1, #2
     e40:	e59f00d4 	ldr	r0, [pc, #212]	; f1c <main+0x108>
     e44:	eb0004cc 	bl	217c <open>
     e48:	e50b0008 	str	r0, [fp, #-8]
     e4c:	e51b3008 	ldr	r3, [fp, #-8]
     e50:	e3530000 	cmp	r3, #0
     e54:	aafffff2 	bge	e24 <main+0x10>
     e58:	ea000028 	b	f00 <main+0xec>
     e5c:	e59f30bc 	ldr	r3, [pc, #188]	; f20 <main+0x10c>
     e60:	e5d33000 	ldrb	r3, [r3]
     e64:	e3530063 	cmp	r3, #99	; 0x63
     e68:	1a00001a 	bne	ed8 <main+0xc4>
     e6c:	e59f30ac 	ldr	r3, [pc, #172]	; f20 <main+0x10c>
     e70:	e5d33001 	ldrb	r3, [r3, #1]
     e74:	e3530064 	cmp	r3, #100	; 0x64
     e78:	1a000016 	bne	ed8 <main+0xc4>
     e7c:	e59f309c 	ldr	r3, [pc, #156]	; f20 <main+0x10c>
     e80:	e5d33002 	ldrb	r3, [r3, #2]
     e84:	e3530020 	cmp	r3, #32
     e88:	1a000012 	bne	ed8 <main+0xc4>
     e8c:	e59f008c 	ldr	r0, [pc, #140]	; f20 <main+0x10c>
     e90:	eb000402 	bl	1ea0 <strlen>
     e94:	e1a03000 	mov	r3, r0
     e98:	e2433001 	sub	r3, r3, #1
     e9c:	e59f207c 	ldr	r2, [pc, #124]	; f20 <main+0x10c>
     ea0:	e3a01000 	mov	r1, #0
     ea4:	e7c21003 	strb	r1, [r2, r3]
     ea8:	e59f3074 	ldr	r3, [pc, #116]	; f24 <main+0x110>
     eac:	e1a00003 	mov	r0, r3
     eb0:	eb0004e7 	bl	2254 <chdir>
     eb4:	e1a03000 	mov	r3, r0
     eb8:	e3530000 	cmp	r3, #0
     ebc:	aa00000f 	bge	f00 <main+0xec>
     ec0:	e59f305c 	ldr	r3, [pc, #92]	; f24 <main+0x110>
     ec4:	e1a02003 	mov	r2, r3
     ec8:	e59f1058 	ldr	r1, [pc, #88]	; f28 <main+0x114>
     ecc:	e3a00002 	mov	r0, #2
     ed0:	eb000580 	bl	24d8 <printf>
     ed4:	ea000009 	b	f00 <main+0xec>
     ed8:	eb00001d 	bl	f54 <fork1>
     edc:	e1a03000 	mov	r3, r0
     ee0:	e3530000 	cmp	r3, #0
     ee4:	1a000004 	bne	efc <main+0xe8>
     ee8:	e59f0030 	ldr	r0, [pc, #48]	; f20 <main+0x10c>
     eec:	eb000170 	bl	14b4 <parsecmd>
     ef0:	e1a03000 	mov	r3, r0
     ef4:	e1a00003 	mov	r0, r3
     ef8:	ebfffc40 	bl	0 <runcmd>
     efc:	eb00045f 	bl	2080 <wait>
     f00:	e3a01064 	mov	r1, #100	; 0x64
     f04:	e59f0014 	ldr	r0, [pc, #20]	; f20 <main+0x10c>
     f08:	ebffff39 	bl	bf4 <getcmd>
     f0c:	e1a03000 	mov	r3, r0
     f10:	e3530000 	cmp	r3, #0
     f14:	aaffffd0 	bge	e5c <main+0x48>
     f18:	eb00044f 	bl	205c <exit>
     f1c:	00002d40 	.word	0x00002d40
     f20:	00002e1c 	.word	0x00002e1c
     f24:	00002e1f 	.word	0x00002e1f
     f28:	00002d48 	.word	0x00002d48

00000f2c <panic>:
     f2c:	e92d4800 	push	{fp, lr}
     f30:	e28db004 	add	fp, sp, #4
     f34:	e24dd008 	sub	sp, sp, #8
     f38:	e50b0008 	str	r0, [fp, #-8]
     f3c:	e51b2008 	ldr	r2, [fp, #-8]
     f40:	e59f1008 	ldr	r1, [pc, #8]	; f50 <panic+0x24>
     f44:	e3a00002 	mov	r0, #2
     f48:	eb000562 	bl	24d8 <printf>
     f4c:	eb000442 	bl	205c <exit>
     f50:	00002d58 	.word	0x00002d58

00000f54 <fork1>:
     f54:	e92d4800 	push	{fp, lr}
     f58:	e28db004 	add	fp, sp, #4
     f5c:	e24dd008 	sub	sp, sp, #8
     f60:	eb000434 	bl	2038 <fork>
     f64:	e50b0008 	str	r0, [fp, #-8]
     f68:	e51b3008 	ldr	r3, [fp, #-8]
     f6c:	e3730001 	cmn	r3, #1
     f70:	1a000001 	bne	f7c <fork1+0x28>
     f74:	e59f0010 	ldr	r0, [pc, #16]	; f8c <fork1+0x38>
     f78:	ebffffeb 	bl	f2c <panic>
     f7c:	e51b3008 	ldr	r3, [fp, #-8]
     f80:	e1a00003 	mov	r0, r3
     f84:	e24bd004 	sub	sp, fp, #4
     f88:	e8bd8800 	pop	{fp, pc}
     f8c:	00002d5c 	.word	0x00002d5c

00000f90 <execcmd>:
     f90:	e92d4800 	push	{fp, lr}
     f94:	e28db004 	add	fp, sp, #4
     f98:	e24dd008 	sub	sp, sp, #8
     f9c:	e3a00054 	mov	r0, #84	; 0x54
     fa0:	eb000660 	bl	2928 <malloc>
     fa4:	e50b0008 	str	r0, [fp, #-8]
     fa8:	e3a02054 	mov	r2, #84	; 0x54
     fac:	e3a01000 	mov	r1, #0
     fb0:	e51b0008 	ldr	r0, [fp, #-8]
     fb4:	eb00034b 	bl	1ce8 <memset>
     fb8:	e51b3008 	ldr	r3, [fp, #-8]
     fbc:	e3a02001 	mov	r2, #1
     fc0:	e5832000 	str	r2, [r3]
     fc4:	e51b3008 	ldr	r3, [fp, #-8]
     fc8:	e1a00003 	mov	r0, r3
     fcc:	e24bd004 	sub	sp, fp, #4
     fd0:	e8bd8800 	pop	{fp, pc}

00000fd4 <redircmd>:
     fd4:	e92d4800 	push	{fp, lr}
     fd8:	e28db004 	add	fp, sp, #4
     fdc:	e24dd018 	sub	sp, sp, #24
     fe0:	e50b0010 	str	r0, [fp, #-16]
     fe4:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     fe8:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     fec:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
     ff0:	e3a00018 	mov	r0, #24
     ff4:	eb00064b 	bl	2928 <malloc>
     ff8:	e50b0008 	str	r0, [fp, #-8]
     ffc:	e3a02018 	mov	r2, #24
    1000:	e3a01000 	mov	r1, #0
    1004:	e51b0008 	ldr	r0, [fp, #-8]
    1008:	eb000336 	bl	1ce8 <memset>
    100c:	e51b3008 	ldr	r3, [fp, #-8]
    1010:	e3a02002 	mov	r2, #2
    1014:	e5832000 	str	r2, [r3]
    1018:	e51b3008 	ldr	r3, [fp, #-8]
    101c:	e51b2010 	ldr	r2, [fp, #-16]
    1020:	e5832004 	str	r2, [r3, #4]
    1024:	e51b3008 	ldr	r3, [fp, #-8]
    1028:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
    102c:	e5832008 	str	r2, [r3, #8]
    1030:	e51b3008 	ldr	r3, [fp, #-8]
    1034:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
    1038:	e583200c 	str	r2, [r3, #12]
    103c:	e51b3008 	ldr	r3, [fp, #-8]
    1040:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
    1044:	e5832010 	str	r2, [r3, #16]
    1048:	e51b3008 	ldr	r3, [fp, #-8]
    104c:	e59b2004 	ldr	r2, [fp, #4]
    1050:	e5832014 	str	r2, [r3, #20]
    1054:	e51b3008 	ldr	r3, [fp, #-8]
    1058:	e1a00003 	mov	r0, r3
    105c:	e24bd004 	sub	sp, fp, #4
    1060:	e8bd8800 	pop	{fp, pc}

00001064 <pipecmd>:
    1064:	e92d4800 	push	{fp, lr}
    1068:	e28db004 	add	fp, sp, #4
    106c:	e24dd010 	sub	sp, sp, #16
    1070:	e50b0010 	str	r0, [fp, #-16]
    1074:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
    1078:	e3a0000c 	mov	r0, #12
    107c:	eb000629 	bl	2928 <malloc>
    1080:	e50b0008 	str	r0, [fp, #-8]
    1084:	e3a0200c 	mov	r2, #12
    1088:	e3a01000 	mov	r1, #0
    108c:	e51b0008 	ldr	r0, [fp, #-8]
    1090:	eb000314 	bl	1ce8 <memset>
    1094:	e51b3008 	ldr	r3, [fp, #-8]
    1098:	e3a02003 	mov	r2, #3
    109c:	e5832000 	str	r2, [r3]
    10a0:	e51b3008 	ldr	r3, [fp, #-8]
    10a4:	e51b2010 	ldr	r2, [fp, #-16]
    10a8:	e5832004 	str	r2, [r3, #4]
    10ac:	e51b3008 	ldr	r3, [fp, #-8]
    10b0:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
    10b4:	e5832008 	str	r2, [r3, #8]
    10b8:	e51b3008 	ldr	r3, [fp, #-8]
    10bc:	e1a00003 	mov	r0, r3
    10c0:	e24bd004 	sub	sp, fp, #4
    10c4:	e8bd8800 	pop	{fp, pc}

000010c8 <listcmd>:
    10c8:	e92d4800 	push	{fp, lr}
    10cc:	e28db004 	add	fp, sp, #4
    10d0:	e24dd010 	sub	sp, sp, #16
    10d4:	e50b0010 	str	r0, [fp, #-16]
    10d8:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
    10dc:	e3a0000c 	mov	r0, #12
    10e0:	eb000610 	bl	2928 <malloc>
    10e4:	e50b0008 	str	r0, [fp, #-8]
    10e8:	e3a0200c 	mov	r2, #12
    10ec:	e3a01000 	mov	r1, #0
    10f0:	e51b0008 	ldr	r0, [fp, #-8]
    10f4:	eb0002fb 	bl	1ce8 <memset>
    10f8:	e51b3008 	ldr	r3, [fp, #-8]
    10fc:	e3a02004 	mov	r2, #4
    1100:	e5832000 	str	r2, [r3]
    1104:	e51b3008 	ldr	r3, [fp, #-8]
    1108:	e51b2010 	ldr	r2, [fp, #-16]
    110c:	e5832004 	str	r2, [r3, #4]
    1110:	e51b3008 	ldr	r3, [fp, #-8]
    1114:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
    1118:	e5832008 	str	r2, [r3, #8]
    111c:	e51b3008 	ldr	r3, [fp, #-8]
    1120:	e1a00003 	mov	r0, r3
    1124:	e24bd004 	sub	sp, fp, #4
    1128:	e8bd8800 	pop	{fp, pc}

0000112c <backcmd>:
    112c:	e92d4800 	push	{fp, lr}
    1130:	e28db004 	add	fp, sp, #4
    1134:	e24dd010 	sub	sp, sp, #16
    1138:	e50b0010 	str	r0, [fp, #-16]
    113c:	e3a00008 	mov	r0, #8
    1140:	eb0005f8 	bl	2928 <malloc>
    1144:	e50b0008 	str	r0, [fp, #-8]
    1148:	e3a02008 	mov	r2, #8
    114c:	e3a01000 	mov	r1, #0
    1150:	e51b0008 	ldr	r0, [fp, #-8]
    1154:	eb0002e3 	bl	1ce8 <memset>
    1158:	e51b3008 	ldr	r3, [fp, #-8]
    115c:	e3a02005 	mov	r2, #5
    1160:	e5832000 	str	r2, [r3]
    1164:	e51b3008 	ldr	r3, [fp, #-8]
    1168:	e51b2010 	ldr	r2, [fp, #-16]
    116c:	e5832004 	str	r2, [r3, #4]
    1170:	e51b3008 	ldr	r3, [fp, #-8]
    1174:	e1a00003 	mov	r0, r3
    1178:	e24bd004 	sub	sp, fp, #4
    117c:	e8bd8800 	pop	{fp, pc}

00001180 <gettoken>:
    1180:	e92d4800 	push	{fp, lr}
    1184:	e28db004 	add	fp, sp, #4
    1188:	e24dd018 	sub	sp, sp, #24
    118c:	e50b0010 	str	r0, [fp, #-16]
    1190:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
    1194:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
    1198:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
    119c:	e51b3010 	ldr	r3, [fp, #-16]
    11a0:	e5933000 	ldr	r3, [r3]
    11a4:	e50b3008 	str	r3, [fp, #-8]
    11a8:	ea000002 	b	11b8 <gettoken+0x38>
    11ac:	e51b3008 	ldr	r3, [fp, #-8]
    11b0:	e2833001 	add	r3, r3, #1
    11b4:	e50b3008 	str	r3, [fp, #-8]
    11b8:	e51b2008 	ldr	r2, [fp, #-8]
    11bc:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    11c0:	e1520003 	cmp	r2, r3
    11c4:	2a000007 	bcs	11e8 <gettoken+0x68>
    11c8:	e51b3008 	ldr	r3, [fp, #-8]
    11cc:	e5d33000 	ldrb	r3, [r3]
    11d0:	e1a01003 	mov	r1, r3
    11d4:	e59f0214 	ldr	r0, [pc, #532]	; 13f0 <gettoken+0x270>
    11d8:	eb0002db 	bl	1d4c <strchr>
    11dc:	e1a03000 	mov	r3, r0
    11e0:	e3530000 	cmp	r3, #0
    11e4:	1afffff0 	bne	11ac <gettoken+0x2c>
    11e8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    11ec:	e3530000 	cmp	r3, #0
    11f0:	0a000002 	beq	1200 <gettoken+0x80>
    11f4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    11f8:	e51b2008 	ldr	r2, [fp, #-8]
    11fc:	e5832000 	str	r2, [r3]
    1200:	e51b3008 	ldr	r3, [fp, #-8]
    1204:	e5d33000 	ldrb	r3, [r3]
    1208:	e50b300c 	str	r3, [fp, #-12]
    120c:	e51b3008 	ldr	r3, [fp, #-8]
    1210:	e5d33000 	ldrb	r3, [r3]
    1214:	e353007c 	cmp	r3, #124	; 0x7c
    1218:	0a000026 	beq	12b8 <gettoken+0x138>
    121c:	e353007c 	cmp	r3, #124	; 0x7c
    1220:	ca000035 	bgt	12fc <gettoken+0x17c>
    1224:	e3530000 	cmp	r3, #0
    1228:	0a00004e 	beq	1368 <gettoken+0x1e8>
    122c:	e3530000 	cmp	r3, #0
    1230:	ba000031 	blt	12fc <gettoken+0x17c>
    1234:	e353003e 	cmp	r3, #62	; 0x3e
    1238:	ca00002f 	bgt	12fc <gettoken+0x17c>
    123c:	e3530026 	cmp	r3, #38	; 0x26
    1240:	ba00002d 	blt	12fc <gettoken+0x17c>
    1244:	e2433026 	sub	r3, r3, #38	; 0x26
    1248:	e3530018 	cmp	r3, #24
    124c:	979ff103 	ldrls	pc, [pc, r3, lsl #2]
    1250:	ea000029 	b	12fc <gettoken+0x17c>
    1254:	000012b8 	.word	0x000012b8
    1258:	000012fc 	.word	0x000012fc
    125c:	000012b8 	.word	0x000012b8
    1260:	000012b8 	.word	0x000012b8
    1264:	000012fc 	.word	0x000012fc
    1268:	000012fc 	.word	0x000012fc
    126c:	000012fc 	.word	0x000012fc
    1270:	000012fc 	.word	0x000012fc
    1274:	000012fc 	.word	0x000012fc
    1278:	000012fc 	.word	0x000012fc
    127c:	000012fc 	.word	0x000012fc
    1280:	000012fc 	.word	0x000012fc
    1284:	000012fc 	.word	0x000012fc
    1288:	000012fc 	.word	0x000012fc
    128c:	000012fc 	.word	0x000012fc
    1290:	000012fc 	.word	0x000012fc
    1294:	000012fc 	.word	0x000012fc
    1298:	000012fc 	.word	0x000012fc
    129c:	000012fc 	.word	0x000012fc
    12a0:	000012fc 	.word	0x000012fc
    12a4:	000012fc 	.word	0x000012fc
    12a8:	000012b8 	.word	0x000012b8
    12ac:	000012b8 	.word	0x000012b8
    12b0:	000012fc 	.word	0x000012fc
    12b4:	000012c8 	.word	0x000012c8
    12b8:	e51b3008 	ldr	r3, [fp, #-8]
    12bc:	e2833001 	add	r3, r3, #1
    12c0:	e50b3008 	str	r3, [fp, #-8]
    12c4:	ea00002c 	b	137c <gettoken+0x1fc>
    12c8:	e51b3008 	ldr	r3, [fp, #-8]
    12cc:	e2833001 	add	r3, r3, #1
    12d0:	e50b3008 	str	r3, [fp, #-8]
    12d4:	e51b3008 	ldr	r3, [fp, #-8]
    12d8:	e5d33000 	ldrb	r3, [r3]
    12dc:	e353003e 	cmp	r3, #62	; 0x3e
    12e0:	1a000022 	bne	1370 <gettoken+0x1f0>
    12e4:	e3a0302b 	mov	r3, #43	; 0x2b
    12e8:	e50b300c 	str	r3, [fp, #-12]
    12ec:	e51b3008 	ldr	r3, [fp, #-8]
    12f0:	e2833001 	add	r3, r3, #1
    12f4:	e50b3008 	str	r3, [fp, #-8]
    12f8:	ea00001c 	b	1370 <gettoken+0x1f0>
    12fc:	e3a03061 	mov	r3, #97	; 0x61
    1300:	e50b300c 	str	r3, [fp, #-12]
    1304:	ea000002 	b	1314 <gettoken+0x194>
    1308:	e51b3008 	ldr	r3, [fp, #-8]
    130c:	e2833001 	add	r3, r3, #1
    1310:	e50b3008 	str	r3, [fp, #-8]
    1314:	e51b2008 	ldr	r2, [fp, #-8]
    1318:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    131c:	e1520003 	cmp	r2, r3
    1320:	2a000014 	bcs	1378 <gettoken+0x1f8>
    1324:	e51b3008 	ldr	r3, [fp, #-8]
    1328:	e5d33000 	ldrb	r3, [r3]
    132c:	e1a01003 	mov	r1, r3
    1330:	e59f00b8 	ldr	r0, [pc, #184]	; 13f0 <gettoken+0x270>
    1334:	eb000284 	bl	1d4c <strchr>
    1338:	e1a03000 	mov	r3, r0
    133c:	e3530000 	cmp	r3, #0
    1340:	1a00000c 	bne	1378 <gettoken+0x1f8>
    1344:	e51b3008 	ldr	r3, [fp, #-8]
    1348:	e5d33000 	ldrb	r3, [r3]
    134c:	e1a01003 	mov	r1, r3
    1350:	e59f009c 	ldr	r0, [pc, #156]	; 13f4 <gettoken+0x274>
    1354:	eb00027c 	bl	1d4c <strchr>
    1358:	e1a03000 	mov	r3, r0
    135c:	e3530000 	cmp	r3, #0
    1360:	0affffe8 	beq	1308 <gettoken+0x188>
    1364:	ea000003 	b	1378 <gettoken+0x1f8>
    1368:	e1a00000 	nop			; (mov r0, r0)
    136c:	ea000002 	b	137c <gettoken+0x1fc>
    1370:	e1a00000 	nop			; (mov r0, r0)
    1374:	ea000000 	b	137c <gettoken+0x1fc>
    1378:	e1a00000 	nop			; (mov r0, r0)
    137c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    1380:	e3530000 	cmp	r3, #0
    1384:	0a000006 	beq	13a4 <gettoken+0x224>
    1388:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    138c:	e51b2008 	ldr	r2, [fp, #-8]
    1390:	e5832000 	str	r2, [r3]
    1394:	ea000002 	b	13a4 <gettoken+0x224>
    1398:	e51b3008 	ldr	r3, [fp, #-8]
    139c:	e2833001 	add	r3, r3, #1
    13a0:	e50b3008 	str	r3, [fp, #-8]
    13a4:	e51b2008 	ldr	r2, [fp, #-8]
    13a8:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    13ac:	e1520003 	cmp	r2, r3
    13b0:	2a000007 	bcs	13d4 <gettoken+0x254>
    13b4:	e51b3008 	ldr	r3, [fp, #-8]
    13b8:	e5d33000 	ldrb	r3, [r3]
    13bc:	e1a01003 	mov	r1, r3
    13c0:	e59f0028 	ldr	r0, [pc, #40]	; 13f0 <gettoken+0x270>
    13c4:	eb000260 	bl	1d4c <strchr>
    13c8:	e1a03000 	mov	r3, r0
    13cc:	e3530000 	cmp	r3, #0
    13d0:	1afffff0 	bne	1398 <gettoken+0x218>
    13d4:	e51b3010 	ldr	r3, [fp, #-16]
    13d8:	e51b2008 	ldr	r2, [fp, #-8]
    13dc:	e5832000 	str	r2, [r3]
    13e0:	e51b300c 	ldr	r3, [fp, #-12]
    13e4:	e1a00003 	mov	r0, r3
    13e8:	e24bd004 	sub	sp, fp, #4
    13ec:	e8bd8800 	pop	{fp, pc}
    13f0:	00002df8 	.word	0x00002df8
    13f4:	00002e00 	.word	0x00002e00

000013f8 <peek>:
    13f8:	e92d4800 	push	{fp, lr}
    13fc:	e28db004 	add	fp, sp, #4
    1400:	e24dd018 	sub	sp, sp, #24
    1404:	e50b0010 	str	r0, [fp, #-16]
    1408:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
    140c:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
    1410:	e51b3010 	ldr	r3, [fp, #-16]
    1414:	e5933000 	ldr	r3, [r3]
    1418:	e50b3008 	str	r3, [fp, #-8]
    141c:	ea000002 	b	142c <peek+0x34>
    1420:	e51b3008 	ldr	r3, [fp, #-8]
    1424:	e2833001 	add	r3, r3, #1
    1428:	e50b3008 	str	r3, [fp, #-8]
    142c:	e51b2008 	ldr	r2, [fp, #-8]
    1430:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    1434:	e1520003 	cmp	r2, r3
    1438:	2a000007 	bcs	145c <peek+0x64>
    143c:	e51b3008 	ldr	r3, [fp, #-8]
    1440:	e5d33000 	ldrb	r3, [r3]
    1444:	e1a01003 	mov	r1, r3
    1448:	e59f0060 	ldr	r0, [pc, #96]	; 14b0 <peek+0xb8>
    144c:	eb00023e 	bl	1d4c <strchr>
    1450:	e1a03000 	mov	r3, r0
    1454:	e3530000 	cmp	r3, #0
    1458:	1afffff0 	bne	1420 <peek+0x28>
    145c:	e51b3010 	ldr	r3, [fp, #-16]
    1460:	e51b2008 	ldr	r2, [fp, #-8]
    1464:	e5832000 	str	r2, [r3]
    1468:	e51b3008 	ldr	r3, [fp, #-8]
    146c:	e5d33000 	ldrb	r3, [r3]
    1470:	e3530000 	cmp	r3, #0
    1474:	0a000009 	beq	14a0 <peek+0xa8>
    1478:	e51b3008 	ldr	r3, [fp, #-8]
    147c:	e5d33000 	ldrb	r3, [r3]
    1480:	e1a01003 	mov	r1, r3
    1484:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
    1488:	eb00022f 	bl	1d4c <strchr>
    148c:	e1a03000 	mov	r3, r0
    1490:	e3530000 	cmp	r3, #0
    1494:	0a000001 	beq	14a0 <peek+0xa8>
    1498:	e3a03001 	mov	r3, #1
    149c:	ea000000 	b	14a4 <peek+0xac>
    14a0:	e3a03000 	mov	r3, #0
    14a4:	e1a00003 	mov	r0, r3
    14a8:	e24bd004 	sub	sp, fp, #4
    14ac:	e8bd8800 	pop	{fp, pc}
    14b0:	00002df8 	.word	0x00002df8

000014b4 <parsecmd>:
    14b4:	e92d4810 	push	{r4, fp, lr}
    14b8:	e28db008 	add	fp, sp, #8
    14bc:	e24dd014 	sub	sp, sp, #20
    14c0:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
    14c4:	e51b4018 	ldr	r4, [fp, #-24]	; 0xffffffe8
    14c8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    14cc:	e1a00003 	mov	r0, r3
    14d0:	eb000272 	bl	1ea0 <strlen>
    14d4:	e1a03000 	mov	r3, r0
    14d8:	e0843003 	add	r3, r4, r3
    14dc:	e50b3010 	str	r3, [fp, #-16]
    14e0:	e24b3018 	sub	r3, fp, #24
    14e4:	e51b1010 	ldr	r1, [fp, #-16]
    14e8:	e1a00003 	mov	r0, r3
    14ec:	eb000019 	bl	1558 <parseline>
    14f0:	e50b0014 	str	r0, [fp, #-20]	; 0xffffffec
    14f4:	e24b3018 	sub	r3, fp, #24
    14f8:	e59f204c 	ldr	r2, [pc, #76]	; 154c <parsecmd+0x98>
    14fc:	e51b1010 	ldr	r1, [fp, #-16]
    1500:	e1a00003 	mov	r0, r3
    1504:	ebffffbb 	bl	13f8 <peek>
    1508:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    150c:	e51b2010 	ldr	r2, [fp, #-16]
    1510:	e1520003 	cmp	r2, r3
    1514:	0a000006 	beq	1534 <parsecmd+0x80>
    1518:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    151c:	e1a02003 	mov	r2, r3
    1520:	e59f1028 	ldr	r1, [pc, #40]	; 1550 <parsecmd+0x9c>
    1524:	e3a00002 	mov	r0, #2
    1528:	eb0003ea 	bl	24d8 <printf>
    152c:	e59f0020 	ldr	r0, [pc, #32]	; 1554 <parsecmd+0xa0>
    1530:	ebfffe7d 	bl	f2c <panic>
    1534:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
    1538:	eb00013c 	bl	1a30 <nulterminate>
    153c:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    1540:	e1a00003 	mov	r0, r3
    1544:	e24bd008 	sub	sp, fp, #8
    1548:	e8bd8810 	pop	{r4, fp, pc}
    154c:	00002d64 	.word	0x00002d64
    1550:	00002d68 	.word	0x00002d68
    1554:	00002d78 	.word	0x00002d78

00001558 <parseline>:
    1558:	e92d4800 	push	{fp, lr}
    155c:	e28db004 	add	fp, sp, #4
    1560:	e24dd010 	sub	sp, sp, #16
    1564:	e50b0010 	str	r0, [fp, #-16]
    1568:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
    156c:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
    1570:	e51b0010 	ldr	r0, [fp, #-16]
    1574:	eb00002a 	bl	1624 <parsepipe>
    1578:	e50b0008 	str	r0, [fp, #-8]
    157c:	ea000007 	b	15a0 <parseline+0x48>
    1580:	e3a03000 	mov	r3, #0
    1584:	e3a02000 	mov	r2, #0
    1588:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
    158c:	e51b0010 	ldr	r0, [fp, #-16]
    1590:	ebfffefa 	bl	1180 <gettoken>
    1594:	e51b0008 	ldr	r0, [fp, #-8]
    1598:	ebfffee3 	bl	112c <backcmd>
    159c:	e50b0008 	str	r0, [fp, #-8]
    15a0:	e59f2074 	ldr	r2, [pc, #116]	; 161c <parseline+0xc4>
    15a4:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
    15a8:	e51b0010 	ldr	r0, [fp, #-16]
    15ac:	ebffff91 	bl	13f8 <peek>
    15b0:	e1a03000 	mov	r3, r0
    15b4:	e3530000 	cmp	r3, #0
    15b8:	1afffff0 	bne	1580 <parseline+0x28>
    15bc:	e59f205c 	ldr	r2, [pc, #92]	; 1620 <parseline+0xc8>
    15c0:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
    15c4:	e51b0010 	ldr	r0, [fp, #-16]
    15c8:	ebffff8a 	bl	13f8 <peek>
    15cc:	e1a03000 	mov	r3, r0
    15d0:	e3530000 	cmp	r3, #0
    15d4:	0a00000c 	beq	160c <parseline+0xb4>
    15d8:	e3a03000 	mov	r3, #0
    15dc:	e3a02000 	mov	r2, #0
    15e0:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
    15e4:	e51b0010 	ldr	r0, [fp, #-16]
    15e8:	ebfffee4 	bl	1180 <gettoken>
    15ec:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
    15f0:	e51b0010 	ldr	r0, [fp, #-16]
    15f4:	ebffffd7 	bl	1558 <parseline>
    15f8:	e1a03000 	mov	r3, r0
    15fc:	e1a01003 	mov	r1, r3
    1600:	e51b0008 	ldr	r0, [fp, #-8]
    1604:	ebfffeaf 	bl	10c8 <listcmd>
    1608:	e50b0008 	str	r0, [fp, #-8]
    160c:	e51b3008 	ldr	r3, [fp, #-8]
    1610:	e1a00003 	mov	r0, r3
    1614:	e24bd004 	sub	sp, fp, #4
    1618:	e8bd8800 	pop	{fp, pc}
    161c:	00002d80 	.word	0x00002d80
    1620:	00002d84 	.word	0x00002d84

00001624 <parsepipe>:
    1624:	e92d4800 	push	{fp, lr}
    1628:	e28db004 	add	fp, sp, #4
    162c:	e24dd010 	sub	sp, sp, #16
    1630:	e50b0010 	str	r0, [fp, #-16]
    1634:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
    1638:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
    163c:	e51b0010 	ldr	r0, [fp, #-16]
    1640:	eb000097 	bl	18a4 <parseexec>
    1644:	e50b0008 	str	r0, [fp, #-8]
    1648:	e59f2058 	ldr	r2, [pc, #88]	; 16a8 <parsepipe+0x84>
    164c:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
    1650:	e51b0010 	ldr	r0, [fp, #-16]
    1654:	ebffff67 	bl	13f8 <peek>
    1658:	e1a03000 	mov	r3, r0
    165c:	e3530000 	cmp	r3, #0
    1660:	0a00000c 	beq	1698 <parsepipe+0x74>
    1664:	e3a03000 	mov	r3, #0
    1668:	e3a02000 	mov	r2, #0
    166c:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
    1670:	e51b0010 	ldr	r0, [fp, #-16]
    1674:	ebfffec1 	bl	1180 <gettoken>
    1678:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
    167c:	e51b0010 	ldr	r0, [fp, #-16]
    1680:	ebffffe7 	bl	1624 <parsepipe>
    1684:	e1a03000 	mov	r3, r0
    1688:	e1a01003 	mov	r1, r3
    168c:	e51b0008 	ldr	r0, [fp, #-8]
    1690:	ebfffe73 	bl	1064 <pipecmd>
    1694:	e50b0008 	str	r0, [fp, #-8]
    1698:	e51b3008 	ldr	r3, [fp, #-8]
    169c:	e1a00003 	mov	r0, r3
    16a0:	e24bd004 	sub	sp, fp, #4
    16a4:	e8bd8800 	pop	{fp, pc}
    16a8:	00002d88 	.word	0x00002d88

000016ac <parseredirs>:
    16ac:	e92d4800 	push	{fp, lr}
    16b0:	e28db004 	add	fp, sp, #4
    16b4:	e24dd028 	sub	sp, sp, #40	; 0x28
    16b8:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
    16bc:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
    16c0:	e50b2020 	str	r2, [fp, #-32]	; 0xffffffe0
    16c4:	ea000036 	b	17a4 <parseredirs+0xf8>
    16c8:	e3a03000 	mov	r3, #0
    16cc:	e3a02000 	mov	r2, #0
    16d0:	e51b1020 	ldr	r1, [fp, #-32]	; 0xffffffe0
    16d4:	e51b001c 	ldr	r0, [fp, #-28]	; 0xffffffe4
    16d8:	ebfffea8 	bl	1180 <gettoken>
    16dc:	e50b0008 	str	r0, [fp, #-8]
    16e0:	e24b3010 	sub	r3, fp, #16
    16e4:	e24b200c 	sub	r2, fp, #12
    16e8:	e51b1020 	ldr	r1, [fp, #-32]	; 0xffffffe0
    16ec:	e51b001c 	ldr	r0, [fp, #-28]	; 0xffffffe4
    16f0:	ebfffea2 	bl	1180 <gettoken>
    16f4:	e1a03000 	mov	r3, r0
    16f8:	e3530061 	cmp	r3, #97	; 0x61
    16fc:	0a000001 	beq	1708 <parseredirs+0x5c>
    1700:	e59f00c8 	ldr	r0, [pc, #200]	; 17d0 <parseredirs+0x124>
    1704:	ebfffe08 	bl	f2c <panic>
    1708:	e51b3008 	ldr	r3, [fp, #-8]
    170c:	e353003e 	cmp	r3, #62	; 0x3e
    1710:	0a000011 	beq	175c <parseredirs+0xb0>
    1714:	e51b3008 	ldr	r3, [fp, #-8]
    1718:	e353003e 	cmp	r3, #62	; 0x3e
    171c:	ca000020 	bgt	17a4 <parseredirs+0xf8>
    1720:	e51b3008 	ldr	r3, [fp, #-8]
    1724:	e353002b 	cmp	r3, #43	; 0x2b
    1728:	0a000014 	beq	1780 <parseredirs+0xd4>
    172c:	e51b3008 	ldr	r3, [fp, #-8]
    1730:	e353003c 	cmp	r3, #60	; 0x3c
    1734:	1a00001a 	bne	17a4 <parseredirs+0xf8>
    1738:	e51b100c 	ldr	r1, [fp, #-12]
    173c:	e51b2010 	ldr	r2, [fp, #-16]
    1740:	e3a03000 	mov	r3, #0
    1744:	e58d3000 	str	r3, [sp]
    1748:	e3a03000 	mov	r3, #0
    174c:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
    1750:	ebfffe1f 	bl	fd4 <redircmd>
    1754:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
    1758:	ea000011 	b	17a4 <parseredirs+0xf8>
    175c:	e51b100c 	ldr	r1, [fp, #-12]
    1760:	e51b2010 	ldr	r2, [fp, #-16]
    1764:	e3a03001 	mov	r3, #1
    1768:	e58d3000 	str	r3, [sp]
    176c:	e59f3060 	ldr	r3, [pc, #96]	; 17d4 <parseredirs+0x128>
    1770:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
    1774:	ebfffe16 	bl	fd4 <redircmd>
    1778:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
    177c:	ea000008 	b	17a4 <parseredirs+0xf8>
    1780:	e51b100c 	ldr	r1, [fp, #-12]
    1784:	e51b2010 	ldr	r2, [fp, #-16]
    1788:	e3a03001 	mov	r3, #1
    178c:	e58d3000 	str	r3, [sp]
    1790:	e59f303c 	ldr	r3, [pc, #60]	; 17d4 <parseredirs+0x128>
    1794:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
    1798:	ebfffe0d 	bl	fd4 <redircmd>
    179c:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
    17a0:	e1a00000 	nop			; (mov r0, r0)
    17a4:	e59f202c 	ldr	r2, [pc, #44]	; 17d8 <parseredirs+0x12c>
    17a8:	e51b1020 	ldr	r1, [fp, #-32]	; 0xffffffe0
    17ac:	e51b001c 	ldr	r0, [fp, #-28]	; 0xffffffe4
    17b0:	ebffff10 	bl	13f8 <peek>
    17b4:	e1a03000 	mov	r3, r0
    17b8:	e3530000 	cmp	r3, #0
    17bc:	1affffc1 	bne	16c8 <parseredirs+0x1c>
    17c0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    17c4:	e1a00003 	mov	r0, r3
    17c8:	e24bd004 	sub	sp, fp, #4
    17cc:	e8bd8800 	pop	{fp, pc}
    17d0:	00002d8c 	.word	0x00002d8c
    17d4:	00000201 	.word	0x00000201
    17d8:	00002dac 	.word	0x00002dac

000017dc <parseblock>:
    17dc:	e92d4800 	push	{fp, lr}
    17e0:	e28db004 	add	fp, sp, #4
    17e4:	e24dd010 	sub	sp, sp, #16
    17e8:	e50b0010 	str	r0, [fp, #-16]
    17ec:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
    17f0:	e59f209c 	ldr	r2, [pc, #156]	; 1894 <parseblock+0xb8>
    17f4:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
    17f8:	e51b0010 	ldr	r0, [fp, #-16]
    17fc:	ebfffefd 	bl	13f8 <peek>
    1800:	e1a03000 	mov	r3, r0
    1804:	e3530000 	cmp	r3, #0
    1808:	1a000001 	bne	1814 <parseblock+0x38>
    180c:	e59f0084 	ldr	r0, [pc, #132]	; 1898 <parseblock+0xbc>
    1810:	ebfffdc5 	bl	f2c <panic>
    1814:	e3a03000 	mov	r3, #0
    1818:	e3a02000 	mov	r2, #0
    181c:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
    1820:	e51b0010 	ldr	r0, [fp, #-16]
    1824:	ebfffe55 	bl	1180 <gettoken>
    1828:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
    182c:	e51b0010 	ldr	r0, [fp, #-16]
    1830:	ebffff48 	bl	1558 <parseline>
    1834:	e50b0008 	str	r0, [fp, #-8]
    1838:	e59f205c 	ldr	r2, [pc, #92]	; 189c <parseblock+0xc0>
    183c:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
    1840:	e51b0010 	ldr	r0, [fp, #-16]
    1844:	ebfffeeb 	bl	13f8 <peek>
    1848:	e1a03000 	mov	r3, r0
    184c:	e3530000 	cmp	r3, #0
    1850:	1a000001 	bne	185c <parseblock+0x80>
    1854:	e59f0044 	ldr	r0, [pc, #68]	; 18a0 <parseblock+0xc4>
    1858:	ebfffdb3 	bl	f2c <panic>
    185c:	e3a03000 	mov	r3, #0
    1860:	e3a02000 	mov	r2, #0
    1864:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
    1868:	e51b0010 	ldr	r0, [fp, #-16]
    186c:	ebfffe43 	bl	1180 <gettoken>
    1870:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
    1874:	e51b1010 	ldr	r1, [fp, #-16]
    1878:	e51b0008 	ldr	r0, [fp, #-8]
    187c:	ebffff8a 	bl	16ac <parseredirs>
    1880:	e50b0008 	str	r0, [fp, #-8]
    1884:	e51b3008 	ldr	r3, [fp, #-8]
    1888:	e1a00003 	mov	r0, r3
    188c:	e24bd004 	sub	sp, fp, #4
    1890:	e8bd8800 	pop	{fp, pc}
    1894:	00002db0 	.word	0x00002db0
    1898:	00002db4 	.word	0x00002db4
    189c:	00002dc0 	.word	0x00002dc0
    18a0:	00002dc4 	.word	0x00002dc4

000018a4 <parseexec>:
    18a4:	e92d4800 	push	{fp, lr}
    18a8:	e28db004 	add	fp, sp, #4
    18ac:	e24dd020 	sub	sp, sp, #32
    18b0:	e50b0020 	str	r0, [fp, #-32]	; 0xffffffe0
    18b4:	e50b1024 	str	r1, [fp, #-36]	; 0xffffffdc
    18b8:	e59f2160 	ldr	r2, [pc, #352]	; 1a20 <parseexec+0x17c>
    18bc:	e51b1024 	ldr	r1, [fp, #-36]	; 0xffffffdc
    18c0:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
    18c4:	ebfffecb 	bl	13f8 <peek>
    18c8:	e1a03000 	mov	r3, r0
    18cc:	e3530000 	cmp	r3, #0
    18d0:	0a000004 	beq	18e8 <parseexec+0x44>
    18d4:	e51b1024 	ldr	r1, [fp, #-36]	; 0xffffffdc
    18d8:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
    18dc:	ebffffbe 	bl	17dc <parseblock>
    18e0:	e1a03000 	mov	r3, r0
    18e4:	ea00004a 	b	1a14 <parseexec+0x170>
    18e8:	ebfffda8 	bl	f90 <execcmd>
    18ec:	e50b000c 	str	r0, [fp, #-12]
    18f0:	e51b300c 	ldr	r3, [fp, #-12]
    18f4:	e50b3010 	str	r3, [fp, #-16]
    18f8:	e3a03000 	mov	r3, #0
    18fc:	e50b3008 	str	r3, [fp, #-8]
    1900:	e51b2024 	ldr	r2, [fp, #-36]	; 0xffffffdc
    1904:	e51b1020 	ldr	r1, [fp, #-32]	; 0xffffffe0
    1908:	e51b000c 	ldr	r0, [fp, #-12]
    190c:	ebffff66 	bl	16ac <parseredirs>
    1910:	e50b000c 	str	r0, [fp, #-12]
    1914:	ea000027 	b	19b8 <parseexec+0x114>
    1918:	e24b301c 	sub	r3, fp, #28
    191c:	e24b2018 	sub	r2, fp, #24
    1920:	e51b1024 	ldr	r1, [fp, #-36]	; 0xffffffdc
    1924:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
    1928:	ebfffe14 	bl	1180 <gettoken>
    192c:	e50b0014 	str	r0, [fp, #-20]	; 0xffffffec
    1930:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    1934:	e3530000 	cmp	r3, #0
    1938:	0a000026 	beq	19d8 <parseexec+0x134>
    193c:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    1940:	e3530061 	cmp	r3, #97	; 0x61
    1944:	0a000001 	beq	1950 <parseexec+0xac>
    1948:	e59f00d4 	ldr	r0, [pc, #212]	; 1a24 <parseexec+0x180>
    194c:	ebfffd76 	bl	f2c <panic>
    1950:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
    1954:	e51b1010 	ldr	r1, [fp, #-16]
    1958:	e51b3008 	ldr	r3, [fp, #-8]
    195c:	e1a03103 	lsl	r3, r3, #2
    1960:	e0813003 	add	r3, r1, r3
    1964:	e5832004 	str	r2, [r3, #4]
    1968:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
    196c:	e51b1010 	ldr	r1, [fp, #-16]
    1970:	e51b3008 	ldr	r3, [fp, #-8]
    1974:	e283300a 	add	r3, r3, #10
    1978:	e1a03103 	lsl	r3, r3, #2
    197c:	e0813003 	add	r3, r1, r3
    1980:	e5832004 	str	r2, [r3, #4]
    1984:	e51b3008 	ldr	r3, [fp, #-8]
    1988:	e2833001 	add	r3, r3, #1
    198c:	e50b3008 	str	r3, [fp, #-8]
    1990:	e51b3008 	ldr	r3, [fp, #-8]
    1994:	e3530009 	cmp	r3, #9
    1998:	da000001 	ble	19a4 <parseexec+0x100>
    199c:	e59f0084 	ldr	r0, [pc, #132]	; 1a28 <parseexec+0x184>
    19a0:	ebfffd61 	bl	f2c <panic>
    19a4:	e51b2024 	ldr	r2, [fp, #-36]	; 0xffffffdc
    19a8:	e51b1020 	ldr	r1, [fp, #-32]	; 0xffffffe0
    19ac:	e51b000c 	ldr	r0, [fp, #-12]
    19b0:	ebffff3d 	bl	16ac <parseredirs>
    19b4:	e50b000c 	str	r0, [fp, #-12]
    19b8:	e59f206c 	ldr	r2, [pc, #108]	; 1a2c <parseexec+0x188>
    19bc:	e51b1024 	ldr	r1, [fp, #-36]	; 0xffffffdc
    19c0:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
    19c4:	ebfffe8b 	bl	13f8 <peek>
    19c8:	e1a03000 	mov	r3, r0
    19cc:	e3530000 	cmp	r3, #0
    19d0:	0affffd0 	beq	1918 <parseexec+0x74>
    19d4:	ea000000 	b	19dc <parseexec+0x138>
    19d8:	e1a00000 	nop			; (mov r0, r0)
    19dc:	e51b2010 	ldr	r2, [fp, #-16]
    19e0:	e51b3008 	ldr	r3, [fp, #-8]
    19e4:	e1a03103 	lsl	r3, r3, #2
    19e8:	e0823003 	add	r3, r2, r3
    19ec:	e3a02000 	mov	r2, #0
    19f0:	e5832004 	str	r2, [r3, #4]
    19f4:	e51b2010 	ldr	r2, [fp, #-16]
    19f8:	e51b3008 	ldr	r3, [fp, #-8]
    19fc:	e283300a 	add	r3, r3, #10
    1a00:	e1a03103 	lsl	r3, r3, #2
    1a04:	e0823003 	add	r3, r2, r3
    1a08:	e3a02000 	mov	r2, #0
    1a0c:	e5832004 	str	r2, [r3, #4]
    1a10:	e51b300c 	ldr	r3, [fp, #-12]
    1a14:	e1a00003 	mov	r0, r3
    1a18:	e24bd004 	sub	sp, fp, #4
    1a1c:	e8bd8800 	pop	{fp, pc}
    1a20:	00002db0 	.word	0x00002db0
    1a24:	00002d78 	.word	0x00002d78
    1a28:	00002dd8 	.word	0x00002dd8
    1a2c:	00002de8 	.word	0x00002de8

00001a30 <nulterminate>:
    1a30:	e92d4800 	push	{fp, lr}
    1a34:	e28db004 	add	fp, sp, #4
    1a38:	e24dd020 	sub	sp, sp, #32
    1a3c:	e50b0020 	str	r0, [fp, #-32]	; 0xffffffe0
    1a40:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
    1a44:	e3530000 	cmp	r3, #0
    1a48:	1a000001 	bne	1a54 <nulterminate+0x24>
    1a4c:	e3a03000 	mov	r3, #0
    1a50:	ea00004b 	b	1b84 <nulterminate+0x154>
    1a54:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
    1a58:	e5933000 	ldr	r3, [r3]
    1a5c:	e2433001 	sub	r3, r3, #1
    1a60:	e3530004 	cmp	r3, #4
    1a64:	979ff103 	ldrls	pc, [pc, r3, lsl #2]
    1a68:	ea000044 	b	1b80 <nulterminate+0x150>
    1a6c:	00001a80 	.word	0x00001a80
    1a70:	00001ae0 	.word	0x00001ae0
    1a74:	00001b0c 	.word	0x00001b0c
    1a78:	00001b38 	.word	0x00001b38
    1a7c:	00001b64 	.word	0x00001b64
    1a80:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
    1a84:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
    1a88:	e3a03000 	mov	r3, #0
    1a8c:	e50b3008 	str	r3, [fp, #-8]
    1a90:	ea00000a 	b	1ac0 <nulterminate+0x90>
    1a94:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
    1a98:	e51b3008 	ldr	r3, [fp, #-8]
    1a9c:	e283300a 	add	r3, r3, #10
    1aa0:	e1a03103 	lsl	r3, r3, #2
    1aa4:	e0823003 	add	r3, r2, r3
    1aa8:	e5933004 	ldr	r3, [r3, #4]
    1aac:	e3a02000 	mov	r2, #0
    1ab0:	e5c32000 	strb	r2, [r3]
    1ab4:	e51b3008 	ldr	r3, [fp, #-8]
    1ab8:	e2833001 	add	r3, r3, #1
    1abc:	e50b3008 	str	r3, [fp, #-8]
    1ac0:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
    1ac4:	e51b3008 	ldr	r3, [fp, #-8]
    1ac8:	e1a03103 	lsl	r3, r3, #2
    1acc:	e0823003 	add	r3, r2, r3
    1ad0:	e5933004 	ldr	r3, [r3, #4]
    1ad4:	e3530000 	cmp	r3, #0
    1ad8:	1affffed 	bne	1a94 <nulterminate+0x64>
    1adc:	ea000027 	b	1b80 <nulterminate+0x150>
    1ae0:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
    1ae4:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
    1ae8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    1aec:	e5933004 	ldr	r3, [r3, #4]
    1af0:	e1a00003 	mov	r0, r3
    1af4:	ebffffcd 	bl	1a30 <nulterminate>
    1af8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    1afc:	e593300c 	ldr	r3, [r3, #12]
    1b00:	e3a02000 	mov	r2, #0
    1b04:	e5c32000 	strb	r2, [r3]
    1b08:	ea00001c 	b	1b80 <nulterminate+0x150>
    1b0c:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
    1b10:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
    1b14:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    1b18:	e5933004 	ldr	r3, [r3, #4]
    1b1c:	e1a00003 	mov	r0, r3
    1b20:	ebffffc2 	bl	1a30 <nulterminate>
    1b24:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    1b28:	e5933008 	ldr	r3, [r3, #8]
    1b2c:	e1a00003 	mov	r0, r3
    1b30:	ebffffbe 	bl	1a30 <nulterminate>
    1b34:	ea000011 	b	1b80 <nulterminate+0x150>
    1b38:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
    1b3c:	e50b3010 	str	r3, [fp, #-16]
    1b40:	e51b3010 	ldr	r3, [fp, #-16]
    1b44:	e5933004 	ldr	r3, [r3, #4]
    1b48:	e1a00003 	mov	r0, r3
    1b4c:	ebffffb7 	bl	1a30 <nulterminate>
    1b50:	e51b3010 	ldr	r3, [fp, #-16]
    1b54:	e5933008 	ldr	r3, [r3, #8]
    1b58:	e1a00003 	mov	r0, r3
    1b5c:	ebffffb3 	bl	1a30 <nulterminate>
    1b60:	ea000006 	b	1b80 <nulterminate+0x150>
    1b64:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
    1b68:	e50b300c 	str	r3, [fp, #-12]
    1b6c:	e51b300c 	ldr	r3, [fp, #-12]
    1b70:	e5933004 	ldr	r3, [r3, #4]
    1b74:	e1a00003 	mov	r0, r3
    1b78:	ebffffac 	bl	1a30 <nulterminate>
    1b7c:	e1a00000 	nop			; (mov r0, r0)
    1b80:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
    1b84:	e1a00003 	mov	r0, r3
    1b88:	e24bd004 	sub	sp, fp, #4
    1b8c:	e8bd8800 	pop	{fp, pc}

00001b90 <strcpy>:
    1b90:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
    1b94:	e28db000 	add	fp, sp, #0
    1b98:	e24dd014 	sub	sp, sp, #20
    1b9c:	e50b0010 	str	r0, [fp, #-16]
    1ba0:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
    1ba4:	e51b3010 	ldr	r3, [fp, #-16]
    1ba8:	e50b3008 	str	r3, [fp, #-8]
    1bac:	e1a00000 	nop			; (mov r0, r0)
    1bb0:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
    1bb4:	e2823001 	add	r3, r2, #1
    1bb8:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
    1bbc:	e51b3010 	ldr	r3, [fp, #-16]
    1bc0:	e2831001 	add	r1, r3, #1
    1bc4:	e50b1010 	str	r1, [fp, #-16]
    1bc8:	e5d22000 	ldrb	r2, [r2]
    1bcc:	e5c32000 	strb	r2, [r3]
    1bd0:	e5d33000 	ldrb	r3, [r3]
    1bd4:	e3530000 	cmp	r3, #0
    1bd8:	1afffff4 	bne	1bb0 <strcpy+0x20>
    1bdc:	e51b3008 	ldr	r3, [fp, #-8]
    1be0:	e1a00003 	mov	r0, r3
    1be4:	e28bd000 	add	sp, fp, #0
    1be8:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
    1bec:	e12fff1e 	bx	lr

00001bf0 <strcmp>:
    1bf0:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
    1bf4:	e28db000 	add	fp, sp, #0
    1bf8:	e24dd00c 	sub	sp, sp, #12
    1bfc:	e50b0008 	str	r0, [fp, #-8]
    1c00:	e50b100c 	str	r1, [fp, #-12]
    1c04:	ea000005 	b	1c20 <strcmp+0x30>
    1c08:	e51b3008 	ldr	r3, [fp, #-8]
    1c0c:	e2833001 	add	r3, r3, #1
    1c10:	e50b3008 	str	r3, [fp, #-8]
    1c14:	e51b300c 	ldr	r3, [fp, #-12]
    1c18:	e2833001 	add	r3, r3, #1
    1c1c:	e50b300c 	str	r3, [fp, #-12]
    1c20:	e51b3008 	ldr	r3, [fp, #-8]
    1c24:	e5d33000 	ldrb	r3, [r3]
    1c28:	e3530000 	cmp	r3, #0
    1c2c:	0a000005 	beq	1c48 <strcmp+0x58>
    1c30:	e51b3008 	ldr	r3, [fp, #-8]
    1c34:	e5d32000 	ldrb	r2, [r3]
    1c38:	e51b300c 	ldr	r3, [fp, #-12]
    1c3c:	e5d33000 	ldrb	r3, [r3]
    1c40:	e1520003 	cmp	r2, r3
    1c44:	0affffef 	beq	1c08 <strcmp+0x18>
    1c48:	e51b3008 	ldr	r3, [fp, #-8]
    1c4c:	e5d33000 	ldrb	r3, [r3]
    1c50:	e1a02003 	mov	r2, r3
    1c54:	e51b300c 	ldr	r3, [fp, #-12]
    1c58:	e5d33000 	ldrb	r3, [r3]
    1c5c:	e0423003 	sub	r3, r2, r3
    1c60:	e1a00003 	mov	r0, r3
    1c64:	e28bd000 	add	sp, fp, #0
    1c68:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
    1c6c:	e12fff1e 	bx	lr

00001c70 <strncpy>:
    1c70:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
    1c74:	e28db000 	add	fp, sp, #0
    1c78:	e24dd01c 	sub	sp, sp, #28
    1c7c:	e50b0010 	str	r0, [fp, #-16]
    1c80:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
    1c84:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
    1c88:	e51b3010 	ldr	r3, [fp, #-16]
    1c8c:	e50b3008 	str	r3, [fp, #-8]
    1c90:	e1a00000 	nop			; (mov r0, r0)
    1c94:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    1c98:	e2432001 	sub	r2, r3, #1
    1c9c:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
    1ca0:	e3530000 	cmp	r3, #0
    1ca4:	da00000a 	ble	1cd4 <strncpy+0x64>
    1ca8:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
    1cac:	e2823001 	add	r3, r2, #1
    1cb0:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
    1cb4:	e51b3010 	ldr	r3, [fp, #-16]
    1cb8:	e2831001 	add	r1, r3, #1
    1cbc:	e50b1010 	str	r1, [fp, #-16]
    1cc0:	e5d22000 	ldrb	r2, [r2]
    1cc4:	e5c32000 	strb	r2, [r3]
    1cc8:	e5d33000 	ldrb	r3, [r3]
    1ccc:	e3530000 	cmp	r3, #0
    1cd0:	1affffef 	bne	1c94 <strncpy+0x24>
    1cd4:	e51b3008 	ldr	r3, [fp, #-8]
    1cd8:	e1a00003 	mov	r0, r3
    1cdc:	e28bd000 	add	sp, fp, #0
    1ce0:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
    1ce4:	e12fff1e 	bx	lr

00001ce8 <memset>:
    1ce8:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
    1cec:	e28db000 	add	fp, sp, #0
    1cf0:	e24dd01c 	sub	sp, sp, #28
    1cf4:	e50b0010 	str	r0, [fp, #-16]
    1cf8:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
    1cfc:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
    1d00:	e51b3010 	ldr	r3, [fp, #-16]
    1d04:	e50b3008 	str	r3, [fp, #-8]
    1d08:	ea000005 	b	1d24 <memset+0x3c>
    1d0c:	e51b3008 	ldr	r3, [fp, #-8]
    1d10:	e2832001 	add	r2, r3, #1
    1d14:	e50b2008 	str	r2, [fp, #-8]
    1d18:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
    1d1c:	e6ef2072 	uxtb	r2, r2
    1d20:	e5c32000 	strb	r2, [r3]
    1d24:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    1d28:	e2432001 	sub	r2, r3, #1
    1d2c:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
    1d30:	e3530000 	cmp	r3, #0
    1d34:	1afffff4 	bne	1d0c <memset+0x24>
    1d38:	e51b3010 	ldr	r3, [fp, #-16]
    1d3c:	e1a00003 	mov	r0, r3
    1d40:	e28bd000 	add	sp, fp, #0
    1d44:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
    1d48:	e12fff1e 	bx	lr

00001d4c <strchr>:
    1d4c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
    1d50:	e28db000 	add	fp, sp, #0
    1d54:	e24dd00c 	sub	sp, sp, #12
    1d58:	e50b0008 	str	r0, [fp, #-8]
    1d5c:	e1a03001 	mov	r3, r1
    1d60:	e54b3009 	strb	r3, [fp, #-9]
    1d64:	ea000009 	b	1d90 <strchr+0x44>
    1d68:	e51b3008 	ldr	r3, [fp, #-8]
    1d6c:	e5d33000 	ldrb	r3, [r3]
    1d70:	e55b2009 	ldrb	r2, [fp, #-9]
    1d74:	e1520003 	cmp	r2, r3
    1d78:	1a000001 	bne	1d84 <strchr+0x38>
    1d7c:	e51b3008 	ldr	r3, [fp, #-8]
    1d80:	ea000007 	b	1da4 <strchr+0x58>
    1d84:	e51b3008 	ldr	r3, [fp, #-8]
    1d88:	e2833001 	add	r3, r3, #1
    1d8c:	e50b3008 	str	r3, [fp, #-8]
    1d90:	e51b3008 	ldr	r3, [fp, #-8]
    1d94:	e5d33000 	ldrb	r3, [r3]
    1d98:	e3530000 	cmp	r3, #0
    1d9c:	1afffff1 	bne	1d68 <strchr+0x1c>
    1da0:	e3a03000 	mov	r3, #0
    1da4:	e1a00003 	mov	r0, r3
    1da8:	e28bd000 	add	sp, fp, #0
    1dac:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
    1db0:	e12fff1e 	bx	lr

00001db4 <atoi>:
    1db4:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
    1db8:	e28db000 	add	fp, sp, #0
    1dbc:	e24dd014 	sub	sp, sp, #20
    1dc0:	e50b0010 	str	r0, [fp, #-16]
    1dc4:	e3a03000 	mov	r3, #0
    1dc8:	e50b3008 	str	r3, [fp, #-8]
    1dcc:	e3a03001 	mov	r3, #1
    1dd0:	e50b300c 	str	r3, [fp, #-12]
    1dd4:	ea000002 	b	1de4 <atoi+0x30>
    1dd8:	e51b3010 	ldr	r3, [fp, #-16]
    1ddc:	e2833001 	add	r3, r3, #1
    1de0:	e50b3010 	str	r3, [fp, #-16]
    1de4:	e51b3010 	ldr	r3, [fp, #-16]
    1de8:	e5d33000 	ldrb	r3, [r3]
    1dec:	e3530020 	cmp	r3, #32
    1df0:	0afffff8 	beq	1dd8 <atoi+0x24>
    1df4:	e51b3010 	ldr	r3, [fp, #-16]
    1df8:	e5d33000 	ldrb	r3, [r3]
    1dfc:	e3530009 	cmp	r3, #9
    1e00:	0afffff4 	beq	1dd8 <atoi+0x24>
    1e04:	e51b3010 	ldr	r3, [fp, #-16]
    1e08:	e5d33000 	ldrb	r3, [r3]
    1e0c:	e353002d 	cmp	r3, #45	; 0x2d
    1e10:	1a000013 	bne	1e64 <atoi+0xb0>
    1e14:	e3e03000 	mvn	r3, #0
    1e18:	e50b300c 	str	r3, [fp, #-12]
    1e1c:	e51b3010 	ldr	r3, [fp, #-16]
    1e20:	e2833001 	add	r3, r3, #1
    1e24:	e50b3010 	str	r3, [fp, #-16]
    1e28:	ea00000d 	b	1e64 <atoi+0xb0>
    1e2c:	e51b2008 	ldr	r2, [fp, #-8]
    1e30:	e1a03002 	mov	r3, r2
    1e34:	e1a03103 	lsl	r3, r3, #2
    1e38:	e0833002 	add	r3, r3, r2
    1e3c:	e1a03083 	lsl	r3, r3, #1
    1e40:	e1a02003 	mov	r2, r3
    1e44:	e51b3010 	ldr	r3, [fp, #-16]
    1e48:	e5d33000 	ldrb	r3, [r3]
    1e4c:	e2433030 	sub	r3, r3, #48	; 0x30
    1e50:	e0823003 	add	r3, r2, r3
    1e54:	e50b3008 	str	r3, [fp, #-8]
    1e58:	e51b3010 	ldr	r3, [fp, #-16]
    1e5c:	e2833001 	add	r3, r3, #1
    1e60:	e50b3010 	str	r3, [fp, #-16]
    1e64:	e51b3010 	ldr	r3, [fp, #-16]
    1e68:	e5d33000 	ldrb	r3, [r3]
    1e6c:	e353002f 	cmp	r3, #47	; 0x2f
    1e70:	9a000003 	bls	1e84 <atoi+0xd0>
    1e74:	e51b3010 	ldr	r3, [fp, #-16]
    1e78:	e5d33000 	ldrb	r3, [r3]
    1e7c:	e3530039 	cmp	r3, #57	; 0x39
    1e80:	9affffe9 	bls	1e2c <atoi+0x78>
    1e84:	e51b300c 	ldr	r3, [fp, #-12]
    1e88:	e51b2008 	ldr	r2, [fp, #-8]
    1e8c:	e0030392 	mul	r3, r2, r3
    1e90:	e1a00003 	mov	r0, r3
    1e94:	e28bd000 	add	sp, fp, #0
    1e98:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
    1e9c:	e12fff1e 	bx	lr

00001ea0 <strlen>:
    1ea0:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
    1ea4:	e28db000 	add	fp, sp, #0
    1ea8:	e24dd014 	sub	sp, sp, #20
    1eac:	e50b0010 	str	r0, [fp, #-16]
    1eb0:	e3a03000 	mov	r3, #0
    1eb4:	e50b3008 	str	r3, [fp, #-8]
    1eb8:	ea000002 	b	1ec8 <strlen+0x28>
    1ebc:	e51b3008 	ldr	r3, [fp, #-8]
    1ec0:	e2833001 	add	r3, r3, #1
    1ec4:	e50b3008 	str	r3, [fp, #-8]
    1ec8:	e51b3008 	ldr	r3, [fp, #-8]
    1ecc:	e51b2010 	ldr	r2, [fp, #-16]
    1ed0:	e0823003 	add	r3, r2, r3
    1ed4:	e5d33000 	ldrb	r3, [r3]
    1ed8:	e3530000 	cmp	r3, #0
    1edc:	1afffff6 	bne	1ebc <strlen+0x1c>
    1ee0:	e51b3008 	ldr	r3, [fp, #-8]
    1ee4:	e1a00003 	mov	r0, r3
    1ee8:	e28bd000 	add	sp, fp, #0
    1eec:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
    1ef0:	e12fff1e 	bx	lr

00001ef4 <memmove>:
    1ef4:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
    1ef8:	e28db000 	add	fp, sp, #0
    1efc:	e24dd01c 	sub	sp, sp, #28
    1f00:	e50b0010 	str	r0, [fp, #-16]
    1f04:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
    1f08:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
    1f0c:	e51b3010 	ldr	r3, [fp, #-16]
    1f10:	e50b3008 	str	r3, [fp, #-8]
    1f14:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    1f18:	e50b300c 	str	r3, [fp, #-12]
    1f1c:	e51b200c 	ldr	r2, [fp, #-12]
    1f20:	e51b3008 	ldr	r3, [fp, #-8]
    1f24:	e1520003 	cmp	r2, r3
    1f28:	2a000020 	bcs	1fb0 <memmove+0xbc>
    1f2c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    1f30:	e51b200c 	ldr	r2, [fp, #-12]
    1f34:	e0823003 	add	r3, r2, r3
    1f38:	e50b300c 	str	r3, [fp, #-12]
    1f3c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    1f40:	e51b2008 	ldr	r2, [fp, #-8]
    1f44:	e0823003 	add	r3, r2, r3
    1f48:	e50b3008 	str	r3, [fp, #-8]
    1f4c:	ea000009 	b	1f78 <memmove+0x84>
    1f50:	e51b300c 	ldr	r3, [fp, #-12]
    1f54:	e2433001 	sub	r3, r3, #1
    1f58:	e50b300c 	str	r3, [fp, #-12]
    1f5c:	e51b3008 	ldr	r3, [fp, #-8]
    1f60:	e2433001 	sub	r3, r3, #1
    1f64:	e50b3008 	str	r3, [fp, #-8]
    1f68:	e51b300c 	ldr	r3, [fp, #-12]
    1f6c:	e5d32000 	ldrb	r2, [r3]
    1f70:	e51b3008 	ldr	r3, [fp, #-8]
    1f74:	e5c32000 	strb	r2, [r3]
    1f78:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    1f7c:	e2432001 	sub	r2, r3, #1
    1f80:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
    1f84:	e3530000 	cmp	r3, #0
    1f88:	cafffff0 	bgt	1f50 <memmove+0x5c>
    1f8c:	ea00000c 	b	1fc4 <memmove+0xd0>
    1f90:	e51b200c 	ldr	r2, [fp, #-12]
    1f94:	e2823001 	add	r3, r2, #1
    1f98:	e50b300c 	str	r3, [fp, #-12]
    1f9c:	e51b3008 	ldr	r3, [fp, #-8]
    1fa0:	e2831001 	add	r1, r3, #1
    1fa4:	e50b1008 	str	r1, [fp, #-8]
    1fa8:	e5d22000 	ldrb	r2, [r2]
    1fac:	e5c32000 	strb	r2, [r3]
    1fb0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    1fb4:	e2432001 	sub	r2, r3, #1
    1fb8:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
    1fbc:	e3530000 	cmp	r3, #0
    1fc0:	cafffff2 	bgt	1f90 <memmove+0x9c>
    1fc4:	e51b3010 	ldr	r3, [fp, #-16]
    1fc8:	e1a00003 	mov	r0, r3
    1fcc:	e28bd000 	add	sp, fp, #0
    1fd0:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
    1fd4:	e12fff1e 	bx	lr

00001fd8 <stat>:
    1fd8:	e92d4800 	push	{fp, lr}
    1fdc:	e28db004 	add	fp, sp, #4
    1fe0:	e24dd010 	sub	sp, sp, #16
    1fe4:	e50b0010 	str	r0, [fp, #-16]
    1fe8:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
    1fec:	e3a01000 	mov	r1, #0
    1ff0:	e51b0010 	ldr	r0, [fp, #-16]
    1ff4:	eb000060 	bl	217c <open>
    1ff8:	e50b0008 	str	r0, [fp, #-8]
    1ffc:	e51b3008 	ldr	r3, [fp, #-8]
    2000:	e3530000 	cmp	r3, #0
    2004:	aa000001 	bge	2010 <stat+0x38>
    2008:	e3e03000 	mvn	r3, #0
    200c:	ea000006 	b	202c <stat+0x54>
    2010:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
    2014:	e51b0008 	ldr	r0, [fp, #-8]
    2018:	eb000072 	bl	21e8 <fstat>
    201c:	e50b000c 	str	r0, [fp, #-12]
    2020:	e51b0008 	ldr	r0, [fp, #-8]
    2024:	eb000039 	bl	2110 <close>
    2028:	e51b300c 	ldr	r3, [fp, #-12]
    202c:	e1a00003 	mov	r0, r3
    2030:	e24bd004 	sub	sp, fp, #4
    2034:	e8bd8800 	pop	{fp, pc}

00002038 <fork>:
    2038:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    203c:	e1a04003 	mov	r4, r3
    2040:	e1a03002 	mov	r3, r2
    2044:	e1a02001 	mov	r2, r1
    2048:	e1a01000 	mov	r1, r0
    204c:	e3a00001 	mov	r0, #1
    2050:	ef000000 	svc	0x00000000
    2054:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    2058:	e12fff1e 	bx	lr

0000205c <exit>:
    205c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    2060:	e1a04003 	mov	r4, r3
    2064:	e1a03002 	mov	r3, r2
    2068:	e1a02001 	mov	r2, r1
    206c:	e1a01000 	mov	r1, r0
    2070:	e3a00002 	mov	r0, #2
    2074:	ef000000 	svc	0x00000000
    2078:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    207c:	e12fff1e 	bx	lr

00002080 <wait>:
    2080:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    2084:	e1a04003 	mov	r4, r3
    2088:	e1a03002 	mov	r3, r2
    208c:	e1a02001 	mov	r2, r1
    2090:	e1a01000 	mov	r1, r0
    2094:	e3a00003 	mov	r0, #3
    2098:	ef000000 	svc	0x00000000
    209c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    20a0:	e12fff1e 	bx	lr

000020a4 <pipe>:
    20a4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    20a8:	e1a04003 	mov	r4, r3
    20ac:	e1a03002 	mov	r3, r2
    20b0:	e1a02001 	mov	r2, r1
    20b4:	e1a01000 	mov	r1, r0
    20b8:	e3a00004 	mov	r0, #4
    20bc:	ef000000 	svc	0x00000000
    20c0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    20c4:	e12fff1e 	bx	lr

000020c8 <read>:
    20c8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    20cc:	e1a04003 	mov	r4, r3
    20d0:	e1a03002 	mov	r3, r2
    20d4:	e1a02001 	mov	r2, r1
    20d8:	e1a01000 	mov	r1, r0
    20dc:	e3a00005 	mov	r0, #5
    20e0:	ef000000 	svc	0x00000000
    20e4:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    20e8:	e12fff1e 	bx	lr

000020ec <write>:
    20ec:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    20f0:	e1a04003 	mov	r4, r3
    20f4:	e1a03002 	mov	r3, r2
    20f8:	e1a02001 	mov	r2, r1
    20fc:	e1a01000 	mov	r1, r0
    2100:	e3a00010 	mov	r0, #16
    2104:	ef000000 	svc	0x00000000
    2108:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    210c:	e12fff1e 	bx	lr

00002110 <close>:
    2110:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    2114:	e1a04003 	mov	r4, r3
    2118:	e1a03002 	mov	r3, r2
    211c:	e1a02001 	mov	r2, r1
    2120:	e1a01000 	mov	r1, r0
    2124:	e3a00015 	mov	r0, #21
    2128:	ef000000 	svc	0x00000000
    212c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    2130:	e12fff1e 	bx	lr

00002134 <kill>:
    2134:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    2138:	e1a04003 	mov	r4, r3
    213c:	e1a03002 	mov	r3, r2
    2140:	e1a02001 	mov	r2, r1
    2144:	e1a01000 	mov	r1, r0
    2148:	e3a00006 	mov	r0, #6
    214c:	ef000000 	svc	0x00000000
    2150:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    2154:	e12fff1e 	bx	lr

00002158 <exec>:
    2158:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    215c:	e1a04003 	mov	r4, r3
    2160:	e1a03002 	mov	r3, r2
    2164:	e1a02001 	mov	r2, r1
    2168:	e1a01000 	mov	r1, r0
    216c:	e3a00007 	mov	r0, #7
    2170:	ef000000 	svc	0x00000000
    2174:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    2178:	e12fff1e 	bx	lr

0000217c <open>:
    217c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    2180:	e1a04003 	mov	r4, r3
    2184:	e1a03002 	mov	r3, r2
    2188:	e1a02001 	mov	r2, r1
    218c:	e1a01000 	mov	r1, r0
    2190:	e3a0000f 	mov	r0, #15
    2194:	ef000000 	svc	0x00000000
    2198:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    219c:	e12fff1e 	bx	lr

000021a0 <mknod>:
    21a0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    21a4:	e1a04003 	mov	r4, r3
    21a8:	e1a03002 	mov	r3, r2
    21ac:	e1a02001 	mov	r2, r1
    21b0:	e1a01000 	mov	r1, r0
    21b4:	e3a00011 	mov	r0, #17
    21b8:	ef000000 	svc	0x00000000
    21bc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    21c0:	e12fff1e 	bx	lr

000021c4 <unlink>:
    21c4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    21c8:	e1a04003 	mov	r4, r3
    21cc:	e1a03002 	mov	r3, r2
    21d0:	e1a02001 	mov	r2, r1
    21d4:	e1a01000 	mov	r1, r0
    21d8:	e3a00012 	mov	r0, #18
    21dc:	ef000000 	svc	0x00000000
    21e0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    21e4:	e12fff1e 	bx	lr

000021e8 <fstat>:
    21e8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    21ec:	e1a04003 	mov	r4, r3
    21f0:	e1a03002 	mov	r3, r2
    21f4:	e1a02001 	mov	r2, r1
    21f8:	e1a01000 	mov	r1, r0
    21fc:	e3a00008 	mov	r0, #8
    2200:	ef000000 	svc	0x00000000
    2204:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    2208:	e12fff1e 	bx	lr

0000220c <link>:
    220c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    2210:	e1a04003 	mov	r4, r3
    2214:	e1a03002 	mov	r3, r2
    2218:	e1a02001 	mov	r2, r1
    221c:	e1a01000 	mov	r1, r0
    2220:	e3a00013 	mov	r0, #19
    2224:	ef000000 	svc	0x00000000
    2228:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    222c:	e12fff1e 	bx	lr

00002230 <mkdir>:
    2230:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    2234:	e1a04003 	mov	r4, r3
    2238:	e1a03002 	mov	r3, r2
    223c:	e1a02001 	mov	r2, r1
    2240:	e1a01000 	mov	r1, r0
    2244:	e3a00014 	mov	r0, #20
    2248:	ef000000 	svc	0x00000000
    224c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    2250:	e12fff1e 	bx	lr

00002254 <chdir>:
    2254:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    2258:	e1a04003 	mov	r4, r3
    225c:	e1a03002 	mov	r3, r2
    2260:	e1a02001 	mov	r2, r1
    2264:	e1a01000 	mov	r1, r0
    2268:	e3a00009 	mov	r0, #9
    226c:	ef000000 	svc	0x00000000
    2270:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    2274:	e12fff1e 	bx	lr

00002278 <dup>:
    2278:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    227c:	e1a04003 	mov	r4, r3
    2280:	e1a03002 	mov	r3, r2
    2284:	e1a02001 	mov	r2, r1
    2288:	e1a01000 	mov	r1, r0
    228c:	e3a0000a 	mov	r0, #10
    2290:	ef000000 	svc	0x00000000
    2294:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    2298:	e12fff1e 	bx	lr

0000229c <getpid>:
    229c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    22a0:	e1a04003 	mov	r4, r3
    22a4:	e1a03002 	mov	r3, r2
    22a8:	e1a02001 	mov	r2, r1
    22ac:	e1a01000 	mov	r1, r0
    22b0:	e3a0000b 	mov	r0, #11
    22b4:	ef000000 	svc	0x00000000
    22b8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    22bc:	e12fff1e 	bx	lr

000022c0 <sbrk>:
    22c0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    22c4:	e1a04003 	mov	r4, r3
    22c8:	e1a03002 	mov	r3, r2
    22cc:	e1a02001 	mov	r2, r1
    22d0:	e1a01000 	mov	r1, r0
    22d4:	e3a0000c 	mov	r0, #12
    22d8:	ef000000 	svc	0x00000000
    22dc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    22e0:	e12fff1e 	bx	lr

000022e4 <sleep>:
    22e4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    22e8:	e1a04003 	mov	r4, r3
    22ec:	e1a03002 	mov	r3, r2
    22f0:	e1a02001 	mov	r2, r1
    22f4:	e1a01000 	mov	r1, r0
    22f8:	e3a0000d 	mov	r0, #13
    22fc:	ef000000 	svc	0x00000000
    2300:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    2304:	e12fff1e 	bx	lr

00002308 <uptime>:
    2308:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    230c:	e1a04003 	mov	r4, r3
    2310:	e1a03002 	mov	r3, r2
    2314:	e1a02001 	mov	r2, r1
    2318:	e1a01000 	mov	r1, r0
    231c:	e3a0000e 	mov	r0, #14
    2320:	ef000000 	svc	0x00000000
    2324:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    2328:	e12fff1e 	bx	lr

0000232c <ps>:
    232c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    2330:	e1a04003 	mov	r4, r3
    2334:	e1a03002 	mov	r3, r2
    2338:	e1a02001 	mov	r2, r1
    233c:	e1a01000 	mov	r1, r0
    2340:	e3a00016 	mov	r0, #22
    2344:	ef000000 	svc	0x00000000
    2348:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    234c:	e12fff1e 	bx	lr

00002350 <putc>:
    2350:	e92d4800 	push	{fp, lr}
    2354:	e28db004 	add	fp, sp, #4
    2358:	e24dd008 	sub	sp, sp, #8
    235c:	e50b0008 	str	r0, [fp, #-8]
    2360:	e1a03001 	mov	r3, r1
    2364:	e54b3009 	strb	r3, [fp, #-9]
    2368:	e24b3009 	sub	r3, fp, #9
    236c:	e3a02001 	mov	r2, #1
    2370:	e1a01003 	mov	r1, r3
    2374:	e51b0008 	ldr	r0, [fp, #-8]
    2378:	ebffff5b 	bl	20ec <write>
    237c:	e59f3018 	ldr	r3, [pc, #24]	; 239c <putc+0x4c>
    2380:	e5933000 	ldr	r3, [r3]
    2384:	e2833001 	add	r3, r3, #1
    2388:	e59f200c 	ldr	r2, [pc, #12]	; 239c <putc+0x4c>
    238c:	e5823000 	str	r3, [r2]
    2390:	e1a00000 	nop			; (mov r0, r0)
    2394:	e24bd004 	sub	sp, fp, #4
    2398:	e8bd8800 	pop	{fp, pc}
    239c:	00002e80 	.word	0x00002e80

000023a0 <printint>:
    23a0:	e92d4800 	push	{fp, lr}
    23a4:	e28db004 	add	fp, sp, #4
    23a8:	e24dd030 	sub	sp, sp, #48	; 0x30
    23ac:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
    23b0:	e50b102c 	str	r1, [fp, #-44]	; 0xffffffd4
    23b4:	e50b2030 	str	r2, [fp, #-48]	; 0xffffffd0
    23b8:	e50b3034 	str	r3, [fp, #-52]	; 0xffffffcc
    23bc:	e3a03000 	mov	r3, #0
    23c0:	e50b300c 	str	r3, [fp, #-12]
    23c4:	e51b3034 	ldr	r3, [fp, #-52]	; 0xffffffcc
    23c8:	e3530000 	cmp	r3, #0
    23cc:	0a000008 	beq	23f4 <printint+0x54>
    23d0:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
    23d4:	e3530000 	cmp	r3, #0
    23d8:	aa000005 	bge	23f4 <printint+0x54>
    23dc:	e3a03001 	mov	r3, #1
    23e0:	e50b300c 	str	r3, [fp, #-12]
    23e4:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
    23e8:	e2633000 	rsb	r3, r3, #0
    23ec:	e50b3010 	str	r3, [fp, #-16]
    23f0:	ea000001 	b	23fc <printint+0x5c>
    23f4:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
    23f8:	e50b3010 	str	r3, [fp, #-16]
    23fc:	e3a03000 	mov	r3, #0
    2400:	e50b3008 	str	r3, [fp, #-8]
    2404:	e51b2030 	ldr	r2, [fp, #-48]	; 0xffffffd0
    2408:	e51b3010 	ldr	r3, [fp, #-16]
    240c:	e1a01002 	mov	r1, r2
    2410:	e1a00003 	mov	r0, r3
    2414:	eb0001da 	bl	2b84 <__aeabi_uidivmod>
    2418:	e1a03001 	mov	r3, r1
    241c:	e1a01003 	mov	r1, r3
    2420:	e51b3008 	ldr	r3, [fp, #-8]
    2424:	e2832001 	add	r2, r3, #1
    2428:	e50b2008 	str	r2, [fp, #-8]
    242c:	e59f20a0 	ldr	r2, [pc, #160]	; 24d4 <printint+0x134>
    2430:	e7d22001 	ldrb	r2, [r2, r1]
    2434:	e2433004 	sub	r3, r3, #4
    2438:	e083300b 	add	r3, r3, fp
    243c:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
    2440:	e51b3030 	ldr	r3, [fp, #-48]	; 0xffffffd0
    2444:	e1a01003 	mov	r1, r3
    2448:	e51b0010 	ldr	r0, [fp, #-16]
    244c:	eb00018f 	bl	2a90 <__udivsi3>
    2450:	e1a03000 	mov	r3, r0
    2454:	e50b3010 	str	r3, [fp, #-16]
    2458:	e51b3010 	ldr	r3, [fp, #-16]
    245c:	e3530000 	cmp	r3, #0
    2460:	1affffe7 	bne	2404 <printint+0x64>
    2464:	e51b300c 	ldr	r3, [fp, #-12]
    2468:	e3530000 	cmp	r3, #0
    246c:	0a00000e 	beq	24ac <printint+0x10c>
    2470:	e51b3008 	ldr	r3, [fp, #-8]
    2474:	e2832001 	add	r2, r3, #1
    2478:	e50b2008 	str	r2, [fp, #-8]
    247c:	e2433004 	sub	r3, r3, #4
    2480:	e083300b 	add	r3, r3, fp
    2484:	e3a0202d 	mov	r2, #45	; 0x2d
    2488:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
    248c:	ea000006 	b	24ac <printint+0x10c>
    2490:	e24b2020 	sub	r2, fp, #32
    2494:	e51b3008 	ldr	r3, [fp, #-8]
    2498:	e0823003 	add	r3, r2, r3
    249c:	e5d33000 	ldrb	r3, [r3]
    24a0:	e1a01003 	mov	r1, r3
    24a4:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
    24a8:	ebffffa8 	bl	2350 <putc>
    24ac:	e51b3008 	ldr	r3, [fp, #-8]
    24b0:	e2433001 	sub	r3, r3, #1
    24b4:	e50b3008 	str	r3, [fp, #-8]
    24b8:	e51b3008 	ldr	r3, [fp, #-8]
    24bc:	e3530000 	cmp	r3, #0
    24c0:	aafffff2 	bge	2490 <printint+0xf0>
    24c4:	e1a00000 	nop			; (mov r0, r0)
    24c8:	e1a00000 	nop			; (mov r0, r0)
    24cc:	e24bd004 	sub	sp, fp, #4
    24d0:	e8bd8800 	pop	{fp, pc}
    24d4:	00002e08 	.word	0x00002e08

000024d8 <printf>:
    24d8:	e92d000e 	push	{r1, r2, r3}
    24dc:	e92d4800 	push	{fp, lr}
    24e0:	e28db004 	add	fp, sp, #4
    24e4:	e24dd024 	sub	sp, sp, #36	; 0x24
    24e8:	e50b0024 	str	r0, [fp, #-36]	; 0xffffffdc
    24ec:	e59f3228 	ldr	r3, [pc, #552]	; 271c <printf+0x244>
    24f0:	e3a02000 	mov	r2, #0
    24f4:	e5832000 	str	r2, [r3]
    24f8:	e3a03000 	mov	r3, #0
    24fc:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
    2500:	e28b3008 	add	r3, fp, #8
    2504:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
    2508:	e3a03000 	mov	r3, #0
    250c:	e50b3010 	str	r3, [fp, #-16]
    2510:	ea000074 	b	26e8 <printf+0x210>
    2514:	e59b2004 	ldr	r2, [fp, #4]
    2518:	e51b3010 	ldr	r3, [fp, #-16]
    251c:	e0823003 	add	r3, r2, r3
    2520:	e5d33000 	ldrb	r3, [r3]
    2524:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
    2528:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    252c:	e3530000 	cmp	r3, #0
    2530:	1a00000b 	bne	2564 <printf+0x8c>
    2534:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    2538:	e3530025 	cmp	r3, #37	; 0x25
    253c:	1a000002 	bne	254c <printf+0x74>
    2540:	e3a03025 	mov	r3, #37	; 0x25
    2544:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
    2548:	ea000063 	b	26dc <printf+0x204>
    254c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    2550:	e6ef3073 	uxtb	r3, r3
    2554:	e1a01003 	mov	r1, r3
    2558:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
    255c:	ebffff7b 	bl	2350 <putc>
    2560:	ea00005d 	b	26dc <printf+0x204>
    2564:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    2568:	e3530025 	cmp	r3, #37	; 0x25
    256c:	1a00005a 	bne	26dc <printf+0x204>
    2570:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    2574:	e3530064 	cmp	r3, #100	; 0x64
    2578:	1a00000a 	bne	25a8 <printf+0xd0>
    257c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    2580:	e5933000 	ldr	r3, [r3]
    2584:	e1a01003 	mov	r1, r3
    2588:	e3a03001 	mov	r3, #1
    258c:	e3a0200a 	mov	r2, #10
    2590:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
    2594:	ebffff81 	bl	23a0 <printint>
    2598:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    259c:	e2833004 	add	r3, r3, #4
    25a0:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
    25a4:	ea00004a 	b	26d4 <printf+0x1fc>
    25a8:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    25ac:	e3530078 	cmp	r3, #120	; 0x78
    25b0:	0a000002 	beq	25c0 <printf+0xe8>
    25b4:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    25b8:	e3530070 	cmp	r3, #112	; 0x70
    25bc:	1a00000a 	bne	25ec <printf+0x114>
    25c0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    25c4:	e5933000 	ldr	r3, [r3]
    25c8:	e1a01003 	mov	r1, r3
    25cc:	e3a03000 	mov	r3, #0
    25d0:	e3a02010 	mov	r2, #16
    25d4:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
    25d8:	ebffff70 	bl	23a0 <printint>
    25dc:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    25e0:	e2833004 	add	r3, r3, #4
    25e4:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
    25e8:	ea000039 	b	26d4 <printf+0x1fc>
    25ec:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    25f0:	e3530073 	cmp	r3, #115	; 0x73
    25f4:	1a000018 	bne	265c <printf+0x184>
    25f8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    25fc:	e5933000 	ldr	r3, [r3]
    2600:	e50b300c 	str	r3, [fp, #-12]
    2604:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    2608:	e2833004 	add	r3, r3, #4
    260c:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
    2610:	e51b300c 	ldr	r3, [fp, #-12]
    2614:	e3530000 	cmp	r3, #0
    2618:	1a00000a 	bne	2648 <printf+0x170>
    261c:	e59f30fc 	ldr	r3, [pc, #252]	; 2720 <printf+0x248>
    2620:	e50b300c 	str	r3, [fp, #-12]
    2624:	ea000007 	b	2648 <printf+0x170>
    2628:	e51b300c 	ldr	r3, [fp, #-12]
    262c:	e5d33000 	ldrb	r3, [r3]
    2630:	e1a01003 	mov	r1, r3
    2634:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
    2638:	ebffff44 	bl	2350 <putc>
    263c:	e51b300c 	ldr	r3, [fp, #-12]
    2640:	e2833001 	add	r3, r3, #1
    2644:	e50b300c 	str	r3, [fp, #-12]
    2648:	e51b300c 	ldr	r3, [fp, #-12]
    264c:	e5d33000 	ldrb	r3, [r3]
    2650:	e3530000 	cmp	r3, #0
    2654:	1afffff3 	bne	2628 <printf+0x150>
    2658:	ea00001d 	b	26d4 <printf+0x1fc>
    265c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    2660:	e3530063 	cmp	r3, #99	; 0x63
    2664:	1a000009 	bne	2690 <printf+0x1b8>
    2668:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    266c:	e5933000 	ldr	r3, [r3]
    2670:	e6ef3073 	uxtb	r3, r3
    2674:	e1a01003 	mov	r1, r3
    2678:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
    267c:	ebffff33 	bl	2350 <putc>
    2680:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    2684:	e2833004 	add	r3, r3, #4
    2688:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
    268c:	ea000010 	b	26d4 <printf+0x1fc>
    2690:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    2694:	e3530025 	cmp	r3, #37	; 0x25
    2698:	1a000005 	bne	26b4 <printf+0x1dc>
    269c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    26a0:	e6ef3073 	uxtb	r3, r3
    26a4:	e1a01003 	mov	r1, r3
    26a8:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
    26ac:	ebffff27 	bl	2350 <putc>
    26b0:	ea000007 	b	26d4 <printf+0x1fc>
    26b4:	e3a01025 	mov	r1, #37	; 0x25
    26b8:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
    26bc:	ebffff23 	bl	2350 <putc>
    26c0:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    26c4:	e6ef3073 	uxtb	r3, r3
    26c8:	e1a01003 	mov	r1, r3
    26cc:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
    26d0:	ebffff1e 	bl	2350 <putc>
    26d4:	e3a03000 	mov	r3, #0
    26d8:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
    26dc:	e51b3010 	ldr	r3, [fp, #-16]
    26e0:	e2833001 	add	r3, r3, #1
    26e4:	e50b3010 	str	r3, [fp, #-16]
    26e8:	e59b2004 	ldr	r2, [fp, #4]
    26ec:	e51b3010 	ldr	r3, [fp, #-16]
    26f0:	e0823003 	add	r3, r2, r3
    26f4:	e5d33000 	ldrb	r3, [r3]
    26f8:	e3530000 	cmp	r3, #0
    26fc:	1affff84 	bne	2514 <printf+0x3c>
    2700:	e59f3014 	ldr	r3, [pc, #20]	; 271c <printf+0x244>
    2704:	e5933000 	ldr	r3, [r3]
    2708:	e1a00003 	mov	r0, r3
    270c:	e24bd004 	sub	sp, fp, #4
    2710:	e8bd4800 	pop	{fp, lr}
    2714:	e28dd00c 	add	sp, sp, #12
    2718:	e12fff1e 	bx	lr
    271c:	00002e80 	.word	0x00002e80
    2720:	00002df0 	.word	0x00002df0

00002724 <free>:
    2724:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
    2728:	e28db000 	add	fp, sp, #0
    272c:	e24dd014 	sub	sp, sp, #20
    2730:	e50b0010 	str	r0, [fp, #-16]
    2734:	e51b3010 	ldr	r3, [fp, #-16]
    2738:	e2433008 	sub	r3, r3, #8
    273c:	e50b300c 	str	r3, [fp, #-12]
    2740:	e59f3154 	ldr	r3, [pc, #340]	; 289c <free+0x178>
    2744:	e5933000 	ldr	r3, [r3]
    2748:	e50b3008 	str	r3, [fp, #-8]
    274c:	ea000010 	b	2794 <free+0x70>
    2750:	e51b3008 	ldr	r3, [fp, #-8]
    2754:	e5933000 	ldr	r3, [r3]
    2758:	e51b2008 	ldr	r2, [fp, #-8]
    275c:	e1520003 	cmp	r2, r3
    2760:	3a000008 	bcc	2788 <free+0x64>
    2764:	e51b200c 	ldr	r2, [fp, #-12]
    2768:	e51b3008 	ldr	r3, [fp, #-8]
    276c:	e1520003 	cmp	r2, r3
    2770:	8a000010 	bhi	27b8 <free+0x94>
    2774:	e51b3008 	ldr	r3, [fp, #-8]
    2778:	e5933000 	ldr	r3, [r3]
    277c:	e51b200c 	ldr	r2, [fp, #-12]
    2780:	e1520003 	cmp	r2, r3
    2784:	3a00000b 	bcc	27b8 <free+0x94>
    2788:	e51b3008 	ldr	r3, [fp, #-8]
    278c:	e5933000 	ldr	r3, [r3]
    2790:	e50b3008 	str	r3, [fp, #-8]
    2794:	e51b200c 	ldr	r2, [fp, #-12]
    2798:	e51b3008 	ldr	r3, [fp, #-8]
    279c:	e1520003 	cmp	r2, r3
    27a0:	9affffea 	bls	2750 <free+0x2c>
    27a4:	e51b3008 	ldr	r3, [fp, #-8]
    27a8:	e5933000 	ldr	r3, [r3]
    27ac:	e51b200c 	ldr	r2, [fp, #-12]
    27b0:	e1520003 	cmp	r2, r3
    27b4:	2affffe5 	bcs	2750 <free+0x2c>
    27b8:	e51b300c 	ldr	r3, [fp, #-12]
    27bc:	e5933004 	ldr	r3, [r3, #4]
    27c0:	e1a03183 	lsl	r3, r3, #3
    27c4:	e51b200c 	ldr	r2, [fp, #-12]
    27c8:	e0822003 	add	r2, r2, r3
    27cc:	e51b3008 	ldr	r3, [fp, #-8]
    27d0:	e5933000 	ldr	r3, [r3]
    27d4:	e1520003 	cmp	r2, r3
    27d8:	1a00000d 	bne	2814 <free+0xf0>
    27dc:	e51b300c 	ldr	r3, [fp, #-12]
    27e0:	e5932004 	ldr	r2, [r3, #4]
    27e4:	e51b3008 	ldr	r3, [fp, #-8]
    27e8:	e5933000 	ldr	r3, [r3]
    27ec:	e5933004 	ldr	r3, [r3, #4]
    27f0:	e0822003 	add	r2, r2, r3
    27f4:	e51b300c 	ldr	r3, [fp, #-12]
    27f8:	e5832004 	str	r2, [r3, #4]
    27fc:	e51b3008 	ldr	r3, [fp, #-8]
    2800:	e5933000 	ldr	r3, [r3]
    2804:	e5932000 	ldr	r2, [r3]
    2808:	e51b300c 	ldr	r3, [fp, #-12]
    280c:	e5832000 	str	r2, [r3]
    2810:	ea000003 	b	2824 <free+0x100>
    2814:	e51b3008 	ldr	r3, [fp, #-8]
    2818:	e5932000 	ldr	r2, [r3]
    281c:	e51b300c 	ldr	r3, [fp, #-12]
    2820:	e5832000 	str	r2, [r3]
    2824:	e51b3008 	ldr	r3, [fp, #-8]
    2828:	e5933004 	ldr	r3, [r3, #4]
    282c:	e1a03183 	lsl	r3, r3, #3
    2830:	e51b2008 	ldr	r2, [fp, #-8]
    2834:	e0823003 	add	r3, r2, r3
    2838:	e51b200c 	ldr	r2, [fp, #-12]
    283c:	e1520003 	cmp	r2, r3
    2840:	1a00000b 	bne	2874 <free+0x150>
    2844:	e51b3008 	ldr	r3, [fp, #-8]
    2848:	e5932004 	ldr	r2, [r3, #4]
    284c:	e51b300c 	ldr	r3, [fp, #-12]
    2850:	e5933004 	ldr	r3, [r3, #4]
    2854:	e0822003 	add	r2, r2, r3
    2858:	e51b3008 	ldr	r3, [fp, #-8]
    285c:	e5832004 	str	r2, [r3, #4]
    2860:	e51b300c 	ldr	r3, [fp, #-12]
    2864:	e5932000 	ldr	r2, [r3]
    2868:	e51b3008 	ldr	r3, [fp, #-8]
    286c:	e5832000 	str	r2, [r3]
    2870:	ea000002 	b	2880 <free+0x15c>
    2874:	e51b3008 	ldr	r3, [fp, #-8]
    2878:	e51b200c 	ldr	r2, [fp, #-12]
    287c:	e5832000 	str	r2, [r3]
    2880:	e59f2014 	ldr	r2, [pc, #20]	; 289c <free+0x178>
    2884:	e51b3008 	ldr	r3, [fp, #-8]
    2888:	e5823000 	str	r3, [r2]
    288c:	e1a00000 	nop			; (mov r0, r0)
    2890:	e28bd000 	add	sp, fp, #0
    2894:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
    2898:	e12fff1e 	bx	lr
    289c:	00002e8c 	.word	0x00002e8c

000028a0 <morecore>:
    28a0:	e92d4800 	push	{fp, lr}
    28a4:	e28db004 	add	fp, sp, #4
    28a8:	e24dd010 	sub	sp, sp, #16
    28ac:	e50b0010 	str	r0, [fp, #-16]
    28b0:	e51b3010 	ldr	r3, [fp, #-16]
    28b4:	e3530a01 	cmp	r3, #4096	; 0x1000
    28b8:	2a000001 	bcs	28c4 <morecore+0x24>
    28bc:	e3a03a01 	mov	r3, #4096	; 0x1000
    28c0:	e50b3010 	str	r3, [fp, #-16]
    28c4:	e51b3010 	ldr	r3, [fp, #-16]
    28c8:	e1a03183 	lsl	r3, r3, #3
    28cc:	e1a00003 	mov	r0, r3
    28d0:	ebfffe7a 	bl	22c0 <sbrk>
    28d4:	e50b0008 	str	r0, [fp, #-8]
    28d8:	e51b3008 	ldr	r3, [fp, #-8]
    28dc:	e3730001 	cmn	r3, #1
    28e0:	1a000001 	bne	28ec <morecore+0x4c>
    28e4:	e3a03000 	mov	r3, #0
    28e8:	ea00000a 	b	2918 <morecore+0x78>
    28ec:	e51b3008 	ldr	r3, [fp, #-8]
    28f0:	e50b300c 	str	r3, [fp, #-12]
    28f4:	e51b300c 	ldr	r3, [fp, #-12]
    28f8:	e51b2010 	ldr	r2, [fp, #-16]
    28fc:	e5832004 	str	r2, [r3, #4]
    2900:	e51b300c 	ldr	r3, [fp, #-12]
    2904:	e2833008 	add	r3, r3, #8
    2908:	e1a00003 	mov	r0, r3
    290c:	ebffff84 	bl	2724 <free>
    2910:	e59f300c 	ldr	r3, [pc, #12]	; 2924 <morecore+0x84>
    2914:	e5933000 	ldr	r3, [r3]
    2918:	e1a00003 	mov	r0, r3
    291c:	e24bd004 	sub	sp, fp, #4
    2920:	e8bd8800 	pop	{fp, pc}
    2924:	00002e8c 	.word	0x00002e8c

00002928 <malloc>:
    2928:	e92d4800 	push	{fp, lr}
    292c:	e28db004 	add	fp, sp, #4
    2930:	e24dd018 	sub	sp, sp, #24
    2934:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
    2938:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    293c:	e2833007 	add	r3, r3, #7
    2940:	e1a031a3 	lsr	r3, r3, #3
    2944:	e2833001 	add	r3, r3, #1
    2948:	e50b3010 	str	r3, [fp, #-16]
    294c:	e59f3134 	ldr	r3, [pc, #308]	; 2a88 <malloc+0x160>
    2950:	e5933000 	ldr	r3, [r3]
    2954:	e50b300c 	str	r3, [fp, #-12]
    2958:	e51b300c 	ldr	r3, [fp, #-12]
    295c:	e3530000 	cmp	r3, #0
    2960:	1a00000b 	bne	2994 <malloc+0x6c>
    2964:	e59f3120 	ldr	r3, [pc, #288]	; 2a8c <malloc+0x164>
    2968:	e50b300c 	str	r3, [fp, #-12]
    296c:	e59f2114 	ldr	r2, [pc, #276]	; 2a88 <malloc+0x160>
    2970:	e51b300c 	ldr	r3, [fp, #-12]
    2974:	e5823000 	str	r3, [r2]
    2978:	e59f3108 	ldr	r3, [pc, #264]	; 2a88 <malloc+0x160>
    297c:	e5933000 	ldr	r3, [r3]
    2980:	e59f2104 	ldr	r2, [pc, #260]	; 2a8c <malloc+0x164>
    2984:	e5823000 	str	r3, [r2]
    2988:	e59f30fc 	ldr	r3, [pc, #252]	; 2a8c <malloc+0x164>
    298c:	e3a02000 	mov	r2, #0
    2990:	e5832004 	str	r2, [r3, #4]
    2994:	e51b300c 	ldr	r3, [fp, #-12]
    2998:	e5933000 	ldr	r3, [r3]
    299c:	e50b3008 	str	r3, [fp, #-8]
    29a0:	e51b3008 	ldr	r3, [fp, #-8]
    29a4:	e5933004 	ldr	r3, [r3, #4]
    29a8:	e51b2010 	ldr	r2, [fp, #-16]
    29ac:	e1520003 	cmp	r2, r3
    29b0:	8a00001e 	bhi	2a30 <malloc+0x108>
    29b4:	e51b3008 	ldr	r3, [fp, #-8]
    29b8:	e5933004 	ldr	r3, [r3, #4]
    29bc:	e51b2010 	ldr	r2, [fp, #-16]
    29c0:	e1520003 	cmp	r2, r3
    29c4:	1a000004 	bne	29dc <malloc+0xb4>
    29c8:	e51b3008 	ldr	r3, [fp, #-8]
    29cc:	e5932000 	ldr	r2, [r3]
    29d0:	e51b300c 	ldr	r3, [fp, #-12]
    29d4:	e5832000 	str	r2, [r3]
    29d8:	ea00000e 	b	2a18 <malloc+0xf0>
    29dc:	e51b3008 	ldr	r3, [fp, #-8]
    29e0:	e5932004 	ldr	r2, [r3, #4]
    29e4:	e51b3010 	ldr	r3, [fp, #-16]
    29e8:	e0422003 	sub	r2, r2, r3
    29ec:	e51b3008 	ldr	r3, [fp, #-8]
    29f0:	e5832004 	str	r2, [r3, #4]
    29f4:	e51b3008 	ldr	r3, [fp, #-8]
    29f8:	e5933004 	ldr	r3, [r3, #4]
    29fc:	e1a03183 	lsl	r3, r3, #3
    2a00:	e51b2008 	ldr	r2, [fp, #-8]
    2a04:	e0823003 	add	r3, r2, r3
    2a08:	e50b3008 	str	r3, [fp, #-8]
    2a0c:	e51b3008 	ldr	r3, [fp, #-8]
    2a10:	e51b2010 	ldr	r2, [fp, #-16]
    2a14:	e5832004 	str	r2, [r3, #4]
    2a18:	e59f2068 	ldr	r2, [pc, #104]	; 2a88 <malloc+0x160>
    2a1c:	e51b300c 	ldr	r3, [fp, #-12]
    2a20:	e5823000 	str	r3, [r2]
    2a24:	e51b3008 	ldr	r3, [fp, #-8]
    2a28:	e2833008 	add	r3, r3, #8
    2a2c:	ea000012 	b	2a7c <malloc+0x154>
    2a30:	e59f3050 	ldr	r3, [pc, #80]	; 2a88 <malloc+0x160>
    2a34:	e5933000 	ldr	r3, [r3]
    2a38:	e51b2008 	ldr	r2, [fp, #-8]
    2a3c:	e1520003 	cmp	r2, r3
    2a40:	1a000007 	bne	2a64 <malloc+0x13c>
    2a44:	e51b0010 	ldr	r0, [fp, #-16]
    2a48:	ebffff94 	bl	28a0 <morecore>
    2a4c:	e50b0008 	str	r0, [fp, #-8]
    2a50:	e51b3008 	ldr	r3, [fp, #-8]
    2a54:	e3530000 	cmp	r3, #0
    2a58:	1a000001 	bne	2a64 <malloc+0x13c>
    2a5c:	e3a03000 	mov	r3, #0
    2a60:	ea000005 	b	2a7c <malloc+0x154>
    2a64:	e51b3008 	ldr	r3, [fp, #-8]
    2a68:	e50b300c 	str	r3, [fp, #-12]
    2a6c:	e51b3008 	ldr	r3, [fp, #-8]
    2a70:	e5933000 	ldr	r3, [r3]
    2a74:	e50b3008 	str	r3, [fp, #-8]
    2a78:	eaffffc8 	b	29a0 <malloc+0x78>
    2a7c:	e1a00003 	mov	r0, r3
    2a80:	e24bd004 	sub	sp, fp, #4
    2a84:	e8bd8800 	pop	{fp, pc}
    2a88:	00002e8c 	.word	0x00002e8c
    2a8c:	00002e84 	.word	0x00002e84

00002a90 <__udivsi3>:
    2a90:	e2512001 	subs	r2, r1, #1
    2a94:	012fff1e 	bxeq	lr
    2a98:	3a000036 	bcc	2b78 <__udivsi3+0xe8>
    2a9c:	e1500001 	cmp	r0, r1
    2aa0:	9a000022 	bls	2b30 <__udivsi3+0xa0>
    2aa4:	e1110002 	tst	r1, r2
    2aa8:	0a000023 	beq	2b3c <__udivsi3+0xac>
    2aac:	e311020e 	tst	r1, #-536870912	; 0xe0000000
    2ab0:	01a01181 	lsleq	r1, r1, #3
    2ab4:	03a03008 	moveq	r3, #8
    2ab8:	13a03001 	movne	r3, #1
    2abc:	e3510201 	cmp	r1, #268435456	; 0x10000000
    2ac0:	31510000 	cmpcc	r1, r0
    2ac4:	31a01201 	lslcc	r1, r1, #4
    2ac8:	31a03203 	lslcc	r3, r3, #4
    2acc:	3afffffa 	bcc	2abc <__udivsi3+0x2c>
    2ad0:	e3510102 	cmp	r1, #-2147483648	; 0x80000000
    2ad4:	31510000 	cmpcc	r1, r0
    2ad8:	31a01081 	lslcc	r1, r1, #1
    2adc:	31a03083 	lslcc	r3, r3, #1
    2ae0:	3afffffa 	bcc	2ad0 <__udivsi3+0x40>
    2ae4:	e3a02000 	mov	r2, #0
    2ae8:	e1500001 	cmp	r0, r1
    2aec:	20400001 	subcs	r0, r0, r1
    2af0:	21822003 	orrcs	r2, r2, r3
    2af4:	e15000a1 	cmp	r0, r1, lsr #1
    2af8:	204000a1 	subcs	r0, r0, r1, lsr #1
    2afc:	218220a3 	orrcs	r2, r2, r3, lsr #1
    2b00:	e1500121 	cmp	r0, r1, lsr #2
    2b04:	20400121 	subcs	r0, r0, r1, lsr #2
    2b08:	21822123 	orrcs	r2, r2, r3, lsr #2
    2b0c:	e15001a1 	cmp	r0, r1, lsr #3
    2b10:	204001a1 	subcs	r0, r0, r1, lsr #3
    2b14:	218221a3 	orrcs	r2, r2, r3, lsr #3
    2b18:	e3500000 	cmp	r0, #0
    2b1c:	11b03223 	lsrsne	r3, r3, #4
    2b20:	11a01221 	lsrne	r1, r1, #4
    2b24:	1affffef 	bne	2ae8 <__udivsi3+0x58>
    2b28:	e1a00002 	mov	r0, r2
    2b2c:	e12fff1e 	bx	lr
    2b30:	03a00001 	moveq	r0, #1
    2b34:	13a00000 	movne	r0, #0
    2b38:	e12fff1e 	bx	lr
    2b3c:	e3510801 	cmp	r1, #65536	; 0x10000
    2b40:	21a01821 	lsrcs	r1, r1, #16
    2b44:	23a02010 	movcs	r2, #16
    2b48:	33a02000 	movcc	r2, #0
    2b4c:	e3510c01 	cmp	r1, #256	; 0x100
    2b50:	21a01421 	lsrcs	r1, r1, #8
    2b54:	22822008 	addcs	r2, r2, #8
    2b58:	e3510010 	cmp	r1, #16
    2b5c:	21a01221 	lsrcs	r1, r1, #4
    2b60:	22822004 	addcs	r2, r2, #4
    2b64:	e3510004 	cmp	r1, #4
    2b68:	82822003 	addhi	r2, r2, #3
    2b6c:	908220a1 	addls	r2, r2, r1, lsr #1
    2b70:	e1a00230 	lsr	r0, r0, r2
    2b74:	e12fff1e 	bx	lr
    2b78:	e3500000 	cmp	r0, #0
    2b7c:	13e00000 	mvnne	r0, #0
    2b80:	ea000059 	b	2cec <__aeabi_idiv0>

00002b84 <__aeabi_uidivmod>:
    2b84:	e3510000 	cmp	r1, #0
    2b88:	0afffffa 	beq	2b78 <__udivsi3+0xe8>
    2b8c:	e92d4003 	push	{r0, r1, lr}
    2b90:	ebffffbe 	bl	2a90 <__udivsi3>
    2b94:	e8bd4006 	pop	{r1, r2, lr}
    2b98:	e0030092 	mul	r3, r2, r0
    2b9c:	e0411003 	sub	r1, r1, r3
    2ba0:	e12fff1e 	bx	lr

00002ba4 <__divsi3>:
    2ba4:	e3510000 	cmp	r1, #0
    2ba8:	0a000043 	beq	2cbc <.divsi3_skip_div0_test+0x110>

00002bac <.divsi3_skip_div0_test>:
    2bac:	e020c001 	eor	ip, r0, r1
    2bb0:	42611000 	rsbmi	r1, r1, #0
    2bb4:	e2512001 	subs	r2, r1, #1
    2bb8:	0a000027 	beq	2c5c <.divsi3_skip_div0_test+0xb0>
    2bbc:	e1b03000 	movs	r3, r0
    2bc0:	42603000 	rsbmi	r3, r0, #0
    2bc4:	e1530001 	cmp	r3, r1
    2bc8:	9a000026 	bls	2c68 <.divsi3_skip_div0_test+0xbc>
    2bcc:	e1110002 	tst	r1, r2
    2bd0:	0a000028 	beq	2c78 <.divsi3_skip_div0_test+0xcc>
    2bd4:	e311020e 	tst	r1, #-536870912	; 0xe0000000
    2bd8:	01a01181 	lsleq	r1, r1, #3
    2bdc:	03a02008 	moveq	r2, #8
    2be0:	13a02001 	movne	r2, #1
    2be4:	e3510201 	cmp	r1, #268435456	; 0x10000000
    2be8:	31510003 	cmpcc	r1, r3
    2bec:	31a01201 	lslcc	r1, r1, #4
    2bf0:	31a02202 	lslcc	r2, r2, #4
    2bf4:	3afffffa 	bcc	2be4 <.divsi3_skip_div0_test+0x38>
    2bf8:	e3510102 	cmp	r1, #-2147483648	; 0x80000000
    2bfc:	31510003 	cmpcc	r1, r3
    2c00:	31a01081 	lslcc	r1, r1, #1
    2c04:	31a02082 	lslcc	r2, r2, #1
    2c08:	3afffffa 	bcc	2bf8 <.divsi3_skip_div0_test+0x4c>
    2c0c:	e3a00000 	mov	r0, #0
    2c10:	e1530001 	cmp	r3, r1
    2c14:	20433001 	subcs	r3, r3, r1
    2c18:	21800002 	orrcs	r0, r0, r2
    2c1c:	e15300a1 	cmp	r3, r1, lsr #1
    2c20:	204330a1 	subcs	r3, r3, r1, lsr #1
    2c24:	218000a2 	orrcs	r0, r0, r2, lsr #1
    2c28:	e1530121 	cmp	r3, r1, lsr #2
    2c2c:	20433121 	subcs	r3, r3, r1, lsr #2
    2c30:	21800122 	orrcs	r0, r0, r2, lsr #2
    2c34:	e15301a1 	cmp	r3, r1, lsr #3
    2c38:	204331a1 	subcs	r3, r3, r1, lsr #3
    2c3c:	218001a2 	orrcs	r0, r0, r2, lsr #3
    2c40:	e3530000 	cmp	r3, #0
    2c44:	11b02222 	lsrsne	r2, r2, #4
    2c48:	11a01221 	lsrne	r1, r1, #4
    2c4c:	1affffef 	bne	2c10 <.divsi3_skip_div0_test+0x64>
    2c50:	e35c0000 	cmp	ip, #0
    2c54:	42600000 	rsbmi	r0, r0, #0
    2c58:	e12fff1e 	bx	lr
    2c5c:	e13c0000 	teq	ip, r0
    2c60:	42600000 	rsbmi	r0, r0, #0
    2c64:	e12fff1e 	bx	lr
    2c68:	33a00000 	movcc	r0, #0
    2c6c:	01a00fcc 	asreq	r0, ip, #31
    2c70:	03800001 	orreq	r0, r0, #1
    2c74:	e12fff1e 	bx	lr
    2c78:	e3510801 	cmp	r1, #65536	; 0x10000
    2c7c:	21a01821 	lsrcs	r1, r1, #16
    2c80:	23a02010 	movcs	r2, #16
    2c84:	33a02000 	movcc	r2, #0
    2c88:	e3510c01 	cmp	r1, #256	; 0x100
    2c8c:	21a01421 	lsrcs	r1, r1, #8
    2c90:	22822008 	addcs	r2, r2, #8
    2c94:	e3510010 	cmp	r1, #16
    2c98:	21a01221 	lsrcs	r1, r1, #4
    2c9c:	22822004 	addcs	r2, r2, #4
    2ca0:	e3510004 	cmp	r1, #4
    2ca4:	82822003 	addhi	r2, r2, #3
    2ca8:	908220a1 	addls	r2, r2, r1, lsr #1
    2cac:	e35c0000 	cmp	ip, #0
    2cb0:	e1a00233 	lsr	r0, r3, r2
    2cb4:	42600000 	rsbmi	r0, r0, #0
    2cb8:	e12fff1e 	bx	lr
    2cbc:	e3500000 	cmp	r0, #0
    2cc0:	c3e00102 	mvngt	r0, #-2147483648	; 0x80000000
    2cc4:	b3a00102 	movlt	r0, #-2147483648	; 0x80000000
    2cc8:	ea000007 	b	2cec <__aeabi_idiv0>

00002ccc <__aeabi_idivmod>:
    2ccc:	e3510000 	cmp	r1, #0
    2cd0:	0afffff9 	beq	2cbc <.divsi3_skip_div0_test+0x110>
    2cd4:	e92d4003 	push	{r0, r1, lr}
    2cd8:	ebffffb3 	bl	2bac <.divsi3_skip_div0_test>
    2cdc:	e8bd4006 	pop	{r1, r2, lr}
    2ce0:	e0030092 	mul	r3, r2, r0
    2ce4:	e0411003 	sub	r1, r1, r3
    2ce8:	e12fff1e 	bx	lr

00002cec <__aeabi_idiv0>:
    2cec:	e12fff1e 	bx	lr
