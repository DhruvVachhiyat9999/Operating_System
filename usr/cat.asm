
_cat:     file format elf32-littlearm


Disassembly of section .text:

00000000 <cat>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24dd010 	sub	sp, sp, #16
       c:	e50b0010 	str	r0, [fp, #-16]
      10:	ea000003 	b	24 <cat+0x24>
      14:	e51b2008 	ldr	r2, [fp, #-8]
      18:	e59f104c 	ldr	r1, [pc, #76]	; 6c <cat+0x6c>
      1c:	e3a00001 	mov	r0, #1
      20:	eb00019b 	bl	694 <write>
      24:	e3a02c02 	mov	r2, #512	; 0x200
      28:	e59f103c 	ldr	r1, [pc, #60]	; 6c <cat+0x6c>
      2c:	e51b0010 	ldr	r0, [fp, #-16]
      30:	eb00018e 	bl	670 <read>
      34:	e50b0008 	str	r0, [fp, #-8]
      38:	e51b3008 	ldr	r3, [fp, #-8]
      3c:	e3530000 	cmp	r3, #0
      40:	cafffff3 	bgt	14 <cat+0x14>
      44:	e51b3008 	ldr	r3, [fp, #-8]
      48:	e3530000 	cmp	r3, #0
      4c:	aa000003 	bge	60 <cat+0x60>
      50:	e59f1018 	ldr	r1, [pc, #24]	; 70 <cat+0x70>
      54:	e3a00001 	mov	r0, #1
      58:	eb000288 	bl	a80 <printf>
      5c:	eb000168 	bl	604 <exit>
      60:	e1a00000 	nop			; (mov r0, r0)
      64:	e24bd004 	sub	sp, fp, #4
      68:	e8bd8800 	pop	{fp, pc}
      6c:	00001198 	.word	0x00001198
      70:	00001150 	.word	0x00001150

00000074 <main>:
      74:	e92d4800 	push	{fp, lr}
      78:	e28db004 	add	fp, sp, #4
      7c:	e24dd010 	sub	sp, sp, #16
      80:	e50b0010 	str	r0, [fp, #-16]
      84:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
      88:	e51b3010 	ldr	r3, [fp, #-16]
      8c:	e3530001 	cmp	r3, #1
      90:	ca000002 	bgt	a0 <main+0x2c>
      94:	e3a00000 	mov	r0, #0
      98:	ebffffd8 	bl	0 <cat>
      9c:	eb000158 	bl	604 <exit>
      a0:	e3a03001 	mov	r3, #1
      a4:	e50b3008 	str	r3, [fp, #-8]
      a8:	ea00001c 	b	120 <main+0xac>
      ac:	e51b3008 	ldr	r3, [fp, #-8]
      b0:	e1a03103 	lsl	r3, r3, #2
      b4:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
      b8:	e0823003 	add	r3, r2, r3
      bc:	e5933000 	ldr	r3, [r3]
      c0:	e3a01000 	mov	r1, #0
      c4:	e1a00003 	mov	r0, r3
      c8:	eb000195 	bl	724 <open>
      cc:	e50b000c 	str	r0, [fp, #-12]
      d0:	e51b300c 	ldr	r3, [fp, #-12]
      d4:	e3530000 	cmp	r3, #0
      d8:	aa000009 	bge	104 <main+0x90>
      dc:	e51b3008 	ldr	r3, [fp, #-8]
      e0:	e1a03103 	lsl	r3, r3, #2
      e4:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
      e8:	e0823003 	add	r3, r2, r3
      ec:	e5933000 	ldr	r3, [r3]
      f0:	e1a02003 	mov	r2, r3
      f4:	e59f1038 	ldr	r1, [pc, #56]	; 134 <main+0xc0>
      f8:	e3a00001 	mov	r0, #1
      fc:	eb00025f 	bl	a80 <printf>
     100:	eb00013f 	bl	604 <exit>
     104:	e51b000c 	ldr	r0, [fp, #-12]
     108:	ebffffbc 	bl	0 <cat>
     10c:	e51b000c 	ldr	r0, [fp, #-12]
     110:	eb000168 	bl	6b8 <close>
     114:	e51b3008 	ldr	r3, [fp, #-8]
     118:	e2833001 	add	r3, r3, #1
     11c:	e50b3008 	str	r3, [fp, #-8]
     120:	e51b2008 	ldr	r2, [fp, #-8]
     124:	e51b3010 	ldr	r3, [fp, #-16]
     128:	e1520003 	cmp	r2, r3
     12c:	baffffde 	blt	ac <main+0x38>
     130:	eb000133 	bl	604 <exit>
     134:	00001164 	.word	0x00001164

00000138 <strcpy>:
     138:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     13c:	e28db000 	add	fp, sp, #0
     140:	e24dd014 	sub	sp, sp, #20
     144:	e50b0010 	str	r0, [fp, #-16]
     148:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     14c:	e51b3010 	ldr	r3, [fp, #-16]
     150:	e50b3008 	str	r3, [fp, #-8]
     154:	e1a00000 	nop			; (mov r0, r0)
     158:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     15c:	e2823001 	add	r3, r2, #1
     160:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     164:	e51b3010 	ldr	r3, [fp, #-16]
     168:	e2831001 	add	r1, r3, #1
     16c:	e50b1010 	str	r1, [fp, #-16]
     170:	e5d22000 	ldrb	r2, [r2]
     174:	e5c32000 	strb	r2, [r3]
     178:	e5d33000 	ldrb	r3, [r3]
     17c:	e3530000 	cmp	r3, #0
     180:	1afffff4 	bne	158 <strcpy+0x20>
     184:	e51b3008 	ldr	r3, [fp, #-8]
     188:	e1a00003 	mov	r0, r3
     18c:	e28bd000 	add	sp, fp, #0
     190:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     194:	e12fff1e 	bx	lr

00000198 <strcmp>:
     198:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     19c:	e28db000 	add	fp, sp, #0
     1a0:	e24dd00c 	sub	sp, sp, #12
     1a4:	e50b0008 	str	r0, [fp, #-8]
     1a8:	e50b100c 	str	r1, [fp, #-12]
     1ac:	ea000005 	b	1c8 <strcmp+0x30>
     1b0:	e51b3008 	ldr	r3, [fp, #-8]
     1b4:	e2833001 	add	r3, r3, #1
     1b8:	e50b3008 	str	r3, [fp, #-8]
     1bc:	e51b300c 	ldr	r3, [fp, #-12]
     1c0:	e2833001 	add	r3, r3, #1
     1c4:	e50b300c 	str	r3, [fp, #-12]
     1c8:	e51b3008 	ldr	r3, [fp, #-8]
     1cc:	e5d33000 	ldrb	r3, [r3]
     1d0:	e3530000 	cmp	r3, #0
     1d4:	0a000005 	beq	1f0 <strcmp+0x58>
     1d8:	e51b3008 	ldr	r3, [fp, #-8]
     1dc:	e5d32000 	ldrb	r2, [r3]
     1e0:	e51b300c 	ldr	r3, [fp, #-12]
     1e4:	e5d33000 	ldrb	r3, [r3]
     1e8:	e1520003 	cmp	r2, r3
     1ec:	0affffef 	beq	1b0 <strcmp+0x18>
     1f0:	e51b3008 	ldr	r3, [fp, #-8]
     1f4:	e5d33000 	ldrb	r3, [r3]
     1f8:	e1a02003 	mov	r2, r3
     1fc:	e51b300c 	ldr	r3, [fp, #-12]
     200:	e5d33000 	ldrb	r3, [r3]
     204:	e0423003 	sub	r3, r2, r3
     208:	e1a00003 	mov	r0, r3
     20c:	e28bd000 	add	sp, fp, #0
     210:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     214:	e12fff1e 	bx	lr

00000218 <strncpy>:
     218:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     21c:	e28db000 	add	fp, sp, #0
     220:	e24dd01c 	sub	sp, sp, #28
     224:	e50b0010 	str	r0, [fp, #-16]
     228:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     22c:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     230:	e51b3010 	ldr	r3, [fp, #-16]
     234:	e50b3008 	str	r3, [fp, #-8]
     238:	e1a00000 	nop			; (mov r0, r0)
     23c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     240:	e2432001 	sub	r2, r3, #1
     244:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     248:	e3530000 	cmp	r3, #0
     24c:	da00000a 	ble	27c <strncpy+0x64>
     250:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     254:	e2823001 	add	r3, r2, #1
     258:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     25c:	e51b3010 	ldr	r3, [fp, #-16]
     260:	e2831001 	add	r1, r3, #1
     264:	e50b1010 	str	r1, [fp, #-16]
     268:	e5d22000 	ldrb	r2, [r2]
     26c:	e5c32000 	strb	r2, [r3]
     270:	e5d33000 	ldrb	r3, [r3]
     274:	e3530000 	cmp	r3, #0
     278:	1affffef 	bne	23c <strncpy+0x24>
     27c:	e51b3008 	ldr	r3, [fp, #-8]
     280:	e1a00003 	mov	r0, r3
     284:	e28bd000 	add	sp, fp, #0
     288:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     28c:	e12fff1e 	bx	lr

00000290 <memset>:
     290:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     294:	e28db000 	add	fp, sp, #0
     298:	e24dd01c 	sub	sp, sp, #28
     29c:	e50b0010 	str	r0, [fp, #-16]
     2a0:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     2a4:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     2a8:	e51b3010 	ldr	r3, [fp, #-16]
     2ac:	e50b3008 	str	r3, [fp, #-8]
     2b0:	ea000005 	b	2cc <memset+0x3c>
     2b4:	e51b3008 	ldr	r3, [fp, #-8]
     2b8:	e2832001 	add	r2, r3, #1
     2bc:	e50b2008 	str	r2, [fp, #-8]
     2c0:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     2c4:	e6ef2072 	uxtb	r2, r2
     2c8:	e5c32000 	strb	r2, [r3]
     2cc:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     2d0:	e2432001 	sub	r2, r3, #1
     2d4:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     2d8:	e3530000 	cmp	r3, #0
     2dc:	1afffff4 	bne	2b4 <memset+0x24>
     2e0:	e51b3010 	ldr	r3, [fp, #-16]
     2e4:	e1a00003 	mov	r0, r3
     2e8:	e28bd000 	add	sp, fp, #0
     2ec:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     2f0:	e12fff1e 	bx	lr

000002f4 <strchr>:
     2f4:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     2f8:	e28db000 	add	fp, sp, #0
     2fc:	e24dd00c 	sub	sp, sp, #12
     300:	e50b0008 	str	r0, [fp, #-8]
     304:	e1a03001 	mov	r3, r1
     308:	e54b3009 	strb	r3, [fp, #-9]
     30c:	ea000009 	b	338 <strchr+0x44>
     310:	e51b3008 	ldr	r3, [fp, #-8]
     314:	e5d33000 	ldrb	r3, [r3]
     318:	e55b2009 	ldrb	r2, [fp, #-9]
     31c:	e1520003 	cmp	r2, r3
     320:	1a000001 	bne	32c <strchr+0x38>
     324:	e51b3008 	ldr	r3, [fp, #-8]
     328:	ea000007 	b	34c <strchr+0x58>
     32c:	e51b3008 	ldr	r3, [fp, #-8]
     330:	e2833001 	add	r3, r3, #1
     334:	e50b3008 	str	r3, [fp, #-8]
     338:	e51b3008 	ldr	r3, [fp, #-8]
     33c:	e5d33000 	ldrb	r3, [r3]
     340:	e3530000 	cmp	r3, #0
     344:	1afffff1 	bne	310 <strchr+0x1c>
     348:	e3a03000 	mov	r3, #0
     34c:	e1a00003 	mov	r0, r3
     350:	e28bd000 	add	sp, fp, #0
     354:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     358:	e12fff1e 	bx	lr

0000035c <atoi>:
     35c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     360:	e28db000 	add	fp, sp, #0
     364:	e24dd014 	sub	sp, sp, #20
     368:	e50b0010 	str	r0, [fp, #-16]
     36c:	e3a03000 	mov	r3, #0
     370:	e50b3008 	str	r3, [fp, #-8]
     374:	e3a03001 	mov	r3, #1
     378:	e50b300c 	str	r3, [fp, #-12]
     37c:	ea000002 	b	38c <atoi+0x30>
     380:	e51b3010 	ldr	r3, [fp, #-16]
     384:	e2833001 	add	r3, r3, #1
     388:	e50b3010 	str	r3, [fp, #-16]
     38c:	e51b3010 	ldr	r3, [fp, #-16]
     390:	e5d33000 	ldrb	r3, [r3]
     394:	e3530020 	cmp	r3, #32
     398:	0afffff8 	beq	380 <atoi+0x24>
     39c:	e51b3010 	ldr	r3, [fp, #-16]
     3a0:	e5d33000 	ldrb	r3, [r3]
     3a4:	e3530009 	cmp	r3, #9
     3a8:	0afffff4 	beq	380 <atoi+0x24>
     3ac:	e51b3010 	ldr	r3, [fp, #-16]
     3b0:	e5d33000 	ldrb	r3, [r3]
     3b4:	e353002d 	cmp	r3, #45	; 0x2d
     3b8:	1a000013 	bne	40c <atoi+0xb0>
     3bc:	e3e03000 	mvn	r3, #0
     3c0:	e50b300c 	str	r3, [fp, #-12]
     3c4:	e51b3010 	ldr	r3, [fp, #-16]
     3c8:	e2833001 	add	r3, r3, #1
     3cc:	e50b3010 	str	r3, [fp, #-16]
     3d0:	ea00000d 	b	40c <atoi+0xb0>
     3d4:	e51b2008 	ldr	r2, [fp, #-8]
     3d8:	e1a03002 	mov	r3, r2
     3dc:	e1a03103 	lsl	r3, r3, #2
     3e0:	e0833002 	add	r3, r3, r2
     3e4:	e1a03083 	lsl	r3, r3, #1
     3e8:	e1a02003 	mov	r2, r3
     3ec:	e51b3010 	ldr	r3, [fp, #-16]
     3f0:	e5d33000 	ldrb	r3, [r3]
     3f4:	e2433030 	sub	r3, r3, #48	; 0x30
     3f8:	e0823003 	add	r3, r2, r3
     3fc:	e50b3008 	str	r3, [fp, #-8]
     400:	e51b3010 	ldr	r3, [fp, #-16]
     404:	e2833001 	add	r3, r3, #1
     408:	e50b3010 	str	r3, [fp, #-16]
     40c:	e51b3010 	ldr	r3, [fp, #-16]
     410:	e5d33000 	ldrb	r3, [r3]
     414:	e353002f 	cmp	r3, #47	; 0x2f
     418:	9a000003 	bls	42c <atoi+0xd0>
     41c:	e51b3010 	ldr	r3, [fp, #-16]
     420:	e5d33000 	ldrb	r3, [r3]
     424:	e3530039 	cmp	r3, #57	; 0x39
     428:	9affffe9 	bls	3d4 <atoi+0x78>
     42c:	e51b300c 	ldr	r3, [fp, #-12]
     430:	e51b2008 	ldr	r2, [fp, #-8]
     434:	e0030392 	mul	r3, r2, r3
     438:	e1a00003 	mov	r0, r3
     43c:	e28bd000 	add	sp, fp, #0
     440:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     444:	e12fff1e 	bx	lr

00000448 <strlen>:
     448:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     44c:	e28db000 	add	fp, sp, #0
     450:	e24dd014 	sub	sp, sp, #20
     454:	e50b0010 	str	r0, [fp, #-16]
     458:	e3a03000 	mov	r3, #0
     45c:	e50b3008 	str	r3, [fp, #-8]
     460:	ea000002 	b	470 <strlen+0x28>
     464:	e51b3008 	ldr	r3, [fp, #-8]
     468:	e2833001 	add	r3, r3, #1
     46c:	e50b3008 	str	r3, [fp, #-8]
     470:	e51b3008 	ldr	r3, [fp, #-8]
     474:	e51b2010 	ldr	r2, [fp, #-16]
     478:	e0823003 	add	r3, r2, r3
     47c:	e5d33000 	ldrb	r3, [r3]
     480:	e3530000 	cmp	r3, #0
     484:	1afffff6 	bne	464 <strlen+0x1c>
     488:	e51b3008 	ldr	r3, [fp, #-8]
     48c:	e1a00003 	mov	r0, r3
     490:	e28bd000 	add	sp, fp, #0
     494:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     498:	e12fff1e 	bx	lr

0000049c <memmove>:
     49c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     4a0:	e28db000 	add	fp, sp, #0
     4a4:	e24dd01c 	sub	sp, sp, #28
     4a8:	e50b0010 	str	r0, [fp, #-16]
     4ac:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     4b0:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     4b4:	e51b3010 	ldr	r3, [fp, #-16]
     4b8:	e50b3008 	str	r3, [fp, #-8]
     4bc:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     4c0:	e50b300c 	str	r3, [fp, #-12]
     4c4:	e51b200c 	ldr	r2, [fp, #-12]
     4c8:	e51b3008 	ldr	r3, [fp, #-8]
     4cc:	e1520003 	cmp	r2, r3
     4d0:	2a000020 	bcs	558 <memmove+0xbc>
     4d4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     4d8:	e51b200c 	ldr	r2, [fp, #-12]
     4dc:	e0823003 	add	r3, r2, r3
     4e0:	e50b300c 	str	r3, [fp, #-12]
     4e4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     4e8:	e51b2008 	ldr	r2, [fp, #-8]
     4ec:	e0823003 	add	r3, r2, r3
     4f0:	e50b3008 	str	r3, [fp, #-8]
     4f4:	ea000009 	b	520 <memmove+0x84>
     4f8:	e51b300c 	ldr	r3, [fp, #-12]
     4fc:	e2433001 	sub	r3, r3, #1
     500:	e50b300c 	str	r3, [fp, #-12]
     504:	e51b3008 	ldr	r3, [fp, #-8]
     508:	e2433001 	sub	r3, r3, #1
     50c:	e50b3008 	str	r3, [fp, #-8]
     510:	e51b300c 	ldr	r3, [fp, #-12]
     514:	e5d32000 	ldrb	r2, [r3]
     518:	e51b3008 	ldr	r3, [fp, #-8]
     51c:	e5c32000 	strb	r2, [r3]
     520:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     524:	e2432001 	sub	r2, r3, #1
     528:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     52c:	e3530000 	cmp	r3, #0
     530:	cafffff0 	bgt	4f8 <memmove+0x5c>
     534:	ea00000c 	b	56c <memmove+0xd0>
     538:	e51b200c 	ldr	r2, [fp, #-12]
     53c:	e2823001 	add	r3, r2, #1
     540:	e50b300c 	str	r3, [fp, #-12]
     544:	e51b3008 	ldr	r3, [fp, #-8]
     548:	e2831001 	add	r1, r3, #1
     54c:	e50b1008 	str	r1, [fp, #-8]
     550:	e5d22000 	ldrb	r2, [r2]
     554:	e5c32000 	strb	r2, [r3]
     558:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     55c:	e2432001 	sub	r2, r3, #1
     560:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     564:	e3530000 	cmp	r3, #0
     568:	cafffff2 	bgt	538 <memmove+0x9c>
     56c:	e51b3010 	ldr	r3, [fp, #-16]
     570:	e1a00003 	mov	r0, r3
     574:	e28bd000 	add	sp, fp, #0
     578:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     57c:	e12fff1e 	bx	lr

00000580 <stat>:
     580:	e92d4800 	push	{fp, lr}
     584:	e28db004 	add	fp, sp, #4
     588:	e24dd010 	sub	sp, sp, #16
     58c:	e50b0010 	str	r0, [fp, #-16]
     590:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     594:	e3a01000 	mov	r1, #0
     598:	e51b0010 	ldr	r0, [fp, #-16]
     59c:	eb000060 	bl	724 <open>
     5a0:	e50b0008 	str	r0, [fp, #-8]
     5a4:	e51b3008 	ldr	r3, [fp, #-8]
     5a8:	e3530000 	cmp	r3, #0
     5ac:	aa000001 	bge	5b8 <stat+0x38>
     5b0:	e3e03000 	mvn	r3, #0
     5b4:	ea000006 	b	5d4 <stat+0x54>
     5b8:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
     5bc:	e51b0008 	ldr	r0, [fp, #-8]
     5c0:	eb000072 	bl	790 <fstat>
     5c4:	e50b000c 	str	r0, [fp, #-12]
     5c8:	e51b0008 	ldr	r0, [fp, #-8]
     5cc:	eb000039 	bl	6b8 <close>
     5d0:	e51b300c 	ldr	r3, [fp, #-12]
     5d4:	e1a00003 	mov	r0, r3
     5d8:	e24bd004 	sub	sp, fp, #4
     5dc:	e8bd8800 	pop	{fp, pc}

000005e0 <fork>:
     5e0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     5e4:	e1a04003 	mov	r4, r3
     5e8:	e1a03002 	mov	r3, r2
     5ec:	e1a02001 	mov	r2, r1
     5f0:	e1a01000 	mov	r1, r0
     5f4:	e3a00001 	mov	r0, #1
     5f8:	ef000000 	svc	0x00000000
     5fc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     600:	e12fff1e 	bx	lr

00000604 <exit>:
     604:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     608:	e1a04003 	mov	r4, r3
     60c:	e1a03002 	mov	r3, r2
     610:	e1a02001 	mov	r2, r1
     614:	e1a01000 	mov	r1, r0
     618:	e3a00002 	mov	r0, #2
     61c:	ef000000 	svc	0x00000000
     620:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     624:	e12fff1e 	bx	lr

00000628 <wait>:
     628:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     62c:	e1a04003 	mov	r4, r3
     630:	e1a03002 	mov	r3, r2
     634:	e1a02001 	mov	r2, r1
     638:	e1a01000 	mov	r1, r0
     63c:	e3a00003 	mov	r0, #3
     640:	ef000000 	svc	0x00000000
     644:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     648:	e12fff1e 	bx	lr

0000064c <pipe>:
     64c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     650:	e1a04003 	mov	r4, r3
     654:	e1a03002 	mov	r3, r2
     658:	e1a02001 	mov	r2, r1
     65c:	e1a01000 	mov	r1, r0
     660:	e3a00004 	mov	r0, #4
     664:	ef000000 	svc	0x00000000
     668:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     66c:	e12fff1e 	bx	lr

00000670 <read>:
     670:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     674:	e1a04003 	mov	r4, r3
     678:	e1a03002 	mov	r3, r2
     67c:	e1a02001 	mov	r2, r1
     680:	e1a01000 	mov	r1, r0
     684:	e3a00005 	mov	r0, #5
     688:	ef000000 	svc	0x00000000
     68c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     690:	e12fff1e 	bx	lr

00000694 <write>:
     694:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     698:	e1a04003 	mov	r4, r3
     69c:	e1a03002 	mov	r3, r2
     6a0:	e1a02001 	mov	r2, r1
     6a4:	e1a01000 	mov	r1, r0
     6a8:	e3a00010 	mov	r0, #16
     6ac:	ef000000 	svc	0x00000000
     6b0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     6b4:	e12fff1e 	bx	lr

000006b8 <close>:
     6b8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6bc:	e1a04003 	mov	r4, r3
     6c0:	e1a03002 	mov	r3, r2
     6c4:	e1a02001 	mov	r2, r1
     6c8:	e1a01000 	mov	r1, r0
     6cc:	e3a00015 	mov	r0, #21
     6d0:	ef000000 	svc	0x00000000
     6d4:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     6d8:	e12fff1e 	bx	lr

000006dc <kill>:
     6dc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6e0:	e1a04003 	mov	r4, r3
     6e4:	e1a03002 	mov	r3, r2
     6e8:	e1a02001 	mov	r2, r1
     6ec:	e1a01000 	mov	r1, r0
     6f0:	e3a00006 	mov	r0, #6
     6f4:	ef000000 	svc	0x00000000
     6f8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     6fc:	e12fff1e 	bx	lr

00000700 <exec>:
     700:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     704:	e1a04003 	mov	r4, r3
     708:	e1a03002 	mov	r3, r2
     70c:	e1a02001 	mov	r2, r1
     710:	e1a01000 	mov	r1, r0
     714:	e3a00007 	mov	r0, #7
     718:	ef000000 	svc	0x00000000
     71c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     720:	e12fff1e 	bx	lr

00000724 <open>:
     724:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     728:	e1a04003 	mov	r4, r3
     72c:	e1a03002 	mov	r3, r2
     730:	e1a02001 	mov	r2, r1
     734:	e1a01000 	mov	r1, r0
     738:	e3a0000f 	mov	r0, #15
     73c:	ef000000 	svc	0x00000000
     740:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     744:	e12fff1e 	bx	lr

00000748 <mknod>:
     748:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     74c:	e1a04003 	mov	r4, r3
     750:	e1a03002 	mov	r3, r2
     754:	e1a02001 	mov	r2, r1
     758:	e1a01000 	mov	r1, r0
     75c:	e3a00011 	mov	r0, #17
     760:	ef000000 	svc	0x00000000
     764:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     768:	e12fff1e 	bx	lr

0000076c <unlink>:
     76c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     770:	e1a04003 	mov	r4, r3
     774:	e1a03002 	mov	r3, r2
     778:	e1a02001 	mov	r2, r1
     77c:	e1a01000 	mov	r1, r0
     780:	e3a00012 	mov	r0, #18
     784:	ef000000 	svc	0x00000000
     788:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     78c:	e12fff1e 	bx	lr

00000790 <fstat>:
     790:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     794:	e1a04003 	mov	r4, r3
     798:	e1a03002 	mov	r3, r2
     79c:	e1a02001 	mov	r2, r1
     7a0:	e1a01000 	mov	r1, r0
     7a4:	e3a00008 	mov	r0, #8
     7a8:	ef000000 	svc	0x00000000
     7ac:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7b0:	e12fff1e 	bx	lr

000007b4 <link>:
     7b4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7b8:	e1a04003 	mov	r4, r3
     7bc:	e1a03002 	mov	r3, r2
     7c0:	e1a02001 	mov	r2, r1
     7c4:	e1a01000 	mov	r1, r0
     7c8:	e3a00013 	mov	r0, #19
     7cc:	ef000000 	svc	0x00000000
     7d0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7d4:	e12fff1e 	bx	lr

000007d8 <mkdir>:
     7d8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7dc:	e1a04003 	mov	r4, r3
     7e0:	e1a03002 	mov	r3, r2
     7e4:	e1a02001 	mov	r2, r1
     7e8:	e1a01000 	mov	r1, r0
     7ec:	e3a00014 	mov	r0, #20
     7f0:	ef000000 	svc	0x00000000
     7f4:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7f8:	e12fff1e 	bx	lr

000007fc <chdir>:
     7fc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     800:	e1a04003 	mov	r4, r3
     804:	e1a03002 	mov	r3, r2
     808:	e1a02001 	mov	r2, r1
     80c:	e1a01000 	mov	r1, r0
     810:	e3a00009 	mov	r0, #9
     814:	ef000000 	svc	0x00000000
     818:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     81c:	e12fff1e 	bx	lr

00000820 <dup>:
     820:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     824:	e1a04003 	mov	r4, r3
     828:	e1a03002 	mov	r3, r2
     82c:	e1a02001 	mov	r2, r1
     830:	e1a01000 	mov	r1, r0
     834:	e3a0000a 	mov	r0, #10
     838:	ef000000 	svc	0x00000000
     83c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     840:	e12fff1e 	bx	lr

00000844 <getpid>:
     844:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     848:	e1a04003 	mov	r4, r3
     84c:	e1a03002 	mov	r3, r2
     850:	e1a02001 	mov	r2, r1
     854:	e1a01000 	mov	r1, r0
     858:	e3a0000b 	mov	r0, #11
     85c:	ef000000 	svc	0x00000000
     860:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     864:	e12fff1e 	bx	lr

00000868 <sbrk>:
     868:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     86c:	e1a04003 	mov	r4, r3
     870:	e1a03002 	mov	r3, r2
     874:	e1a02001 	mov	r2, r1
     878:	e1a01000 	mov	r1, r0
     87c:	e3a0000c 	mov	r0, #12
     880:	ef000000 	svc	0x00000000
     884:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     888:	e12fff1e 	bx	lr

0000088c <sleep>:
     88c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     890:	e1a04003 	mov	r4, r3
     894:	e1a03002 	mov	r3, r2
     898:	e1a02001 	mov	r2, r1
     89c:	e1a01000 	mov	r1, r0
     8a0:	e3a0000d 	mov	r0, #13
     8a4:	ef000000 	svc	0x00000000
     8a8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     8ac:	e12fff1e 	bx	lr

000008b0 <uptime>:
     8b0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     8b4:	e1a04003 	mov	r4, r3
     8b8:	e1a03002 	mov	r3, r2
     8bc:	e1a02001 	mov	r2, r1
     8c0:	e1a01000 	mov	r1, r0
     8c4:	e3a0000e 	mov	r0, #14
     8c8:	ef000000 	svc	0x00000000
     8cc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     8d0:	e12fff1e 	bx	lr

000008d4 <ps>:
     8d4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     8d8:	e1a04003 	mov	r4, r3
     8dc:	e1a03002 	mov	r3, r2
     8e0:	e1a02001 	mov	r2, r1
     8e4:	e1a01000 	mov	r1, r0
     8e8:	e3a00016 	mov	r0, #22
     8ec:	ef000000 	svc	0x00000000
     8f0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     8f4:	e12fff1e 	bx	lr

000008f8 <putc>:
     8f8:	e92d4800 	push	{fp, lr}
     8fc:	e28db004 	add	fp, sp, #4
     900:	e24dd008 	sub	sp, sp, #8
     904:	e50b0008 	str	r0, [fp, #-8]
     908:	e1a03001 	mov	r3, r1
     90c:	e54b3009 	strb	r3, [fp, #-9]
     910:	e24b3009 	sub	r3, fp, #9
     914:	e3a02001 	mov	r2, #1
     918:	e1a01003 	mov	r1, r3
     91c:	e51b0008 	ldr	r0, [fp, #-8]
     920:	ebffff5b 	bl	694 <write>
     924:	e59f3018 	ldr	r3, [pc, #24]	; 944 <putc+0x4c>
     928:	e5933000 	ldr	r3, [r3]
     92c:	e2833001 	add	r3, r3, #1
     930:	e59f200c 	ldr	r2, [pc, #12]	; 944 <putc+0x4c>
     934:	e5823000 	str	r3, [r2]
     938:	e1a00000 	nop			; (mov r0, r0)
     93c:	e24bd004 	sub	sp, fp, #4
     940:	e8bd8800 	pop	{fp, pc}
     944:	00001398 	.word	0x00001398

00000948 <printint>:
     948:	e92d4800 	push	{fp, lr}
     94c:	e28db004 	add	fp, sp, #4
     950:	e24dd030 	sub	sp, sp, #48	; 0x30
     954:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
     958:	e50b102c 	str	r1, [fp, #-44]	; 0xffffffd4
     95c:	e50b2030 	str	r2, [fp, #-48]	; 0xffffffd0
     960:	e50b3034 	str	r3, [fp, #-52]	; 0xffffffcc
     964:	e3a03000 	mov	r3, #0
     968:	e50b300c 	str	r3, [fp, #-12]
     96c:	e51b3034 	ldr	r3, [fp, #-52]	; 0xffffffcc
     970:	e3530000 	cmp	r3, #0
     974:	0a000008 	beq	99c <printint+0x54>
     978:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     97c:	e3530000 	cmp	r3, #0
     980:	aa000005 	bge	99c <printint+0x54>
     984:	e3a03001 	mov	r3, #1
     988:	e50b300c 	str	r3, [fp, #-12]
     98c:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     990:	e2633000 	rsb	r3, r3, #0
     994:	e50b3010 	str	r3, [fp, #-16]
     998:	ea000001 	b	9a4 <printint+0x5c>
     99c:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     9a0:	e50b3010 	str	r3, [fp, #-16]
     9a4:	e3a03000 	mov	r3, #0
     9a8:	e50b3008 	str	r3, [fp, #-8]
     9ac:	e51b2030 	ldr	r2, [fp, #-48]	; 0xffffffd0
     9b0:	e51b3010 	ldr	r3, [fp, #-16]
     9b4:	e1a01002 	mov	r1, r2
     9b8:	e1a00003 	mov	r0, r3
     9bc:	eb0001da 	bl	112c <__aeabi_uidivmod>
     9c0:	e1a03001 	mov	r3, r1
     9c4:	e1a01003 	mov	r1, r3
     9c8:	e51b3008 	ldr	r3, [fp, #-8]
     9cc:	e2832001 	add	r2, r3, #1
     9d0:	e50b2008 	str	r2, [fp, #-8]
     9d4:	e59f20a0 	ldr	r2, [pc, #160]	; a7c <printint+0x134>
     9d8:	e7d22001 	ldrb	r2, [r2, r1]
     9dc:	e2433004 	sub	r3, r3, #4
     9e0:	e083300b 	add	r3, r3, fp
     9e4:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     9e8:	e51b3030 	ldr	r3, [fp, #-48]	; 0xffffffd0
     9ec:	e1a01003 	mov	r1, r3
     9f0:	e51b0010 	ldr	r0, [fp, #-16]
     9f4:	eb00018f 	bl	1038 <__udivsi3>
     9f8:	e1a03000 	mov	r3, r0
     9fc:	e50b3010 	str	r3, [fp, #-16]
     a00:	e51b3010 	ldr	r3, [fp, #-16]
     a04:	e3530000 	cmp	r3, #0
     a08:	1affffe7 	bne	9ac <printint+0x64>
     a0c:	e51b300c 	ldr	r3, [fp, #-12]
     a10:	e3530000 	cmp	r3, #0
     a14:	0a00000e 	beq	a54 <printint+0x10c>
     a18:	e51b3008 	ldr	r3, [fp, #-8]
     a1c:	e2832001 	add	r2, r3, #1
     a20:	e50b2008 	str	r2, [fp, #-8]
     a24:	e2433004 	sub	r3, r3, #4
     a28:	e083300b 	add	r3, r3, fp
     a2c:	e3a0202d 	mov	r2, #45	; 0x2d
     a30:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     a34:	ea000006 	b	a54 <printint+0x10c>
     a38:	e24b2020 	sub	r2, fp, #32
     a3c:	e51b3008 	ldr	r3, [fp, #-8]
     a40:	e0823003 	add	r3, r2, r3
     a44:	e5d33000 	ldrb	r3, [r3]
     a48:	e1a01003 	mov	r1, r3
     a4c:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
     a50:	ebffffa8 	bl	8f8 <putc>
     a54:	e51b3008 	ldr	r3, [fp, #-8]
     a58:	e2433001 	sub	r3, r3, #1
     a5c:	e50b3008 	str	r3, [fp, #-8]
     a60:	e51b3008 	ldr	r3, [fp, #-8]
     a64:	e3530000 	cmp	r3, #0
     a68:	aafffff2 	bge	a38 <printint+0xf0>
     a6c:	e1a00000 	nop			; (mov r0, r0)
     a70:	e1a00000 	nop			; (mov r0, r0)
     a74:	e24bd004 	sub	sp, fp, #4
     a78:	e8bd8800 	pop	{fp, pc}
     a7c:	00001184 	.word	0x00001184

00000a80 <printf>:
     a80:	e92d000e 	push	{r1, r2, r3}
     a84:	e92d4800 	push	{fp, lr}
     a88:	e28db004 	add	fp, sp, #4
     a8c:	e24dd024 	sub	sp, sp, #36	; 0x24
     a90:	e50b0024 	str	r0, [fp, #-36]	; 0xffffffdc
     a94:	e59f3228 	ldr	r3, [pc, #552]	; cc4 <printf+0x244>
     a98:	e3a02000 	mov	r2, #0
     a9c:	e5832000 	str	r2, [r3]
     aa0:	e3a03000 	mov	r3, #0
     aa4:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     aa8:	e28b3008 	add	r3, fp, #8
     aac:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     ab0:	e3a03000 	mov	r3, #0
     ab4:	e50b3010 	str	r3, [fp, #-16]
     ab8:	ea000074 	b	c90 <printf+0x210>
     abc:	e59b2004 	ldr	r2, [fp, #4]
     ac0:	e51b3010 	ldr	r3, [fp, #-16]
     ac4:	e0823003 	add	r3, r2, r3
     ac8:	e5d33000 	ldrb	r3, [r3]
     acc:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
     ad0:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     ad4:	e3530000 	cmp	r3, #0
     ad8:	1a00000b 	bne	b0c <printf+0x8c>
     adc:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     ae0:	e3530025 	cmp	r3, #37	; 0x25
     ae4:	1a000002 	bne	af4 <printf+0x74>
     ae8:	e3a03025 	mov	r3, #37	; 0x25
     aec:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     af0:	ea000063 	b	c84 <printf+0x204>
     af4:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     af8:	e6ef3073 	uxtb	r3, r3
     afc:	e1a01003 	mov	r1, r3
     b00:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b04:	ebffff7b 	bl	8f8 <putc>
     b08:	ea00005d 	b	c84 <printf+0x204>
     b0c:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     b10:	e3530025 	cmp	r3, #37	; 0x25
     b14:	1a00005a 	bne	c84 <printf+0x204>
     b18:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b1c:	e3530064 	cmp	r3, #100	; 0x64
     b20:	1a00000a 	bne	b50 <printf+0xd0>
     b24:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b28:	e5933000 	ldr	r3, [r3]
     b2c:	e1a01003 	mov	r1, r3
     b30:	e3a03001 	mov	r3, #1
     b34:	e3a0200a 	mov	r2, #10
     b38:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b3c:	ebffff81 	bl	948 <printint>
     b40:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b44:	e2833004 	add	r3, r3, #4
     b48:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     b4c:	ea00004a 	b	c7c <printf+0x1fc>
     b50:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b54:	e3530078 	cmp	r3, #120	; 0x78
     b58:	0a000002 	beq	b68 <printf+0xe8>
     b5c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b60:	e3530070 	cmp	r3, #112	; 0x70
     b64:	1a00000a 	bne	b94 <printf+0x114>
     b68:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b6c:	e5933000 	ldr	r3, [r3]
     b70:	e1a01003 	mov	r1, r3
     b74:	e3a03000 	mov	r3, #0
     b78:	e3a02010 	mov	r2, #16
     b7c:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b80:	ebffff70 	bl	948 <printint>
     b84:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b88:	e2833004 	add	r3, r3, #4
     b8c:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     b90:	ea000039 	b	c7c <printf+0x1fc>
     b94:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b98:	e3530073 	cmp	r3, #115	; 0x73
     b9c:	1a000018 	bne	c04 <printf+0x184>
     ba0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     ba4:	e5933000 	ldr	r3, [r3]
     ba8:	e50b300c 	str	r3, [fp, #-12]
     bac:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     bb0:	e2833004 	add	r3, r3, #4
     bb4:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     bb8:	e51b300c 	ldr	r3, [fp, #-12]
     bbc:	e3530000 	cmp	r3, #0
     bc0:	1a00000a 	bne	bf0 <printf+0x170>
     bc4:	e59f30fc 	ldr	r3, [pc, #252]	; cc8 <printf+0x248>
     bc8:	e50b300c 	str	r3, [fp, #-12]
     bcc:	ea000007 	b	bf0 <printf+0x170>
     bd0:	e51b300c 	ldr	r3, [fp, #-12]
     bd4:	e5d33000 	ldrb	r3, [r3]
     bd8:	e1a01003 	mov	r1, r3
     bdc:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     be0:	ebffff44 	bl	8f8 <putc>
     be4:	e51b300c 	ldr	r3, [fp, #-12]
     be8:	e2833001 	add	r3, r3, #1
     bec:	e50b300c 	str	r3, [fp, #-12]
     bf0:	e51b300c 	ldr	r3, [fp, #-12]
     bf4:	e5d33000 	ldrb	r3, [r3]
     bf8:	e3530000 	cmp	r3, #0
     bfc:	1afffff3 	bne	bd0 <printf+0x150>
     c00:	ea00001d 	b	c7c <printf+0x1fc>
     c04:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     c08:	e3530063 	cmp	r3, #99	; 0x63
     c0c:	1a000009 	bne	c38 <printf+0x1b8>
     c10:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     c14:	e5933000 	ldr	r3, [r3]
     c18:	e6ef3073 	uxtb	r3, r3
     c1c:	e1a01003 	mov	r1, r3
     c20:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     c24:	ebffff33 	bl	8f8 <putc>
     c28:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     c2c:	e2833004 	add	r3, r3, #4
     c30:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     c34:	ea000010 	b	c7c <printf+0x1fc>
     c38:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     c3c:	e3530025 	cmp	r3, #37	; 0x25
     c40:	1a000005 	bne	c5c <printf+0x1dc>
     c44:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     c48:	e6ef3073 	uxtb	r3, r3
     c4c:	e1a01003 	mov	r1, r3
     c50:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     c54:	ebffff27 	bl	8f8 <putc>
     c58:	ea000007 	b	c7c <printf+0x1fc>
     c5c:	e3a01025 	mov	r1, #37	; 0x25
     c60:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     c64:	ebffff23 	bl	8f8 <putc>
     c68:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     c6c:	e6ef3073 	uxtb	r3, r3
     c70:	e1a01003 	mov	r1, r3
     c74:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     c78:	ebffff1e 	bl	8f8 <putc>
     c7c:	e3a03000 	mov	r3, #0
     c80:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     c84:	e51b3010 	ldr	r3, [fp, #-16]
     c88:	e2833001 	add	r3, r3, #1
     c8c:	e50b3010 	str	r3, [fp, #-16]
     c90:	e59b2004 	ldr	r2, [fp, #4]
     c94:	e51b3010 	ldr	r3, [fp, #-16]
     c98:	e0823003 	add	r3, r2, r3
     c9c:	e5d33000 	ldrb	r3, [r3]
     ca0:	e3530000 	cmp	r3, #0
     ca4:	1affff84 	bne	abc <printf+0x3c>
     ca8:	e59f3014 	ldr	r3, [pc, #20]	; cc4 <printf+0x244>
     cac:	e5933000 	ldr	r3, [r3]
     cb0:	e1a00003 	mov	r0, r3
     cb4:	e24bd004 	sub	sp, fp, #4
     cb8:	e8bd4800 	pop	{fp, lr}
     cbc:	e28dd00c 	add	sp, sp, #12
     cc0:	e12fff1e 	bx	lr
     cc4:	00001398 	.word	0x00001398
     cc8:	0000117c 	.word	0x0000117c

00000ccc <free>:
     ccc:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     cd0:	e28db000 	add	fp, sp, #0
     cd4:	e24dd014 	sub	sp, sp, #20
     cd8:	e50b0010 	str	r0, [fp, #-16]
     cdc:	e51b3010 	ldr	r3, [fp, #-16]
     ce0:	e2433008 	sub	r3, r3, #8
     ce4:	e50b300c 	str	r3, [fp, #-12]
     ce8:	e59f3154 	ldr	r3, [pc, #340]	; e44 <free+0x178>
     cec:	e5933000 	ldr	r3, [r3]
     cf0:	e50b3008 	str	r3, [fp, #-8]
     cf4:	ea000010 	b	d3c <free+0x70>
     cf8:	e51b3008 	ldr	r3, [fp, #-8]
     cfc:	e5933000 	ldr	r3, [r3]
     d00:	e51b2008 	ldr	r2, [fp, #-8]
     d04:	e1520003 	cmp	r2, r3
     d08:	3a000008 	bcc	d30 <free+0x64>
     d0c:	e51b200c 	ldr	r2, [fp, #-12]
     d10:	e51b3008 	ldr	r3, [fp, #-8]
     d14:	e1520003 	cmp	r2, r3
     d18:	8a000010 	bhi	d60 <free+0x94>
     d1c:	e51b3008 	ldr	r3, [fp, #-8]
     d20:	e5933000 	ldr	r3, [r3]
     d24:	e51b200c 	ldr	r2, [fp, #-12]
     d28:	e1520003 	cmp	r2, r3
     d2c:	3a00000b 	bcc	d60 <free+0x94>
     d30:	e51b3008 	ldr	r3, [fp, #-8]
     d34:	e5933000 	ldr	r3, [r3]
     d38:	e50b3008 	str	r3, [fp, #-8]
     d3c:	e51b200c 	ldr	r2, [fp, #-12]
     d40:	e51b3008 	ldr	r3, [fp, #-8]
     d44:	e1520003 	cmp	r2, r3
     d48:	9affffea 	bls	cf8 <free+0x2c>
     d4c:	e51b3008 	ldr	r3, [fp, #-8]
     d50:	e5933000 	ldr	r3, [r3]
     d54:	e51b200c 	ldr	r2, [fp, #-12]
     d58:	e1520003 	cmp	r2, r3
     d5c:	2affffe5 	bcs	cf8 <free+0x2c>
     d60:	e51b300c 	ldr	r3, [fp, #-12]
     d64:	e5933004 	ldr	r3, [r3, #4]
     d68:	e1a03183 	lsl	r3, r3, #3
     d6c:	e51b200c 	ldr	r2, [fp, #-12]
     d70:	e0822003 	add	r2, r2, r3
     d74:	e51b3008 	ldr	r3, [fp, #-8]
     d78:	e5933000 	ldr	r3, [r3]
     d7c:	e1520003 	cmp	r2, r3
     d80:	1a00000d 	bne	dbc <free+0xf0>
     d84:	e51b300c 	ldr	r3, [fp, #-12]
     d88:	e5932004 	ldr	r2, [r3, #4]
     d8c:	e51b3008 	ldr	r3, [fp, #-8]
     d90:	e5933000 	ldr	r3, [r3]
     d94:	e5933004 	ldr	r3, [r3, #4]
     d98:	e0822003 	add	r2, r2, r3
     d9c:	e51b300c 	ldr	r3, [fp, #-12]
     da0:	e5832004 	str	r2, [r3, #4]
     da4:	e51b3008 	ldr	r3, [fp, #-8]
     da8:	e5933000 	ldr	r3, [r3]
     dac:	e5932000 	ldr	r2, [r3]
     db0:	e51b300c 	ldr	r3, [fp, #-12]
     db4:	e5832000 	str	r2, [r3]
     db8:	ea000003 	b	dcc <free+0x100>
     dbc:	e51b3008 	ldr	r3, [fp, #-8]
     dc0:	e5932000 	ldr	r2, [r3]
     dc4:	e51b300c 	ldr	r3, [fp, #-12]
     dc8:	e5832000 	str	r2, [r3]
     dcc:	e51b3008 	ldr	r3, [fp, #-8]
     dd0:	e5933004 	ldr	r3, [r3, #4]
     dd4:	e1a03183 	lsl	r3, r3, #3
     dd8:	e51b2008 	ldr	r2, [fp, #-8]
     ddc:	e0823003 	add	r3, r2, r3
     de0:	e51b200c 	ldr	r2, [fp, #-12]
     de4:	e1520003 	cmp	r2, r3
     de8:	1a00000b 	bne	e1c <free+0x150>
     dec:	e51b3008 	ldr	r3, [fp, #-8]
     df0:	e5932004 	ldr	r2, [r3, #4]
     df4:	e51b300c 	ldr	r3, [fp, #-12]
     df8:	e5933004 	ldr	r3, [r3, #4]
     dfc:	e0822003 	add	r2, r2, r3
     e00:	e51b3008 	ldr	r3, [fp, #-8]
     e04:	e5832004 	str	r2, [r3, #4]
     e08:	e51b300c 	ldr	r3, [fp, #-12]
     e0c:	e5932000 	ldr	r2, [r3]
     e10:	e51b3008 	ldr	r3, [fp, #-8]
     e14:	e5832000 	str	r2, [r3]
     e18:	ea000002 	b	e28 <free+0x15c>
     e1c:	e51b3008 	ldr	r3, [fp, #-8]
     e20:	e51b200c 	ldr	r2, [fp, #-12]
     e24:	e5832000 	str	r2, [r3]
     e28:	e59f2014 	ldr	r2, [pc, #20]	; e44 <free+0x178>
     e2c:	e51b3008 	ldr	r3, [fp, #-8]
     e30:	e5823000 	str	r3, [r2]
     e34:	e1a00000 	nop			; (mov r0, r0)
     e38:	e28bd000 	add	sp, fp, #0
     e3c:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     e40:	e12fff1e 	bx	lr
     e44:	000013a4 	.word	0x000013a4

00000e48 <morecore>:
     e48:	e92d4800 	push	{fp, lr}
     e4c:	e28db004 	add	fp, sp, #4
     e50:	e24dd010 	sub	sp, sp, #16
     e54:	e50b0010 	str	r0, [fp, #-16]
     e58:	e51b3010 	ldr	r3, [fp, #-16]
     e5c:	e3530a01 	cmp	r3, #4096	; 0x1000
     e60:	2a000001 	bcs	e6c <morecore+0x24>
     e64:	e3a03a01 	mov	r3, #4096	; 0x1000
     e68:	e50b3010 	str	r3, [fp, #-16]
     e6c:	e51b3010 	ldr	r3, [fp, #-16]
     e70:	e1a03183 	lsl	r3, r3, #3
     e74:	e1a00003 	mov	r0, r3
     e78:	ebfffe7a 	bl	868 <sbrk>
     e7c:	e50b0008 	str	r0, [fp, #-8]
     e80:	e51b3008 	ldr	r3, [fp, #-8]
     e84:	e3730001 	cmn	r3, #1
     e88:	1a000001 	bne	e94 <morecore+0x4c>
     e8c:	e3a03000 	mov	r3, #0
     e90:	ea00000a 	b	ec0 <morecore+0x78>
     e94:	e51b3008 	ldr	r3, [fp, #-8]
     e98:	e50b300c 	str	r3, [fp, #-12]
     e9c:	e51b300c 	ldr	r3, [fp, #-12]
     ea0:	e51b2010 	ldr	r2, [fp, #-16]
     ea4:	e5832004 	str	r2, [r3, #4]
     ea8:	e51b300c 	ldr	r3, [fp, #-12]
     eac:	e2833008 	add	r3, r3, #8
     eb0:	e1a00003 	mov	r0, r3
     eb4:	ebffff84 	bl	ccc <free>
     eb8:	e59f300c 	ldr	r3, [pc, #12]	; ecc <morecore+0x84>
     ebc:	e5933000 	ldr	r3, [r3]
     ec0:	e1a00003 	mov	r0, r3
     ec4:	e24bd004 	sub	sp, fp, #4
     ec8:	e8bd8800 	pop	{fp, pc}
     ecc:	000013a4 	.word	0x000013a4

00000ed0 <malloc>:
     ed0:	e92d4800 	push	{fp, lr}
     ed4:	e28db004 	add	fp, sp, #4
     ed8:	e24dd018 	sub	sp, sp, #24
     edc:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
     ee0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     ee4:	e2833007 	add	r3, r3, #7
     ee8:	e1a031a3 	lsr	r3, r3, #3
     eec:	e2833001 	add	r3, r3, #1
     ef0:	e50b3010 	str	r3, [fp, #-16]
     ef4:	e59f3134 	ldr	r3, [pc, #308]	; 1030 <malloc+0x160>
     ef8:	e5933000 	ldr	r3, [r3]
     efc:	e50b300c 	str	r3, [fp, #-12]
     f00:	e51b300c 	ldr	r3, [fp, #-12]
     f04:	e3530000 	cmp	r3, #0
     f08:	1a00000b 	bne	f3c <malloc+0x6c>
     f0c:	e59f3120 	ldr	r3, [pc, #288]	; 1034 <malloc+0x164>
     f10:	e50b300c 	str	r3, [fp, #-12]
     f14:	e59f2114 	ldr	r2, [pc, #276]	; 1030 <malloc+0x160>
     f18:	e51b300c 	ldr	r3, [fp, #-12]
     f1c:	e5823000 	str	r3, [r2]
     f20:	e59f3108 	ldr	r3, [pc, #264]	; 1030 <malloc+0x160>
     f24:	e5933000 	ldr	r3, [r3]
     f28:	e59f2104 	ldr	r2, [pc, #260]	; 1034 <malloc+0x164>
     f2c:	e5823000 	str	r3, [r2]
     f30:	e59f30fc 	ldr	r3, [pc, #252]	; 1034 <malloc+0x164>
     f34:	e3a02000 	mov	r2, #0
     f38:	e5832004 	str	r2, [r3, #4]
     f3c:	e51b300c 	ldr	r3, [fp, #-12]
     f40:	e5933000 	ldr	r3, [r3]
     f44:	e50b3008 	str	r3, [fp, #-8]
     f48:	e51b3008 	ldr	r3, [fp, #-8]
     f4c:	e5933004 	ldr	r3, [r3, #4]
     f50:	e51b2010 	ldr	r2, [fp, #-16]
     f54:	e1520003 	cmp	r2, r3
     f58:	8a00001e 	bhi	fd8 <malloc+0x108>
     f5c:	e51b3008 	ldr	r3, [fp, #-8]
     f60:	e5933004 	ldr	r3, [r3, #4]
     f64:	e51b2010 	ldr	r2, [fp, #-16]
     f68:	e1520003 	cmp	r2, r3
     f6c:	1a000004 	bne	f84 <malloc+0xb4>
     f70:	e51b3008 	ldr	r3, [fp, #-8]
     f74:	e5932000 	ldr	r2, [r3]
     f78:	e51b300c 	ldr	r3, [fp, #-12]
     f7c:	e5832000 	str	r2, [r3]
     f80:	ea00000e 	b	fc0 <malloc+0xf0>
     f84:	e51b3008 	ldr	r3, [fp, #-8]
     f88:	e5932004 	ldr	r2, [r3, #4]
     f8c:	e51b3010 	ldr	r3, [fp, #-16]
     f90:	e0422003 	sub	r2, r2, r3
     f94:	e51b3008 	ldr	r3, [fp, #-8]
     f98:	e5832004 	str	r2, [r3, #4]
     f9c:	e51b3008 	ldr	r3, [fp, #-8]
     fa0:	e5933004 	ldr	r3, [r3, #4]
     fa4:	e1a03183 	lsl	r3, r3, #3
     fa8:	e51b2008 	ldr	r2, [fp, #-8]
     fac:	e0823003 	add	r3, r2, r3
     fb0:	e50b3008 	str	r3, [fp, #-8]
     fb4:	e51b3008 	ldr	r3, [fp, #-8]
     fb8:	e51b2010 	ldr	r2, [fp, #-16]
     fbc:	e5832004 	str	r2, [r3, #4]
     fc0:	e59f2068 	ldr	r2, [pc, #104]	; 1030 <malloc+0x160>
     fc4:	e51b300c 	ldr	r3, [fp, #-12]
     fc8:	e5823000 	str	r3, [r2]
     fcc:	e51b3008 	ldr	r3, [fp, #-8]
     fd0:	e2833008 	add	r3, r3, #8
     fd4:	ea000012 	b	1024 <malloc+0x154>
     fd8:	e59f3050 	ldr	r3, [pc, #80]	; 1030 <malloc+0x160>
     fdc:	e5933000 	ldr	r3, [r3]
     fe0:	e51b2008 	ldr	r2, [fp, #-8]
     fe4:	e1520003 	cmp	r2, r3
     fe8:	1a000007 	bne	100c <malloc+0x13c>
     fec:	e51b0010 	ldr	r0, [fp, #-16]
     ff0:	ebffff94 	bl	e48 <morecore>
     ff4:	e50b0008 	str	r0, [fp, #-8]
     ff8:	e51b3008 	ldr	r3, [fp, #-8]
     ffc:	e3530000 	cmp	r3, #0
    1000:	1a000001 	bne	100c <malloc+0x13c>
    1004:	e3a03000 	mov	r3, #0
    1008:	ea000005 	b	1024 <malloc+0x154>
    100c:	e51b3008 	ldr	r3, [fp, #-8]
    1010:	e50b300c 	str	r3, [fp, #-12]
    1014:	e51b3008 	ldr	r3, [fp, #-8]
    1018:	e5933000 	ldr	r3, [r3]
    101c:	e50b3008 	str	r3, [fp, #-8]
    1020:	eaffffc8 	b	f48 <malloc+0x78>
    1024:	e1a00003 	mov	r0, r3
    1028:	e24bd004 	sub	sp, fp, #4
    102c:	e8bd8800 	pop	{fp, pc}
    1030:	000013a4 	.word	0x000013a4
    1034:	0000139c 	.word	0x0000139c

00001038 <__udivsi3>:
    1038:	e2512001 	subs	r2, r1, #1
    103c:	012fff1e 	bxeq	lr
    1040:	3a000036 	bcc	1120 <__udivsi3+0xe8>
    1044:	e1500001 	cmp	r0, r1
    1048:	9a000022 	bls	10d8 <__udivsi3+0xa0>
    104c:	e1110002 	tst	r1, r2
    1050:	0a000023 	beq	10e4 <__udivsi3+0xac>
    1054:	e311020e 	tst	r1, #-536870912	; 0xe0000000
    1058:	01a01181 	lsleq	r1, r1, #3
    105c:	03a03008 	moveq	r3, #8
    1060:	13a03001 	movne	r3, #1
    1064:	e3510201 	cmp	r1, #268435456	; 0x10000000
    1068:	31510000 	cmpcc	r1, r0
    106c:	31a01201 	lslcc	r1, r1, #4
    1070:	31a03203 	lslcc	r3, r3, #4
    1074:	3afffffa 	bcc	1064 <__udivsi3+0x2c>
    1078:	e3510102 	cmp	r1, #-2147483648	; 0x80000000
    107c:	31510000 	cmpcc	r1, r0
    1080:	31a01081 	lslcc	r1, r1, #1
    1084:	31a03083 	lslcc	r3, r3, #1
    1088:	3afffffa 	bcc	1078 <__udivsi3+0x40>
    108c:	e3a02000 	mov	r2, #0
    1090:	e1500001 	cmp	r0, r1
    1094:	20400001 	subcs	r0, r0, r1
    1098:	21822003 	orrcs	r2, r2, r3
    109c:	e15000a1 	cmp	r0, r1, lsr #1
    10a0:	204000a1 	subcs	r0, r0, r1, lsr #1
    10a4:	218220a3 	orrcs	r2, r2, r3, lsr #1
    10a8:	e1500121 	cmp	r0, r1, lsr #2
    10ac:	20400121 	subcs	r0, r0, r1, lsr #2
    10b0:	21822123 	orrcs	r2, r2, r3, lsr #2
    10b4:	e15001a1 	cmp	r0, r1, lsr #3
    10b8:	204001a1 	subcs	r0, r0, r1, lsr #3
    10bc:	218221a3 	orrcs	r2, r2, r3, lsr #3
    10c0:	e3500000 	cmp	r0, #0
    10c4:	11b03223 	lsrsne	r3, r3, #4
    10c8:	11a01221 	lsrne	r1, r1, #4
    10cc:	1affffef 	bne	1090 <__udivsi3+0x58>
    10d0:	e1a00002 	mov	r0, r2
    10d4:	e12fff1e 	bx	lr
    10d8:	03a00001 	moveq	r0, #1
    10dc:	13a00000 	movne	r0, #0
    10e0:	e12fff1e 	bx	lr
    10e4:	e3510801 	cmp	r1, #65536	; 0x10000
    10e8:	21a01821 	lsrcs	r1, r1, #16
    10ec:	23a02010 	movcs	r2, #16
    10f0:	33a02000 	movcc	r2, #0
    10f4:	e3510c01 	cmp	r1, #256	; 0x100
    10f8:	21a01421 	lsrcs	r1, r1, #8
    10fc:	22822008 	addcs	r2, r2, #8
    1100:	e3510010 	cmp	r1, #16
    1104:	21a01221 	lsrcs	r1, r1, #4
    1108:	22822004 	addcs	r2, r2, #4
    110c:	e3510004 	cmp	r1, #4
    1110:	82822003 	addhi	r2, r2, #3
    1114:	908220a1 	addls	r2, r2, r1, lsr #1
    1118:	e1a00230 	lsr	r0, r0, r2
    111c:	e12fff1e 	bx	lr
    1120:	e3500000 	cmp	r0, #0
    1124:	13e00000 	mvnne	r0, #0
    1128:	ea000007 	b	114c <__aeabi_idiv0>

0000112c <__aeabi_uidivmod>:
    112c:	e3510000 	cmp	r1, #0
    1130:	0afffffa 	beq	1120 <__udivsi3+0xe8>
    1134:	e92d4003 	push	{r0, r1, lr}
    1138:	ebffffbe 	bl	1038 <__udivsi3>
    113c:	e8bd4006 	pop	{r1, r2, lr}
    1140:	e0030092 	mul	r3, r2, r0
    1144:	e0411003 	sub	r1, r1, r3
    1148:	e12fff1e 	bx	lr

0000114c <__aeabi_idiv0>:
    114c:	e12fff1e 	bx	lr
