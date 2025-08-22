
_wc:     file format elf32-littlearm


Disassembly of section .text:

00000000 <wc>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24dd028 	sub	sp, sp, #40	; 0x28
       c:	e50b0020 	str	r0, [fp, #-32]	; 0xffffffe0
      10:	e50b1024 	str	r1, [fp, #-36]	; 0xffffffdc
      14:	e3a03000 	mov	r3, #0
      18:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
      1c:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
      20:	e50b3010 	str	r3, [fp, #-16]
      24:	e51b3010 	ldr	r3, [fp, #-16]
      28:	e50b300c 	str	r3, [fp, #-12]
      2c:	e3a03000 	mov	r3, #0
      30:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
      34:	ea00002a 	b	e4 <wc+0xe4>
      38:	e3a03000 	mov	r3, #0
      3c:	e50b3008 	str	r3, [fp, #-8]
      40:	ea000023 	b	d4 <wc+0xd4>
      44:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
      48:	e2833001 	add	r3, r3, #1
      4c:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
      50:	e59f20f8 	ldr	r2, [pc, #248]	; 150 <wc+0x150>
      54:	e51b3008 	ldr	r3, [fp, #-8]
      58:	e0823003 	add	r3, r2, r3
      5c:	e5d33000 	ldrb	r3, [r3]
      60:	e353000a 	cmp	r3, #10
      64:	1a000002 	bne	74 <wc+0x74>
      68:	e51b300c 	ldr	r3, [fp, #-12]
      6c:	e2833001 	add	r3, r3, #1
      70:	e50b300c 	str	r3, [fp, #-12]
      74:	e59f20d4 	ldr	r2, [pc, #212]	; 150 <wc+0x150>
      78:	e51b3008 	ldr	r3, [fp, #-8]
      7c:	e0823003 	add	r3, r2, r3
      80:	e5d33000 	ldrb	r3, [r3]
      84:	e1a01003 	mov	r1, r3
      88:	e59f00c4 	ldr	r0, [pc, #196]	; 154 <wc+0x154>
      8c:	eb0000db 	bl	400 <strchr>
      90:	e1a03000 	mov	r3, r0
      94:	e3530000 	cmp	r3, #0
      98:	0a000002 	beq	a8 <wc+0xa8>
      9c:	e3a03000 	mov	r3, #0
      a0:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
      a4:	ea000007 	b	c8 <wc+0xc8>
      a8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
      ac:	e3530000 	cmp	r3, #0
      b0:	1a000004 	bne	c8 <wc+0xc8>
      b4:	e51b3010 	ldr	r3, [fp, #-16]
      b8:	e2833001 	add	r3, r3, #1
      bc:	e50b3010 	str	r3, [fp, #-16]
      c0:	e3a03001 	mov	r3, #1
      c4:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
      c8:	e51b3008 	ldr	r3, [fp, #-8]
      cc:	e2833001 	add	r3, r3, #1
      d0:	e50b3008 	str	r3, [fp, #-8]
      d4:	e51b2008 	ldr	r2, [fp, #-8]
      d8:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
      dc:	e1520003 	cmp	r2, r3
      e0:	baffffd7 	blt	44 <wc+0x44>
      e4:	e3a02c02 	mov	r2, #512	; 0x200
      e8:	e59f1060 	ldr	r1, [pc, #96]	; 150 <wc+0x150>
      ec:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
      f0:	eb0001a1 	bl	77c <read>
      f4:	e50b001c 	str	r0, [fp, #-28]	; 0xffffffe4
      f8:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
      fc:	e3530000 	cmp	r3, #0
     100:	caffffcc 	bgt	38 <wc+0x38>
     104:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     108:	e3530000 	cmp	r3, #0
     10c:	aa000003 	bge	120 <wc+0x120>
     110:	e59f1040 	ldr	r1, [pc, #64]	; 158 <wc+0x158>
     114:	e3a00001 	mov	r0, #1
     118:	eb00029b 	bl	b8c <printf>
     11c:	eb00017b 	bl	710 <exit>
     120:	e51b3024 	ldr	r3, [fp, #-36]	; 0xffffffdc
     124:	e58d3004 	str	r3, [sp, #4]
     128:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     12c:	e58d3000 	str	r3, [sp]
     130:	e51b3010 	ldr	r3, [fp, #-16]
     134:	e51b200c 	ldr	r2, [fp, #-12]
     138:	e59f101c 	ldr	r1, [pc, #28]	; 15c <wc+0x15c>
     13c:	e3a00001 	mov	r0, #1
     140:	eb000291 	bl	b8c <printf>
     144:	e1a00000 	nop			; (mov r0, r0)
     148:	e24bd004 	sub	sp, fp, #4
     14c:	e8bd8800 	pop	{fp, pc}
     150:	000012b8 	.word	0x000012b8
     154:	0000125c 	.word	0x0000125c
     158:	00001264 	.word	0x00001264
     15c:	00001274 	.word	0x00001274

00000160 <main>:
     160:	e92d4800 	push	{fp, lr}
     164:	e28db004 	add	fp, sp, #4
     168:	e24dd010 	sub	sp, sp, #16
     16c:	e50b0010 	str	r0, [fp, #-16]
     170:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     174:	e51b3010 	ldr	r3, [fp, #-16]
     178:	e3530001 	cmp	r3, #1
     17c:	ca000003 	bgt	190 <main+0x30>
     180:	e59f10b4 	ldr	r1, [pc, #180]	; 23c <main+0xdc>
     184:	e3a00000 	mov	r0, #0
     188:	ebffff9c 	bl	0 <wc>
     18c:	eb00015f 	bl	710 <exit>
     190:	e3a03001 	mov	r3, #1
     194:	e50b3008 	str	r3, [fp, #-8]
     198:	ea000022 	b	228 <main+0xc8>
     19c:	e51b3008 	ldr	r3, [fp, #-8]
     1a0:	e1a03103 	lsl	r3, r3, #2
     1a4:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     1a8:	e0823003 	add	r3, r2, r3
     1ac:	e5933000 	ldr	r3, [r3]
     1b0:	e3a01000 	mov	r1, #0
     1b4:	e1a00003 	mov	r0, r3
     1b8:	eb00019c 	bl	830 <open>
     1bc:	e50b000c 	str	r0, [fp, #-12]
     1c0:	e51b300c 	ldr	r3, [fp, #-12]
     1c4:	e3530000 	cmp	r3, #0
     1c8:	aa000009 	bge	1f4 <main+0x94>
     1cc:	e51b3008 	ldr	r3, [fp, #-8]
     1d0:	e1a03103 	lsl	r3, r3, #2
     1d4:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     1d8:	e0823003 	add	r3, r2, r3
     1dc:	e5933000 	ldr	r3, [r3]
     1e0:	e1a02003 	mov	r2, r3
     1e4:	e59f1054 	ldr	r1, [pc, #84]	; 240 <main+0xe0>
     1e8:	e3a00001 	mov	r0, #1
     1ec:	eb000266 	bl	b8c <printf>
     1f0:	eb000146 	bl	710 <exit>
     1f4:	e51b3008 	ldr	r3, [fp, #-8]
     1f8:	e1a03103 	lsl	r3, r3, #2
     1fc:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     200:	e0823003 	add	r3, r2, r3
     204:	e5933000 	ldr	r3, [r3]
     208:	e1a01003 	mov	r1, r3
     20c:	e51b000c 	ldr	r0, [fp, #-12]
     210:	ebffff7a 	bl	0 <wc>
     214:	e51b000c 	ldr	r0, [fp, #-12]
     218:	eb000169 	bl	7c4 <close>
     21c:	e51b3008 	ldr	r3, [fp, #-8]
     220:	e2833001 	add	r3, r3, #1
     224:	e50b3008 	str	r3, [fp, #-8]
     228:	e51b2008 	ldr	r2, [fp, #-8]
     22c:	e51b3010 	ldr	r3, [fp, #-16]
     230:	e1520003 	cmp	r2, r3
     234:	baffffd8 	blt	19c <main+0x3c>
     238:	eb000134 	bl	710 <exit>
     23c:	00001284 	.word	0x00001284
     240:	00001288 	.word	0x00001288

00000244 <strcpy>:
     244:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     248:	e28db000 	add	fp, sp, #0
     24c:	e24dd014 	sub	sp, sp, #20
     250:	e50b0010 	str	r0, [fp, #-16]
     254:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     258:	e51b3010 	ldr	r3, [fp, #-16]
     25c:	e50b3008 	str	r3, [fp, #-8]
     260:	e1a00000 	nop			; (mov r0, r0)
     264:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     268:	e2823001 	add	r3, r2, #1
     26c:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     270:	e51b3010 	ldr	r3, [fp, #-16]
     274:	e2831001 	add	r1, r3, #1
     278:	e50b1010 	str	r1, [fp, #-16]
     27c:	e5d22000 	ldrb	r2, [r2]
     280:	e5c32000 	strb	r2, [r3]
     284:	e5d33000 	ldrb	r3, [r3]
     288:	e3530000 	cmp	r3, #0
     28c:	1afffff4 	bne	264 <strcpy+0x20>
     290:	e51b3008 	ldr	r3, [fp, #-8]
     294:	e1a00003 	mov	r0, r3
     298:	e28bd000 	add	sp, fp, #0
     29c:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     2a0:	e12fff1e 	bx	lr

000002a4 <strcmp>:
     2a4:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     2a8:	e28db000 	add	fp, sp, #0
     2ac:	e24dd00c 	sub	sp, sp, #12
     2b0:	e50b0008 	str	r0, [fp, #-8]
     2b4:	e50b100c 	str	r1, [fp, #-12]
     2b8:	ea000005 	b	2d4 <strcmp+0x30>
     2bc:	e51b3008 	ldr	r3, [fp, #-8]
     2c0:	e2833001 	add	r3, r3, #1
     2c4:	e50b3008 	str	r3, [fp, #-8]
     2c8:	e51b300c 	ldr	r3, [fp, #-12]
     2cc:	e2833001 	add	r3, r3, #1
     2d0:	e50b300c 	str	r3, [fp, #-12]
     2d4:	e51b3008 	ldr	r3, [fp, #-8]
     2d8:	e5d33000 	ldrb	r3, [r3]
     2dc:	e3530000 	cmp	r3, #0
     2e0:	0a000005 	beq	2fc <strcmp+0x58>
     2e4:	e51b3008 	ldr	r3, [fp, #-8]
     2e8:	e5d32000 	ldrb	r2, [r3]
     2ec:	e51b300c 	ldr	r3, [fp, #-12]
     2f0:	e5d33000 	ldrb	r3, [r3]
     2f4:	e1520003 	cmp	r2, r3
     2f8:	0affffef 	beq	2bc <strcmp+0x18>
     2fc:	e51b3008 	ldr	r3, [fp, #-8]
     300:	e5d33000 	ldrb	r3, [r3]
     304:	e1a02003 	mov	r2, r3
     308:	e51b300c 	ldr	r3, [fp, #-12]
     30c:	e5d33000 	ldrb	r3, [r3]
     310:	e0423003 	sub	r3, r2, r3
     314:	e1a00003 	mov	r0, r3
     318:	e28bd000 	add	sp, fp, #0
     31c:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     320:	e12fff1e 	bx	lr

00000324 <strncpy>:
     324:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     328:	e28db000 	add	fp, sp, #0
     32c:	e24dd01c 	sub	sp, sp, #28
     330:	e50b0010 	str	r0, [fp, #-16]
     334:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     338:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     33c:	e51b3010 	ldr	r3, [fp, #-16]
     340:	e50b3008 	str	r3, [fp, #-8]
     344:	e1a00000 	nop			; (mov r0, r0)
     348:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     34c:	e2432001 	sub	r2, r3, #1
     350:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     354:	e3530000 	cmp	r3, #0
     358:	da00000a 	ble	388 <strncpy+0x64>
     35c:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     360:	e2823001 	add	r3, r2, #1
     364:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     368:	e51b3010 	ldr	r3, [fp, #-16]
     36c:	e2831001 	add	r1, r3, #1
     370:	e50b1010 	str	r1, [fp, #-16]
     374:	e5d22000 	ldrb	r2, [r2]
     378:	e5c32000 	strb	r2, [r3]
     37c:	e5d33000 	ldrb	r3, [r3]
     380:	e3530000 	cmp	r3, #0
     384:	1affffef 	bne	348 <strncpy+0x24>
     388:	e51b3008 	ldr	r3, [fp, #-8]
     38c:	e1a00003 	mov	r0, r3
     390:	e28bd000 	add	sp, fp, #0
     394:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     398:	e12fff1e 	bx	lr

0000039c <memset>:
     39c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     3a0:	e28db000 	add	fp, sp, #0
     3a4:	e24dd01c 	sub	sp, sp, #28
     3a8:	e50b0010 	str	r0, [fp, #-16]
     3ac:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     3b0:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     3b4:	e51b3010 	ldr	r3, [fp, #-16]
     3b8:	e50b3008 	str	r3, [fp, #-8]
     3bc:	ea000005 	b	3d8 <memset+0x3c>
     3c0:	e51b3008 	ldr	r3, [fp, #-8]
     3c4:	e2832001 	add	r2, r3, #1
     3c8:	e50b2008 	str	r2, [fp, #-8]
     3cc:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     3d0:	e6ef2072 	uxtb	r2, r2
     3d4:	e5c32000 	strb	r2, [r3]
     3d8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     3dc:	e2432001 	sub	r2, r3, #1
     3e0:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     3e4:	e3530000 	cmp	r3, #0
     3e8:	1afffff4 	bne	3c0 <memset+0x24>
     3ec:	e51b3010 	ldr	r3, [fp, #-16]
     3f0:	e1a00003 	mov	r0, r3
     3f4:	e28bd000 	add	sp, fp, #0
     3f8:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     3fc:	e12fff1e 	bx	lr

00000400 <strchr>:
     400:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     404:	e28db000 	add	fp, sp, #0
     408:	e24dd00c 	sub	sp, sp, #12
     40c:	e50b0008 	str	r0, [fp, #-8]
     410:	e1a03001 	mov	r3, r1
     414:	e54b3009 	strb	r3, [fp, #-9]
     418:	ea000009 	b	444 <strchr+0x44>
     41c:	e51b3008 	ldr	r3, [fp, #-8]
     420:	e5d33000 	ldrb	r3, [r3]
     424:	e55b2009 	ldrb	r2, [fp, #-9]
     428:	e1520003 	cmp	r2, r3
     42c:	1a000001 	bne	438 <strchr+0x38>
     430:	e51b3008 	ldr	r3, [fp, #-8]
     434:	ea000007 	b	458 <strchr+0x58>
     438:	e51b3008 	ldr	r3, [fp, #-8]
     43c:	e2833001 	add	r3, r3, #1
     440:	e50b3008 	str	r3, [fp, #-8]
     444:	e51b3008 	ldr	r3, [fp, #-8]
     448:	e5d33000 	ldrb	r3, [r3]
     44c:	e3530000 	cmp	r3, #0
     450:	1afffff1 	bne	41c <strchr+0x1c>
     454:	e3a03000 	mov	r3, #0
     458:	e1a00003 	mov	r0, r3
     45c:	e28bd000 	add	sp, fp, #0
     460:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     464:	e12fff1e 	bx	lr

00000468 <atoi>:
     468:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     46c:	e28db000 	add	fp, sp, #0
     470:	e24dd014 	sub	sp, sp, #20
     474:	e50b0010 	str	r0, [fp, #-16]
     478:	e3a03000 	mov	r3, #0
     47c:	e50b3008 	str	r3, [fp, #-8]
     480:	e3a03001 	mov	r3, #1
     484:	e50b300c 	str	r3, [fp, #-12]
     488:	ea000002 	b	498 <atoi+0x30>
     48c:	e51b3010 	ldr	r3, [fp, #-16]
     490:	e2833001 	add	r3, r3, #1
     494:	e50b3010 	str	r3, [fp, #-16]
     498:	e51b3010 	ldr	r3, [fp, #-16]
     49c:	e5d33000 	ldrb	r3, [r3]
     4a0:	e3530020 	cmp	r3, #32
     4a4:	0afffff8 	beq	48c <atoi+0x24>
     4a8:	e51b3010 	ldr	r3, [fp, #-16]
     4ac:	e5d33000 	ldrb	r3, [r3]
     4b0:	e3530009 	cmp	r3, #9
     4b4:	0afffff4 	beq	48c <atoi+0x24>
     4b8:	e51b3010 	ldr	r3, [fp, #-16]
     4bc:	e5d33000 	ldrb	r3, [r3]
     4c0:	e353002d 	cmp	r3, #45	; 0x2d
     4c4:	1a000013 	bne	518 <atoi+0xb0>
     4c8:	e3e03000 	mvn	r3, #0
     4cc:	e50b300c 	str	r3, [fp, #-12]
     4d0:	e51b3010 	ldr	r3, [fp, #-16]
     4d4:	e2833001 	add	r3, r3, #1
     4d8:	e50b3010 	str	r3, [fp, #-16]
     4dc:	ea00000d 	b	518 <atoi+0xb0>
     4e0:	e51b2008 	ldr	r2, [fp, #-8]
     4e4:	e1a03002 	mov	r3, r2
     4e8:	e1a03103 	lsl	r3, r3, #2
     4ec:	e0833002 	add	r3, r3, r2
     4f0:	e1a03083 	lsl	r3, r3, #1
     4f4:	e1a02003 	mov	r2, r3
     4f8:	e51b3010 	ldr	r3, [fp, #-16]
     4fc:	e5d33000 	ldrb	r3, [r3]
     500:	e2433030 	sub	r3, r3, #48	; 0x30
     504:	e0823003 	add	r3, r2, r3
     508:	e50b3008 	str	r3, [fp, #-8]
     50c:	e51b3010 	ldr	r3, [fp, #-16]
     510:	e2833001 	add	r3, r3, #1
     514:	e50b3010 	str	r3, [fp, #-16]
     518:	e51b3010 	ldr	r3, [fp, #-16]
     51c:	e5d33000 	ldrb	r3, [r3]
     520:	e353002f 	cmp	r3, #47	; 0x2f
     524:	9a000003 	bls	538 <atoi+0xd0>
     528:	e51b3010 	ldr	r3, [fp, #-16]
     52c:	e5d33000 	ldrb	r3, [r3]
     530:	e3530039 	cmp	r3, #57	; 0x39
     534:	9affffe9 	bls	4e0 <atoi+0x78>
     538:	e51b300c 	ldr	r3, [fp, #-12]
     53c:	e51b2008 	ldr	r2, [fp, #-8]
     540:	e0030392 	mul	r3, r2, r3
     544:	e1a00003 	mov	r0, r3
     548:	e28bd000 	add	sp, fp, #0
     54c:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     550:	e12fff1e 	bx	lr

00000554 <strlen>:
     554:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     558:	e28db000 	add	fp, sp, #0
     55c:	e24dd014 	sub	sp, sp, #20
     560:	e50b0010 	str	r0, [fp, #-16]
     564:	e3a03000 	mov	r3, #0
     568:	e50b3008 	str	r3, [fp, #-8]
     56c:	ea000002 	b	57c <strlen+0x28>
     570:	e51b3008 	ldr	r3, [fp, #-8]
     574:	e2833001 	add	r3, r3, #1
     578:	e50b3008 	str	r3, [fp, #-8]
     57c:	e51b3008 	ldr	r3, [fp, #-8]
     580:	e51b2010 	ldr	r2, [fp, #-16]
     584:	e0823003 	add	r3, r2, r3
     588:	e5d33000 	ldrb	r3, [r3]
     58c:	e3530000 	cmp	r3, #0
     590:	1afffff6 	bne	570 <strlen+0x1c>
     594:	e51b3008 	ldr	r3, [fp, #-8]
     598:	e1a00003 	mov	r0, r3
     59c:	e28bd000 	add	sp, fp, #0
     5a0:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     5a4:	e12fff1e 	bx	lr

000005a8 <memmove>:
     5a8:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     5ac:	e28db000 	add	fp, sp, #0
     5b0:	e24dd01c 	sub	sp, sp, #28
     5b4:	e50b0010 	str	r0, [fp, #-16]
     5b8:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     5bc:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     5c0:	e51b3010 	ldr	r3, [fp, #-16]
     5c4:	e50b3008 	str	r3, [fp, #-8]
     5c8:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     5cc:	e50b300c 	str	r3, [fp, #-12]
     5d0:	e51b200c 	ldr	r2, [fp, #-12]
     5d4:	e51b3008 	ldr	r3, [fp, #-8]
     5d8:	e1520003 	cmp	r2, r3
     5dc:	2a000020 	bcs	664 <memmove+0xbc>
     5e0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     5e4:	e51b200c 	ldr	r2, [fp, #-12]
     5e8:	e0823003 	add	r3, r2, r3
     5ec:	e50b300c 	str	r3, [fp, #-12]
     5f0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     5f4:	e51b2008 	ldr	r2, [fp, #-8]
     5f8:	e0823003 	add	r3, r2, r3
     5fc:	e50b3008 	str	r3, [fp, #-8]
     600:	ea000009 	b	62c <memmove+0x84>
     604:	e51b300c 	ldr	r3, [fp, #-12]
     608:	e2433001 	sub	r3, r3, #1
     60c:	e50b300c 	str	r3, [fp, #-12]
     610:	e51b3008 	ldr	r3, [fp, #-8]
     614:	e2433001 	sub	r3, r3, #1
     618:	e50b3008 	str	r3, [fp, #-8]
     61c:	e51b300c 	ldr	r3, [fp, #-12]
     620:	e5d32000 	ldrb	r2, [r3]
     624:	e51b3008 	ldr	r3, [fp, #-8]
     628:	e5c32000 	strb	r2, [r3]
     62c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     630:	e2432001 	sub	r2, r3, #1
     634:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     638:	e3530000 	cmp	r3, #0
     63c:	cafffff0 	bgt	604 <memmove+0x5c>
     640:	ea00000c 	b	678 <memmove+0xd0>
     644:	e51b200c 	ldr	r2, [fp, #-12]
     648:	e2823001 	add	r3, r2, #1
     64c:	e50b300c 	str	r3, [fp, #-12]
     650:	e51b3008 	ldr	r3, [fp, #-8]
     654:	e2831001 	add	r1, r3, #1
     658:	e50b1008 	str	r1, [fp, #-8]
     65c:	e5d22000 	ldrb	r2, [r2]
     660:	e5c32000 	strb	r2, [r3]
     664:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     668:	e2432001 	sub	r2, r3, #1
     66c:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     670:	e3530000 	cmp	r3, #0
     674:	cafffff2 	bgt	644 <memmove+0x9c>
     678:	e51b3010 	ldr	r3, [fp, #-16]
     67c:	e1a00003 	mov	r0, r3
     680:	e28bd000 	add	sp, fp, #0
     684:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     688:	e12fff1e 	bx	lr

0000068c <stat>:
     68c:	e92d4800 	push	{fp, lr}
     690:	e28db004 	add	fp, sp, #4
     694:	e24dd010 	sub	sp, sp, #16
     698:	e50b0010 	str	r0, [fp, #-16]
     69c:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     6a0:	e3a01000 	mov	r1, #0
     6a4:	e51b0010 	ldr	r0, [fp, #-16]
     6a8:	eb000060 	bl	830 <open>
     6ac:	e50b0008 	str	r0, [fp, #-8]
     6b0:	e51b3008 	ldr	r3, [fp, #-8]
     6b4:	e3530000 	cmp	r3, #0
     6b8:	aa000001 	bge	6c4 <stat+0x38>
     6bc:	e3e03000 	mvn	r3, #0
     6c0:	ea000006 	b	6e0 <stat+0x54>
     6c4:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
     6c8:	e51b0008 	ldr	r0, [fp, #-8]
     6cc:	eb000072 	bl	89c <fstat>
     6d0:	e50b000c 	str	r0, [fp, #-12]
     6d4:	e51b0008 	ldr	r0, [fp, #-8]
     6d8:	eb000039 	bl	7c4 <close>
     6dc:	e51b300c 	ldr	r3, [fp, #-12]
     6e0:	e1a00003 	mov	r0, r3
     6e4:	e24bd004 	sub	sp, fp, #4
     6e8:	e8bd8800 	pop	{fp, pc}

000006ec <fork>:
     6ec:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6f0:	e1a04003 	mov	r4, r3
     6f4:	e1a03002 	mov	r3, r2
     6f8:	e1a02001 	mov	r2, r1
     6fc:	e1a01000 	mov	r1, r0
     700:	e3a00001 	mov	r0, #1
     704:	ef000000 	svc	0x00000000
     708:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     70c:	e12fff1e 	bx	lr

00000710 <exit>:
     710:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     714:	e1a04003 	mov	r4, r3
     718:	e1a03002 	mov	r3, r2
     71c:	e1a02001 	mov	r2, r1
     720:	e1a01000 	mov	r1, r0
     724:	e3a00002 	mov	r0, #2
     728:	ef000000 	svc	0x00000000
     72c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     730:	e12fff1e 	bx	lr

00000734 <wait>:
     734:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     738:	e1a04003 	mov	r4, r3
     73c:	e1a03002 	mov	r3, r2
     740:	e1a02001 	mov	r2, r1
     744:	e1a01000 	mov	r1, r0
     748:	e3a00003 	mov	r0, #3
     74c:	ef000000 	svc	0x00000000
     750:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     754:	e12fff1e 	bx	lr

00000758 <pipe>:
     758:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     75c:	e1a04003 	mov	r4, r3
     760:	e1a03002 	mov	r3, r2
     764:	e1a02001 	mov	r2, r1
     768:	e1a01000 	mov	r1, r0
     76c:	e3a00004 	mov	r0, #4
     770:	ef000000 	svc	0x00000000
     774:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     778:	e12fff1e 	bx	lr

0000077c <read>:
     77c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     780:	e1a04003 	mov	r4, r3
     784:	e1a03002 	mov	r3, r2
     788:	e1a02001 	mov	r2, r1
     78c:	e1a01000 	mov	r1, r0
     790:	e3a00005 	mov	r0, #5
     794:	ef000000 	svc	0x00000000
     798:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     79c:	e12fff1e 	bx	lr

000007a0 <write>:
     7a0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7a4:	e1a04003 	mov	r4, r3
     7a8:	e1a03002 	mov	r3, r2
     7ac:	e1a02001 	mov	r2, r1
     7b0:	e1a01000 	mov	r1, r0
     7b4:	e3a00010 	mov	r0, #16
     7b8:	ef000000 	svc	0x00000000
     7bc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7c0:	e12fff1e 	bx	lr

000007c4 <close>:
     7c4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7c8:	e1a04003 	mov	r4, r3
     7cc:	e1a03002 	mov	r3, r2
     7d0:	e1a02001 	mov	r2, r1
     7d4:	e1a01000 	mov	r1, r0
     7d8:	e3a00015 	mov	r0, #21
     7dc:	ef000000 	svc	0x00000000
     7e0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7e4:	e12fff1e 	bx	lr

000007e8 <kill>:
     7e8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7ec:	e1a04003 	mov	r4, r3
     7f0:	e1a03002 	mov	r3, r2
     7f4:	e1a02001 	mov	r2, r1
     7f8:	e1a01000 	mov	r1, r0
     7fc:	e3a00006 	mov	r0, #6
     800:	ef000000 	svc	0x00000000
     804:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     808:	e12fff1e 	bx	lr

0000080c <exec>:
     80c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     810:	e1a04003 	mov	r4, r3
     814:	e1a03002 	mov	r3, r2
     818:	e1a02001 	mov	r2, r1
     81c:	e1a01000 	mov	r1, r0
     820:	e3a00007 	mov	r0, #7
     824:	ef000000 	svc	0x00000000
     828:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     82c:	e12fff1e 	bx	lr

00000830 <open>:
     830:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     834:	e1a04003 	mov	r4, r3
     838:	e1a03002 	mov	r3, r2
     83c:	e1a02001 	mov	r2, r1
     840:	e1a01000 	mov	r1, r0
     844:	e3a0000f 	mov	r0, #15
     848:	ef000000 	svc	0x00000000
     84c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     850:	e12fff1e 	bx	lr

00000854 <mknod>:
     854:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     858:	e1a04003 	mov	r4, r3
     85c:	e1a03002 	mov	r3, r2
     860:	e1a02001 	mov	r2, r1
     864:	e1a01000 	mov	r1, r0
     868:	e3a00011 	mov	r0, #17
     86c:	ef000000 	svc	0x00000000
     870:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     874:	e12fff1e 	bx	lr

00000878 <unlink>:
     878:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     87c:	e1a04003 	mov	r4, r3
     880:	e1a03002 	mov	r3, r2
     884:	e1a02001 	mov	r2, r1
     888:	e1a01000 	mov	r1, r0
     88c:	e3a00012 	mov	r0, #18
     890:	ef000000 	svc	0x00000000
     894:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     898:	e12fff1e 	bx	lr

0000089c <fstat>:
     89c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     8a0:	e1a04003 	mov	r4, r3
     8a4:	e1a03002 	mov	r3, r2
     8a8:	e1a02001 	mov	r2, r1
     8ac:	e1a01000 	mov	r1, r0
     8b0:	e3a00008 	mov	r0, #8
     8b4:	ef000000 	svc	0x00000000
     8b8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     8bc:	e12fff1e 	bx	lr

000008c0 <link>:
     8c0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     8c4:	e1a04003 	mov	r4, r3
     8c8:	e1a03002 	mov	r3, r2
     8cc:	e1a02001 	mov	r2, r1
     8d0:	e1a01000 	mov	r1, r0
     8d4:	e3a00013 	mov	r0, #19
     8d8:	ef000000 	svc	0x00000000
     8dc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     8e0:	e12fff1e 	bx	lr

000008e4 <mkdir>:
     8e4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     8e8:	e1a04003 	mov	r4, r3
     8ec:	e1a03002 	mov	r3, r2
     8f0:	e1a02001 	mov	r2, r1
     8f4:	e1a01000 	mov	r1, r0
     8f8:	e3a00014 	mov	r0, #20
     8fc:	ef000000 	svc	0x00000000
     900:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     904:	e12fff1e 	bx	lr

00000908 <chdir>:
     908:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     90c:	e1a04003 	mov	r4, r3
     910:	e1a03002 	mov	r3, r2
     914:	e1a02001 	mov	r2, r1
     918:	e1a01000 	mov	r1, r0
     91c:	e3a00009 	mov	r0, #9
     920:	ef000000 	svc	0x00000000
     924:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     928:	e12fff1e 	bx	lr

0000092c <dup>:
     92c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     930:	e1a04003 	mov	r4, r3
     934:	e1a03002 	mov	r3, r2
     938:	e1a02001 	mov	r2, r1
     93c:	e1a01000 	mov	r1, r0
     940:	e3a0000a 	mov	r0, #10
     944:	ef000000 	svc	0x00000000
     948:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     94c:	e12fff1e 	bx	lr

00000950 <getpid>:
     950:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     954:	e1a04003 	mov	r4, r3
     958:	e1a03002 	mov	r3, r2
     95c:	e1a02001 	mov	r2, r1
     960:	e1a01000 	mov	r1, r0
     964:	e3a0000b 	mov	r0, #11
     968:	ef000000 	svc	0x00000000
     96c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     970:	e12fff1e 	bx	lr

00000974 <sbrk>:
     974:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     978:	e1a04003 	mov	r4, r3
     97c:	e1a03002 	mov	r3, r2
     980:	e1a02001 	mov	r2, r1
     984:	e1a01000 	mov	r1, r0
     988:	e3a0000c 	mov	r0, #12
     98c:	ef000000 	svc	0x00000000
     990:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     994:	e12fff1e 	bx	lr

00000998 <sleep>:
     998:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     99c:	e1a04003 	mov	r4, r3
     9a0:	e1a03002 	mov	r3, r2
     9a4:	e1a02001 	mov	r2, r1
     9a8:	e1a01000 	mov	r1, r0
     9ac:	e3a0000d 	mov	r0, #13
     9b0:	ef000000 	svc	0x00000000
     9b4:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     9b8:	e12fff1e 	bx	lr

000009bc <uptime>:
     9bc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     9c0:	e1a04003 	mov	r4, r3
     9c4:	e1a03002 	mov	r3, r2
     9c8:	e1a02001 	mov	r2, r1
     9cc:	e1a01000 	mov	r1, r0
     9d0:	e3a0000e 	mov	r0, #14
     9d4:	ef000000 	svc	0x00000000
     9d8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     9dc:	e12fff1e 	bx	lr

000009e0 <ps>:
     9e0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     9e4:	e1a04003 	mov	r4, r3
     9e8:	e1a03002 	mov	r3, r2
     9ec:	e1a02001 	mov	r2, r1
     9f0:	e1a01000 	mov	r1, r0
     9f4:	e3a00016 	mov	r0, #22
     9f8:	ef000000 	svc	0x00000000
     9fc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     a00:	e12fff1e 	bx	lr

00000a04 <putc>:
     a04:	e92d4800 	push	{fp, lr}
     a08:	e28db004 	add	fp, sp, #4
     a0c:	e24dd008 	sub	sp, sp, #8
     a10:	e50b0008 	str	r0, [fp, #-8]
     a14:	e1a03001 	mov	r3, r1
     a18:	e54b3009 	strb	r3, [fp, #-9]
     a1c:	e24b3009 	sub	r3, fp, #9
     a20:	e3a02001 	mov	r2, #1
     a24:	e1a01003 	mov	r1, r3
     a28:	e51b0008 	ldr	r0, [fp, #-8]
     a2c:	ebffff5b 	bl	7a0 <write>
     a30:	e59f3018 	ldr	r3, [pc, #24]	; a50 <putc+0x4c>
     a34:	e5933000 	ldr	r3, [r3]
     a38:	e2833001 	add	r3, r3, #1
     a3c:	e59f200c 	ldr	r2, [pc, #12]	; a50 <putc+0x4c>
     a40:	e5823000 	str	r3, [r2]
     a44:	e1a00000 	nop			; (mov r0, r0)
     a48:	e24bd004 	sub	sp, fp, #4
     a4c:	e8bd8800 	pop	{fp, pc}
     a50:	000014b8 	.word	0x000014b8

00000a54 <printint>:
     a54:	e92d4800 	push	{fp, lr}
     a58:	e28db004 	add	fp, sp, #4
     a5c:	e24dd030 	sub	sp, sp, #48	; 0x30
     a60:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
     a64:	e50b102c 	str	r1, [fp, #-44]	; 0xffffffd4
     a68:	e50b2030 	str	r2, [fp, #-48]	; 0xffffffd0
     a6c:	e50b3034 	str	r3, [fp, #-52]	; 0xffffffcc
     a70:	e3a03000 	mov	r3, #0
     a74:	e50b300c 	str	r3, [fp, #-12]
     a78:	e51b3034 	ldr	r3, [fp, #-52]	; 0xffffffcc
     a7c:	e3530000 	cmp	r3, #0
     a80:	0a000008 	beq	aa8 <printint+0x54>
     a84:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     a88:	e3530000 	cmp	r3, #0
     a8c:	aa000005 	bge	aa8 <printint+0x54>
     a90:	e3a03001 	mov	r3, #1
     a94:	e50b300c 	str	r3, [fp, #-12]
     a98:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     a9c:	e2633000 	rsb	r3, r3, #0
     aa0:	e50b3010 	str	r3, [fp, #-16]
     aa4:	ea000001 	b	ab0 <printint+0x5c>
     aa8:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     aac:	e50b3010 	str	r3, [fp, #-16]
     ab0:	e3a03000 	mov	r3, #0
     ab4:	e50b3008 	str	r3, [fp, #-8]
     ab8:	e51b2030 	ldr	r2, [fp, #-48]	; 0xffffffd0
     abc:	e51b3010 	ldr	r3, [fp, #-16]
     ac0:	e1a01002 	mov	r1, r2
     ac4:	e1a00003 	mov	r0, r3
     ac8:	eb0001da 	bl	1238 <__aeabi_uidivmod>
     acc:	e1a03001 	mov	r3, r1
     ad0:	e1a01003 	mov	r1, r3
     ad4:	e51b3008 	ldr	r3, [fp, #-8]
     ad8:	e2832001 	add	r2, r3, #1
     adc:	e50b2008 	str	r2, [fp, #-8]
     ae0:	e59f20a0 	ldr	r2, [pc, #160]	; b88 <printint+0x134>
     ae4:	e7d22001 	ldrb	r2, [r2, r1]
     ae8:	e2433004 	sub	r3, r3, #4
     aec:	e083300b 	add	r3, r3, fp
     af0:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     af4:	e51b3030 	ldr	r3, [fp, #-48]	; 0xffffffd0
     af8:	e1a01003 	mov	r1, r3
     afc:	e51b0010 	ldr	r0, [fp, #-16]
     b00:	eb00018f 	bl	1144 <__udivsi3>
     b04:	e1a03000 	mov	r3, r0
     b08:	e50b3010 	str	r3, [fp, #-16]
     b0c:	e51b3010 	ldr	r3, [fp, #-16]
     b10:	e3530000 	cmp	r3, #0
     b14:	1affffe7 	bne	ab8 <printint+0x64>
     b18:	e51b300c 	ldr	r3, [fp, #-12]
     b1c:	e3530000 	cmp	r3, #0
     b20:	0a00000e 	beq	b60 <printint+0x10c>
     b24:	e51b3008 	ldr	r3, [fp, #-8]
     b28:	e2832001 	add	r2, r3, #1
     b2c:	e50b2008 	str	r2, [fp, #-8]
     b30:	e2433004 	sub	r3, r3, #4
     b34:	e083300b 	add	r3, r3, fp
     b38:	e3a0202d 	mov	r2, #45	; 0x2d
     b3c:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     b40:	ea000006 	b	b60 <printint+0x10c>
     b44:	e24b2020 	sub	r2, fp, #32
     b48:	e51b3008 	ldr	r3, [fp, #-8]
     b4c:	e0823003 	add	r3, r2, r3
     b50:	e5d33000 	ldrb	r3, [r3]
     b54:	e1a01003 	mov	r1, r3
     b58:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
     b5c:	ebffffa8 	bl	a04 <putc>
     b60:	e51b3008 	ldr	r3, [fp, #-8]
     b64:	e2433001 	sub	r3, r3, #1
     b68:	e50b3008 	str	r3, [fp, #-8]
     b6c:	e51b3008 	ldr	r3, [fp, #-8]
     b70:	e3530000 	cmp	r3, #0
     b74:	aafffff2 	bge	b44 <printint+0xf0>
     b78:	e1a00000 	nop			; (mov r0, r0)
     b7c:	e1a00000 	nop			; (mov r0, r0)
     b80:	e24bd004 	sub	sp, fp, #4
     b84:	e8bd8800 	pop	{fp, pc}
     b88:	000012a4 	.word	0x000012a4

00000b8c <printf>:
     b8c:	e92d000e 	push	{r1, r2, r3}
     b90:	e92d4800 	push	{fp, lr}
     b94:	e28db004 	add	fp, sp, #4
     b98:	e24dd024 	sub	sp, sp, #36	; 0x24
     b9c:	e50b0024 	str	r0, [fp, #-36]	; 0xffffffdc
     ba0:	e59f3228 	ldr	r3, [pc, #552]	; dd0 <printf+0x244>
     ba4:	e3a02000 	mov	r2, #0
     ba8:	e5832000 	str	r2, [r3]
     bac:	e3a03000 	mov	r3, #0
     bb0:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     bb4:	e28b3008 	add	r3, fp, #8
     bb8:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     bbc:	e3a03000 	mov	r3, #0
     bc0:	e50b3010 	str	r3, [fp, #-16]
     bc4:	ea000074 	b	d9c <printf+0x210>
     bc8:	e59b2004 	ldr	r2, [fp, #4]
     bcc:	e51b3010 	ldr	r3, [fp, #-16]
     bd0:	e0823003 	add	r3, r2, r3
     bd4:	e5d33000 	ldrb	r3, [r3]
     bd8:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
     bdc:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     be0:	e3530000 	cmp	r3, #0
     be4:	1a00000b 	bne	c18 <printf+0x8c>
     be8:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     bec:	e3530025 	cmp	r3, #37	; 0x25
     bf0:	1a000002 	bne	c00 <printf+0x74>
     bf4:	e3a03025 	mov	r3, #37	; 0x25
     bf8:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     bfc:	ea000063 	b	d90 <printf+0x204>
     c00:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     c04:	e6ef3073 	uxtb	r3, r3
     c08:	e1a01003 	mov	r1, r3
     c0c:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     c10:	ebffff7b 	bl	a04 <putc>
     c14:	ea00005d 	b	d90 <printf+0x204>
     c18:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     c1c:	e3530025 	cmp	r3, #37	; 0x25
     c20:	1a00005a 	bne	d90 <printf+0x204>
     c24:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     c28:	e3530064 	cmp	r3, #100	; 0x64
     c2c:	1a00000a 	bne	c5c <printf+0xd0>
     c30:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     c34:	e5933000 	ldr	r3, [r3]
     c38:	e1a01003 	mov	r1, r3
     c3c:	e3a03001 	mov	r3, #1
     c40:	e3a0200a 	mov	r2, #10
     c44:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     c48:	ebffff81 	bl	a54 <printint>
     c4c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     c50:	e2833004 	add	r3, r3, #4
     c54:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     c58:	ea00004a 	b	d88 <printf+0x1fc>
     c5c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     c60:	e3530078 	cmp	r3, #120	; 0x78
     c64:	0a000002 	beq	c74 <printf+0xe8>
     c68:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     c6c:	e3530070 	cmp	r3, #112	; 0x70
     c70:	1a00000a 	bne	ca0 <printf+0x114>
     c74:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     c78:	e5933000 	ldr	r3, [r3]
     c7c:	e1a01003 	mov	r1, r3
     c80:	e3a03000 	mov	r3, #0
     c84:	e3a02010 	mov	r2, #16
     c88:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     c8c:	ebffff70 	bl	a54 <printint>
     c90:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     c94:	e2833004 	add	r3, r3, #4
     c98:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     c9c:	ea000039 	b	d88 <printf+0x1fc>
     ca0:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     ca4:	e3530073 	cmp	r3, #115	; 0x73
     ca8:	1a000018 	bne	d10 <printf+0x184>
     cac:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     cb0:	e5933000 	ldr	r3, [r3]
     cb4:	e50b300c 	str	r3, [fp, #-12]
     cb8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     cbc:	e2833004 	add	r3, r3, #4
     cc0:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     cc4:	e51b300c 	ldr	r3, [fp, #-12]
     cc8:	e3530000 	cmp	r3, #0
     ccc:	1a00000a 	bne	cfc <printf+0x170>
     cd0:	e59f30fc 	ldr	r3, [pc, #252]	; dd4 <printf+0x248>
     cd4:	e50b300c 	str	r3, [fp, #-12]
     cd8:	ea000007 	b	cfc <printf+0x170>
     cdc:	e51b300c 	ldr	r3, [fp, #-12]
     ce0:	e5d33000 	ldrb	r3, [r3]
     ce4:	e1a01003 	mov	r1, r3
     ce8:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     cec:	ebffff44 	bl	a04 <putc>
     cf0:	e51b300c 	ldr	r3, [fp, #-12]
     cf4:	e2833001 	add	r3, r3, #1
     cf8:	e50b300c 	str	r3, [fp, #-12]
     cfc:	e51b300c 	ldr	r3, [fp, #-12]
     d00:	e5d33000 	ldrb	r3, [r3]
     d04:	e3530000 	cmp	r3, #0
     d08:	1afffff3 	bne	cdc <printf+0x150>
     d0c:	ea00001d 	b	d88 <printf+0x1fc>
     d10:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     d14:	e3530063 	cmp	r3, #99	; 0x63
     d18:	1a000009 	bne	d44 <printf+0x1b8>
     d1c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     d20:	e5933000 	ldr	r3, [r3]
     d24:	e6ef3073 	uxtb	r3, r3
     d28:	e1a01003 	mov	r1, r3
     d2c:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     d30:	ebffff33 	bl	a04 <putc>
     d34:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     d38:	e2833004 	add	r3, r3, #4
     d3c:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     d40:	ea000010 	b	d88 <printf+0x1fc>
     d44:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     d48:	e3530025 	cmp	r3, #37	; 0x25
     d4c:	1a000005 	bne	d68 <printf+0x1dc>
     d50:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     d54:	e6ef3073 	uxtb	r3, r3
     d58:	e1a01003 	mov	r1, r3
     d5c:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     d60:	ebffff27 	bl	a04 <putc>
     d64:	ea000007 	b	d88 <printf+0x1fc>
     d68:	e3a01025 	mov	r1, #37	; 0x25
     d6c:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     d70:	ebffff23 	bl	a04 <putc>
     d74:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     d78:	e6ef3073 	uxtb	r3, r3
     d7c:	e1a01003 	mov	r1, r3
     d80:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     d84:	ebffff1e 	bl	a04 <putc>
     d88:	e3a03000 	mov	r3, #0
     d8c:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     d90:	e51b3010 	ldr	r3, [fp, #-16]
     d94:	e2833001 	add	r3, r3, #1
     d98:	e50b3010 	str	r3, [fp, #-16]
     d9c:	e59b2004 	ldr	r2, [fp, #4]
     da0:	e51b3010 	ldr	r3, [fp, #-16]
     da4:	e0823003 	add	r3, r2, r3
     da8:	e5d33000 	ldrb	r3, [r3]
     dac:	e3530000 	cmp	r3, #0
     db0:	1affff84 	bne	bc8 <printf+0x3c>
     db4:	e59f3014 	ldr	r3, [pc, #20]	; dd0 <printf+0x244>
     db8:	e5933000 	ldr	r3, [r3]
     dbc:	e1a00003 	mov	r0, r3
     dc0:	e24bd004 	sub	sp, fp, #4
     dc4:	e8bd4800 	pop	{fp, lr}
     dc8:	e28dd00c 	add	sp, sp, #12
     dcc:	e12fff1e 	bx	lr
     dd0:	000014b8 	.word	0x000014b8
     dd4:	0000129c 	.word	0x0000129c

00000dd8 <free>:
     dd8:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     ddc:	e28db000 	add	fp, sp, #0
     de0:	e24dd014 	sub	sp, sp, #20
     de4:	e50b0010 	str	r0, [fp, #-16]
     de8:	e51b3010 	ldr	r3, [fp, #-16]
     dec:	e2433008 	sub	r3, r3, #8
     df0:	e50b300c 	str	r3, [fp, #-12]
     df4:	e59f3154 	ldr	r3, [pc, #340]	; f50 <free+0x178>
     df8:	e5933000 	ldr	r3, [r3]
     dfc:	e50b3008 	str	r3, [fp, #-8]
     e00:	ea000010 	b	e48 <free+0x70>
     e04:	e51b3008 	ldr	r3, [fp, #-8]
     e08:	e5933000 	ldr	r3, [r3]
     e0c:	e51b2008 	ldr	r2, [fp, #-8]
     e10:	e1520003 	cmp	r2, r3
     e14:	3a000008 	bcc	e3c <free+0x64>
     e18:	e51b200c 	ldr	r2, [fp, #-12]
     e1c:	e51b3008 	ldr	r3, [fp, #-8]
     e20:	e1520003 	cmp	r2, r3
     e24:	8a000010 	bhi	e6c <free+0x94>
     e28:	e51b3008 	ldr	r3, [fp, #-8]
     e2c:	e5933000 	ldr	r3, [r3]
     e30:	e51b200c 	ldr	r2, [fp, #-12]
     e34:	e1520003 	cmp	r2, r3
     e38:	3a00000b 	bcc	e6c <free+0x94>
     e3c:	e51b3008 	ldr	r3, [fp, #-8]
     e40:	e5933000 	ldr	r3, [r3]
     e44:	e50b3008 	str	r3, [fp, #-8]
     e48:	e51b200c 	ldr	r2, [fp, #-12]
     e4c:	e51b3008 	ldr	r3, [fp, #-8]
     e50:	e1520003 	cmp	r2, r3
     e54:	9affffea 	bls	e04 <free+0x2c>
     e58:	e51b3008 	ldr	r3, [fp, #-8]
     e5c:	e5933000 	ldr	r3, [r3]
     e60:	e51b200c 	ldr	r2, [fp, #-12]
     e64:	e1520003 	cmp	r2, r3
     e68:	2affffe5 	bcs	e04 <free+0x2c>
     e6c:	e51b300c 	ldr	r3, [fp, #-12]
     e70:	e5933004 	ldr	r3, [r3, #4]
     e74:	e1a03183 	lsl	r3, r3, #3
     e78:	e51b200c 	ldr	r2, [fp, #-12]
     e7c:	e0822003 	add	r2, r2, r3
     e80:	e51b3008 	ldr	r3, [fp, #-8]
     e84:	e5933000 	ldr	r3, [r3]
     e88:	e1520003 	cmp	r2, r3
     e8c:	1a00000d 	bne	ec8 <free+0xf0>
     e90:	e51b300c 	ldr	r3, [fp, #-12]
     e94:	e5932004 	ldr	r2, [r3, #4]
     e98:	e51b3008 	ldr	r3, [fp, #-8]
     e9c:	e5933000 	ldr	r3, [r3]
     ea0:	e5933004 	ldr	r3, [r3, #4]
     ea4:	e0822003 	add	r2, r2, r3
     ea8:	e51b300c 	ldr	r3, [fp, #-12]
     eac:	e5832004 	str	r2, [r3, #4]
     eb0:	e51b3008 	ldr	r3, [fp, #-8]
     eb4:	e5933000 	ldr	r3, [r3]
     eb8:	e5932000 	ldr	r2, [r3]
     ebc:	e51b300c 	ldr	r3, [fp, #-12]
     ec0:	e5832000 	str	r2, [r3]
     ec4:	ea000003 	b	ed8 <free+0x100>
     ec8:	e51b3008 	ldr	r3, [fp, #-8]
     ecc:	e5932000 	ldr	r2, [r3]
     ed0:	e51b300c 	ldr	r3, [fp, #-12]
     ed4:	e5832000 	str	r2, [r3]
     ed8:	e51b3008 	ldr	r3, [fp, #-8]
     edc:	e5933004 	ldr	r3, [r3, #4]
     ee0:	e1a03183 	lsl	r3, r3, #3
     ee4:	e51b2008 	ldr	r2, [fp, #-8]
     ee8:	e0823003 	add	r3, r2, r3
     eec:	e51b200c 	ldr	r2, [fp, #-12]
     ef0:	e1520003 	cmp	r2, r3
     ef4:	1a00000b 	bne	f28 <free+0x150>
     ef8:	e51b3008 	ldr	r3, [fp, #-8]
     efc:	e5932004 	ldr	r2, [r3, #4]
     f00:	e51b300c 	ldr	r3, [fp, #-12]
     f04:	e5933004 	ldr	r3, [r3, #4]
     f08:	e0822003 	add	r2, r2, r3
     f0c:	e51b3008 	ldr	r3, [fp, #-8]
     f10:	e5832004 	str	r2, [r3, #4]
     f14:	e51b300c 	ldr	r3, [fp, #-12]
     f18:	e5932000 	ldr	r2, [r3]
     f1c:	e51b3008 	ldr	r3, [fp, #-8]
     f20:	e5832000 	str	r2, [r3]
     f24:	ea000002 	b	f34 <free+0x15c>
     f28:	e51b3008 	ldr	r3, [fp, #-8]
     f2c:	e51b200c 	ldr	r2, [fp, #-12]
     f30:	e5832000 	str	r2, [r3]
     f34:	e59f2014 	ldr	r2, [pc, #20]	; f50 <free+0x178>
     f38:	e51b3008 	ldr	r3, [fp, #-8]
     f3c:	e5823000 	str	r3, [r2]
     f40:	e1a00000 	nop			; (mov r0, r0)
     f44:	e28bd000 	add	sp, fp, #0
     f48:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     f4c:	e12fff1e 	bx	lr
     f50:	000014c4 	.word	0x000014c4

00000f54 <morecore>:
     f54:	e92d4800 	push	{fp, lr}
     f58:	e28db004 	add	fp, sp, #4
     f5c:	e24dd010 	sub	sp, sp, #16
     f60:	e50b0010 	str	r0, [fp, #-16]
     f64:	e51b3010 	ldr	r3, [fp, #-16]
     f68:	e3530a01 	cmp	r3, #4096	; 0x1000
     f6c:	2a000001 	bcs	f78 <morecore+0x24>
     f70:	e3a03a01 	mov	r3, #4096	; 0x1000
     f74:	e50b3010 	str	r3, [fp, #-16]
     f78:	e51b3010 	ldr	r3, [fp, #-16]
     f7c:	e1a03183 	lsl	r3, r3, #3
     f80:	e1a00003 	mov	r0, r3
     f84:	ebfffe7a 	bl	974 <sbrk>
     f88:	e50b0008 	str	r0, [fp, #-8]
     f8c:	e51b3008 	ldr	r3, [fp, #-8]
     f90:	e3730001 	cmn	r3, #1
     f94:	1a000001 	bne	fa0 <morecore+0x4c>
     f98:	e3a03000 	mov	r3, #0
     f9c:	ea00000a 	b	fcc <morecore+0x78>
     fa0:	e51b3008 	ldr	r3, [fp, #-8]
     fa4:	e50b300c 	str	r3, [fp, #-12]
     fa8:	e51b300c 	ldr	r3, [fp, #-12]
     fac:	e51b2010 	ldr	r2, [fp, #-16]
     fb0:	e5832004 	str	r2, [r3, #4]
     fb4:	e51b300c 	ldr	r3, [fp, #-12]
     fb8:	e2833008 	add	r3, r3, #8
     fbc:	e1a00003 	mov	r0, r3
     fc0:	ebffff84 	bl	dd8 <free>
     fc4:	e59f300c 	ldr	r3, [pc, #12]	; fd8 <morecore+0x84>
     fc8:	e5933000 	ldr	r3, [r3]
     fcc:	e1a00003 	mov	r0, r3
     fd0:	e24bd004 	sub	sp, fp, #4
     fd4:	e8bd8800 	pop	{fp, pc}
     fd8:	000014c4 	.word	0x000014c4

00000fdc <malloc>:
     fdc:	e92d4800 	push	{fp, lr}
     fe0:	e28db004 	add	fp, sp, #4
     fe4:	e24dd018 	sub	sp, sp, #24
     fe8:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
     fec:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     ff0:	e2833007 	add	r3, r3, #7
     ff4:	e1a031a3 	lsr	r3, r3, #3
     ff8:	e2833001 	add	r3, r3, #1
     ffc:	e50b3010 	str	r3, [fp, #-16]
    1000:	e59f3134 	ldr	r3, [pc, #308]	; 113c <malloc+0x160>
    1004:	e5933000 	ldr	r3, [r3]
    1008:	e50b300c 	str	r3, [fp, #-12]
    100c:	e51b300c 	ldr	r3, [fp, #-12]
    1010:	e3530000 	cmp	r3, #0
    1014:	1a00000b 	bne	1048 <malloc+0x6c>
    1018:	e59f3120 	ldr	r3, [pc, #288]	; 1140 <malloc+0x164>
    101c:	e50b300c 	str	r3, [fp, #-12]
    1020:	e59f2114 	ldr	r2, [pc, #276]	; 113c <malloc+0x160>
    1024:	e51b300c 	ldr	r3, [fp, #-12]
    1028:	e5823000 	str	r3, [r2]
    102c:	e59f3108 	ldr	r3, [pc, #264]	; 113c <malloc+0x160>
    1030:	e5933000 	ldr	r3, [r3]
    1034:	e59f2104 	ldr	r2, [pc, #260]	; 1140 <malloc+0x164>
    1038:	e5823000 	str	r3, [r2]
    103c:	e59f30fc 	ldr	r3, [pc, #252]	; 1140 <malloc+0x164>
    1040:	e3a02000 	mov	r2, #0
    1044:	e5832004 	str	r2, [r3, #4]
    1048:	e51b300c 	ldr	r3, [fp, #-12]
    104c:	e5933000 	ldr	r3, [r3]
    1050:	e50b3008 	str	r3, [fp, #-8]
    1054:	e51b3008 	ldr	r3, [fp, #-8]
    1058:	e5933004 	ldr	r3, [r3, #4]
    105c:	e51b2010 	ldr	r2, [fp, #-16]
    1060:	e1520003 	cmp	r2, r3
    1064:	8a00001e 	bhi	10e4 <malloc+0x108>
    1068:	e51b3008 	ldr	r3, [fp, #-8]
    106c:	e5933004 	ldr	r3, [r3, #4]
    1070:	e51b2010 	ldr	r2, [fp, #-16]
    1074:	e1520003 	cmp	r2, r3
    1078:	1a000004 	bne	1090 <malloc+0xb4>
    107c:	e51b3008 	ldr	r3, [fp, #-8]
    1080:	e5932000 	ldr	r2, [r3]
    1084:	e51b300c 	ldr	r3, [fp, #-12]
    1088:	e5832000 	str	r2, [r3]
    108c:	ea00000e 	b	10cc <malloc+0xf0>
    1090:	e51b3008 	ldr	r3, [fp, #-8]
    1094:	e5932004 	ldr	r2, [r3, #4]
    1098:	e51b3010 	ldr	r3, [fp, #-16]
    109c:	e0422003 	sub	r2, r2, r3
    10a0:	e51b3008 	ldr	r3, [fp, #-8]
    10a4:	e5832004 	str	r2, [r3, #4]
    10a8:	e51b3008 	ldr	r3, [fp, #-8]
    10ac:	e5933004 	ldr	r3, [r3, #4]
    10b0:	e1a03183 	lsl	r3, r3, #3
    10b4:	e51b2008 	ldr	r2, [fp, #-8]
    10b8:	e0823003 	add	r3, r2, r3
    10bc:	e50b3008 	str	r3, [fp, #-8]
    10c0:	e51b3008 	ldr	r3, [fp, #-8]
    10c4:	e51b2010 	ldr	r2, [fp, #-16]
    10c8:	e5832004 	str	r2, [r3, #4]
    10cc:	e59f2068 	ldr	r2, [pc, #104]	; 113c <malloc+0x160>
    10d0:	e51b300c 	ldr	r3, [fp, #-12]
    10d4:	e5823000 	str	r3, [r2]
    10d8:	e51b3008 	ldr	r3, [fp, #-8]
    10dc:	e2833008 	add	r3, r3, #8
    10e0:	ea000012 	b	1130 <malloc+0x154>
    10e4:	e59f3050 	ldr	r3, [pc, #80]	; 113c <malloc+0x160>
    10e8:	e5933000 	ldr	r3, [r3]
    10ec:	e51b2008 	ldr	r2, [fp, #-8]
    10f0:	e1520003 	cmp	r2, r3
    10f4:	1a000007 	bne	1118 <malloc+0x13c>
    10f8:	e51b0010 	ldr	r0, [fp, #-16]
    10fc:	ebffff94 	bl	f54 <morecore>
    1100:	e50b0008 	str	r0, [fp, #-8]
    1104:	e51b3008 	ldr	r3, [fp, #-8]
    1108:	e3530000 	cmp	r3, #0
    110c:	1a000001 	bne	1118 <malloc+0x13c>
    1110:	e3a03000 	mov	r3, #0
    1114:	ea000005 	b	1130 <malloc+0x154>
    1118:	e51b3008 	ldr	r3, [fp, #-8]
    111c:	e50b300c 	str	r3, [fp, #-12]
    1120:	e51b3008 	ldr	r3, [fp, #-8]
    1124:	e5933000 	ldr	r3, [r3]
    1128:	e50b3008 	str	r3, [fp, #-8]
    112c:	eaffffc8 	b	1054 <malloc+0x78>
    1130:	e1a00003 	mov	r0, r3
    1134:	e24bd004 	sub	sp, fp, #4
    1138:	e8bd8800 	pop	{fp, pc}
    113c:	000014c4 	.word	0x000014c4
    1140:	000014bc 	.word	0x000014bc

00001144 <__udivsi3>:
    1144:	e2512001 	subs	r2, r1, #1
    1148:	012fff1e 	bxeq	lr
    114c:	3a000036 	bcc	122c <__udivsi3+0xe8>
    1150:	e1500001 	cmp	r0, r1
    1154:	9a000022 	bls	11e4 <__udivsi3+0xa0>
    1158:	e1110002 	tst	r1, r2
    115c:	0a000023 	beq	11f0 <__udivsi3+0xac>
    1160:	e311020e 	tst	r1, #-536870912	; 0xe0000000
    1164:	01a01181 	lsleq	r1, r1, #3
    1168:	03a03008 	moveq	r3, #8
    116c:	13a03001 	movne	r3, #1
    1170:	e3510201 	cmp	r1, #268435456	; 0x10000000
    1174:	31510000 	cmpcc	r1, r0
    1178:	31a01201 	lslcc	r1, r1, #4
    117c:	31a03203 	lslcc	r3, r3, #4
    1180:	3afffffa 	bcc	1170 <__udivsi3+0x2c>
    1184:	e3510102 	cmp	r1, #-2147483648	; 0x80000000
    1188:	31510000 	cmpcc	r1, r0
    118c:	31a01081 	lslcc	r1, r1, #1
    1190:	31a03083 	lslcc	r3, r3, #1
    1194:	3afffffa 	bcc	1184 <__udivsi3+0x40>
    1198:	e3a02000 	mov	r2, #0
    119c:	e1500001 	cmp	r0, r1
    11a0:	20400001 	subcs	r0, r0, r1
    11a4:	21822003 	orrcs	r2, r2, r3
    11a8:	e15000a1 	cmp	r0, r1, lsr #1
    11ac:	204000a1 	subcs	r0, r0, r1, lsr #1
    11b0:	218220a3 	orrcs	r2, r2, r3, lsr #1
    11b4:	e1500121 	cmp	r0, r1, lsr #2
    11b8:	20400121 	subcs	r0, r0, r1, lsr #2
    11bc:	21822123 	orrcs	r2, r2, r3, lsr #2
    11c0:	e15001a1 	cmp	r0, r1, lsr #3
    11c4:	204001a1 	subcs	r0, r0, r1, lsr #3
    11c8:	218221a3 	orrcs	r2, r2, r3, lsr #3
    11cc:	e3500000 	cmp	r0, #0
    11d0:	11b03223 	lsrsne	r3, r3, #4
    11d4:	11a01221 	lsrne	r1, r1, #4
    11d8:	1affffef 	bne	119c <__udivsi3+0x58>
    11dc:	e1a00002 	mov	r0, r2
    11e0:	e12fff1e 	bx	lr
    11e4:	03a00001 	moveq	r0, #1
    11e8:	13a00000 	movne	r0, #0
    11ec:	e12fff1e 	bx	lr
    11f0:	e3510801 	cmp	r1, #65536	; 0x10000
    11f4:	21a01821 	lsrcs	r1, r1, #16
    11f8:	23a02010 	movcs	r2, #16
    11fc:	33a02000 	movcc	r2, #0
    1200:	e3510c01 	cmp	r1, #256	; 0x100
    1204:	21a01421 	lsrcs	r1, r1, #8
    1208:	22822008 	addcs	r2, r2, #8
    120c:	e3510010 	cmp	r1, #16
    1210:	21a01221 	lsrcs	r1, r1, #4
    1214:	22822004 	addcs	r2, r2, #4
    1218:	e3510004 	cmp	r1, #4
    121c:	82822003 	addhi	r2, r2, #3
    1220:	908220a1 	addls	r2, r2, r1, lsr #1
    1224:	e1a00230 	lsr	r0, r0, r2
    1228:	e12fff1e 	bx	lr
    122c:	e3500000 	cmp	r0, #0
    1230:	13e00000 	mvnne	r0, #0
    1234:	ea000007 	b	1258 <__aeabi_idiv0>

00001238 <__aeabi_uidivmod>:
    1238:	e3510000 	cmp	r1, #0
    123c:	0afffffa 	beq	122c <__udivsi3+0xe8>
    1240:	e92d4003 	push	{r0, r1, lr}
    1244:	ebffffbe 	bl	1144 <__udivsi3>
    1248:	e8bd4006 	pop	{r1, r2, lr}
    124c:	e0030092 	mul	r3, r2, r0
    1250:	e0411003 	sub	r1, r1, r3
    1254:	e12fff1e 	bx	lr

00001258 <__aeabi_idiv0>:
    1258:	e12fff1e 	bx	lr
