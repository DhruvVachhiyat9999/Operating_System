
_mkdir:     file format elf32-littlearm


Disassembly of section .text:

00000000 <main>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24dd010 	sub	sp, sp, #16
       c:	e50b0010 	str	r0, [fp, #-16]
      10:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
      14:	e51b3010 	ldr	r3, [fp, #-16]
      18:	e3530001 	cmp	r3, #1
      1c:	ca000003 	bgt	30 <main+0x30>
      20:	e59f1084 	ldr	r1, [pc, #132]	; ac <main+0xac>
      24:	e3a00002 	mov	r0, #2
      28:	eb000273 	bl	9fc <printf>
      2c:	eb000153 	bl	580 <exit>
      30:	e3a03001 	mov	r3, #1
      34:	e50b3008 	str	r3, [fp, #-8]
      38:	ea000016 	b	98 <main+0x98>
      3c:	e51b3008 	ldr	r3, [fp, #-8]
      40:	e1a03103 	lsl	r3, r3, #2
      44:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
      48:	e0823003 	add	r3, r2, r3
      4c:	e5933000 	ldr	r3, [r3]
      50:	e1a00003 	mov	r0, r3
      54:	eb0001be 	bl	754 <mkdir>
      58:	e1a03000 	mov	r3, r0
      5c:	e3530000 	cmp	r3, #0
      60:	aa000009 	bge	8c <main+0x8c>
      64:	e51b3008 	ldr	r3, [fp, #-8]
      68:	e1a03103 	lsl	r3, r3, #2
      6c:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
      70:	e0823003 	add	r3, r2, r3
      74:	e5933000 	ldr	r3, [r3]
      78:	e1a02003 	mov	r2, r3
      7c:	e59f102c 	ldr	r1, [pc, #44]	; b0 <main+0xb0>
      80:	e3a00002 	mov	r0, #2
      84:	eb00025c 	bl	9fc <printf>
      88:	ea000006 	b	a8 <main+0xa8>
      8c:	e51b3008 	ldr	r3, [fp, #-8]
      90:	e2833001 	add	r3, r3, #1
      94:	e50b3008 	str	r3, [fp, #-8]
      98:	e51b2008 	ldr	r2, [fp, #-8]
      9c:	e51b3010 	ldr	r3, [fp, #-16]
      a0:	e1520003 	cmp	r2, r3
      a4:	baffffe4 	blt	3c <main+0x3c>
      a8:	eb000134 	bl	580 <exit>
      ac:	000010cc 	.word	0x000010cc
      b0:	000010e4 	.word	0x000010e4

000000b4 <strcpy>:
      b4:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
      b8:	e28db000 	add	fp, sp, #0
      bc:	e24dd014 	sub	sp, sp, #20
      c0:	e50b0010 	str	r0, [fp, #-16]
      c4:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
      c8:	e51b3010 	ldr	r3, [fp, #-16]
      cc:	e50b3008 	str	r3, [fp, #-8]
      d0:	e1a00000 	nop			; (mov r0, r0)
      d4:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
      d8:	e2823001 	add	r3, r2, #1
      dc:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
      e0:	e51b3010 	ldr	r3, [fp, #-16]
      e4:	e2831001 	add	r1, r3, #1
      e8:	e50b1010 	str	r1, [fp, #-16]
      ec:	e5d22000 	ldrb	r2, [r2]
      f0:	e5c32000 	strb	r2, [r3]
      f4:	e5d33000 	ldrb	r3, [r3]
      f8:	e3530000 	cmp	r3, #0
      fc:	1afffff4 	bne	d4 <strcpy+0x20>
     100:	e51b3008 	ldr	r3, [fp, #-8]
     104:	e1a00003 	mov	r0, r3
     108:	e28bd000 	add	sp, fp, #0
     10c:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     110:	e12fff1e 	bx	lr

00000114 <strcmp>:
     114:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     118:	e28db000 	add	fp, sp, #0
     11c:	e24dd00c 	sub	sp, sp, #12
     120:	e50b0008 	str	r0, [fp, #-8]
     124:	e50b100c 	str	r1, [fp, #-12]
     128:	ea000005 	b	144 <strcmp+0x30>
     12c:	e51b3008 	ldr	r3, [fp, #-8]
     130:	e2833001 	add	r3, r3, #1
     134:	e50b3008 	str	r3, [fp, #-8]
     138:	e51b300c 	ldr	r3, [fp, #-12]
     13c:	e2833001 	add	r3, r3, #1
     140:	e50b300c 	str	r3, [fp, #-12]
     144:	e51b3008 	ldr	r3, [fp, #-8]
     148:	e5d33000 	ldrb	r3, [r3]
     14c:	e3530000 	cmp	r3, #0
     150:	0a000005 	beq	16c <strcmp+0x58>
     154:	e51b3008 	ldr	r3, [fp, #-8]
     158:	e5d32000 	ldrb	r2, [r3]
     15c:	e51b300c 	ldr	r3, [fp, #-12]
     160:	e5d33000 	ldrb	r3, [r3]
     164:	e1520003 	cmp	r2, r3
     168:	0affffef 	beq	12c <strcmp+0x18>
     16c:	e51b3008 	ldr	r3, [fp, #-8]
     170:	e5d33000 	ldrb	r3, [r3]
     174:	e1a02003 	mov	r2, r3
     178:	e51b300c 	ldr	r3, [fp, #-12]
     17c:	e5d33000 	ldrb	r3, [r3]
     180:	e0423003 	sub	r3, r2, r3
     184:	e1a00003 	mov	r0, r3
     188:	e28bd000 	add	sp, fp, #0
     18c:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     190:	e12fff1e 	bx	lr

00000194 <strncpy>:
     194:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     198:	e28db000 	add	fp, sp, #0
     19c:	e24dd01c 	sub	sp, sp, #28
     1a0:	e50b0010 	str	r0, [fp, #-16]
     1a4:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     1a8:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     1ac:	e51b3010 	ldr	r3, [fp, #-16]
     1b0:	e50b3008 	str	r3, [fp, #-8]
     1b4:	e1a00000 	nop			; (mov r0, r0)
     1b8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     1bc:	e2432001 	sub	r2, r3, #1
     1c0:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     1c4:	e3530000 	cmp	r3, #0
     1c8:	da00000a 	ble	1f8 <strncpy+0x64>
     1cc:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     1d0:	e2823001 	add	r3, r2, #1
     1d4:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     1d8:	e51b3010 	ldr	r3, [fp, #-16]
     1dc:	e2831001 	add	r1, r3, #1
     1e0:	e50b1010 	str	r1, [fp, #-16]
     1e4:	e5d22000 	ldrb	r2, [r2]
     1e8:	e5c32000 	strb	r2, [r3]
     1ec:	e5d33000 	ldrb	r3, [r3]
     1f0:	e3530000 	cmp	r3, #0
     1f4:	1affffef 	bne	1b8 <strncpy+0x24>
     1f8:	e51b3008 	ldr	r3, [fp, #-8]
     1fc:	e1a00003 	mov	r0, r3
     200:	e28bd000 	add	sp, fp, #0
     204:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     208:	e12fff1e 	bx	lr

0000020c <memset>:
     20c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     210:	e28db000 	add	fp, sp, #0
     214:	e24dd01c 	sub	sp, sp, #28
     218:	e50b0010 	str	r0, [fp, #-16]
     21c:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     220:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     224:	e51b3010 	ldr	r3, [fp, #-16]
     228:	e50b3008 	str	r3, [fp, #-8]
     22c:	ea000005 	b	248 <memset+0x3c>
     230:	e51b3008 	ldr	r3, [fp, #-8]
     234:	e2832001 	add	r2, r3, #1
     238:	e50b2008 	str	r2, [fp, #-8]
     23c:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     240:	e6ef2072 	uxtb	r2, r2
     244:	e5c32000 	strb	r2, [r3]
     248:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     24c:	e2432001 	sub	r2, r3, #1
     250:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     254:	e3530000 	cmp	r3, #0
     258:	1afffff4 	bne	230 <memset+0x24>
     25c:	e51b3010 	ldr	r3, [fp, #-16]
     260:	e1a00003 	mov	r0, r3
     264:	e28bd000 	add	sp, fp, #0
     268:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     26c:	e12fff1e 	bx	lr

00000270 <strchr>:
     270:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     274:	e28db000 	add	fp, sp, #0
     278:	e24dd00c 	sub	sp, sp, #12
     27c:	e50b0008 	str	r0, [fp, #-8]
     280:	e1a03001 	mov	r3, r1
     284:	e54b3009 	strb	r3, [fp, #-9]
     288:	ea000009 	b	2b4 <strchr+0x44>
     28c:	e51b3008 	ldr	r3, [fp, #-8]
     290:	e5d33000 	ldrb	r3, [r3]
     294:	e55b2009 	ldrb	r2, [fp, #-9]
     298:	e1520003 	cmp	r2, r3
     29c:	1a000001 	bne	2a8 <strchr+0x38>
     2a0:	e51b3008 	ldr	r3, [fp, #-8]
     2a4:	ea000007 	b	2c8 <strchr+0x58>
     2a8:	e51b3008 	ldr	r3, [fp, #-8]
     2ac:	e2833001 	add	r3, r3, #1
     2b0:	e50b3008 	str	r3, [fp, #-8]
     2b4:	e51b3008 	ldr	r3, [fp, #-8]
     2b8:	e5d33000 	ldrb	r3, [r3]
     2bc:	e3530000 	cmp	r3, #0
     2c0:	1afffff1 	bne	28c <strchr+0x1c>
     2c4:	e3a03000 	mov	r3, #0
     2c8:	e1a00003 	mov	r0, r3
     2cc:	e28bd000 	add	sp, fp, #0
     2d0:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     2d4:	e12fff1e 	bx	lr

000002d8 <atoi>:
     2d8:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     2dc:	e28db000 	add	fp, sp, #0
     2e0:	e24dd014 	sub	sp, sp, #20
     2e4:	e50b0010 	str	r0, [fp, #-16]
     2e8:	e3a03000 	mov	r3, #0
     2ec:	e50b3008 	str	r3, [fp, #-8]
     2f0:	e3a03001 	mov	r3, #1
     2f4:	e50b300c 	str	r3, [fp, #-12]
     2f8:	ea000002 	b	308 <atoi+0x30>
     2fc:	e51b3010 	ldr	r3, [fp, #-16]
     300:	e2833001 	add	r3, r3, #1
     304:	e50b3010 	str	r3, [fp, #-16]
     308:	e51b3010 	ldr	r3, [fp, #-16]
     30c:	e5d33000 	ldrb	r3, [r3]
     310:	e3530020 	cmp	r3, #32
     314:	0afffff8 	beq	2fc <atoi+0x24>
     318:	e51b3010 	ldr	r3, [fp, #-16]
     31c:	e5d33000 	ldrb	r3, [r3]
     320:	e3530009 	cmp	r3, #9
     324:	0afffff4 	beq	2fc <atoi+0x24>
     328:	e51b3010 	ldr	r3, [fp, #-16]
     32c:	e5d33000 	ldrb	r3, [r3]
     330:	e353002d 	cmp	r3, #45	; 0x2d
     334:	1a000013 	bne	388 <atoi+0xb0>
     338:	e3e03000 	mvn	r3, #0
     33c:	e50b300c 	str	r3, [fp, #-12]
     340:	e51b3010 	ldr	r3, [fp, #-16]
     344:	e2833001 	add	r3, r3, #1
     348:	e50b3010 	str	r3, [fp, #-16]
     34c:	ea00000d 	b	388 <atoi+0xb0>
     350:	e51b2008 	ldr	r2, [fp, #-8]
     354:	e1a03002 	mov	r3, r2
     358:	e1a03103 	lsl	r3, r3, #2
     35c:	e0833002 	add	r3, r3, r2
     360:	e1a03083 	lsl	r3, r3, #1
     364:	e1a02003 	mov	r2, r3
     368:	e51b3010 	ldr	r3, [fp, #-16]
     36c:	e5d33000 	ldrb	r3, [r3]
     370:	e2433030 	sub	r3, r3, #48	; 0x30
     374:	e0823003 	add	r3, r2, r3
     378:	e50b3008 	str	r3, [fp, #-8]
     37c:	e51b3010 	ldr	r3, [fp, #-16]
     380:	e2833001 	add	r3, r3, #1
     384:	e50b3010 	str	r3, [fp, #-16]
     388:	e51b3010 	ldr	r3, [fp, #-16]
     38c:	e5d33000 	ldrb	r3, [r3]
     390:	e353002f 	cmp	r3, #47	; 0x2f
     394:	9a000003 	bls	3a8 <atoi+0xd0>
     398:	e51b3010 	ldr	r3, [fp, #-16]
     39c:	e5d33000 	ldrb	r3, [r3]
     3a0:	e3530039 	cmp	r3, #57	; 0x39
     3a4:	9affffe9 	bls	350 <atoi+0x78>
     3a8:	e51b300c 	ldr	r3, [fp, #-12]
     3ac:	e51b2008 	ldr	r2, [fp, #-8]
     3b0:	e0030392 	mul	r3, r2, r3
     3b4:	e1a00003 	mov	r0, r3
     3b8:	e28bd000 	add	sp, fp, #0
     3bc:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     3c0:	e12fff1e 	bx	lr

000003c4 <strlen>:
     3c4:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     3c8:	e28db000 	add	fp, sp, #0
     3cc:	e24dd014 	sub	sp, sp, #20
     3d0:	e50b0010 	str	r0, [fp, #-16]
     3d4:	e3a03000 	mov	r3, #0
     3d8:	e50b3008 	str	r3, [fp, #-8]
     3dc:	ea000002 	b	3ec <strlen+0x28>
     3e0:	e51b3008 	ldr	r3, [fp, #-8]
     3e4:	e2833001 	add	r3, r3, #1
     3e8:	e50b3008 	str	r3, [fp, #-8]
     3ec:	e51b3008 	ldr	r3, [fp, #-8]
     3f0:	e51b2010 	ldr	r2, [fp, #-16]
     3f4:	e0823003 	add	r3, r2, r3
     3f8:	e5d33000 	ldrb	r3, [r3]
     3fc:	e3530000 	cmp	r3, #0
     400:	1afffff6 	bne	3e0 <strlen+0x1c>
     404:	e51b3008 	ldr	r3, [fp, #-8]
     408:	e1a00003 	mov	r0, r3
     40c:	e28bd000 	add	sp, fp, #0
     410:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     414:	e12fff1e 	bx	lr

00000418 <memmove>:
     418:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     41c:	e28db000 	add	fp, sp, #0
     420:	e24dd01c 	sub	sp, sp, #28
     424:	e50b0010 	str	r0, [fp, #-16]
     428:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     42c:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     430:	e51b3010 	ldr	r3, [fp, #-16]
     434:	e50b3008 	str	r3, [fp, #-8]
     438:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     43c:	e50b300c 	str	r3, [fp, #-12]
     440:	e51b200c 	ldr	r2, [fp, #-12]
     444:	e51b3008 	ldr	r3, [fp, #-8]
     448:	e1520003 	cmp	r2, r3
     44c:	2a000020 	bcs	4d4 <memmove+0xbc>
     450:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     454:	e51b200c 	ldr	r2, [fp, #-12]
     458:	e0823003 	add	r3, r2, r3
     45c:	e50b300c 	str	r3, [fp, #-12]
     460:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     464:	e51b2008 	ldr	r2, [fp, #-8]
     468:	e0823003 	add	r3, r2, r3
     46c:	e50b3008 	str	r3, [fp, #-8]
     470:	ea000009 	b	49c <memmove+0x84>
     474:	e51b300c 	ldr	r3, [fp, #-12]
     478:	e2433001 	sub	r3, r3, #1
     47c:	e50b300c 	str	r3, [fp, #-12]
     480:	e51b3008 	ldr	r3, [fp, #-8]
     484:	e2433001 	sub	r3, r3, #1
     488:	e50b3008 	str	r3, [fp, #-8]
     48c:	e51b300c 	ldr	r3, [fp, #-12]
     490:	e5d32000 	ldrb	r2, [r3]
     494:	e51b3008 	ldr	r3, [fp, #-8]
     498:	e5c32000 	strb	r2, [r3]
     49c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     4a0:	e2432001 	sub	r2, r3, #1
     4a4:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     4a8:	e3530000 	cmp	r3, #0
     4ac:	cafffff0 	bgt	474 <memmove+0x5c>
     4b0:	ea00000c 	b	4e8 <memmove+0xd0>
     4b4:	e51b200c 	ldr	r2, [fp, #-12]
     4b8:	e2823001 	add	r3, r2, #1
     4bc:	e50b300c 	str	r3, [fp, #-12]
     4c0:	e51b3008 	ldr	r3, [fp, #-8]
     4c4:	e2831001 	add	r1, r3, #1
     4c8:	e50b1008 	str	r1, [fp, #-8]
     4cc:	e5d22000 	ldrb	r2, [r2]
     4d0:	e5c32000 	strb	r2, [r3]
     4d4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     4d8:	e2432001 	sub	r2, r3, #1
     4dc:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     4e0:	e3530000 	cmp	r3, #0
     4e4:	cafffff2 	bgt	4b4 <memmove+0x9c>
     4e8:	e51b3010 	ldr	r3, [fp, #-16]
     4ec:	e1a00003 	mov	r0, r3
     4f0:	e28bd000 	add	sp, fp, #0
     4f4:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     4f8:	e12fff1e 	bx	lr

000004fc <stat>:
     4fc:	e92d4800 	push	{fp, lr}
     500:	e28db004 	add	fp, sp, #4
     504:	e24dd010 	sub	sp, sp, #16
     508:	e50b0010 	str	r0, [fp, #-16]
     50c:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     510:	e3a01000 	mov	r1, #0
     514:	e51b0010 	ldr	r0, [fp, #-16]
     518:	eb000060 	bl	6a0 <open>
     51c:	e50b0008 	str	r0, [fp, #-8]
     520:	e51b3008 	ldr	r3, [fp, #-8]
     524:	e3530000 	cmp	r3, #0
     528:	aa000001 	bge	534 <stat+0x38>
     52c:	e3e03000 	mvn	r3, #0
     530:	ea000006 	b	550 <stat+0x54>
     534:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
     538:	e51b0008 	ldr	r0, [fp, #-8]
     53c:	eb000072 	bl	70c <fstat>
     540:	e50b000c 	str	r0, [fp, #-12]
     544:	e51b0008 	ldr	r0, [fp, #-8]
     548:	eb000039 	bl	634 <close>
     54c:	e51b300c 	ldr	r3, [fp, #-12]
     550:	e1a00003 	mov	r0, r3
     554:	e24bd004 	sub	sp, fp, #4
     558:	e8bd8800 	pop	{fp, pc}

0000055c <fork>:
     55c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     560:	e1a04003 	mov	r4, r3
     564:	e1a03002 	mov	r3, r2
     568:	e1a02001 	mov	r2, r1
     56c:	e1a01000 	mov	r1, r0
     570:	e3a00001 	mov	r0, #1
     574:	ef000000 	svc	0x00000000
     578:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     57c:	e12fff1e 	bx	lr

00000580 <exit>:
     580:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     584:	e1a04003 	mov	r4, r3
     588:	e1a03002 	mov	r3, r2
     58c:	e1a02001 	mov	r2, r1
     590:	e1a01000 	mov	r1, r0
     594:	e3a00002 	mov	r0, #2
     598:	ef000000 	svc	0x00000000
     59c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     5a0:	e12fff1e 	bx	lr

000005a4 <wait>:
     5a4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     5a8:	e1a04003 	mov	r4, r3
     5ac:	e1a03002 	mov	r3, r2
     5b0:	e1a02001 	mov	r2, r1
     5b4:	e1a01000 	mov	r1, r0
     5b8:	e3a00003 	mov	r0, #3
     5bc:	ef000000 	svc	0x00000000
     5c0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     5c4:	e12fff1e 	bx	lr

000005c8 <pipe>:
     5c8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     5cc:	e1a04003 	mov	r4, r3
     5d0:	e1a03002 	mov	r3, r2
     5d4:	e1a02001 	mov	r2, r1
     5d8:	e1a01000 	mov	r1, r0
     5dc:	e3a00004 	mov	r0, #4
     5e0:	ef000000 	svc	0x00000000
     5e4:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     5e8:	e12fff1e 	bx	lr

000005ec <read>:
     5ec:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     5f0:	e1a04003 	mov	r4, r3
     5f4:	e1a03002 	mov	r3, r2
     5f8:	e1a02001 	mov	r2, r1
     5fc:	e1a01000 	mov	r1, r0
     600:	e3a00005 	mov	r0, #5
     604:	ef000000 	svc	0x00000000
     608:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     60c:	e12fff1e 	bx	lr

00000610 <write>:
     610:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     614:	e1a04003 	mov	r4, r3
     618:	e1a03002 	mov	r3, r2
     61c:	e1a02001 	mov	r2, r1
     620:	e1a01000 	mov	r1, r0
     624:	e3a00010 	mov	r0, #16
     628:	ef000000 	svc	0x00000000
     62c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     630:	e12fff1e 	bx	lr

00000634 <close>:
     634:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     638:	e1a04003 	mov	r4, r3
     63c:	e1a03002 	mov	r3, r2
     640:	e1a02001 	mov	r2, r1
     644:	e1a01000 	mov	r1, r0
     648:	e3a00015 	mov	r0, #21
     64c:	ef000000 	svc	0x00000000
     650:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     654:	e12fff1e 	bx	lr

00000658 <kill>:
     658:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     65c:	e1a04003 	mov	r4, r3
     660:	e1a03002 	mov	r3, r2
     664:	e1a02001 	mov	r2, r1
     668:	e1a01000 	mov	r1, r0
     66c:	e3a00006 	mov	r0, #6
     670:	ef000000 	svc	0x00000000
     674:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     678:	e12fff1e 	bx	lr

0000067c <exec>:
     67c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     680:	e1a04003 	mov	r4, r3
     684:	e1a03002 	mov	r3, r2
     688:	e1a02001 	mov	r2, r1
     68c:	e1a01000 	mov	r1, r0
     690:	e3a00007 	mov	r0, #7
     694:	ef000000 	svc	0x00000000
     698:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     69c:	e12fff1e 	bx	lr

000006a0 <open>:
     6a0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6a4:	e1a04003 	mov	r4, r3
     6a8:	e1a03002 	mov	r3, r2
     6ac:	e1a02001 	mov	r2, r1
     6b0:	e1a01000 	mov	r1, r0
     6b4:	e3a0000f 	mov	r0, #15
     6b8:	ef000000 	svc	0x00000000
     6bc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     6c0:	e12fff1e 	bx	lr

000006c4 <mknod>:
     6c4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6c8:	e1a04003 	mov	r4, r3
     6cc:	e1a03002 	mov	r3, r2
     6d0:	e1a02001 	mov	r2, r1
     6d4:	e1a01000 	mov	r1, r0
     6d8:	e3a00011 	mov	r0, #17
     6dc:	ef000000 	svc	0x00000000
     6e0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     6e4:	e12fff1e 	bx	lr

000006e8 <unlink>:
     6e8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6ec:	e1a04003 	mov	r4, r3
     6f0:	e1a03002 	mov	r3, r2
     6f4:	e1a02001 	mov	r2, r1
     6f8:	e1a01000 	mov	r1, r0
     6fc:	e3a00012 	mov	r0, #18
     700:	ef000000 	svc	0x00000000
     704:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     708:	e12fff1e 	bx	lr

0000070c <fstat>:
     70c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     710:	e1a04003 	mov	r4, r3
     714:	e1a03002 	mov	r3, r2
     718:	e1a02001 	mov	r2, r1
     71c:	e1a01000 	mov	r1, r0
     720:	e3a00008 	mov	r0, #8
     724:	ef000000 	svc	0x00000000
     728:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     72c:	e12fff1e 	bx	lr

00000730 <link>:
     730:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     734:	e1a04003 	mov	r4, r3
     738:	e1a03002 	mov	r3, r2
     73c:	e1a02001 	mov	r2, r1
     740:	e1a01000 	mov	r1, r0
     744:	e3a00013 	mov	r0, #19
     748:	ef000000 	svc	0x00000000
     74c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     750:	e12fff1e 	bx	lr

00000754 <mkdir>:
     754:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     758:	e1a04003 	mov	r4, r3
     75c:	e1a03002 	mov	r3, r2
     760:	e1a02001 	mov	r2, r1
     764:	e1a01000 	mov	r1, r0
     768:	e3a00014 	mov	r0, #20
     76c:	ef000000 	svc	0x00000000
     770:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     774:	e12fff1e 	bx	lr

00000778 <chdir>:
     778:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     77c:	e1a04003 	mov	r4, r3
     780:	e1a03002 	mov	r3, r2
     784:	e1a02001 	mov	r2, r1
     788:	e1a01000 	mov	r1, r0
     78c:	e3a00009 	mov	r0, #9
     790:	ef000000 	svc	0x00000000
     794:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     798:	e12fff1e 	bx	lr

0000079c <dup>:
     79c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7a0:	e1a04003 	mov	r4, r3
     7a4:	e1a03002 	mov	r3, r2
     7a8:	e1a02001 	mov	r2, r1
     7ac:	e1a01000 	mov	r1, r0
     7b0:	e3a0000a 	mov	r0, #10
     7b4:	ef000000 	svc	0x00000000
     7b8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7bc:	e12fff1e 	bx	lr

000007c0 <getpid>:
     7c0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7c4:	e1a04003 	mov	r4, r3
     7c8:	e1a03002 	mov	r3, r2
     7cc:	e1a02001 	mov	r2, r1
     7d0:	e1a01000 	mov	r1, r0
     7d4:	e3a0000b 	mov	r0, #11
     7d8:	ef000000 	svc	0x00000000
     7dc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7e0:	e12fff1e 	bx	lr

000007e4 <sbrk>:
     7e4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7e8:	e1a04003 	mov	r4, r3
     7ec:	e1a03002 	mov	r3, r2
     7f0:	e1a02001 	mov	r2, r1
     7f4:	e1a01000 	mov	r1, r0
     7f8:	e3a0000c 	mov	r0, #12
     7fc:	ef000000 	svc	0x00000000
     800:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     804:	e12fff1e 	bx	lr

00000808 <sleep>:
     808:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     80c:	e1a04003 	mov	r4, r3
     810:	e1a03002 	mov	r3, r2
     814:	e1a02001 	mov	r2, r1
     818:	e1a01000 	mov	r1, r0
     81c:	e3a0000d 	mov	r0, #13
     820:	ef000000 	svc	0x00000000
     824:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     828:	e12fff1e 	bx	lr

0000082c <uptime>:
     82c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     830:	e1a04003 	mov	r4, r3
     834:	e1a03002 	mov	r3, r2
     838:	e1a02001 	mov	r2, r1
     83c:	e1a01000 	mov	r1, r0
     840:	e3a0000e 	mov	r0, #14
     844:	ef000000 	svc	0x00000000
     848:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     84c:	e12fff1e 	bx	lr

00000850 <ps>:
     850:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     854:	e1a04003 	mov	r4, r3
     858:	e1a03002 	mov	r3, r2
     85c:	e1a02001 	mov	r2, r1
     860:	e1a01000 	mov	r1, r0
     864:	e3a00016 	mov	r0, #22
     868:	ef000000 	svc	0x00000000
     86c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     870:	e12fff1e 	bx	lr

00000874 <putc>:
     874:	e92d4800 	push	{fp, lr}
     878:	e28db004 	add	fp, sp, #4
     87c:	e24dd008 	sub	sp, sp, #8
     880:	e50b0008 	str	r0, [fp, #-8]
     884:	e1a03001 	mov	r3, r1
     888:	e54b3009 	strb	r3, [fp, #-9]
     88c:	e24b3009 	sub	r3, fp, #9
     890:	e3a02001 	mov	r2, #1
     894:	e1a01003 	mov	r1, r3
     898:	e51b0008 	ldr	r0, [fp, #-8]
     89c:	ebffff5b 	bl	610 <write>
     8a0:	e59f3018 	ldr	r3, [pc, #24]	; 8c0 <putc+0x4c>
     8a4:	e5933000 	ldr	r3, [r3]
     8a8:	e2833001 	add	r3, r3, #1
     8ac:	e59f200c 	ldr	r2, [pc, #12]	; 8c0 <putc+0x4c>
     8b0:	e5823000 	str	r3, [r2]
     8b4:	e1a00000 	nop			; (mov r0, r0)
     8b8:	e24bd004 	sub	sp, fp, #4
     8bc:	e8bd8800 	pop	{fp, pc}
     8c0:	0000111c 	.word	0x0000111c

000008c4 <printint>:
     8c4:	e92d4800 	push	{fp, lr}
     8c8:	e28db004 	add	fp, sp, #4
     8cc:	e24dd030 	sub	sp, sp, #48	; 0x30
     8d0:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
     8d4:	e50b102c 	str	r1, [fp, #-44]	; 0xffffffd4
     8d8:	e50b2030 	str	r2, [fp, #-48]	; 0xffffffd0
     8dc:	e50b3034 	str	r3, [fp, #-52]	; 0xffffffcc
     8e0:	e3a03000 	mov	r3, #0
     8e4:	e50b300c 	str	r3, [fp, #-12]
     8e8:	e51b3034 	ldr	r3, [fp, #-52]	; 0xffffffcc
     8ec:	e3530000 	cmp	r3, #0
     8f0:	0a000008 	beq	918 <printint+0x54>
     8f4:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     8f8:	e3530000 	cmp	r3, #0
     8fc:	aa000005 	bge	918 <printint+0x54>
     900:	e3a03001 	mov	r3, #1
     904:	e50b300c 	str	r3, [fp, #-12]
     908:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     90c:	e2633000 	rsb	r3, r3, #0
     910:	e50b3010 	str	r3, [fp, #-16]
     914:	ea000001 	b	920 <printint+0x5c>
     918:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     91c:	e50b3010 	str	r3, [fp, #-16]
     920:	e3a03000 	mov	r3, #0
     924:	e50b3008 	str	r3, [fp, #-8]
     928:	e51b2030 	ldr	r2, [fp, #-48]	; 0xffffffd0
     92c:	e51b3010 	ldr	r3, [fp, #-16]
     930:	e1a01002 	mov	r1, r2
     934:	e1a00003 	mov	r0, r3
     938:	eb0001da 	bl	10a8 <__aeabi_uidivmod>
     93c:	e1a03001 	mov	r3, r1
     940:	e1a01003 	mov	r1, r3
     944:	e51b3008 	ldr	r3, [fp, #-8]
     948:	e2832001 	add	r2, r3, #1
     94c:	e50b2008 	str	r2, [fp, #-8]
     950:	e59f20a0 	ldr	r2, [pc, #160]	; 9f8 <printint+0x134>
     954:	e7d22001 	ldrb	r2, [r2, r1]
     958:	e2433004 	sub	r3, r3, #4
     95c:	e083300b 	add	r3, r3, fp
     960:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     964:	e51b3030 	ldr	r3, [fp, #-48]	; 0xffffffd0
     968:	e1a01003 	mov	r1, r3
     96c:	e51b0010 	ldr	r0, [fp, #-16]
     970:	eb00018f 	bl	fb4 <__udivsi3>
     974:	e1a03000 	mov	r3, r0
     978:	e50b3010 	str	r3, [fp, #-16]
     97c:	e51b3010 	ldr	r3, [fp, #-16]
     980:	e3530000 	cmp	r3, #0
     984:	1affffe7 	bne	928 <printint+0x64>
     988:	e51b300c 	ldr	r3, [fp, #-12]
     98c:	e3530000 	cmp	r3, #0
     990:	0a00000e 	beq	9d0 <printint+0x10c>
     994:	e51b3008 	ldr	r3, [fp, #-8]
     998:	e2832001 	add	r2, r3, #1
     99c:	e50b2008 	str	r2, [fp, #-8]
     9a0:	e2433004 	sub	r3, r3, #4
     9a4:	e083300b 	add	r3, r3, fp
     9a8:	e3a0202d 	mov	r2, #45	; 0x2d
     9ac:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     9b0:	ea000006 	b	9d0 <printint+0x10c>
     9b4:	e24b2020 	sub	r2, fp, #32
     9b8:	e51b3008 	ldr	r3, [fp, #-8]
     9bc:	e0823003 	add	r3, r2, r3
     9c0:	e5d33000 	ldrb	r3, [r3]
     9c4:	e1a01003 	mov	r1, r3
     9c8:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
     9cc:	ebffffa8 	bl	874 <putc>
     9d0:	e51b3008 	ldr	r3, [fp, #-8]
     9d4:	e2433001 	sub	r3, r3, #1
     9d8:	e50b3008 	str	r3, [fp, #-8]
     9dc:	e51b3008 	ldr	r3, [fp, #-8]
     9e0:	e3530000 	cmp	r3, #0
     9e4:	aafffff2 	bge	9b4 <printint+0xf0>
     9e8:	e1a00000 	nop			; (mov r0, r0)
     9ec:	e1a00000 	nop			; (mov r0, r0)
     9f0:	e24bd004 	sub	sp, fp, #4
     9f4:	e8bd8800 	pop	{fp, pc}
     9f8:	00001108 	.word	0x00001108

000009fc <printf>:
     9fc:	e92d000e 	push	{r1, r2, r3}
     a00:	e92d4800 	push	{fp, lr}
     a04:	e28db004 	add	fp, sp, #4
     a08:	e24dd024 	sub	sp, sp, #36	; 0x24
     a0c:	e50b0024 	str	r0, [fp, #-36]	; 0xffffffdc
     a10:	e59f3228 	ldr	r3, [pc, #552]	; c40 <printf+0x244>
     a14:	e3a02000 	mov	r2, #0
     a18:	e5832000 	str	r2, [r3]
     a1c:	e3a03000 	mov	r3, #0
     a20:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     a24:	e28b3008 	add	r3, fp, #8
     a28:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     a2c:	e3a03000 	mov	r3, #0
     a30:	e50b3010 	str	r3, [fp, #-16]
     a34:	ea000074 	b	c0c <printf+0x210>
     a38:	e59b2004 	ldr	r2, [fp, #4]
     a3c:	e51b3010 	ldr	r3, [fp, #-16]
     a40:	e0823003 	add	r3, r2, r3
     a44:	e5d33000 	ldrb	r3, [r3]
     a48:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
     a4c:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     a50:	e3530000 	cmp	r3, #0
     a54:	1a00000b 	bne	a88 <printf+0x8c>
     a58:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     a5c:	e3530025 	cmp	r3, #37	; 0x25
     a60:	1a000002 	bne	a70 <printf+0x74>
     a64:	e3a03025 	mov	r3, #37	; 0x25
     a68:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     a6c:	ea000063 	b	c00 <printf+0x204>
     a70:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     a74:	e6ef3073 	uxtb	r3, r3
     a78:	e1a01003 	mov	r1, r3
     a7c:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     a80:	ebffff7b 	bl	874 <putc>
     a84:	ea00005d 	b	c00 <printf+0x204>
     a88:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     a8c:	e3530025 	cmp	r3, #37	; 0x25
     a90:	1a00005a 	bne	c00 <printf+0x204>
     a94:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     a98:	e3530064 	cmp	r3, #100	; 0x64
     a9c:	1a00000a 	bne	acc <printf+0xd0>
     aa0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     aa4:	e5933000 	ldr	r3, [r3]
     aa8:	e1a01003 	mov	r1, r3
     aac:	e3a03001 	mov	r3, #1
     ab0:	e3a0200a 	mov	r2, #10
     ab4:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     ab8:	ebffff81 	bl	8c4 <printint>
     abc:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     ac0:	e2833004 	add	r3, r3, #4
     ac4:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     ac8:	ea00004a 	b	bf8 <printf+0x1fc>
     acc:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     ad0:	e3530078 	cmp	r3, #120	; 0x78
     ad4:	0a000002 	beq	ae4 <printf+0xe8>
     ad8:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     adc:	e3530070 	cmp	r3, #112	; 0x70
     ae0:	1a00000a 	bne	b10 <printf+0x114>
     ae4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     ae8:	e5933000 	ldr	r3, [r3]
     aec:	e1a01003 	mov	r1, r3
     af0:	e3a03000 	mov	r3, #0
     af4:	e3a02010 	mov	r2, #16
     af8:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     afc:	ebffff70 	bl	8c4 <printint>
     b00:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b04:	e2833004 	add	r3, r3, #4
     b08:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     b0c:	ea000039 	b	bf8 <printf+0x1fc>
     b10:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b14:	e3530073 	cmp	r3, #115	; 0x73
     b18:	1a000018 	bne	b80 <printf+0x184>
     b1c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b20:	e5933000 	ldr	r3, [r3]
     b24:	e50b300c 	str	r3, [fp, #-12]
     b28:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b2c:	e2833004 	add	r3, r3, #4
     b30:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     b34:	e51b300c 	ldr	r3, [fp, #-12]
     b38:	e3530000 	cmp	r3, #0
     b3c:	1a00000a 	bne	b6c <printf+0x170>
     b40:	e59f30fc 	ldr	r3, [pc, #252]	; c44 <printf+0x248>
     b44:	e50b300c 	str	r3, [fp, #-12]
     b48:	ea000007 	b	b6c <printf+0x170>
     b4c:	e51b300c 	ldr	r3, [fp, #-12]
     b50:	e5d33000 	ldrb	r3, [r3]
     b54:	e1a01003 	mov	r1, r3
     b58:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b5c:	ebffff44 	bl	874 <putc>
     b60:	e51b300c 	ldr	r3, [fp, #-12]
     b64:	e2833001 	add	r3, r3, #1
     b68:	e50b300c 	str	r3, [fp, #-12]
     b6c:	e51b300c 	ldr	r3, [fp, #-12]
     b70:	e5d33000 	ldrb	r3, [r3]
     b74:	e3530000 	cmp	r3, #0
     b78:	1afffff3 	bne	b4c <printf+0x150>
     b7c:	ea00001d 	b	bf8 <printf+0x1fc>
     b80:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b84:	e3530063 	cmp	r3, #99	; 0x63
     b88:	1a000009 	bne	bb4 <printf+0x1b8>
     b8c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b90:	e5933000 	ldr	r3, [r3]
     b94:	e6ef3073 	uxtb	r3, r3
     b98:	e1a01003 	mov	r1, r3
     b9c:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     ba0:	ebffff33 	bl	874 <putc>
     ba4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     ba8:	e2833004 	add	r3, r3, #4
     bac:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     bb0:	ea000010 	b	bf8 <printf+0x1fc>
     bb4:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     bb8:	e3530025 	cmp	r3, #37	; 0x25
     bbc:	1a000005 	bne	bd8 <printf+0x1dc>
     bc0:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     bc4:	e6ef3073 	uxtb	r3, r3
     bc8:	e1a01003 	mov	r1, r3
     bcc:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     bd0:	ebffff27 	bl	874 <putc>
     bd4:	ea000007 	b	bf8 <printf+0x1fc>
     bd8:	e3a01025 	mov	r1, #37	; 0x25
     bdc:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     be0:	ebffff23 	bl	874 <putc>
     be4:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     be8:	e6ef3073 	uxtb	r3, r3
     bec:	e1a01003 	mov	r1, r3
     bf0:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     bf4:	ebffff1e 	bl	874 <putc>
     bf8:	e3a03000 	mov	r3, #0
     bfc:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     c00:	e51b3010 	ldr	r3, [fp, #-16]
     c04:	e2833001 	add	r3, r3, #1
     c08:	e50b3010 	str	r3, [fp, #-16]
     c0c:	e59b2004 	ldr	r2, [fp, #4]
     c10:	e51b3010 	ldr	r3, [fp, #-16]
     c14:	e0823003 	add	r3, r2, r3
     c18:	e5d33000 	ldrb	r3, [r3]
     c1c:	e3530000 	cmp	r3, #0
     c20:	1affff84 	bne	a38 <printf+0x3c>
     c24:	e59f3014 	ldr	r3, [pc, #20]	; c40 <printf+0x244>
     c28:	e5933000 	ldr	r3, [r3]
     c2c:	e1a00003 	mov	r0, r3
     c30:	e24bd004 	sub	sp, fp, #4
     c34:	e8bd4800 	pop	{fp, lr}
     c38:	e28dd00c 	add	sp, sp, #12
     c3c:	e12fff1e 	bx	lr
     c40:	0000111c 	.word	0x0000111c
     c44:	00001100 	.word	0x00001100

00000c48 <free>:
     c48:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     c4c:	e28db000 	add	fp, sp, #0
     c50:	e24dd014 	sub	sp, sp, #20
     c54:	e50b0010 	str	r0, [fp, #-16]
     c58:	e51b3010 	ldr	r3, [fp, #-16]
     c5c:	e2433008 	sub	r3, r3, #8
     c60:	e50b300c 	str	r3, [fp, #-12]
     c64:	e59f3154 	ldr	r3, [pc, #340]	; dc0 <free+0x178>
     c68:	e5933000 	ldr	r3, [r3]
     c6c:	e50b3008 	str	r3, [fp, #-8]
     c70:	ea000010 	b	cb8 <free+0x70>
     c74:	e51b3008 	ldr	r3, [fp, #-8]
     c78:	e5933000 	ldr	r3, [r3]
     c7c:	e51b2008 	ldr	r2, [fp, #-8]
     c80:	e1520003 	cmp	r2, r3
     c84:	3a000008 	bcc	cac <free+0x64>
     c88:	e51b200c 	ldr	r2, [fp, #-12]
     c8c:	e51b3008 	ldr	r3, [fp, #-8]
     c90:	e1520003 	cmp	r2, r3
     c94:	8a000010 	bhi	cdc <free+0x94>
     c98:	e51b3008 	ldr	r3, [fp, #-8]
     c9c:	e5933000 	ldr	r3, [r3]
     ca0:	e51b200c 	ldr	r2, [fp, #-12]
     ca4:	e1520003 	cmp	r2, r3
     ca8:	3a00000b 	bcc	cdc <free+0x94>
     cac:	e51b3008 	ldr	r3, [fp, #-8]
     cb0:	e5933000 	ldr	r3, [r3]
     cb4:	e50b3008 	str	r3, [fp, #-8]
     cb8:	e51b200c 	ldr	r2, [fp, #-12]
     cbc:	e51b3008 	ldr	r3, [fp, #-8]
     cc0:	e1520003 	cmp	r2, r3
     cc4:	9affffea 	bls	c74 <free+0x2c>
     cc8:	e51b3008 	ldr	r3, [fp, #-8]
     ccc:	e5933000 	ldr	r3, [r3]
     cd0:	e51b200c 	ldr	r2, [fp, #-12]
     cd4:	e1520003 	cmp	r2, r3
     cd8:	2affffe5 	bcs	c74 <free+0x2c>
     cdc:	e51b300c 	ldr	r3, [fp, #-12]
     ce0:	e5933004 	ldr	r3, [r3, #4]
     ce4:	e1a03183 	lsl	r3, r3, #3
     ce8:	e51b200c 	ldr	r2, [fp, #-12]
     cec:	e0822003 	add	r2, r2, r3
     cf0:	e51b3008 	ldr	r3, [fp, #-8]
     cf4:	e5933000 	ldr	r3, [r3]
     cf8:	e1520003 	cmp	r2, r3
     cfc:	1a00000d 	bne	d38 <free+0xf0>
     d00:	e51b300c 	ldr	r3, [fp, #-12]
     d04:	e5932004 	ldr	r2, [r3, #4]
     d08:	e51b3008 	ldr	r3, [fp, #-8]
     d0c:	e5933000 	ldr	r3, [r3]
     d10:	e5933004 	ldr	r3, [r3, #4]
     d14:	e0822003 	add	r2, r2, r3
     d18:	e51b300c 	ldr	r3, [fp, #-12]
     d1c:	e5832004 	str	r2, [r3, #4]
     d20:	e51b3008 	ldr	r3, [fp, #-8]
     d24:	e5933000 	ldr	r3, [r3]
     d28:	e5932000 	ldr	r2, [r3]
     d2c:	e51b300c 	ldr	r3, [fp, #-12]
     d30:	e5832000 	str	r2, [r3]
     d34:	ea000003 	b	d48 <free+0x100>
     d38:	e51b3008 	ldr	r3, [fp, #-8]
     d3c:	e5932000 	ldr	r2, [r3]
     d40:	e51b300c 	ldr	r3, [fp, #-12]
     d44:	e5832000 	str	r2, [r3]
     d48:	e51b3008 	ldr	r3, [fp, #-8]
     d4c:	e5933004 	ldr	r3, [r3, #4]
     d50:	e1a03183 	lsl	r3, r3, #3
     d54:	e51b2008 	ldr	r2, [fp, #-8]
     d58:	e0823003 	add	r3, r2, r3
     d5c:	e51b200c 	ldr	r2, [fp, #-12]
     d60:	e1520003 	cmp	r2, r3
     d64:	1a00000b 	bne	d98 <free+0x150>
     d68:	e51b3008 	ldr	r3, [fp, #-8]
     d6c:	e5932004 	ldr	r2, [r3, #4]
     d70:	e51b300c 	ldr	r3, [fp, #-12]
     d74:	e5933004 	ldr	r3, [r3, #4]
     d78:	e0822003 	add	r2, r2, r3
     d7c:	e51b3008 	ldr	r3, [fp, #-8]
     d80:	e5832004 	str	r2, [r3, #4]
     d84:	e51b300c 	ldr	r3, [fp, #-12]
     d88:	e5932000 	ldr	r2, [r3]
     d8c:	e51b3008 	ldr	r3, [fp, #-8]
     d90:	e5832000 	str	r2, [r3]
     d94:	ea000002 	b	da4 <free+0x15c>
     d98:	e51b3008 	ldr	r3, [fp, #-8]
     d9c:	e51b200c 	ldr	r2, [fp, #-12]
     da0:	e5832000 	str	r2, [r3]
     da4:	e59f2014 	ldr	r2, [pc, #20]	; dc0 <free+0x178>
     da8:	e51b3008 	ldr	r3, [fp, #-8]
     dac:	e5823000 	str	r3, [r2]
     db0:	e1a00000 	nop			; (mov r0, r0)
     db4:	e28bd000 	add	sp, fp, #0
     db8:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     dbc:	e12fff1e 	bx	lr
     dc0:	00001128 	.word	0x00001128

00000dc4 <morecore>:
     dc4:	e92d4800 	push	{fp, lr}
     dc8:	e28db004 	add	fp, sp, #4
     dcc:	e24dd010 	sub	sp, sp, #16
     dd0:	e50b0010 	str	r0, [fp, #-16]
     dd4:	e51b3010 	ldr	r3, [fp, #-16]
     dd8:	e3530a01 	cmp	r3, #4096	; 0x1000
     ddc:	2a000001 	bcs	de8 <morecore+0x24>
     de0:	e3a03a01 	mov	r3, #4096	; 0x1000
     de4:	e50b3010 	str	r3, [fp, #-16]
     de8:	e51b3010 	ldr	r3, [fp, #-16]
     dec:	e1a03183 	lsl	r3, r3, #3
     df0:	e1a00003 	mov	r0, r3
     df4:	ebfffe7a 	bl	7e4 <sbrk>
     df8:	e50b0008 	str	r0, [fp, #-8]
     dfc:	e51b3008 	ldr	r3, [fp, #-8]
     e00:	e3730001 	cmn	r3, #1
     e04:	1a000001 	bne	e10 <morecore+0x4c>
     e08:	e3a03000 	mov	r3, #0
     e0c:	ea00000a 	b	e3c <morecore+0x78>
     e10:	e51b3008 	ldr	r3, [fp, #-8]
     e14:	e50b300c 	str	r3, [fp, #-12]
     e18:	e51b300c 	ldr	r3, [fp, #-12]
     e1c:	e51b2010 	ldr	r2, [fp, #-16]
     e20:	e5832004 	str	r2, [r3, #4]
     e24:	e51b300c 	ldr	r3, [fp, #-12]
     e28:	e2833008 	add	r3, r3, #8
     e2c:	e1a00003 	mov	r0, r3
     e30:	ebffff84 	bl	c48 <free>
     e34:	e59f300c 	ldr	r3, [pc, #12]	; e48 <morecore+0x84>
     e38:	e5933000 	ldr	r3, [r3]
     e3c:	e1a00003 	mov	r0, r3
     e40:	e24bd004 	sub	sp, fp, #4
     e44:	e8bd8800 	pop	{fp, pc}
     e48:	00001128 	.word	0x00001128

00000e4c <malloc>:
     e4c:	e92d4800 	push	{fp, lr}
     e50:	e28db004 	add	fp, sp, #4
     e54:	e24dd018 	sub	sp, sp, #24
     e58:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
     e5c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     e60:	e2833007 	add	r3, r3, #7
     e64:	e1a031a3 	lsr	r3, r3, #3
     e68:	e2833001 	add	r3, r3, #1
     e6c:	e50b3010 	str	r3, [fp, #-16]
     e70:	e59f3134 	ldr	r3, [pc, #308]	; fac <malloc+0x160>
     e74:	e5933000 	ldr	r3, [r3]
     e78:	e50b300c 	str	r3, [fp, #-12]
     e7c:	e51b300c 	ldr	r3, [fp, #-12]
     e80:	e3530000 	cmp	r3, #0
     e84:	1a00000b 	bne	eb8 <malloc+0x6c>
     e88:	e59f3120 	ldr	r3, [pc, #288]	; fb0 <malloc+0x164>
     e8c:	e50b300c 	str	r3, [fp, #-12]
     e90:	e59f2114 	ldr	r2, [pc, #276]	; fac <malloc+0x160>
     e94:	e51b300c 	ldr	r3, [fp, #-12]
     e98:	e5823000 	str	r3, [r2]
     e9c:	e59f3108 	ldr	r3, [pc, #264]	; fac <malloc+0x160>
     ea0:	e5933000 	ldr	r3, [r3]
     ea4:	e59f2104 	ldr	r2, [pc, #260]	; fb0 <malloc+0x164>
     ea8:	e5823000 	str	r3, [r2]
     eac:	e59f30fc 	ldr	r3, [pc, #252]	; fb0 <malloc+0x164>
     eb0:	e3a02000 	mov	r2, #0
     eb4:	e5832004 	str	r2, [r3, #4]
     eb8:	e51b300c 	ldr	r3, [fp, #-12]
     ebc:	e5933000 	ldr	r3, [r3]
     ec0:	e50b3008 	str	r3, [fp, #-8]
     ec4:	e51b3008 	ldr	r3, [fp, #-8]
     ec8:	e5933004 	ldr	r3, [r3, #4]
     ecc:	e51b2010 	ldr	r2, [fp, #-16]
     ed0:	e1520003 	cmp	r2, r3
     ed4:	8a00001e 	bhi	f54 <malloc+0x108>
     ed8:	e51b3008 	ldr	r3, [fp, #-8]
     edc:	e5933004 	ldr	r3, [r3, #4]
     ee0:	e51b2010 	ldr	r2, [fp, #-16]
     ee4:	e1520003 	cmp	r2, r3
     ee8:	1a000004 	bne	f00 <malloc+0xb4>
     eec:	e51b3008 	ldr	r3, [fp, #-8]
     ef0:	e5932000 	ldr	r2, [r3]
     ef4:	e51b300c 	ldr	r3, [fp, #-12]
     ef8:	e5832000 	str	r2, [r3]
     efc:	ea00000e 	b	f3c <malloc+0xf0>
     f00:	e51b3008 	ldr	r3, [fp, #-8]
     f04:	e5932004 	ldr	r2, [r3, #4]
     f08:	e51b3010 	ldr	r3, [fp, #-16]
     f0c:	e0422003 	sub	r2, r2, r3
     f10:	e51b3008 	ldr	r3, [fp, #-8]
     f14:	e5832004 	str	r2, [r3, #4]
     f18:	e51b3008 	ldr	r3, [fp, #-8]
     f1c:	e5933004 	ldr	r3, [r3, #4]
     f20:	e1a03183 	lsl	r3, r3, #3
     f24:	e51b2008 	ldr	r2, [fp, #-8]
     f28:	e0823003 	add	r3, r2, r3
     f2c:	e50b3008 	str	r3, [fp, #-8]
     f30:	e51b3008 	ldr	r3, [fp, #-8]
     f34:	e51b2010 	ldr	r2, [fp, #-16]
     f38:	e5832004 	str	r2, [r3, #4]
     f3c:	e59f2068 	ldr	r2, [pc, #104]	; fac <malloc+0x160>
     f40:	e51b300c 	ldr	r3, [fp, #-12]
     f44:	e5823000 	str	r3, [r2]
     f48:	e51b3008 	ldr	r3, [fp, #-8]
     f4c:	e2833008 	add	r3, r3, #8
     f50:	ea000012 	b	fa0 <malloc+0x154>
     f54:	e59f3050 	ldr	r3, [pc, #80]	; fac <malloc+0x160>
     f58:	e5933000 	ldr	r3, [r3]
     f5c:	e51b2008 	ldr	r2, [fp, #-8]
     f60:	e1520003 	cmp	r2, r3
     f64:	1a000007 	bne	f88 <malloc+0x13c>
     f68:	e51b0010 	ldr	r0, [fp, #-16]
     f6c:	ebffff94 	bl	dc4 <morecore>
     f70:	e50b0008 	str	r0, [fp, #-8]
     f74:	e51b3008 	ldr	r3, [fp, #-8]
     f78:	e3530000 	cmp	r3, #0
     f7c:	1a000001 	bne	f88 <malloc+0x13c>
     f80:	e3a03000 	mov	r3, #0
     f84:	ea000005 	b	fa0 <malloc+0x154>
     f88:	e51b3008 	ldr	r3, [fp, #-8]
     f8c:	e50b300c 	str	r3, [fp, #-12]
     f90:	e51b3008 	ldr	r3, [fp, #-8]
     f94:	e5933000 	ldr	r3, [r3]
     f98:	e50b3008 	str	r3, [fp, #-8]
     f9c:	eaffffc8 	b	ec4 <malloc+0x78>
     fa0:	e1a00003 	mov	r0, r3
     fa4:	e24bd004 	sub	sp, fp, #4
     fa8:	e8bd8800 	pop	{fp, pc}
     fac:	00001128 	.word	0x00001128
     fb0:	00001120 	.word	0x00001120

00000fb4 <__udivsi3>:
     fb4:	e2512001 	subs	r2, r1, #1
     fb8:	012fff1e 	bxeq	lr
     fbc:	3a000036 	bcc	109c <__udivsi3+0xe8>
     fc0:	e1500001 	cmp	r0, r1
     fc4:	9a000022 	bls	1054 <__udivsi3+0xa0>
     fc8:	e1110002 	tst	r1, r2
     fcc:	0a000023 	beq	1060 <__udivsi3+0xac>
     fd0:	e311020e 	tst	r1, #-536870912	; 0xe0000000
     fd4:	01a01181 	lsleq	r1, r1, #3
     fd8:	03a03008 	moveq	r3, #8
     fdc:	13a03001 	movne	r3, #1
     fe0:	e3510201 	cmp	r1, #268435456	; 0x10000000
     fe4:	31510000 	cmpcc	r1, r0
     fe8:	31a01201 	lslcc	r1, r1, #4
     fec:	31a03203 	lslcc	r3, r3, #4
     ff0:	3afffffa 	bcc	fe0 <__udivsi3+0x2c>
     ff4:	e3510102 	cmp	r1, #-2147483648	; 0x80000000
     ff8:	31510000 	cmpcc	r1, r0
     ffc:	31a01081 	lslcc	r1, r1, #1
    1000:	31a03083 	lslcc	r3, r3, #1
    1004:	3afffffa 	bcc	ff4 <__udivsi3+0x40>
    1008:	e3a02000 	mov	r2, #0
    100c:	e1500001 	cmp	r0, r1
    1010:	20400001 	subcs	r0, r0, r1
    1014:	21822003 	orrcs	r2, r2, r3
    1018:	e15000a1 	cmp	r0, r1, lsr #1
    101c:	204000a1 	subcs	r0, r0, r1, lsr #1
    1020:	218220a3 	orrcs	r2, r2, r3, lsr #1
    1024:	e1500121 	cmp	r0, r1, lsr #2
    1028:	20400121 	subcs	r0, r0, r1, lsr #2
    102c:	21822123 	orrcs	r2, r2, r3, lsr #2
    1030:	e15001a1 	cmp	r0, r1, lsr #3
    1034:	204001a1 	subcs	r0, r0, r1, lsr #3
    1038:	218221a3 	orrcs	r2, r2, r3, lsr #3
    103c:	e3500000 	cmp	r0, #0
    1040:	11b03223 	lsrsne	r3, r3, #4
    1044:	11a01221 	lsrne	r1, r1, #4
    1048:	1affffef 	bne	100c <__udivsi3+0x58>
    104c:	e1a00002 	mov	r0, r2
    1050:	e12fff1e 	bx	lr
    1054:	03a00001 	moveq	r0, #1
    1058:	13a00000 	movne	r0, #0
    105c:	e12fff1e 	bx	lr
    1060:	e3510801 	cmp	r1, #65536	; 0x10000
    1064:	21a01821 	lsrcs	r1, r1, #16
    1068:	23a02010 	movcs	r2, #16
    106c:	33a02000 	movcc	r2, #0
    1070:	e3510c01 	cmp	r1, #256	; 0x100
    1074:	21a01421 	lsrcs	r1, r1, #8
    1078:	22822008 	addcs	r2, r2, #8
    107c:	e3510010 	cmp	r1, #16
    1080:	21a01221 	lsrcs	r1, r1, #4
    1084:	22822004 	addcs	r2, r2, #4
    1088:	e3510004 	cmp	r1, #4
    108c:	82822003 	addhi	r2, r2, #3
    1090:	908220a1 	addls	r2, r2, r1, lsr #1
    1094:	e1a00230 	lsr	r0, r0, r2
    1098:	e12fff1e 	bx	lr
    109c:	e3500000 	cmp	r0, #0
    10a0:	13e00000 	mvnne	r0, #0
    10a4:	ea000007 	b	10c8 <__aeabi_idiv0>

000010a8 <__aeabi_uidivmod>:
    10a8:	e3510000 	cmp	r1, #0
    10ac:	0afffffa 	beq	109c <__udivsi3+0xe8>
    10b0:	e92d4003 	push	{r0, r1, lr}
    10b4:	ebffffbe 	bl	fb4 <__udivsi3>
    10b8:	e8bd4006 	pop	{r1, r2, lr}
    10bc:	e0030092 	mul	r3, r2, r0
    10c0:	e0411003 	sub	r1, r1, r3
    10c4:	e12fff1e 	bx	lr

000010c8 <__aeabi_idiv0>:
    10c8:	e12fff1e 	bx	lr
