
_kill:     file format elf32-littlearm


Disassembly of section .text:

00000000 <main>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24dd010 	sub	sp, sp, #16
       c:	e50b0010 	str	r0, [fp, #-16]
      10:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
      14:	e51b3010 	ldr	r3, [fp, #-16]
      18:	e3530000 	cmp	r3, #0
      1c:	ca000003 	bgt	30 <main+0x30>
      20:	e59f105c 	ldr	r1, [pc, #92]	; 84 <main+0x84>
      24:	e3a00002 	mov	r0, #2
      28:	eb000268 	bl	9d0 <printf>
      2c:	eb000148 	bl	554 <exit>
      30:	e3a03001 	mov	r3, #1
      34:	e50b3008 	str	r3, [fp, #-8]
      38:	ea00000c 	b	70 <main+0x70>
      3c:	e51b3008 	ldr	r3, [fp, #-8]
      40:	e1a03103 	lsl	r3, r3, #2
      44:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
      48:	e0823003 	add	r3, r2, r3
      4c:	e5933000 	ldr	r3, [r3]
      50:	e1a00003 	mov	r0, r3
      54:	eb000094 	bl	2ac <atoi>
      58:	e1a03000 	mov	r3, r0
      5c:	e1a00003 	mov	r0, r3
      60:	eb000171 	bl	62c <kill>
      64:	e51b3008 	ldr	r3, [fp, #-8]
      68:	e2833001 	add	r3, r3, #1
      6c:	e50b3008 	str	r3, [fp, #-8]
      70:	e51b2008 	ldr	r2, [fp, #-8]
      74:	e51b3010 	ldr	r3, [fp, #-16]
      78:	e1520003 	cmp	r2, r3
      7c:	baffffee 	blt	3c <main+0x3c>
      80:	eb000133 	bl	554 <exit>
      84:	000010a0 	.word	0x000010a0

00000088 <strcpy>:
      88:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
      8c:	e28db000 	add	fp, sp, #0
      90:	e24dd014 	sub	sp, sp, #20
      94:	e50b0010 	str	r0, [fp, #-16]
      98:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
      9c:	e51b3010 	ldr	r3, [fp, #-16]
      a0:	e50b3008 	str	r3, [fp, #-8]
      a4:	e1a00000 	nop			; (mov r0, r0)
      a8:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
      ac:	e2823001 	add	r3, r2, #1
      b0:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
      b4:	e51b3010 	ldr	r3, [fp, #-16]
      b8:	e2831001 	add	r1, r3, #1
      bc:	e50b1010 	str	r1, [fp, #-16]
      c0:	e5d22000 	ldrb	r2, [r2]
      c4:	e5c32000 	strb	r2, [r3]
      c8:	e5d33000 	ldrb	r3, [r3]
      cc:	e3530000 	cmp	r3, #0
      d0:	1afffff4 	bne	a8 <strcpy+0x20>
      d4:	e51b3008 	ldr	r3, [fp, #-8]
      d8:	e1a00003 	mov	r0, r3
      dc:	e28bd000 	add	sp, fp, #0
      e0:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
      e4:	e12fff1e 	bx	lr

000000e8 <strcmp>:
      e8:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
      ec:	e28db000 	add	fp, sp, #0
      f0:	e24dd00c 	sub	sp, sp, #12
      f4:	e50b0008 	str	r0, [fp, #-8]
      f8:	e50b100c 	str	r1, [fp, #-12]
      fc:	ea000005 	b	118 <strcmp+0x30>
     100:	e51b3008 	ldr	r3, [fp, #-8]
     104:	e2833001 	add	r3, r3, #1
     108:	e50b3008 	str	r3, [fp, #-8]
     10c:	e51b300c 	ldr	r3, [fp, #-12]
     110:	e2833001 	add	r3, r3, #1
     114:	e50b300c 	str	r3, [fp, #-12]
     118:	e51b3008 	ldr	r3, [fp, #-8]
     11c:	e5d33000 	ldrb	r3, [r3]
     120:	e3530000 	cmp	r3, #0
     124:	0a000005 	beq	140 <strcmp+0x58>
     128:	e51b3008 	ldr	r3, [fp, #-8]
     12c:	e5d32000 	ldrb	r2, [r3]
     130:	e51b300c 	ldr	r3, [fp, #-12]
     134:	e5d33000 	ldrb	r3, [r3]
     138:	e1520003 	cmp	r2, r3
     13c:	0affffef 	beq	100 <strcmp+0x18>
     140:	e51b3008 	ldr	r3, [fp, #-8]
     144:	e5d33000 	ldrb	r3, [r3]
     148:	e1a02003 	mov	r2, r3
     14c:	e51b300c 	ldr	r3, [fp, #-12]
     150:	e5d33000 	ldrb	r3, [r3]
     154:	e0423003 	sub	r3, r2, r3
     158:	e1a00003 	mov	r0, r3
     15c:	e28bd000 	add	sp, fp, #0
     160:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     164:	e12fff1e 	bx	lr

00000168 <strncpy>:
     168:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     16c:	e28db000 	add	fp, sp, #0
     170:	e24dd01c 	sub	sp, sp, #28
     174:	e50b0010 	str	r0, [fp, #-16]
     178:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     17c:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     180:	e51b3010 	ldr	r3, [fp, #-16]
     184:	e50b3008 	str	r3, [fp, #-8]
     188:	e1a00000 	nop			; (mov r0, r0)
     18c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     190:	e2432001 	sub	r2, r3, #1
     194:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     198:	e3530000 	cmp	r3, #0
     19c:	da00000a 	ble	1cc <strncpy+0x64>
     1a0:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     1a4:	e2823001 	add	r3, r2, #1
     1a8:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     1ac:	e51b3010 	ldr	r3, [fp, #-16]
     1b0:	e2831001 	add	r1, r3, #1
     1b4:	e50b1010 	str	r1, [fp, #-16]
     1b8:	e5d22000 	ldrb	r2, [r2]
     1bc:	e5c32000 	strb	r2, [r3]
     1c0:	e5d33000 	ldrb	r3, [r3]
     1c4:	e3530000 	cmp	r3, #0
     1c8:	1affffef 	bne	18c <strncpy+0x24>
     1cc:	e51b3008 	ldr	r3, [fp, #-8]
     1d0:	e1a00003 	mov	r0, r3
     1d4:	e28bd000 	add	sp, fp, #0
     1d8:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     1dc:	e12fff1e 	bx	lr

000001e0 <memset>:
     1e0:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     1e4:	e28db000 	add	fp, sp, #0
     1e8:	e24dd01c 	sub	sp, sp, #28
     1ec:	e50b0010 	str	r0, [fp, #-16]
     1f0:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     1f4:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     1f8:	e51b3010 	ldr	r3, [fp, #-16]
     1fc:	e50b3008 	str	r3, [fp, #-8]
     200:	ea000005 	b	21c <memset+0x3c>
     204:	e51b3008 	ldr	r3, [fp, #-8]
     208:	e2832001 	add	r2, r3, #1
     20c:	e50b2008 	str	r2, [fp, #-8]
     210:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     214:	e6ef2072 	uxtb	r2, r2
     218:	e5c32000 	strb	r2, [r3]
     21c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     220:	e2432001 	sub	r2, r3, #1
     224:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     228:	e3530000 	cmp	r3, #0
     22c:	1afffff4 	bne	204 <memset+0x24>
     230:	e51b3010 	ldr	r3, [fp, #-16]
     234:	e1a00003 	mov	r0, r3
     238:	e28bd000 	add	sp, fp, #0
     23c:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     240:	e12fff1e 	bx	lr

00000244 <strchr>:
     244:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     248:	e28db000 	add	fp, sp, #0
     24c:	e24dd00c 	sub	sp, sp, #12
     250:	e50b0008 	str	r0, [fp, #-8]
     254:	e1a03001 	mov	r3, r1
     258:	e54b3009 	strb	r3, [fp, #-9]
     25c:	ea000009 	b	288 <strchr+0x44>
     260:	e51b3008 	ldr	r3, [fp, #-8]
     264:	e5d33000 	ldrb	r3, [r3]
     268:	e55b2009 	ldrb	r2, [fp, #-9]
     26c:	e1520003 	cmp	r2, r3
     270:	1a000001 	bne	27c <strchr+0x38>
     274:	e51b3008 	ldr	r3, [fp, #-8]
     278:	ea000007 	b	29c <strchr+0x58>
     27c:	e51b3008 	ldr	r3, [fp, #-8]
     280:	e2833001 	add	r3, r3, #1
     284:	e50b3008 	str	r3, [fp, #-8]
     288:	e51b3008 	ldr	r3, [fp, #-8]
     28c:	e5d33000 	ldrb	r3, [r3]
     290:	e3530000 	cmp	r3, #0
     294:	1afffff1 	bne	260 <strchr+0x1c>
     298:	e3a03000 	mov	r3, #0
     29c:	e1a00003 	mov	r0, r3
     2a0:	e28bd000 	add	sp, fp, #0
     2a4:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     2a8:	e12fff1e 	bx	lr

000002ac <atoi>:
     2ac:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     2b0:	e28db000 	add	fp, sp, #0
     2b4:	e24dd014 	sub	sp, sp, #20
     2b8:	e50b0010 	str	r0, [fp, #-16]
     2bc:	e3a03000 	mov	r3, #0
     2c0:	e50b3008 	str	r3, [fp, #-8]
     2c4:	e3a03001 	mov	r3, #1
     2c8:	e50b300c 	str	r3, [fp, #-12]
     2cc:	ea000002 	b	2dc <atoi+0x30>
     2d0:	e51b3010 	ldr	r3, [fp, #-16]
     2d4:	e2833001 	add	r3, r3, #1
     2d8:	e50b3010 	str	r3, [fp, #-16]
     2dc:	e51b3010 	ldr	r3, [fp, #-16]
     2e0:	e5d33000 	ldrb	r3, [r3]
     2e4:	e3530020 	cmp	r3, #32
     2e8:	0afffff8 	beq	2d0 <atoi+0x24>
     2ec:	e51b3010 	ldr	r3, [fp, #-16]
     2f0:	e5d33000 	ldrb	r3, [r3]
     2f4:	e3530009 	cmp	r3, #9
     2f8:	0afffff4 	beq	2d0 <atoi+0x24>
     2fc:	e51b3010 	ldr	r3, [fp, #-16]
     300:	e5d33000 	ldrb	r3, [r3]
     304:	e353002d 	cmp	r3, #45	; 0x2d
     308:	1a000013 	bne	35c <atoi+0xb0>
     30c:	e3e03000 	mvn	r3, #0
     310:	e50b300c 	str	r3, [fp, #-12]
     314:	e51b3010 	ldr	r3, [fp, #-16]
     318:	e2833001 	add	r3, r3, #1
     31c:	e50b3010 	str	r3, [fp, #-16]
     320:	ea00000d 	b	35c <atoi+0xb0>
     324:	e51b2008 	ldr	r2, [fp, #-8]
     328:	e1a03002 	mov	r3, r2
     32c:	e1a03103 	lsl	r3, r3, #2
     330:	e0833002 	add	r3, r3, r2
     334:	e1a03083 	lsl	r3, r3, #1
     338:	e1a02003 	mov	r2, r3
     33c:	e51b3010 	ldr	r3, [fp, #-16]
     340:	e5d33000 	ldrb	r3, [r3]
     344:	e2433030 	sub	r3, r3, #48	; 0x30
     348:	e0823003 	add	r3, r2, r3
     34c:	e50b3008 	str	r3, [fp, #-8]
     350:	e51b3010 	ldr	r3, [fp, #-16]
     354:	e2833001 	add	r3, r3, #1
     358:	e50b3010 	str	r3, [fp, #-16]
     35c:	e51b3010 	ldr	r3, [fp, #-16]
     360:	e5d33000 	ldrb	r3, [r3]
     364:	e353002f 	cmp	r3, #47	; 0x2f
     368:	9a000003 	bls	37c <atoi+0xd0>
     36c:	e51b3010 	ldr	r3, [fp, #-16]
     370:	e5d33000 	ldrb	r3, [r3]
     374:	e3530039 	cmp	r3, #57	; 0x39
     378:	9affffe9 	bls	324 <atoi+0x78>
     37c:	e51b300c 	ldr	r3, [fp, #-12]
     380:	e51b2008 	ldr	r2, [fp, #-8]
     384:	e0030392 	mul	r3, r2, r3
     388:	e1a00003 	mov	r0, r3
     38c:	e28bd000 	add	sp, fp, #0
     390:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     394:	e12fff1e 	bx	lr

00000398 <strlen>:
     398:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     39c:	e28db000 	add	fp, sp, #0
     3a0:	e24dd014 	sub	sp, sp, #20
     3a4:	e50b0010 	str	r0, [fp, #-16]
     3a8:	e3a03000 	mov	r3, #0
     3ac:	e50b3008 	str	r3, [fp, #-8]
     3b0:	ea000002 	b	3c0 <strlen+0x28>
     3b4:	e51b3008 	ldr	r3, [fp, #-8]
     3b8:	e2833001 	add	r3, r3, #1
     3bc:	e50b3008 	str	r3, [fp, #-8]
     3c0:	e51b3008 	ldr	r3, [fp, #-8]
     3c4:	e51b2010 	ldr	r2, [fp, #-16]
     3c8:	e0823003 	add	r3, r2, r3
     3cc:	e5d33000 	ldrb	r3, [r3]
     3d0:	e3530000 	cmp	r3, #0
     3d4:	1afffff6 	bne	3b4 <strlen+0x1c>
     3d8:	e51b3008 	ldr	r3, [fp, #-8]
     3dc:	e1a00003 	mov	r0, r3
     3e0:	e28bd000 	add	sp, fp, #0
     3e4:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     3e8:	e12fff1e 	bx	lr

000003ec <memmove>:
     3ec:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     3f0:	e28db000 	add	fp, sp, #0
     3f4:	e24dd01c 	sub	sp, sp, #28
     3f8:	e50b0010 	str	r0, [fp, #-16]
     3fc:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     400:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     404:	e51b3010 	ldr	r3, [fp, #-16]
     408:	e50b3008 	str	r3, [fp, #-8]
     40c:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     410:	e50b300c 	str	r3, [fp, #-12]
     414:	e51b200c 	ldr	r2, [fp, #-12]
     418:	e51b3008 	ldr	r3, [fp, #-8]
     41c:	e1520003 	cmp	r2, r3
     420:	2a000020 	bcs	4a8 <memmove+0xbc>
     424:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     428:	e51b200c 	ldr	r2, [fp, #-12]
     42c:	e0823003 	add	r3, r2, r3
     430:	e50b300c 	str	r3, [fp, #-12]
     434:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     438:	e51b2008 	ldr	r2, [fp, #-8]
     43c:	e0823003 	add	r3, r2, r3
     440:	e50b3008 	str	r3, [fp, #-8]
     444:	ea000009 	b	470 <memmove+0x84>
     448:	e51b300c 	ldr	r3, [fp, #-12]
     44c:	e2433001 	sub	r3, r3, #1
     450:	e50b300c 	str	r3, [fp, #-12]
     454:	e51b3008 	ldr	r3, [fp, #-8]
     458:	e2433001 	sub	r3, r3, #1
     45c:	e50b3008 	str	r3, [fp, #-8]
     460:	e51b300c 	ldr	r3, [fp, #-12]
     464:	e5d32000 	ldrb	r2, [r3]
     468:	e51b3008 	ldr	r3, [fp, #-8]
     46c:	e5c32000 	strb	r2, [r3]
     470:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     474:	e2432001 	sub	r2, r3, #1
     478:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     47c:	e3530000 	cmp	r3, #0
     480:	cafffff0 	bgt	448 <memmove+0x5c>
     484:	ea00000c 	b	4bc <memmove+0xd0>
     488:	e51b200c 	ldr	r2, [fp, #-12]
     48c:	e2823001 	add	r3, r2, #1
     490:	e50b300c 	str	r3, [fp, #-12]
     494:	e51b3008 	ldr	r3, [fp, #-8]
     498:	e2831001 	add	r1, r3, #1
     49c:	e50b1008 	str	r1, [fp, #-8]
     4a0:	e5d22000 	ldrb	r2, [r2]
     4a4:	e5c32000 	strb	r2, [r3]
     4a8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     4ac:	e2432001 	sub	r2, r3, #1
     4b0:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     4b4:	e3530000 	cmp	r3, #0
     4b8:	cafffff2 	bgt	488 <memmove+0x9c>
     4bc:	e51b3010 	ldr	r3, [fp, #-16]
     4c0:	e1a00003 	mov	r0, r3
     4c4:	e28bd000 	add	sp, fp, #0
     4c8:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     4cc:	e12fff1e 	bx	lr

000004d0 <stat>:
     4d0:	e92d4800 	push	{fp, lr}
     4d4:	e28db004 	add	fp, sp, #4
     4d8:	e24dd010 	sub	sp, sp, #16
     4dc:	e50b0010 	str	r0, [fp, #-16]
     4e0:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     4e4:	e3a01000 	mov	r1, #0
     4e8:	e51b0010 	ldr	r0, [fp, #-16]
     4ec:	eb000060 	bl	674 <open>
     4f0:	e50b0008 	str	r0, [fp, #-8]
     4f4:	e51b3008 	ldr	r3, [fp, #-8]
     4f8:	e3530000 	cmp	r3, #0
     4fc:	aa000001 	bge	508 <stat+0x38>
     500:	e3e03000 	mvn	r3, #0
     504:	ea000006 	b	524 <stat+0x54>
     508:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
     50c:	e51b0008 	ldr	r0, [fp, #-8]
     510:	eb000072 	bl	6e0 <fstat>
     514:	e50b000c 	str	r0, [fp, #-12]
     518:	e51b0008 	ldr	r0, [fp, #-8]
     51c:	eb000039 	bl	608 <close>
     520:	e51b300c 	ldr	r3, [fp, #-12]
     524:	e1a00003 	mov	r0, r3
     528:	e24bd004 	sub	sp, fp, #4
     52c:	e8bd8800 	pop	{fp, pc}

00000530 <fork>:
     530:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     534:	e1a04003 	mov	r4, r3
     538:	e1a03002 	mov	r3, r2
     53c:	e1a02001 	mov	r2, r1
     540:	e1a01000 	mov	r1, r0
     544:	e3a00001 	mov	r0, #1
     548:	ef000000 	svc	0x00000000
     54c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     550:	e12fff1e 	bx	lr

00000554 <exit>:
     554:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     558:	e1a04003 	mov	r4, r3
     55c:	e1a03002 	mov	r3, r2
     560:	e1a02001 	mov	r2, r1
     564:	e1a01000 	mov	r1, r0
     568:	e3a00002 	mov	r0, #2
     56c:	ef000000 	svc	0x00000000
     570:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     574:	e12fff1e 	bx	lr

00000578 <wait>:
     578:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     57c:	e1a04003 	mov	r4, r3
     580:	e1a03002 	mov	r3, r2
     584:	e1a02001 	mov	r2, r1
     588:	e1a01000 	mov	r1, r0
     58c:	e3a00003 	mov	r0, #3
     590:	ef000000 	svc	0x00000000
     594:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     598:	e12fff1e 	bx	lr

0000059c <pipe>:
     59c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     5a0:	e1a04003 	mov	r4, r3
     5a4:	e1a03002 	mov	r3, r2
     5a8:	e1a02001 	mov	r2, r1
     5ac:	e1a01000 	mov	r1, r0
     5b0:	e3a00004 	mov	r0, #4
     5b4:	ef000000 	svc	0x00000000
     5b8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     5bc:	e12fff1e 	bx	lr

000005c0 <read>:
     5c0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     5c4:	e1a04003 	mov	r4, r3
     5c8:	e1a03002 	mov	r3, r2
     5cc:	e1a02001 	mov	r2, r1
     5d0:	e1a01000 	mov	r1, r0
     5d4:	e3a00005 	mov	r0, #5
     5d8:	ef000000 	svc	0x00000000
     5dc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     5e0:	e12fff1e 	bx	lr

000005e4 <write>:
     5e4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     5e8:	e1a04003 	mov	r4, r3
     5ec:	e1a03002 	mov	r3, r2
     5f0:	e1a02001 	mov	r2, r1
     5f4:	e1a01000 	mov	r1, r0
     5f8:	e3a00010 	mov	r0, #16
     5fc:	ef000000 	svc	0x00000000
     600:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     604:	e12fff1e 	bx	lr

00000608 <close>:
     608:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     60c:	e1a04003 	mov	r4, r3
     610:	e1a03002 	mov	r3, r2
     614:	e1a02001 	mov	r2, r1
     618:	e1a01000 	mov	r1, r0
     61c:	e3a00015 	mov	r0, #21
     620:	ef000000 	svc	0x00000000
     624:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     628:	e12fff1e 	bx	lr

0000062c <kill>:
     62c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     630:	e1a04003 	mov	r4, r3
     634:	e1a03002 	mov	r3, r2
     638:	e1a02001 	mov	r2, r1
     63c:	e1a01000 	mov	r1, r0
     640:	e3a00006 	mov	r0, #6
     644:	ef000000 	svc	0x00000000
     648:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     64c:	e12fff1e 	bx	lr

00000650 <exec>:
     650:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     654:	e1a04003 	mov	r4, r3
     658:	e1a03002 	mov	r3, r2
     65c:	e1a02001 	mov	r2, r1
     660:	e1a01000 	mov	r1, r0
     664:	e3a00007 	mov	r0, #7
     668:	ef000000 	svc	0x00000000
     66c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     670:	e12fff1e 	bx	lr

00000674 <open>:
     674:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     678:	e1a04003 	mov	r4, r3
     67c:	e1a03002 	mov	r3, r2
     680:	e1a02001 	mov	r2, r1
     684:	e1a01000 	mov	r1, r0
     688:	e3a0000f 	mov	r0, #15
     68c:	ef000000 	svc	0x00000000
     690:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     694:	e12fff1e 	bx	lr

00000698 <mknod>:
     698:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     69c:	e1a04003 	mov	r4, r3
     6a0:	e1a03002 	mov	r3, r2
     6a4:	e1a02001 	mov	r2, r1
     6a8:	e1a01000 	mov	r1, r0
     6ac:	e3a00011 	mov	r0, #17
     6b0:	ef000000 	svc	0x00000000
     6b4:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     6b8:	e12fff1e 	bx	lr

000006bc <unlink>:
     6bc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6c0:	e1a04003 	mov	r4, r3
     6c4:	e1a03002 	mov	r3, r2
     6c8:	e1a02001 	mov	r2, r1
     6cc:	e1a01000 	mov	r1, r0
     6d0:	e3a00012 	mov	r0, #18
     6d4:	ef000000 	svc	0x00000000
     6d8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     6dc:	e12fff1e 	bx	lr

000006e0 <fstat>:
     6e0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6e4:	e1a04003 	mov	r4, r3
     6e8:	e1a03002 	mov	r3, r2
     6ec:	e1a02001 	mov	r2, r1
     6f0:	e1a01000 	mov	r1, r0
     6f4:	e3a00008 	mov	r0, #8
     6f8:	ef000000 	svc	0x00000000
     6fc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     700:	e12fff1e 	bx	lr

00000704 <link>:
     704:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     708:	e1a04003 	mov	r4, r3
     70c:	e1a03002 	mov	r3, r2
     710:	e1a02001 	mov	r2, r1
     714:	e1a01000 	mov	r1, r0
     718:	e3a00013 	mov	r0, #19
     71c:	ef000000 	svc	0x00000000
     720:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     724:	e12fff1e 	bx	lr

00000728 <mkdir>:
     728:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     72c:	e1a04003 	mov	r4, r3
     730:	e1a03002 	mov	r3, r2
     734:	e1a02001 	mov	r2, r1
     738:	e1a01000 	mov	r1, r0
     73c:	e3a00014 	mov	r0, #20
     740:	ef000000 	svc	0x00000000
     744:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     748:	e12fff1e 	bx	lr

0000074c <chdir>:
     74c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     750:	e1a04003 	mov	r4, r3
     754:	e1a03002 	mov	r3, r2
     758:	e1a02001 	mov	r2, r1
     75c:	e1a01000 	mov	r1, r0
     760:	e3a00009 	mov	r0, #9
     764:	ef000000 	svc	0x00000000
     768:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     76c:	e12fff1e 	bx	lr

00000770 <dup>:
     770:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     774:	e1a04003 	mov	r4, r3
     778:	e1a03002 	mov	r3, r2
     77c:	e1a02001 	mov	r2, r1
     780:	e1a01000 	mov	r1, r0
     784:	e3a0000a 	mov	r0, #10
     788:	ef000000 	svc	0x00000000
     78c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     790:	e12fff1e 	bx	lr

00000794 <getpid>:
     794:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     798:	e1a04003 	mov	r4, r3
     79c:	e1a03002 	mov	r3, r2
     7a0:	e1a02001 	mov	r2, r1
     7a4:	e1a01000 	mov	r1, r0
     7a8:	e3a0000b 	mov	r0, #11
     7ac:	ef000000 	svc	0x00000000
     7b0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7b4:	e12fff1e 	bx	lr

000007b8 <sbrk>:
     7b8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7bc:	e1a04003 	mov	r4, r3
     7c0:	e1a03002 	mov	r3, r2
     7c4:	e1a02001 	mov	r2, r1
     7c8:	e1a01000 	mov	r1, r0
     7cc:	e3a0000c 	mov	r0, #12
     7d0:	ef000000 	svc	0x00000000
     7d4:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7d8:	e12fff1e 	bx	lr

000007dc <sleep>:
     7dc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7e0:	e1a04003 	mov	r4, r3
     7e4:	e1a03002 	mov	r3, r2
     7e8:	e1a02001 	mov	r2, r1
     7ec:	e1a01000 	mov	r1, r0
     7f0:	e3a0000d 	mov	r0, #13
     7f4:	ef000000 	svc	0x00000000
     7f8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7fc:	e12fff1e 	bx	lr

00000800 <uptime>:
     800:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     804:	e1a04003 	mov	r4, r3
     808:	e1a03002 	mov	r3, r2
     80c:	e1a02001 	mov	r2, r1
     810:	e1a01000 	mov	r1, r0
     814:	e3a0000e 	mov	r0, #14
     818:	ef000000 	svc	0x00000000
     81c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     820:	e12fff1e 	bx	lr

00000824 <ps>:
     824:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     828:	e1a04003 	mov	r4, r3
     82c:	e1a03002 	mov	r3, r2
     830:	e1a02001 	mov	r2, r1
     834:	e1a01000 	mov	r1, r0
     838:	e3a00016 	mov	r0, #22
     83c:	ef000000 	svc	0x00000000
     840:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     844:	e12fff1e 	bx	lr

00000848 <putc>:
     848:	e92d4800 	push	{fp, lr}
     84c:	e28db004 	add	fp, sp, #4
     850:	e24dd008 	sub	sp, sp, #8
     854:	e50b0008 	str	r0, [fp, #-8]
     858:	e1a03001 	mov	r3, r1
     85c:	e54b3009 	strb	r3, [fp, #-9]
     860:	e24b3009 	sub	r3, fp, #9
     864:	e3a02001 	mov	r2, #1
     868:	e1a01003 	mov	r1, r3
     86c:	e51b0008 	ldr	r0, [fp, #-8]
     870:	ebffff5b 	bl	5e4 <write>
     874:	e59f3018 	ldr	r3, [pc, #24]	; 894 <putc+0x4c>
     878:	e5933000 	ldr	r3, [r3]
     87c:	e2833001 	add	r3, r3, #1
     880:	e59f200c 	ldr	r2, [pc, #12]	; 894 <putc+0x4c>
     884:	e5823000 	str	r3, [r2]
     888:	e1a00000 	nop			; (mov r0, r0)
     88c:	e24bd004 	sub	sp, fp, #4
     890:	e8bd8800 	pop	{fp, pc}
     894:	000010d0 	.word	0x000010d0

00000898 <printint>:
     898:	e92d4800 	push	{fp, lr}
     89c:	e28db004 	add	fp, sp, #4
     8a0:	e24dd030 	sub	sp, sp, #48	; 0x30
     8a4:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
     8a8:	e50b102c 	str	r1, [fp, #-44]	; 0xffffffd4
     8ac:	e50b2030 	str	r2, [fp, #-48]	; 0xffffffd0
     8b0:	e50b3034 	str	r3, [fp, #-52]	; 0xffffffcc
     8b4:	e3a03000 	mov	r3, #0
     8b8:	e50b300c 	str	r3, [fp, #-12]
     8bc:	e51b3034 	ldr	r3, [fp, #-52]	; 0xffffffcc
     8c0:	e3530000 	cmp	r3, #0
     8c4:	0a000008 	beq	8ec <printint+0x54>
     8c8:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     8cc:	e3530000 	cmp	r3, #0
     8d0:	aa000005 	bge	8ec <printint+0x54>
     8d4:	e3a03001 	mov	r3, #1
     8d8:	e50b300c 	str	r3, [fp, #-12]
     8dc:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     8e0:	e2633000 	rsb	r3, r3, #0
     8e4:	e50b3010 	str	r3, [fp, #-16]
     8e8:	ea000001 	b	8f4 <printint+0x5c>
     8ec:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     8f0:	e50b3010 	str	r3, [fp, #-16]
     8f4:	e3a03000 	mov	r3, #0
     8f8:	e50b3008 	str	r3, [fp, #-8]
     8fc:	e51b2030 	ldr	r2, [fp, #-48]	; 0xffffffd0
     900:	e51b3010 	ldr	r3, [fp, #-16]
     904:	e1a01002 	mov	r1, r2
     908:	e1a00003 	mov	r0, r3
     90c:	eb0001da 	bl	107c <__aeabi_uidivmod>
     910:	e1a03001 	mov	r3, r1
     914:	e1a01003 	mov	r1, r3
     918:	e51b3008 	ldr	r3, [fp, #-8]
     91c:	e2832001 	add	r2, r3, #1
     920:	e50b2008 	str	r2, [fp, #-8]
     924:	e59f20a0 	ldr	r2, [pc, #160]	; 9cc <printint+0x134>
     928:	e7d22001 	ldrb	r2, [r2, r1]
     92c:	e2433004 	sub	r3, r3, #4
     930:	e083300b 	add	r3, r3, fp
     934:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     938:	e51b3030 	ldr	r3, [fp, #-48]	; 0xffffffd0
     93c:	e1a01003 	mov	r1, r3
     940:	e51b0010 	ldr	r0, [fp, #-16]
     944:	eb00018f 	bl	f88 <__udivsi3>
     948:	e1a03000 	mov	r3, r0
     94c:	e50b3010 	str	r3, [fp, #-16]
     950:	e51b3010 	ldr	r3, [fp, #-16]
     954:	e3530000 	cmp	r3, #0
     958:	1affffe7 	bne	8fc <printint+0x64>
     95c:	e51b300c 	ldr	r3, [fp, #-12]
     960:	e3530000 	cmp	r3, #0
     964:	0a00000e 	beq	9a4 <printint+0x10c>
     968:	e51b3008 	ldr	r3, [fp, #-8]
     96c:	e2832001 	add	r2, r3, #1
     970:	e50b2008 	str	r2, [fp, #-8]
     974:	e2433004 	sub	r3, r3, #4
     978:	e083300b 	add	r3, r3, fp
     97c:	e3a0202d 	mov	r2, #45	; 0x2d
     980:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     984:	ea000006 	b	9a4 <printint+0x10c>
     988:	e24b2020 	sub	r2, fp, #32
     98c:	e51b3008 	ldr	r3, [fp, #-8]
     990:	e0823003 	add	r3, r2, r3
     994:	e5d33000 	ldrb	r3, [r3]
     998:	e1a01003 	mov	r1, r3
     99c:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
     9a0:	ebffffa8 	bl	848 <putc>
     9a4:	e51b3008 	ldr	r3, [fp, #-8]
     9a8:	e2433001 	sub	r3, r3, #1
     9ac:	e50b3008 	str	r3, [fp, #-8]
     9b0:	e51b3008 	ldr	r3, [fp, #-8]
     9b4:	e3530000 	cmp	r3, #0
     9b8:	aafffff2 	bge	988 <printint+0xf0>
     9bc:	e1a00000 	nop			; (mov r0, r0)
     9c0:	e1a00000 	nop			; (mov r0, r0)
     9c4:	e24bd004 	sub	sp, fp, #4
     9c8:	e8bd8800 	pop	{fp, pc}
     9cc:	000010bc 	.word	0x000010bc

000009d0 <printf>:
     9d0:	e92d000e 	push	{r1, r2, r3}
     9d4:	e92d4800 	push	{fp, lr}
     9d8:	e28db004 	add	fp, sp, #4
     9dc:	e24dd024 	sub	sp, sp, #36	; 0x24
     9e0:	e50b0024 	str	r0, [fp, #-36]	; 0xffffffdc
     9e4:	e59f3228 	ldr	r3, [pc, #552]	; c14 <printf+0x244>
     9e8:	e3a02000 	mov	r2, #0
     9ec:	e5832000 	str	r2, [r3]
     9f0:	e3a03000 	mov	r3, #0
     9f4:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     9f8:	e28b3008 	add	r3, fp, #8
     9fc:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     a00:	e3a03000 	mov	r3, #0
     a04:	e50b3010 	str	r3, [fp, #-16]
     a08:	ea000074 	b	be0 <printf+0x210>
     a0c:	e59b2004 	ldr	r2, [fp, #4]
     a10:	e51b3010 	ldr	r3, [fp, #-16]
     a14:	e0823003 	add	r3, r2, r3
     a18:	e5d33000 	ldrb	r3, [r3]
     a1c:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
     a20:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     a24:	e3530000 	cmp	r3, #0
     a28:	1a00000b 	bne	a5c <printf+0x8c>
     a2c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     a30:	e3530025 	cmp	r3, #37	; 0x25
     a34:	1a000002 	bne	a44 <printf+0x74>
     a38:	e3a03025 	mov	r3, #37	; 0x25
     a3c:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     a40:	ea000063 	b	bd4 <printf+0x204>
     a44:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     a48:	e6ef3073 	uxtb	r3, r3
     a4c:	e1a01003 	mov	r1, r3
     a50:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     a54:	ebffff7b 	bl	848 <putc>
     a58:	ea00005d 	b	bd4 <printf+0x204>
     a5c:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     a60:	e3530025 	cmp	r3, #37	; 0x25
     a64:	1a00005a 	bne	bd4 <printf+0x204>
     a68:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     a6c:	e3530064 	cmp	r3, #100	; 0x64
     a70:	1a00000a 	bne	aa0 <printf+0xd0>
     a74:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     a78:	e5933000 	ldr	r3, [r3]
     a7c:	e1a01003 	mov	r1, r3
     a80:	e3a03001 	mov	r3, #1
     a84:	e3a0200a 	mov	r2, #10
     a88:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     a8c:	ebffff81 	bl	898 <printint>
     a90:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     a94:	e2833004 	add	r3, r3, #4
     a98:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     a9c:	ea00004a 	b	bcc <printf+0x1fc>
     aa0:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     aa4:	e3530078 	cmp	r3, #120	; 0x78
     aa8:	0a000002 	beq	ab8 <printf+0xe8>
     aac:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     ab0:	e3530070 	cmp	r3, #112	; 0x70
     ab4:	1a00000a 	bne	ae4 <printf+0x114>
     ab8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     abc:	e5933000 	ldr	r3, [r3]
     ac0:	e1a01003 	mov	r1, r3
     ac4:	e3a03000 	mov	r3, #0
     ac8:	e3a02010 	mov	r2, #16
     acc:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     ad0:	ebffff70 	bl	898 <printint>
     ad4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     ad8:	e2833004 	add	r3, r3, #4
     adc:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     ae0:	ea000039 	b	bcc <printf+0x1fc>
     ae4:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     ae8:	e3530073 	cmp	r3, #115	; 0x73
     aec:	1a000018 	bne	b54 <printf+0x184>
     af0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     af4:	e5933000 	ldr	r3, [r3]
     af8:	e50b300c 	str	r3, [fp, #-12]
     afc:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b00:	e2833004 	add	r3, r3, #4
     b04:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     b08:	e51b300c 	ldr	r3, [fp, #-12]
     b0c:	e3530000 	cmp	r3, #0
     b10:	1a00000a 	bne	b40 <printf+0x170>
     b14:	e59f30fc 	ldr	r3, [pc, #252]	; c18 <printf+0x248>
     b18:	e50b300c 	str	r3, [fp, #-12]
     b1c:	ea000007 	b	b40 <printf+0x170>
     b20:	e51b300c 	ldr	r3, [fp, #-12]
     b24:	e5d33000 	ldrb	r3, [r3]
     b28:	e1a01003 	mov	r1, r3
     b2c:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b30:	ebffff44 	bl	848 <putc>
     b34:	e51b300c 	ldr	r3, [fp, #-12]
     b38:	e2833001 	add	r3, r3, #1
     b3c:	e50b300c 	str	r3, [fp, #-12]
     b40:	e51b300c 	ldr	r3, [fp, #-12]
     b44:	e5d33000 	ldrb	r3, [r3]
     b48:	e3530000 	cmp	r3, #0
     b4c:	1afffff3 	bne	b20 <printf+0x150>
     b50:	ea00001d 	b	bcc <printf+0x1fc>
     b54:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b58:	e3530063 	cmp	r3, #99	; 0x63
     b5c:	1a000009 	bne	b88 <printf+0x1b8>
     b60:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b64:	e5933000 	ldr	r3, [r3]
     b68:	e6ef3073 	uxtb	r3, r3
     b6c:	e1a01003 	mov	r1, r3
     b70:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b74:	ebffff33 	bl	848 <putc>
     b78:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b7c:	e2833004 	add	r3, r3, #4
     b80:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     b84:	ea000010 	b	bcc <printf+0x1fc>
     b88:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b8c:	e3530025 	cmp	r3, #37	; 0x25
     b90:	1a000005 	bne	bac <printf+0x1dc>
     b94:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b98:	e6ef3073 	uxtb	r3, r3
     b9c:	e1a01003 	mov	r1, r3
     ba0:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     ba4:	ebffff27 	bl	848 <putc>
     ba8:	ea000007 	b	bcc <printf+0x1fc>
     bac:	e3a01025 	mov	r1, #37	; 0x25
     bb0:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     bb4:	ebffff23 	bl	848 <putc>
     bb8:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     bbc:	e6ef3073 	uxtb	r3, r3
     bc0:	e1a01003 	mov	r1, r3
     bc4:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     bc8:	ebffff1e 	bl	848 <putc>
     bcc:	e3a03000 	mov	r3, #0
     bd0:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     bd4:	e51b3010 	ldr	r3, [fp, #-16]
     bd8:	e2833001 	add	r3, r3, #1
     bdc:	e50b3010 	str	r3, [fp, #-16]
     be0:	e59b2004 	ldr	r2, [fp, #4]
     be4:	e51b3010 	ldr	r3, [fp, #-16]
     be8:	e0823003 	add	r3, r2, r3
     bec:	e5d33000 	ldrb	r3, [r3]
     bf0:	e3530000 	cmp	r3, #0
     bf4:	1affff84 	bne	a0c <printf+0x3c>
     bf8:	e59f3014 	ldr	r3, [pc, #20]	; c14 <printf+0x244>
     bfc:	e5933000 	ldr	r3, [r3]
     c00:	e1a00003 	mov	r0, r3
     c04:	e24bd004 	sub	sp, fp, #4
     c08:	e8bd4800 	pop	{fp, lr}
     c0c:	e28dd00c 	add	sp, sp, #12
     c10:	e12fff1e 	bx	lr
     c14:	000010d0 	.word	0x000010d0
     c18:	000010b4 	.word	0x000010b4

00000c1c <free>:
     c1c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     c20:	e28db000 	add	fp, sp, #0
     c24:	e24dd014 	sub	sp, sp, #20
     c28:	e50b0010 	str	r0, [fp, #-16]
     c2c:	e51b3010 	ldr	r3, [fp, #-16]
     c30:	e2433008 	sub	r3, r3, #8
     c34:	e50b300c 	str	r3, [fp, #-12]
     c38:	e59f3154 	ldr	r3, [pc, #340]	; d94 <free+0x178>
     c3c:	e5933000 	ldr	r3, [r3]
     c40:	e50b3008 	str	r3, [fp, #-8]
     c44:	ea000010 	b	c8c <free+0x70>
     c48:	e51b3008 	ldr	r3, [fp, #-8]
     c4c:	e5933000 	ldr	r3, [r3]
     c50:	e51b2008 	ldr	r2, [fp, #-8]
     c54:	e1520003 	cmp	r2, r3
     c58:	3a000008 	bcc	c80 <free+0x64>
     c5c:	e51b200c 	ldr	r2, [fp, #-12]
     c60:	e51b3008 	ldr	r3, [fp, #-8]
     c64:	e1520003 	cmp	r2, r3
     c68:	8a000010 	bhi	cb0 <free+0x94>
     c6c:	e51b3008 	ldr	r3, [fp, #-8]
     c70:	e5933000 	ldr	r3, [r3]
     c74:	e51b200c 	ldr	r2, [fp, #-12]
     c78:	e1520003 	cmp	r2, r3
     c7c:	3a00000b 	bcc	cb0 <free+0x94>
     c80:	e51b3008 	ldr	r3, [fp, #-8]
     c84:	e5933000 	ldr	r3, [r3]
     c88:	e50b3008 	str	r3, [fp, #-8]
     c8c:	e51b200c 	ldr	r2, [fp, #-12]
     c90:	e51b3008 	ldr	r3, [fp, #-8]
     c94:	e1520003 	cmp	r2, r3
     c98:	9affffea 	bls	c48 <free+0x2c>
     c9c:	e51b3008 	ldr	r3, [fp, #-8]
     ca0:	e5933000 	ldr	r3, [r3]
     ca4:	e51b200c 	ldr	r2, [fp, #-12]
     ca8:	e1520003 	cmp	r2, r3
     cac:	2affffe5 	bcs	c48 <free+0x2c>
     cb0:	e51b300c 	ldr	r3, [fp, #-12]
     cb4:	e5933004 	ldr	r3, [r3, #4]
     cb8:	e1a03183 	lsl	r3, r3, #3
     cbc:	e51b200c 	ldr	r2, [fp, #-12]
     cc0:	e0822003 	add	r2, r2, r3
     cc4:	e51b3008 	ldr	r3, [fp, #-8]
     cc8:	e5933000 	ldr	r3, [r3]
     ccc:	e1520003 	cmp	r2, r3
     cd0:	1a00000d 	bne	d0c <free+0xf0>
     cd4:	e51b300c 	ldr	r3, [fp, #-12]
     cd8:	e5932004 	ldr	r2, [r3, #4]
     cdc:	e51b3008 	ldr	r3, [fp, #-8]
     ce0:	e5933000 	ldr	r3, [r3]
     ce4:	e5933004 	ldr	r3, [r3, #4]
     ce8:	e0822003 	add	r2, r2, r3
     cec:	e51b300c 	ldr	r3, [fp, #-12]
     cf0:	e5832004 	str	r2, [r3, #4]
     cf4:	e51b3008 	ldr	r3, [fp, #-8]
     cf8:	e5933000 	ldr	r3, [r3]
     cfc:	e5932000 	ldr	r2, [r3]
     d00:	e51b300c 	ldr	r3, [fp, #-12]
     d04:	e5832000 	str	r2, [r3]
     d08:	ea000003 	b	d1c <free+0x100>
     d0c:	e51b3008 	ldr	r3, [fp, #-8]
     d10:	e5932000 	ldr	r2, [r3]
     d14:	e51b300c 	ldr	r3, [fp, #-12]
     d18:	e5832000 	str	r2, [r3]
     d1c:	e51b3008 	ldr	r3, [fp, #-8]
     d20:	e5933004 	ldr	r3, [r3, #4]
     d24:	e1a03183 	lsl	r3, r3, #3
     d28:	e51b2008 	ldr	r2, [fp, #-8]
     d2c:	e0823003 	add	r3, r2, r3
     d30:	e51b200c 	ldr	r2, [fp, #-12]
     d34:	e1520003 	cmp	r2, r3
     d38:	1a00000b 	bne	d6c <free+0x150>
     d3c:	e51b3008 	ldr	r3, [fp, #-8]
     d40:	e5932004 	ldr	r2, [r3, #4]
     d44:	e51b300c 	ldr	r3, [fp, #-12]
     d48:	e5933004 	ldr	r3, [r3, #4]
     d4c:	e0822003 	add	r2, r2, r3
     d50:	e51b3008 	ldr	r3, [fp, #-8]
     d54:	e5832004 	str	r2, [r3, #4]
     d58:	e51b300c 	ldr	r3, [fp, #-12]
     d5c:	e5932000 	ldr	r2, [r3]
     d60:	e51b3008 	ldr	r3, [fp, #-8]
     d64:	e5832000 	str	r2, [r3]
     d68:	ea000002 	b	d78 <free+0x15c>
     d6c:	e51b3008 	ldr	r3, [fp, #-8]
     d70:	e51b200c 	ldr	r2, [fp, #-12]
     d74:	e5832000 	str	r2, [r3]
     d78:	e59f2014 	ldr	r2, [pc, #20]	; d94 <free+0x178>
     d7c:	e51b3008 	ldr	r3, [fp, #-8]
     d80:	e5823000 	str	r3, [r2]
     d84:	e1a00000 	nop			; (mov r0, r0)
     d88:	e28bd000 	add	sp, fp, #0
     d8c:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     d90:	e12fff1e 	bx	lr
     d94:	000010dc 	.word	0x000010dc

00000d98 <morecore>:
     d98:	e92d4800 	push	{fp, lr}
     d9c:	e28db004 	add	fp, sp, #4
     da0:	e24dd010 	sub	sp, sp, #16
     da4:	e50b0010 	str	r0, [fp, #-16]
     da8:	e51b3010 	ldr	r3, [fp, #-16]
     dac:	e3530a01 	cmp	r3, #4096	; 0x1000
     db0:	2a000001 	bcs	dbc <morecore+0x24>
     db4:	e3a03a01 	mov	r3, #4096	; 0x1000
     db8:	e50b3010 	str	r3, [fp, #-16]
     dbc:	e51b3010 	ldr	r3, [fp, #-16]
     dc0:	e1a03183 	lsl	r3, r3, #3
     dc4:	e1a00003 	mov	r0, r3
     dc8:	ebfffe7a 	bl	7b8 <sbrk>
     dcc:	e50b0008 	str	r0, [fp, #-8]
     dd0:	e51b3008 	ldr	r3, [fp, #-8]
     dd4:	e3730001 	cmn	r3, #1
     dd8:	1a000001 	bne	de4 <morecore+0x4c>
     ddc:	e3a03000 	mov	r3, #0
     de0:	ea00000a 	b	e10 <morecore+0x78>
     de4:	e51b3008 	ldr	r3, [fp, #-8]
     de8:	e50b300c 	str	r3, [fp, #-12]
     dec:	e51b300c 	ldr	r3, [fp, #-12]
     df0:	e51b2010 	ldr	r2, [fp, #-16]
     df4:	e5832004 	str	r2, [r3, #4]
     df8:	e51b300c 	ldr	r3, [fp, #-12]
     dfc:	e2833008 	add	r3, r3, #8
     e00:	e1a00003 	mov	r0, r3
     e04:	ebffff84 	bl	c1c <free>
     e08:	e59f300c 	ldr	r3, [pc, #12]	; e1c <morecore+0x84>
     e0c:	e5933000 	ldr	r3, [r3]
     e10:	e1a00003 	mov	r0, r3
     e14:	e24bd004 	sub	sp, fp, #4
     e18:	e8bd8800 	pop	{fp, pc}
     e1c:	000010dc 	.word	0x000010dc

00000e20 <malloc>:
     e20:	e92d4800 	push	{fp, lr}
     e24:	e28db004 	add	fp, sp, #4
     e28:	e24dd018 	sub	sp, sp, #24
     e2c:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
     e30:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     e34:	e2833007 	add	r3, r3, #7
     e38:	e1a031a3 	lsr	r3, r3, #3
     e3c:	e2833001 	add	r3, r3, #1
     e40:	e50b3010 	str	r3, [fp, #-16]
     e44:	e59f3134 	ldr	r3, [pc, #308]	; f80 <malloc+0x160>
     e48:	e5933000 	ldr	r3, [r3]
     e4c:	e50b300c 	str	r3, [fp, #-12]
     e50:	e51b300c 	ldr	r3, [fp, #-12]
     e54:	e3530000 	cmp	r3, #0
     e58:	1a00000b 	bne	e8c <malloc+0x6c>
     e5c:	e59f3120 	ldr	r3, [pc, #288]	; f84 <malloc+0x164>
     e60:	e50b300c 	str	r3, [fp, #-12]
     e64:	e59f2114 	ldr	r2, [pc, #276]	; f80 <malloc+0x160>
     e68:	e51b300c 	ldr	r3, [fp, #-12]
     e6c:	e5823000 	str	r3, [r2]
     e70:	e59f3108 	ldr	r3, [pc, #264]	; f80 <malloc+0x160>
     e74:	e5933000 	ldr	r3, [r3]
     e78:	e59f2104 	ldr	r2, [pc, #260]	; f84 <malloc+0x164>
     e7c:	e5823000 	str	r3, [r2]
     e80:	e59f30fc 	ldr	r3, [pc, #252]	; f84 <malloc+0x164>
     e84:	e3a02000 	mov	r2, #0
     e88:	e5832004 	str	r2, [r3, #4]
     e8c:	e51b300c 	ldr	r3, [fp, #-12]
     e90:	e5933000 	ldr	r3, [r3]
     e94:	e50b3008 	str	r3, [fp, #-8]
     e98:	e51b3008 	ldr	r3, [fp, #-8]
     e9c:	e5933004 	ldr	r3, [r3, #4]
     ea0:	e51b2010 	ldr	r2, [fp, #-16]
     ea4:	e1520003 	cmp	r2, r3
     ea8:	8a00001e 	bhi	f28 <malloc+0x108>
     eac:	e51b3008 	ldr	r3, [fp, #-8]
     eb0:	e5933004 	ldr	r3, [r3, #4]
     eb4:	e51b2010 	ldr	r2, [fp, #-16]
     eb8:	e1520003 	cmp	r2, r3
     ebc:	1a000004 	bne	ed4 <malloc+0xb4>
     ec0:	e51b3008 	ldr	r3, [fp, #-8]
     ec4:	e5932000 	ldr	r2, [r3]
     ec8:	e51b300c 	ldr	r3, [fp, #-12]
     ecc:	e5832000 	str	r2, [r3]
     ed0:	ea00000e 	b	f10 <malloc+0xf0>
     ed4:	e51b3008 	ldr	r3, [fp, #-8]
     ed8:	e5932004 	ldr	r2, [r3, #4]
     edc:	e51b3010 	ldr	r3, [fp, #-16]
     ee0:	e0422003 	sub	r2, r2, r3
     ee4:	e51b3008 	ldr	r3, [fp, #-8]
     ee8:	e5832004 	str	r2, [r3, #4]
     eec:	e51b3008 	ldr	r3, [fp, #-8]
     ef0:	e5933004 	ldr	r3, [r3, #4]
     ef4:	e1a03183 	lsl	r3, r3, #3
     ef8:	e51b2008 	ldr	r2, [fp, #-8]
     efc:	e0823003 	add	r3, r2, r3
     f00:	e50b3008 	str	r3, [fp, #-8]
     f04:	e51b3008 	ldr	r3, [fp, #-8]
     f08:	e51b2010 	ldr	r2, [fp, #-16]
     f0c:	e5832004 	str	r2, [r3, #4]
     f10:	e59f2068 	ldr	r2, [pc, #104]	; f80 <malloc+0x160>
     f14:	e51b300c 	ldr	r3, [fp, #-12]
     f18:	e5823000 	str	r3, [r2]
     f1c:	e51b3008 	ldr	r3, [fp, #-8]
     f20:	e2833008 	add	r3, r3, #8
     f24:	ea000012 	b	f74 <malloc+0x154>
     f28:	e59f3050 	ldr	r3, [pc, #80]	; f80 <malloc+0x160>
     f2c:	e5933000 	ldr	r3, [r3]
     f30:	e51b2008 	ldr	r2, [fp, #-8]
     f34:	e1520003 	cmp	r2, r3
     f38:	1a000007 	bne	f5c <malloc+0x13c>
     f3c:	e51b0010 	ldr	r0, [fp, #-16]
     f40:	ebffff94 	bl	d98 <morecore>
     f44:	e50b0008 	str	r0, [fp, #-8]
     f48:	e51b3008 	ldr	r3, [fp, #-8]
     f4c:	e3530000 	cmp	r3, #0
     f50:	1a000001 	bne	f5c <malloc+0x13c>
     f54:	e3a03000 	mov	r3, #0
     f58:	ea000005 	b	f74 <malloc+0x154>
     f5c:	e51b3008 	ldr	r3, [fp, #-8]
     f60:	e50b300c 	str	r3, [fp, #-12]
     f64:	e51b3008 	ldr	r3, [fp, #-8]
     f68:	e5933000 	ldr	r3, [r3]
     f6c:	e50b3008 	str	r3, [fp, #-8]
     f70:	eaffffc8 	b	e98 <malloc+0x78>
     f74:	e1a00003 	mov	r0, r3
     f78:	e24bd004 	sub	sp, fp, #4
     f7c:	e8bd8800 	pop	{fp, pc}
     f80:	000010dc 	.word	0x000010dc
     f84:	000010d4 	.word	0x000010d4

00000f88 <__udivsi3>:
     f88:	e2512001 	subs	r2, r1, #1
     f8c:	012fff1e 	bxeq	lr
     f90:	3a000036 	bcc	1070 <__udivsi3+0xe8>
     f94:	e1500001 	cmp	r0, r1
     f98:	9a000022 	bls	1028 <__udivsi3+0xa0>
     f9c:	e1110002 	tst	r1, r2
     fa0:	0a000023 	beq	1034 <__udivsi3+0xac>
     fa4:	e311020e 	tst	r1, #-536870912	; 0xe0000000
     fa8:	01a01181 	lsleq	r1, r1, #3
     fac:	03a03008 	moveq	r3, #8
     fb0:	13a03001 	movne	r3, #1
     fb4:	e3510201 	cmp	r1, #268435456	; 0x10000000
     fb8:	31510000 	cmpcc	r1, r0
     fbc:	31a01201 	lslcc	r1, r1, #4
     fc0:	31a03203 	lslcc	r3, r3, #4
     fc4:	3afffffa 	bcc	fb4 <__udivsi3+0x2c>
     fc8:	e3510102 	cmp	r1, #-2147483648	; 0x80000000
     fcc:	31510000 	cmpcc	r1, r0
     fd0:	31a01081 	lslcc	r1, r1, #1
     fd4:	31a03083 	lslcc	r3, r3, #1
     fd8:	3afffffa 	bcc	fc8 <__udivsi3+0x40>
     fdc:	e3a02000 	mov	r2, #0
     fe0:	e1500001 	cmp	r0, r1
     fe4:	20400001 	subcs	r0, r0, r1
     fe8:	21822003 	orrcs	r2, r2, r3
     fec:	e15000a1 	cmp	r0, r1, lsr #1
     ff0:	204000a1 	subcs	r0, r0, r1, lsr #1
     ff4:	218220a3 	orrcs	r2, r2, r3, lsr #1
     ff8:	e1500121 	cmp	r0, r1, lsr #2
     ffc:	20400121 	subcs	r0, r0, r1, lsr #2
    1000:	21822123 	orrcs	r2, r2, r3, lsr #2
    1004:	e15001a1 	cmp	r0, r1, lsr #3
    1008:	204001a1 	subcs	r0, r0, r1, lsr #3
    100c:	218221a3 	orrcs	r2, r2, r3, lsr #3
    1010:	e3500000 	cmp	r0, #0
    1014:	11b03223 	lsrsne	r3, r3, #4
    1018:	11a01221 	lsrne	r1, r1, #4
    101c:	1affffef 	bne	fe0 <__udivsi3+0x58>
    1020:	e1a00002 	mov	r0, r2
    1024:	e12fff1e 	bx	lr
    1028:	03a00001 	moveq	r0, #1
    102c:	13a00000 	movne	r0, #0
    1030:	e12fff1e 	bx	lr
    1034:	e3510801 	cmp	r1, #65536	; 0x10000
    1038:	21a01821 	lsrcs	r1, r1, #16
    103c:	23a02010 	movcs	r2, #16
    1040:	33a02000 	movcc	r2, #0
    1044:	e3510c01 	cmp	r1, #256	; 0x100
    1048:	21a01421 	lsrcs	r1, r1, #8
    104c:	22822008 	addcs	r2, r2, #8
    1050:	e3510010 	cmp	r1, #16
    1054:	21a01221 	lsrcs	r1, r1, #4
    1058:	22822004 	addcs	r2, r2, #4
    105c:	e3510004 	cmp	r1, #4
    1060:	82822003 	addhi	r2, r2, #3
    1064:	908220a1 	addls	r2, r2, r1, lsr #1
    1068:	e1a00230 	lsr	r0, r0, r2
    106c:	e12fff1e 	bx	lr
    1070:	e3500000 	cmp	r0, #0
    1074:	13e00000 	mvnne	r0, #0
    1078:	ea000007 	b	109c <__aeabi_idiv0>

0000107c <__aeabi_uidivmod>:
    107c:	e3510000 	cmp	r1, #0
    1080:	0afffffa 	beq	1070 <__udivsi3+0xe8>
    1084:	e92d4003 	push	{r0, r1, lr}
    1088:	ebffffbe 	bl	f88 <__udivsi3>
    108c:	e8bd4006 	pop	{r1, r2, lr}
    1090:	e0030092 	mul	r3, r2, r0
    1094:	e0411003 	sub	r1, r1, r3
    1098:	e12fff1e 	bx	lr

0000109c <__aeabi_idiv0>:
    109c:	e12fff1e 	bx	lr
