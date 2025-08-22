
_ps:     file format elf32-littlearm


Disassembly of section .text:

00000000 <main>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24dd008 	sub	sp, sp, #8
       c:	e50b0008 	str	r0, [fp, #-8]
      10:	e50b100c 	str	r1, [fp, #-12]
      14:	eb0001e7 	bl	7b8 <ps>
      18:	eb000132 	bl	4e8 <exit>

0000001c <strcpy>:
      1c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
      20:	e28db000 	add	fp, sp, #0
      24:	e24dd014 	sub	sp, sp, #20
      28:	e50b0010 	str	r0, [fp, #-16]
      2c:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
      30:	e51b3010 	ldr	r3, [fp, #-16]
      34:	e50b3008 	str	r3, [fp, #-8]
      38:	e1a00000 	nop			; (mov r0, r0)
      3c:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
      40:	e2823001 	add	r3, r2, #1
      44:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
      48:	e51b3010 	ldr	r3, [fp, #-16]
      4c:	e2831001 	add	r1, r3, #1
      50:	e50b1010 	str	r1, [fp, #-16]
      54:	e5d22000 	ldrb	r2, [r2]
      58:	e5c32000 	strb	r2, [r3]
      5c:	e5d33000 	ldrb	r3, [r3]
      60:	e3530000 	cmp	r3, #0
      64:	1afffff4 	bne	3c <strcpy+0x20>
      68:	e51b3008 	ldr	r3, [fp, #-8]
      6c:	e1a00003 	mov	r0, r3
      70:	e28bd000 	add	sp, fp, #0
      74:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
      78:	e12fff1e 	bx	lr

0000007c <strcmp>:
      7c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
      80:	e28db000 	add	fp, sp, #0
      84:	e24dd00c 	sub	sp, sp, #12
      88:	e50b0008 	str	r0, [fp, #-8]
      8c:	e50b100c 	str	r1, [fp, #-12]
      90:	ea000005 	b	ac <strcmp+0x30>
      94:	e51b3008 	ldr	r3, [fp, #-8]
      98:	e2833001 	add	r3, r3, #1
      9c:	e50b3008 	str	r3, [fp, #-8]
      a0:	e51b300c 	ldr	r3, [fp, #-12]
      a4:	e2833001 	add	r3, r3, #1
      a8:	e50b300c 	str	r3, [fp, #-12]
      ac:	e51b3008 	ldr	r3, [fp, #-8]
      b0:	e5d33000 	ldrb	r3, [r3]
      b4:	e3530000 	cmp	r3, #0
      b8:	0a000005 	beq	d4 <strcmp+0x58>
      bc:	e51b3008 	ldr	r3, [fp, #-8]
      c0:	e5d32000 	ldrb	r2, [r3]
      c4:	e51b300c 	ldr	r3, [fp, #-12]
      c8:	e5d33000 	ldrb	r3, [r3]
      cc:	e1520003 	cmp	r2, r3
      d0:	0affffef 	beq	94 <strcmp+0x18>
      d4:	e51b3008 	ldr	r3, [fp, #-8]
      d8:	e5d33000 	ldrb	r3, [r3]
      dc:	e1a02003 	mov	r2, r3
      e0:	e51b300c 	ldr	r3, [fp, #-12]
      e4:	e5d33000 	ldrb	r3, [r3]
      e8:	e0423003 	sub	r3, r2, r3
      ec:	e1a00003 	mov	r0, r3
      f0:	e28bd000 	add	sp, fp, #0
      f4:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
      f8:	e12fff1e 	bx	lr

000000fc <strncpy>:
      fc:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     100:	e28db000 	add	fp, sp, #0
     104:	e24dd01c 	sub	sp, sp, #28
     108:	e50b0010 	str	r0, [fp, #-16]
     10c:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     110:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     114:	e51b3010 	ldr	r3, [fp, #-16]
     118:	e50b3008 	str	r3, [fp, #-8]
     11c:	e1a00000 	nop			; (mov r0, r0)
     120:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     124:	e2432001 	sub	r2, r3, #1
     128:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     12c:	e3530000 	cmp	r3, #0
     130:	da00000a 	ble	160 <strncpy+0x64>
     134:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     138:	e2823001 	add	r3, r2, #1
     13c:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     140:	e51b3010 	ldr	r3, [fp, #-16]
     144:	e2831001 	add	r1, r3, #1
     148:	e50b1010 	str	r1, [fp, #-16]
     14c:	e5d22000 	ldrb	r2, [r2]
     150:	e5c32000 	strb	r2, [r3]
     154:	e5d33000 	ldrb	r3, [r3]
     158:	e3530000 	cmp	r3, #0
     15c:	1affffef 	bne	120 <strncpy+0x24>
     160:	e51b3008 	ldr	r3, [fp, #-8]
     164:	e1a00003 	mov	r0, r3
     168:	e28bd000 	add	sp, fp, #0
     16c:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     170:	e12fff1e 	bx	lr

00000174 <memset>:
     174:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     178:	e28db000 	add	fp, sp, #0
     17c:	e24dd01c 	sub	sp, sp, #28
     180:	e50b0010 	str	r0, [fp, #-16]
     184:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     188:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     18c:	e51b3010 	ldr	r3, [fp, #-16]
     190:	e50b3008 	str	r3, [fp, #-8]
     194:	ea000005 	b	1b0 <memset+0x3c>
     198:	e51b3008 	ldr	r3, [fp, #-8]
     19c:	e2832001 	add	r2, r3, #1
     1a0:	e50b2008 	str	r2, [fp, #-8]
     1a4:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     1a8:	e6ef2072 	uxtb	r2, r2
     1ac:	e5c32000 	strb	r2, [r3]
     1b0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     1b4:	e2432001 	sub	r2, r3, #1
     1b8:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     1bc:	e3530000 	cmp	r3, #0
     1c0:	1afffff4 	bne	198 <memset+0x24>
     1c4:	e51b3010 	ldr	r3, [fp, #-16]
     1c8:	e1a00003 	mov	r0, r3
     1cc:	e28bd000 	add	sp, fp, #0
     1d0:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     1d4:	e12fff1e 	bx	lr

000001d8 <strchr>:
     1d8:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     1dc:	e28db000 	add	fp, sp, #0
     1e0:	e24dd00c 	sub	sp, sp, #12
     1e4:	e50b0008 	str	r0, [fp, #-8]
     1e8:	e1a03001 	mov	r3, r1
     1ec:	e54b3009 	strb	r3, [fp, #-9]
     1f0:	ea000009 	b	21c <strchr+0x44>
     1f4:	e51b3008 	ldr	r3, [fp, #-8]
     1f8:	e5d33000 	ldrb	r3, [r3]
     1fc:	e55b2009 	ldrb	r2, [fp, #-9]
     200:	e1520003 	cmp	r2, r3
     204:	1a000001 	bne	210 <strchr+0x38>
     208:	e51b3008 	ldr	r3, [fp, #-8]
     20c:	ea000007 	b	230 <strchr+0x58>
     210:	e51b3008 	ldr	r3, [fp, #-8]
     214:	e2833001 	add	r3, r3, #1
     218:	e50b3008 	str	r3, [fp, #-8]
     21c:	e51b3008 	ldr	r3, [fp, #-8]
     220:	e5d33000 	ldrb	r3, [r3]
     224:	e3530000 	cmp	r3, #0
     228:	1afffff1 	bne	1f4 <strchr+0x1c>
     22c:	e3a03000 	mov	r3, #0
     230:	e1a00003 	mov	r0, r3
     234:	e28bd000 	add	sp, fp, #0
     238:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     23c:	e12fff1e 	bx	lr

00000240 <atoi>:
     240:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     244:	e28db000 	add	fp, sp, #0
     248:	e24dd014 	sub	sp, sp, #20
     24c:	e50b0010 	str	r0, [fp, #-16]
     250:	e3a03000 	mov	r3, #0
     254:	e50b3008 	str	r3, [fp, #-8]
     258:	e3a03001 	mov	r3, #1
     25c:	e50b300c 	str	r3, [fp, #-12]
     260:	ea000002 	b	270 <atoi+0x30>
     264:	e51b3010 	ldr	r3, [fp, #-16]
     268:	e2833001 	add	r3, r3, #1
     26c:	e50b3010 	str	r3, [fp, #-16]
     270:	e51b3010 	ldr	r3, [fp, #-16]
     274:	e5d33000 	ldrb	r3, [r3]
     278:	e3530020 	cmp	r3, #32
     27c:	0afffff8 	beq	264 <atoi+0x24>
     280:	e51b3010 	ldr	r3, [fp, #-16]
     284:	e5d33000 	ldrb	r3, [r3]
     288:	e3530009 	cmp	r3, #9
     28c:	0afffff4 	beq	264 <atoi+0x24>
     290:	e51b3010 	ldr	r3, [fp, #-16]
     294:	e5d33000 	ldrb	r3, [r3]
     298:	e353002d 	cmp	r3, #45	; 0x2d
     29c:	1a000013 	bne	2f0 <atoi+0xb0>
     2a0:	e3e03000 	mvn	r3, #0
     2a4:	e50b300c 	str	r3, [fp, #-12]
     2a8:	e51b3010 	ldr	r3, [fp, #-16]
     2ac:	e2833001 	add	r3, r3, #1
     2b0:	e50b3010 	str	r3, [fp, #-16]
     2b4:	ea00000d 	b	2f0 <atoi+0xb0>
     2b8:	e51b2008 	ldr	r2, [fp, #-8]
     2bc:	e1a03002 	mov	r3, r2
     2c0:	e1a03103 	lsl	r3, r3, #2
     2c4:	e0833002 	add	r3, r3, r2
     2c8:	e1a03083 	lsl	r3, r3, #1
     2cc:	e1a02003 	mov	r2, r3
     2d0:	e51b3010 	ldr	r3, [fp, #-16]
     2d4:	e5d33000 	ldrb	r3, [r3]
     2d8:	e2433030 	sub	r3, r3, #48	; 0x30
     2dc:	e0823003 	add	r3, r2, r3
     2e0:	e50b3008 	str	r3, [fp, #-8]
     2e4:	e51b3010 	ldr	r3, [fp, #-16]
     2e8:	e2833001 	add	r3, r3, #1
     2ec:	e50b3010 	str	r3, [fp, #-16]
     2f0:	e51b3010 	ldr	r3, [fp, #-16]
     2f4:	e5d33000 	ldrb	r3, [r3]
     2f8:	e353002f 	cmp	r3, #47	; 0x2f
     2fc:	9a000003 	bls	310 <atoi+0xd0>
     300:	e51b3010 	ldr	r3, [fp, #-16]
     304:	e5d33000 	ldrb	r3, [r3]
     308:	e3530039 	cmp	r3, #57	; 0x39
     30c:	9affffe9 	bls	2b8 <atoi+0x78>
     310:	e51b300c 	ldr	r3, [fp, #-12]
     314:	e51b2008 	ldr	r2, [fp, #-8]
     318:	e0030392 	mul	r3, r2, r3
     31c:	e1a00003 	mov	r0, r3
     320:	e28bd000 	add	sp, fp, #0
     324:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     328:	e12fff1e 	bx	lr

0000032c <strlen>:
     32c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     330:	e28db000 	add	fp, sp, #0
     334:	e24dd014 	sub	sp, sp, #20
     338:	e50b0010 	str	r0, [fp, #-16]
     33c:	e3a03000 	mov	r3, #0
     340:	e50b3008 	str	r3, [fp, #-8]
     344:	ea000002 	b	354 <strlen+0x28>
     348:	e51b3008 	ldr	r3, [fp, #-8]
     34c:	e2833001 	add	r3, r3, #1
     350:	e50b3008 	str	r3, [fp, #-8]
     354:	e51b3008 	ldr	r3, [fp, #-8]
     358:	e51b2010 	ldr	r2, [fp, #-16]
     35c:	e0823003 	add	r3, r2, r3
     360:	e5d33000 	ldrb	r3, [r3]
     364:	e3530000 	cmp	r3, #0
     368:	1afffff6 	bne	348 <strlen+0x1c>
     36c:	e51b3008 	ldr	r3, [fp, #-8]
     370:	e1a00003 	mov	r0, r3
     374:	e28bd000 	add	sp, fp, #0
     378:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     37c:	e12fff1e 	bx	lr

00000380 <memmove>:
     380:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     384:	e28db000 	add	fp, sp, #0
     388:	e24dd01c 	sub	sp, sp, #28
     38c:	e50b0010 	str	r0, [fp, #-16]
     390:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     394:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     398:	e51b3010 	ldr	r3, [fp, #-16]
     39c:	e50b3008 	str	r3, [fp, #-8]
     3a0:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     3a4:	e50b300c 	str	r3, [fp, #-12]
     3a8:	e51b200c 	ldr	r2, [fp, #-12]
     3ac:	e51b3008 	ldr	r3, [fp, #-8]
     3b0:	e1520003 	cmp	r2, r3
     3b4:	2a000020 	bcs	43c <memmove+0xbc>
     3b8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     3bc:	e51b200c 	ldr	r2, [fp, #-12]
     3c0:	e0823003 	add	r3, r2, r3
     3c4:	e50b300c 	str	r3, [fp, #-12]
     3c8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     3cc:	e51b2008 	ldr	r2, [fp, #-8]
     3d0:	e0823003 	add	r3, r2, r3
     3d4:	e50b3008 	str	r3, [fp, #-8]
     3d8:	ea000009 	b	404 <memmove+0x84>
     3dc:	e51b300c 	ldr	r3, [fp, #-12]
     3e0:	e2433001 	sub	r3, r3, #1
     3e4:	e50b300c 	str	r3, [fp, #-12]
     3e8:	e51b3008 	ldr	r3, [fp, #-8]
     3ec:	e2433001 	sub	r3, r3, #1
     3f0:	e50b3008 	str	r3, [fp, #-8]
     3f4:	e51b300c 	ldr	r3, [fp, #-12]
     3f8:	e5d32000 	ldrb	r2, [r3]
     3fc:	e51b3008 	ldr	r3, [fp, #-8]
     400:	e5c32000 	strb	r2, [r3]
     404:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     408:	e2432001 	sub	r2, r3, #1
     40c:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     410:	e3530000 	cmp	r3, #0
     414:	cafffff0 	bgt	3dc <memmove+0x5c>
     418:	ea00000c 	b	450 <memmove+0xd0>
     41c:	e51b200c 	ldr	r2, [fp, #-12]
     420:	e2823001 	add	r3, r2, #1
     424:	e50b300c 	str	r3, [fp, #-12]
     428:	e51b3008 	ldr	r3, [fp, #-8]
     42c:	e2831001 	add	r1, r3, #1
     430:	e50b1008 	str	r1, [fp, #-8]
     434:	e5d22000 	ldrb	r2, [r2]
     438:	e5c32000 	strb	r2, [r3]
     43c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     440:	e2432001 	sub	r2, r3, #1
     444:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     448:	e3530000 	cmp	r3, #0
     44c:	cafffff2 	bgt	41c <memmove+0x9c>
     450:	e51b3010 	ldr	r3, [fp, #-16]
     454:	e1a00003 	mov	r0, r3
     458:	e28bd000 	add	sp, fp, #0
     45c:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     460:	e12fff1e 	bx	lr

00000464 <stat>:
     464:	e92d4800 	push	{fp, lr}
     468:	e28db004 	add	fp, sp, #4
     46c:	e24dd010 	sub	sp, sp, #16
     470:	e50b0010 	str	r0, [fp, #-16]
     474:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     478:	e3a01000 	mov	r1, #0
     47c:	e51b0010 	ldr	r0, [fp, #-16]
     480:	eb000060 	bl	608 <open>
     484:	e50b0008 	str	r0, [fp, #-8]
     488:	e51b3008 	ldr	r3, [fp, #-8]
     48c:	e3530000 	cmp	r3, #0
     490:	aa000001 	bge	49c <stat+0x38>
     494:	e3e03000 	mvn	r3, #0
     498:	ea000006 	b	4b8 <stat+0x54>
     49c:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
     4a0:	e51b0008 	ldr	r0, [fp, #-8]
     4a4:	eb000072 	bl	674 <fstat>
     4a8:	e50b000c 	str	r0, [fp, #-12]
     4ac:	e51b0008 	ldr	r0, [fp, #-8]
     4b0:	eb000039 	bl	59c <close>
     4b4:	e51b300c 	ldr	r3, [fp, #-12]
     4b8:	e1a00003 	mov	r0, r3
     4bc:	e24bd004 	sub	sp, fp, #4
     4c0:	e8bd8800 	pop	{fp, pc}

000004c4 <fork>:
     4c4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     4c8:	e1a04003 	mov	r4, r3
     4cc:	e1a03002 	mov	r3, r2
     4d0:	e1a02001 	mov	r2, r1
     4d4:	e1a01000 	mov	r1, r0
     4d8:	e3a00001 	mov	r0, #1
     4dc:	ef000000 	svc	0x00000000
     4e0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     4e4:	e12fff1e 	bx	lr

000004e8 <exit>:
     4e8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     4ec:	e1a04003 	mov	r4, r3
     4f0:	e1a03002 	mov	r3, r2
     4f4:	e1a02001 	mov	r2, r1
     4f8:	e1a01000 	mov	r1, r0
     4fc:	e3a00002 	mov	r0, #2
     500:	ef000000 	svc	0x00000000
     504:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     508:	e12fff1e 	bx	lr

0000050c <wait>:
     50c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     510:	e1a04003 	mov	r4, r3
     514:	e1a03002 	mov	r3, r2
     518:	e1a02001 	mov	r2, r1
     51c:	e1a01000 	mov	r1, r0
     520:	e3a00003 	mov	r0, #3
     524:	ef000000 	svc	0x00000000
     528:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     52c:	e12fff1e 	bx	lr

00000530 <pipe>:
     530:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     534:	e1a04003 	mov	r4, r3
     538:	e1a03002 	mov	r3, r2
     53c:	e1a02001 	mov	r2, r1
     540:	e1a01000 	mov	r1, r0
     544:	e3a00004 	mov	r0, #4
     548:	ef000000 	svc	0x00000000
     54c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     550:	e12fff1e 	bx	lr

00000554 <read>:
     554:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     558:	e1a04003 	mov	r4, r3
     55c:	e1a03002 	mov	r3, r2
     560:	e1a02001 	mov	r2, r1
     564:	e1a01000 	mov	r1, r0
     568:	e3a00005 	mov	r0, #5
     56c:	ef000000 	svc	0x00000000
     570:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     574:	e12fff1e 	bx	lr

00000578 <write>:
     578:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     57c:	e1a04003 	mov	r4, r3
     580:	e1a03002 	mov	r3, r2
     584:	e1a02001 	mov	r2, r1
     588:	e1a01000 	mov	r1, r0
     58c:	e3a00010 	mov	r0, #16
     590:	ef000000 	svc	0x00000000
     594:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     598:	e12fff1e 	bx	lr

0000059c <close>:
     59c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     5a0:	e1a04003 	mov	r4, r3
     5a4:	e1a03002 	mov	r3, r2
     5a8:	e1a02001 	mov	r2, r1
     5ac:	e1a01000 	mov	r1, r0
     5b0:	e3a00015 	mov	r0, #21
     5b4:	ef000000 	svc	0x00000000
     5b8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     5bc:	e12fff1e 	bx	lr

000005c0 <kill>:
     5c0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     5c4:	e1a04003 	mov	r4, r3
     5c8:	e1a03002 	mov	r3, r2
     5cc:	e1a02001 	mov	r2, r1
     5d0:	e1a01000 	mov	r1, r0
     5d4:	e3a00006 	mov	r0, #6
     5d8:	ef000000 	svc	0x00000000
     5dc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     5e0:	e12fff1e 	bx	lr

000005e4 <exec>:
     5e4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     5e8:	e1a04003 	mov	r4, r3
     5ec:	e1a03002 	mov	r3, r2
     5f0:	e1a02001 	mov	r2, r1
     5f4:	e1a01000 	mov	r1, r0
     5f8:	e3a00007 	mov	r0, #7
     5fc:	ef000000 	svc	0x00000000
     600:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     604:	e12fff1e 	bx	lr

00000608 <open>:
     608:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     60c:	e1a04003 	mov	r4, r3
     610:	e1a03002 	mov	r3, r2
     614:	e1a02001 	mov	r2, r1
     618:	e1a01000 	mov	r1, r0
     61c:	e3a0000f 	mov	r0, #15
     620:	ef000000 	svc	0x00000000
     624:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     628:	e12fff1e 	bx	lr

0000062c <mknod>:
     62c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     630:	e1a04003 	mov	r4, r3
     634:	e1a03002 	mov	r3, r2
     638:	e1a02001 	mov	r2, r1
     63c:	e1a01000 	mov	r1, r0
     640:	e3a00011 	mov	r0, #17
     644:	ef000000 	svc	0x00000000
     648:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     64c:	e12fff1e 	bx	lr

00000650 <unlink>:
     650:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     654:	e1a04003 	mov	r4, r3
     658:	e1a03002 	mov	r3, r2
     65c:	e1a02001 	mov	r2, r1
     660:	e1a01000 	mov	r1, r0
     664:	e3a00012 	mov	r0, #18
     668:	ef000000 	svc	0x00000000
     66c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     670:	e12fff1e 	bx	lr

00000674 <fstat>:
     674:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     678:	e1a04003 	mov	r4, r3
     67c:	e1a03002 	mov	r3, r2
     680:	e1a02001 	mov	r2, r1
     684:	e1a01000 	mov	r1, r0
     688:	e3a00008 	mov	r0, #8
     68c:	ef000000 	svc	0x00000000
     690:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     694:	e12fff1e 	bx	lr

00000698 <link>:
     698:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     69c:	e1a04003 	mov	r4, r3
     6a0:	e1a03002 	mov	r3, r2
     6a4:	e1a02001 	mov	r2, r1
     6a8:	e1a01000 	mov	r1, r0
     6ac:	e3a00013 	mov	r0, #19
     6b0:	ef000000 	svc	0x00000000
     6b4:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     6b8:	e12fff1e 	bx	lr

000006bc <mkdir>:
     6bc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6c0:	e1a04003 	mov	r4, r3
     6c4:	e1a03002 	mov	r3, r2
     6c8:	e1a02001 	mov	r2, r1
     6cc:	e1a01000 	mov	r1, r0
     6d0:	e3a00014 	mov	r0, #20
     6d4:	ef000000 	svc	0x00000000
     6d8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     6dc:	e12fff1e 	bx	lr

000006e0 <chdir>:
     6e0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6e4:	e1a04003 	mov	r4, r3
     6e8:	e1a03002 	mov	r3, r2
     6ec:	e1a02001 	mov	r2, r1
     6f0:	e1a01000 	mov	r1, r0
     6f4:	e3a00009 	mov	r0, #9
     6f8:	ef000000 	svc	0x00000000
     6fc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     700:	e12fff1e 	bx	lr

00000704 <dup>:
     704:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     708:	e1a04003 	mov	r4, r3
     70c:	e1a03002 	mov	r3, r2
     710:	e1a02001 	mov	r2, r1
     714:	e1a01000 	mov	r1, r0
     718:	e3a0000a 	mov	r0, #10
     71c:	ef000000 	svc	0x00000000
     720:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     724:	e12fff1e 	bx	lr

00000728 <getpid>:
     728:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     72c:	e1a04003 	mov	r4, r3
     730:	e1a03002 	mov	r3, r2
     734:	e1a02001 	mov	r2, r1
     738:	e1a01000 	mov	r1, r0
     73c:	e3a0000b 	mov	r0, #11
     740:	ef000000 	svc	0x00000000
     744:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     748:	e12fff1e 	bx	lr

0000074c <sbrk>:
     74c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     750:	e1a04003 	mov	r4, r3
     754:	e1a03002 	mov	r3, r2
     758:	e1a02001 	mov	r2, r1
     75c:	e1a01000 	mov	r1, r0
     760:	e3a0000c 	mov	r0, #12
     764:	ef000000 	svc	0x00000000
     768:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     76c:	e12fff1e 	bx	lr

00000770 <sleep>:
     770:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     774:	e1a04003 	mov	r4, r3
     778:	e1a03002 	mov	r3, r2
     77c:	e1a02001 	mov	r2, r1
     780:	e1a01000 	mov	r1, r0
     784:	e3a0000d 	mov	r0, #13
     788:	ef000000 	svc	0x00000000
     78c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     790:	e12fff1e 	bx	lr

00000794 <uptime>:
     794:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     798:	e1a04003 	mov	r4, r3
     79c:	e1a03002 	mov	r3, r2
     7a0:	e1a02001 	mov	r2, r1
     7a4:	e1a01000 	mov	r1, r0
     7a8:	e3a0000e 	mov	r0, #14
     7ac:	ef000000 	svc	0x00000000
     7b0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7b4:	e12fff1e 	bx	lr

000007b8 <ps>:
     7b8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7bc:	e1a04003 	mov	r4, r3
     7c0:	e1a03002 	mov	r3, r2
     7c4:	e1a02001 	mov	r2, r1
     7c8:	e1a01000 	mov	r1, r0
     7cc:	e3a00016 	mov	r0, #22
     7d0:	ef000000 	svc	0x00000000
     7d4:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7d8:	e12fff1e 	bx	lr

000007dc <putc>:
     7dc:	e92d4800 	push	{fp, lr}
     7e0:	e28db004 	add	fp, sp, #4
     7e4:	e24dd008 	sub	sp, sp, #8
     7e8:	e50b0008 	str	r0, [fp, #-8]
     7ec:	e1a03001 	mov	r3, r1
     7f0:	e54b3009 	strb	r3, [fp, #-9]
     7f4:	e24b3009 	sub	r3, fp, #9
     7f8:	e3a02001 	mov	r2, #1
     7fc:	e1a01003 	mov	r1, r3
     800:	e51b0008 	ldr	r0, [fp, #-8]
     804:	ebffff5b 	bl	578 <write>
     808:	e59f3018 	ldr	r3, [pc, #24]	; 828 <putc+0x4c>
     80c:	e5933000 	ldr	r3, [r3]
     810:	e2833001 	add	r3, r3, #1
     814:	e59f200c 	ldr	r2, [pc, #12]	; 828 <putc+0x4c>
     818:	e5823000 	str	r3, [r2]
     81c:	e1a00000 	nop			; (mov r0, r0)
     820:	e24bd004 	sub	sp, fp, #4
     824:	e8bd8800 	pop	{fp, pc}
     828:	00001050 	.word	0x00001050

0000082c <printint>:
     82c:	e92d4800 	push	{fp, lr}
     830:	e28db004 	add	fp, sp, #4
     834:	e24dd030 	sub	sp, sp, #48	; 0x30
     838:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
     83c:	e50b102c 	str	r1, [fp, #-44]	; 0xffffffd4
     840:	e50b2030 	str	r2, [fp, #-48]	; 0xffffffd0
     844:	e50b3034 	str	r3, [fp, #-52]	; 0xffffffcc
     848:	e3a03000 	mov	r3, #0
     84c:	e50b300c 	str	r3, [fp, #-12]
     850:	e51b3034 	ldr	r3, [fp, #-52]	; 0xffffffcc
     854:	e3530000 	cmp	r3, #0
     858:	0a000008 	beq	880 <printint+0x54>
     85c:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     860:	e3530000 	cmp	r3, #0
     864:	aa000005 	bge	880 <printint+0x54>
     868:	e3a03001 	mov	r3, #1
     86c:	e50b300c 	str	r3, [fp, #-12]
     870:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     874:	e2633000 	rsb	r3, r3, #0
     878:	e50b3010 	str	r3, [fp, #-16]
     87c:	ea000001 	b	888 <printint+0x5c>
     880:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     884:	e50b3010 	str	r3, [fp, #-16]
     888:	e3a03000 	mov	r3, #0
     88c:	e50b3008 	str	r3, [fp, #-8]
     890:	e51b2030 	ldr	r2, [fp, #-48]	; 0xffffffd0
     894:	e51b3010 	ldr	r3, [fp, #-16]
     898:	e1a01002 	mov	r1, r2
     89c:	e1a00003 	mov	r0, r3
     8a0:	eb0001da 	bl	1010 <__aeabi_uidivmod>
     8a4:	e1a03001 	mov	r3, r1
     8a8:	e1a01003 	mov	r1, r3
     8ac:	e51b3008 	ldr	r3, [fp, #-8]
     8b0:	e2832001 	add	r2, r3, #1
     8b4:	e50b2008 	str	r2, [fp, #-8]
     8b8:	e59f20a0 	ldr	r2, [pc, #160]	; 960 <printint+0x134>
     8bc:	e7d22001 	ldrb	r2, [r2, r1]
     8c0:	e2433004 	sub	r3, r3, #4
     8c4:	e083300b 	add	r3, r3, fp
     8c8:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     8cc:	e51b3030 	ldr	r3, [fp, #-48]	; 0xffffffd0
     8d0:	e1a01003 	mov	r1, r3
     8d4:	e51b0010 	ldr	r0, [fp, #-16]
     8d8:	eb00018f 	bl	f1c <__udivsi3>
     8dc:	e1a03000 	mov	r3, r0
     8e0:	e50b3010 	str	r3, [fp, #-16]
     8e4:	e51b3010 	ldr	r3, [fp, #-16]
     8e8:	e3530000 	cmp	r3, #0
     8ec:	1affffe7 	bne	890 <printint+0x64>
     8f0:	e51b300c 	ldr	r3, [fp, #-12]
     8f4:	e3530000 	cmp	r3, #0
     8f8:	0a00000e 	beq	938 <printint+0x10c>
     8fc:	e51b3008 	ldr	r3, [fp, #-8]
     900:	e2832001 	add	r2, r3, #1
     904:	e50b2008 	str	r2, [fp, #-8]
     908:	e2433004 	sub	r3, r3, #4
     90c:	e083300b 	add	r3, r3, fp
     910:	e3a0202d 	mov	r2, #45	; 0x2d
     914:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     918:	ea000006 	b	938 <printint+0x10c>
     91c:	e24b2020 	sub	r2, fp, #32
     920:	e51b3008 	ldr	r3, [fp, #-8]
     924:	e0823003 	add	r3, r2, r3
     928:	e5d33000 	ldrb	r3, [r3]
     92c:	e1a01003 	mov	r1, r3
     930:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
     934:	ebffffa8 	bl	7dc <putc>
     938:	e51b3008 	ldr	r3, [fp, #-8]
     93c:	e2433001 	sub	r3, r3, #1
     940:	e50b3008 	str	r3, [fp, #-8]
     944:	e51b3008 	ldr	r3, [fp, #-8]
     948:	e3530000 	cmp	r3, #0
     94c:	aafffff2 	bge	91c <printint+0xf0>
     950:	e1a00000 	nop			; (mov r0, r0)
     954:	e1a00000 	nop			; (mov r0, r0)
     958:	e24bd004 	sub	sp, fp, #4
     95c:	e8bd8800 	pop	{fp, pc}
     960:	0000103c 	.word	0x0000103c

00000964 <printf>:
     964:	e92d000e 	push	{r1, r2, r3}
     968:	e92d4800 	push	{fp, lr}
     96c:	e28db004 	add	fp, sp, #4
     970:	e24dd024 	sub	sp, sp, #36	; 0x24
     974:	e50b0024 	str	r0, [fp, #-36]	; 0xffffffdc
     978:	e59f3228 	ldr	r3, [pc, #552]	; ba8 <printf+0x244>
     97c:	e3a02000 	mov	r2, #0
     980:	e5832000 	str	r2, [r3]
     984:	e3a03000 	mov	r3, #0
     988:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     98c:	e28b3008 	add	r3, fp, #8
     990:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     994:	e3a03000 	mov	r3, #0
     998:	e50b3010 	str	r3, [fp, #-16]
     99c:	ea000074 	b	b74 <printf+0x210>
     9a0:	e59b2004 	ldr	r2, [fp, #4]
     9a4:	e51b3010 	ldr	r3, [fp, #-16]
     9a8:	e0823003 	add	r3, r2, r3
     9ac:	e5d33000 	ldrb	r3, [r3]
     9b0:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
     9b4:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     9b8:	e3530000 	cmp	r3, #0
     9bc:	1a00000b 	bne	9f0 <printf+0x8c>
     9c0:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     9c4:	e3530025 	cmp	r3, #37	; 0x25
     9c8:	1a000002 	bne	9d8 <printf+0x74>
     9cc:	e3a03025 	mov	r3, #37	; 0x25
     9d0:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     9d4:	ea000063 	b	b68 <printf+0x204>
     9d8:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     9dc:	e6ef3073 	uxtb	r3, r3
     9e0:	e1a01003 	mov	r1, r3
     9e4:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     9e8:	ebffff7b 	bl	7dc <putc>
     9ec:	ea00005d 	b	b68 <printf+0x204>
     9f0:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     9f4:	e3530025 	cmp	r3, #37	; 0x25
     9f8:	1a00005a 	bne	b68 <printf+0x204>
     9fc:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     a00:	e3530064 	cmp	r3, #100	; 0x64
     a04:	1a00000a 	bne	a34 <printf+0xd0>
     a08:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     a0c:	e5933000 	ldr	r3, [r3]
     a10:	e1a01003 	mov	r1, r3
     a14:	e3a03001 	mov	r3, #1
     a18:	e3a0200a 	mov	r2, #10
     a1c:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     a20:	ebffff81 	bl	82c <printint>
     a24:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     a28:	e2833004 	add	r3, r3, #4
     a2c:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     a30:	ea00004a 	b	b60 <printf+0x1fc>
     a34:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     a38:	e3530078 	cmp	r3, #120	; 0x78
     a3c:	0a000002 	beq	a4c <printf+0xe8>
     a40:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     a44:	e3530070 	cmp	r3, #112	; 0x70
     a48:	1a00000a 	bne	a78 <printf+0x114>
     a4c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     a50:	e5933000 	ldr	r3, [r3]
     a54:	e1a01003 	mov	r1, r3
     a58:	e3a03000 	mov	r3, #0
     a5c:	e3a02010 	mov	r2, #16
     a60:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     a64:	ebffff70 	bl	82c <printint>
     a68:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     a6c:	e2833004 	add	r3, r3, #4
     a70:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     a74:	ea000039 	b	b60 <printf+0x1fc>
     a78:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     a7c:	e3530073 	cmp	r3, #115	; 0x73
     a80:	1a000018 	bne	ae8 <printf+0x184>
     a84:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     a88:	e5933000 	ldr	r3, [r3]
     a8c:	e50b300c 	str	r3, [fp, #-12]
     a90:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     a94:	e2833004 	add	r3, r3, #4
     a98:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     a9c:	e51b300c 	ldr	r3, [fp, #-12]
     aa0:	e3530000 	cmp	r3, #0
     aa4:	1a00000a 	bne	ad4 <printf+0x170>
     aa8:	e59f30fc 	ldr	r3, [pc, #252]	; bac <printf+0x248>
     aac:	e50b300c 	str	r3, [fp, #-12]
     ab0:	ea000007 	b	ad4 <printf+0x170>
     ab4:	e51b300c 	ldr	r3, [fp, #-12]
     ab8:	e5d33000 	ldrb	r3, [r3]
     abc:	e1a01003 	mov	r1, r3
     ac0:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     ac4:	ebffff44 	bl	7dc <putc>
     ac8:	e51b300c 	ldr	r3, [fp, #-12]
     acc:	e2833001 	add	r3, r3, #1
     ad0:	e50b300c 	str	r3, [fp, #-12]
     ad4:	e51b300c 	ldr	r3, [fp, #-12]
     ad8:	e5d33000 	ldrb	r3, [r3]
     adc:	e3530000 	cmp	r3, #0
     ae0:	1afffff3 	bne	ab4 <printf+0x150>
     ae4:	ea00001d 	b	b60 <printf+0x1fc>
     ae8:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     aec:	e3530063 	cmp	r3, #99	; 0x63
     af0:	1a000009 	bne	b1c <printf+0x1b8>
     af4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     af8:	e5933000 	ldr	r3, [r3]
     afc:	e6ef3073 	uxtb	r3, r3
     b00:	e1a01003 	mov	r1, r3
     b04:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b08:	ebffff33 	bl	7dc <putc>
     b0c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b10:	e2833004 	add	r3, r3, #4
     b14:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     b18:	ea000010 	b	b60 <printf+0x1fc>
     b1c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b20:	e3530025 	cmp	r3, #37	; 0x25
     b24:	1a000005 	bne	b40 <printf+0x1dc>
     b28:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b2c:	e6ef3073 	uxtb	r3, r3
     b30:	e1a01003 	mov	r1, r3
     b34:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b38:	ebffff27 	bl	7dc <putc>
     b3c:	ea000007 	b	b60 <printf+0x1fc>
     b40:	e3a01025 	mov	r1, #37	; 0x25
     b44:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b48:	ebffff23 	bl	7dc <putc>
     b4c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b50:	e6ef3073 	uxtb	r3, r3
     b54:	e1a01003 	mov	r1, r3
     b58:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b5c:	ebffff1e 	bl	7dc <putc>
     b60:	e3a03000 	mov	r3, #0
     b64:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     b68:	e51b3010 	ldr	r3, [fp, #-16]
     b6c:	e2833001 	add	r3, r3, #1
     b70:	e50b3010 	str	r3, [fp, #-16]
     b74:	e59b2004 	ldr	r2, [fp, #4]
     b78:	e51b3010 	ldr	r3, [fp, #-16]
     b7c:	e0823003 	add	r3, r2, r3
     b80:	e5d33000 	ldrb	r3, [r3]
     b84:	e3530000 	cmp	r3, #0
     b88:	1affff84 	bne	9a0 <printf+0x3c>
     b8c:	e59f3014 	ldr	r3, [pc, #20]	; ba8 <printf+0x244>
     b90:	e5933000 	ldr	r3, [r3]
     b94:	e1a00003 	mov	r0, r3
     b98:	e24bd004 	sub	sp, fp, #4
     b9c:	e8bd4800 	pop	{fp, lr}
     ba0:	e28dd00c 	add	sp, sp, #12
     ba4:	e12fff1e 	bx	lr
     ba8:	00001050 	.word	0x00001050
     bac:	00001034 	.word	0x00001034

00000bb0 <free>:
     bb0:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     bb4:	e28db000 	add	fp, sp, #0
     bb8:	e24dd014 	sub	sp, sp, #20
     bbc:	e50b0010 	str	r0, [fp, #-16]
     bc0:	e51b3010 	ldr	r3, [fp, #-16]
     bc4:	e2433008 	sub	r3, r3, #8
     bc8:	e50b300c 	str	r3, [fp, #-12]
     bcc:	e59f3154 	ldr	r3, [pc, #340]	; d28 <free+0x178>
     bd0:	e5933000 	ldr	r3, [r3]
     bd4:	e50b3008 	str	r3, [fp, #-8]
     bd8:	ea000010 	b	c20 <free+0x70>
     bdc:	e51b3008 	ldr	r3, [fp, #-8]
     be0:	e5933000 	ldr	r3, [r3]
     be4:	e51b2008 	ldr	r2, [fp, #-8]
     be8:	e1520003 	cmp	r2, r3
     bec:	3a000008 	bcc	c14 <free+0x64>
     bf0:	e51b200c 	ldr	r2, [fp, #-12]
     bf4:	e51b3008 	ldr	r3, [fp, #-8]
     bf8:	e1520003 	cmp	r2, r3
     bfc:	8a000010 	bhi	c44 <free+0x94>
     c00:	e51b3008 	ldr	r3, [fp, #-8]
     c04:	e5933000 	ldr	r3, [r3]
     c08:	e51b200c 	ldr	r2, [fp, #-12]
     c0c:	e1520003 	cmp	r2, r3
     c10:	3a00000b 	bcc	c44 <free+0x94>
     c14:	e51b3008 	ldr	r3, [fp, #-8]
     c18:	e5933000 	ldr	r3, [r3]
     c1c:	e50b3008 	str	r3, [fp, #-8]
     c20:	e51b200c 	ldr	r2, [fp, #-12]
     c24:	e51b3008 	ldr	r3, [fp, #-8]
     c28:	e1520003 	cmp	r2, r3
     c2c:	9affffea 	bls	bdc <free+0x2c>
     c30:	e51b3008 	ldr	r3, [fp, #-8]
     c34:	e5933000 	ldr	r3, [r3]
     c38:	e51b200c 	ldr	r2, [fp, #-12]
     c3c:	e1520003 	cmp	r2, r3
     c40:	2affffe5 	bcs	bdc <free+0x2c>
     c44:	e51b300c 	ldr	r3, [fp, #-12]
     c48:	e5933004 	ldr	r3, [r3, #4]
     c4c:	e1a03183 	lsl	r3, r3, #3
     c50:	e51b200c 	ldr	r2, [fp, #-12]
     c54:	e0822003 	add	r2, r2, r3
     c58:	e51b3008 	ldr	r3, [fp, #-8]
     c5c:	e5933000 	ldr	r3, [r3]
     c60:	e1520003 	cmp	r2, r3
     c64:	1a00000d 	bne	ca0 <free+0xf0>
     c68:	e51b300c 	ldr	r3, [fp, #-12]
     c6c:	e5932004 	ldr	r2, [r3, #4]
     c70:	e51b3008 	ldr	r3, [fp, #-8]
     c74:	e5933000 	ldr	r3, [r3]
     c78:	e5933004 	ldr	r3, [r3, #4]
     c7c:	e0822003 	add	r2, r2, r3
     c80:	e51b300c 	ldr	r3, [fp, #-12]
     c84:	e5832004 	str	r2, [r3, #4]
     c88:	e51b3008 	ldr	r3, [fp, #-8]
     c8c:	e5933000 	ldr	r3, [r3]
     c90:	e5932000 	ldr	r2, [r3]
     c94:	e51b300c 	ldr	r3, [fp, #-12]
     c98:	e5832000 	str	r2, [r3]
     c9c:	ea000003 	b	cb0 <free+0x100>
     ca0:	e51b3008 	ldr	r3, [fp, #-8]
     ca4:	e5932000 	ldr	r2, [r3]
     ca8:	e51b300c 	ldr	r3, [fp, #-12]
     cac:	e5832000 	str	r2, [r3]
     cb0:	e51b3008 	ldr	r3, [fp, #-8]
     cb4:	e5933004 	ldr	r3, [r3, #4]
     cb8:	e1a03183 	lsl	r3, r3, #3
     cbc:	e51b2008 	ldr	r2, [fp, #-8]
     cc0:	e0823003 	add	r3, r2, r3
     cc4:	e51b200c 	ldr	r2, [fp, #-12]
     cc8:	e1520003 	cmp	r2, r3
     ccc:	1a00000b 	bne	d00 <free+0x150>
     cd0:	e51b3008 	ldr	r3, [fp, #-8]
     cd4:	e5932004 	ldr	r2, [r3, #4]
     cd8:	e51b300c 	ldr	r3, [fp, #-12]
     cdc:	e5933004 	ldr	r3, [r3, #4]
     ce0:	e0822003 	add	r2, r2, r3
     ce4:	e51b3008 	ldr	r3, [fp, #-8]
     ce8:	e5832004 	str	r2, [r3, #4]
     cec:	e51b300c 	ldr	r3, [fp, #-12]
     cf0:	e5932000 	ldr	r2, [r3]
     cf4:	e51b3008 	ldr	r3, [fp, #-8]
     cf8:	e5832000 	str	r2, [r3]
     cfc:	ea000002 	b	d0c <free+0x15c>
     d00:	e51b3008 	ldr	r3, [fp, #-8]
     d04:	e51b200c 	ldr	r2, [fp, #-12]
     d08:	e5832000 	str	r2, [r3]
     d0c:	e59f2014 	ldr	r2, [pc, #20]	; d28 <free+0x178>
     d10:	e51b3008 	ldr	r3, [fp, #-8]
     d14:	e5823000 	str	r3, [r2]
     d18:	e1a00000 	nop			; (mov r0, r0)
     d1c:	e28bd000 	add	sp, fp, #0
     d20:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     d24:	e12fff1e 	bx	lr
     d28:	0000105c 	.word	0x0000105c

00000d2c <morecore>:
     d2c:	e92d4800 	push	{fp, lr}
     d30:	e28db004 	add	fp, sp, #4
     d34:	e24dd010 	sub	sp, sp, #16
     d38:	e50b0010 	str	r0, [fp, #-16]
     d3c:	e51b3010 	ldr	r3, [fp, #-16]
     d40:	e3530a01 	cmp	r3, #4096	; 0x1000
     d44:	2a000001 	bcs	d50 <morecore+0x24>
     d48:	e3a03a01 	mov	r3, #4096	; 0x1000
     d4c:	e50b3010 	str	r3, [fp, #-16]
     d50:	e51b3010 	ldr	r3, [fp, #-16]
     d54:	e1a03183 	lsl	r3, r3, #3
     d58:	e1a00003 	mov	r0, r3
     d5c:	ebfffe7a 	bl	74c <sbrk>
     d60:	e50b0008 	str	r0, [fp, #-8]
     d64:	e51b3008 	ldr	r3, [fp, #-8]
     d68:	e3730001 	cmn	r3, #1
     d6c:	1a000001 	bne	d78 <morecore+0x4c>
     d70:	e3a03000 	mov	r3, #0
     d74:	ea00000a 	b	da4 <morecore+0x78>
     d78:	e51b3008 	ldr	r3, [fp, #-8]
     d7c:	e50b300c 	str	r3, [fp, #-12]
     d80:	e51b300c 	ldr	r3, [fp, #-12]
     d84:	e51b2010 	ldr	r2, [fp, #-16]
     d88:	e5832004 	str	r2, [r3, #4]
     d8c:	e51b300c 	ldr	r3, [fp, #-12]
     d90:	e2833008 	add	r3, r3, #8
     d94:	e1a00003 	mov	r0, r3
     d98:	ebffff84 	bl	bb0 <free>
     d9c:	e59f300c 	ldr	r3, [pc, #12]	; db0 <morecore+0x84>
     da0:	e5933000 	ldr	r3, [r3]
     da4:	e1a00003 	mov	r0, r3
     da8:	e24bd004 	sub	sp, fp, #4
     dac:	e8bd8800 	pop	{fp, pc}
     db0:	0000105c 	.word	0x0000105c

00000db4 <malloc>:
     db4:	e92d4800 	push	{fp, lr}
     db8:	e28db004 	add	fp, sp, #4
     dbc:	e24dd018 	sub	sp, sp, #24
     dc0:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
     dc4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     dc8:	e2833007 	add	r3, r3, #7
     dcc:	e1a031a3 	lsr	r3, r3, #3
     dd0:	e2833001 	add	r3, r3, #1
     dd4:	e50b3010 	str	r3, [fp, #-16]
     dd8:	e59f3134 	ldr	r3, [pc, #308]	; f14 <malloc+0x160>
     ddc:	e5933000 	ldr	r3, [r3]
     de0:	e50b300c 	str	r3, [fp, #-12]
     de4:	e51b300c 	ldr	r3, [fp, #-12]
     de8:	e3530000 	cmp	r3, #0
     dec:	1a00000b 	bne	e20 <malloc+0x6c>
     df0:	e59f3120 	ldr	r3, [pc, #288]	; f18 <malloc+0x164>
     df4:	e50b300c 	str	r3, [fp, #-12]
     df8:	e59f2114 	ldr	r2, [pc, #276]	; f14 <malloc+0x160>
     dfc:	e51b300c 	ldr	r3, [fp, #-12]
     e00:	e5823000 	str	r3, [r2]
     e04:	e59f3108 	ldr	r3, [pc, #264]	; f14 <malloc+0x160>
     e08:	e5933000 	ldr	r3, [r3]
     e0c:	e59f2104 	ldr	r2, [pc, #260]	; f18 <malloc+0x164>
     e10:	e5823000 	str	r3, [r2]
     e14:	e59f30fc 	ldr	r3, [pc, #252]	; f18 <malloc+0x164>
     e18:	e3a02000 	mov	r2, #0
     e1c:	e5832004 	str	r2, [r3, #4]
     e20:	e51b300c 	ldr	r3, [fp, #-12]
     e24:	e5933000 	ldr	r3, [r3]
     e28:	e50b3008 	str	r3, [fp, #-8]
     e2c:	e51b3008 	ldr	r3, [fp, #-8]
     e30:	e5933004 	ldr	r3, [r3, #4]
     e34:	e51b2010 	ldr	r2, [fp, #-16]
     e38:	e1520003 	cmp	r2, r3
     e3c:	8a00001e 	bhi	ebc <malloc+0x108>
     e40:	e51b3008 	ldr	r3, [fp, #-8]
     e44:	e5933004 	ldr	r3, [r3, #4]
     e48:	e51b2010 	ldr	r2, [fp, #-16]
     e4c:	e1520003 	cmp	r2, r3
     e50:	1a000004 	bne	e68 <malloc+0xb4>
     e54:	e51b3008 	ldr	r3, [fp, #-8]
     e58:	e5932000 	ldr	r2, [r3]
     e5c:	e51b300c 	ldr	r3, [fp, #-12]
     e60:	e5832000 	str	r2, [r3]
     e64:	ea00000e 	b	ea4 <malloc+0xf0>
     e68:	e51b3008 	ldr	r3, [fp, #-8]
     e6c:	e5932004 	ldr	r2, [r3, #4]
     e70:	e51b3010 	ldr	r3, [fp, #-16]
     e74:	e0422003 	sub	r2, r2, r3
     e78:	e51b3008 	ldr	r3, [fp, #-8]
     e7c:	e5832004 	str	r2, [r3, #4]
     e80:	e51b3008 	ldr	r3, [fp, #-8]
     e84:	e5933004 	ldr	r3, [r3, #4]
     e88:	e1a03183 	lsl	r3, r3, #3
     e8c:	e51b2008 	ldr	r2, [fp, #-8]
     e90:	e0823003 	add	r3, r2, r3
     e94:	e50b3008 	str	r3, [fp, #-8]
     e98:	e51b3008 	ldr	r3, [fp, #-8]
     e9c:	e51b2010 	ldr	r2, [fp, #-16]
     ea0:	e5832004 	str	r2, [r3, #4]
     ea4:	e59f2068 	ldr	r2, [pc, #104]	; f14 <malloc+0x160>
     ea8:	e51b300c 	ldr	r3, [fp, #-12]
     eac:	e5823000 	str	r3, [r2]
     eb0:	e51b3008 	ldr	r3, [fp, #-8]
     eb4:	e2833008 	add	r3, r3, #8
     eb8:	ea000012 	b	f08 <malloc+0x154>
     ebc:	e59f3050 	ldr	r3, [pc, #80]	; f14 <malloc+0x160>
     ec0:	e5933000 	ldr	r3, [r3]
     ec4:	e51b2008 	ldr	r2, [fp, #-8]
     ec8:	e1520003 	cmp	r2, r3
     ecc:	1a000007 	bne	ef0 <malloc+0x13c>
     ed0:	e51b0010 	ldr	r0, [fp, #-16]
     ed4:	ebffff94 	bl	d2c <morecore>
     ed8:	e50b0008 	str	r0, [fp, #-8]
     edc:	e51b3008 	ldr	r3, [fp, #-8]
     ee0:	e3530000 	cmp	r3, #0
     ee4:	1a000001 	bne	ef0 <malloc+0x13c>
     ee8:	e3a03000 	mov	r3, #0
     eec:	ea000005 	b	f08 <malloc+0x154>
     ef0:	e51b3008 	ldr	r3, [fp, #-8]
     ef4:	e50b300c 	str	r3, [fp, #-12]
     ef8:	e51b3008 	ldr	r3, [fp, #-8]
     efc:	e5933000 	ldr	r3, [r3]
     f00:	e50b3008 	str	r3, [fp, #-8]
     f04:	eaffffc8 	b	e2c <malloc+0x78>
     f08:	e1a00003 	mov	r0, r3
     f0c:	e24bd004 	sub	sp, fp, #4
     f10:	e8bd8800 	pop	{fp, pc}
     f14:	0000105c 	.word	0x0000105c
     f18:	00001054 	.word	0x00001054

00000f1c <__udivsi3>:
     f1c:	e2512001 	subs	r2, r1, #1
     f20:	012fff1e 	bxeq	lr
     f24:	3a000036 	bcc	1004 <__udivsi3+0xe8>
     f28:	e1500001 	cmp	r0, r1
     f2c:	9a000022 	bls	fbc <__udivsi3+0xa0>
     f30:	e1110002 	tst	r1, r2
     f34:	0a000023 	beq	fc8 <__udivsi3+0xac>
     f38:	e311020e 	tst	r1, #-536870912	; 0xe0000000
     f3c:	01a01181 	lsleq	r1, r1, #3
     f40:	03a03008 	moveq	r3, #8
     f44:	13a03001 	movne	r3, #1
     f48:	e3510201 	cmp	r1, #268435456	; 0x10000000
     f4c:	31510000 	cmpcc	r1, r0
     f50:	31a01201 	lslcc	r1, r1, #4
     f54:	31a03203 	lslcc	r3, r3, #4
     f58:	3afffffa 	bcc	f48 <__udivsi3+0x2c>
     f5c:	e3510102 	cmp	r1, #-2147483648	; 0x80000000
     f60:	31510000 	cmpcc	r1, r0
     f64:	31a01081 	lslcc	r1, r1, #1
     f68:	31a03083 	lslcc	r3, r3, #1
     f6c:	3afffffa 	bcc	f5c <__udivsi3+0x40>
     f70:	e3a02000 	mov	r2, #0
     f74:	e1500001 	cmp	r0, r1
     f78:	20400001 	subcs	r0, r0, r1
     f7c:	21822003 	orrcs	r2, r2, r3
     f80:	e15000a1 	cmp	r0, r1, lsr #1
     f84:	204000a1 	subcs	r0, r0, r1, lsr #1
     f88:	218220a3 	orrcs	r2, r2, r3, lsr #1
     f8c:	e1500121 	cmp	r0, r1, lsr #2
     f90:	20400121 	subcs	r0, r0, r1, lsr #2
     f94:	21822123 	orrcs	r2, r2, r3, lsr #2
     f98:	e15001a1 	cmp	r0, r1, lsr #3
     f9c:	204001a1 	subcs	r0, r0, r1, lsr #3
     fa0:	218221a3 	orrcs	r2, r2, r3, lsr #3
     fa4:	e3500000 	cmp	r0, #0
     fa8:	11b03223 	lsrsne	r3, r3, #4
     fac:	11a01221 	lsrne	r1, r1, #4
     fb0:	1affffef 	bne	f74 <__udivsi3+0x58>
     fb4:	e1a00002 	mov	r0, r2
     fb8:	e12fff1e 	bx	lr
     fbc:	03a00001 	moveq	r0, #1
     fc0:	13a00000 	movne	r0, #0
     fc4:	e12fff1e 	bx	lr
     fc8:	e3510801 	cmp	r1, #65536	; 0x10000
     fcc:	21a01821 	lsrcs	r1, r1, #16
     fd0:	23a02010 	movcs	r2, #16
     fd4:	33a02000 	movcc	r2, #0
     fd8:	e3510c01 	cmp	r1, #256	; 0x100
     fdc:	21a01421 	lsrcs	r1, r1, #8
     fe0:	22822008 	addcs	r2, r2, #8
     fe4:	e3510010 	cmp	r1, #16
     fe8:	21a01221 	lsrcs	r1, r1, #4
     fec:	22822004 	addcs	r2, r2, #4
     ff0:	e3510004 	cmp	r1, #4
     ff4:	82822003 	addhi	r2, r2, #3
     ff8:	908220a1 	addls	r2, r2, r1, lsr #1
     ffc:	e1a00230 	lsr	r0, r0, r2
    1000:	e12fff1e 	bx	lr
    1004:	e3500000 	cmp	r0, #0
    1008:	13e00000 	mvnne	r0, #0
    100c:	ea000007 	b	1030 <__aeabi_idiv0>

00001010 <__aeabi_uidivmod>:
    1010:	e3510000 	cmp	r1, #0
    1014:	0afffffa 	beq	1004 <__udivsi3+0xe8>
    1018:	e92d4003 	push	{r0, r1, lr}
    101c:	ebffffbe 	bl	f1c <__udivsi3>
    1020:	e8bd4006 	pop	{r1, r2, lr}
    1024:	e0030092 	mul	r3, r2, r0
    1028:	e0411003 	sub	r1, r1, r3
    102c:	e12fff1e 	bx	lr

00001030 <__aeabi_idiv0>:
    1030:	e12fff1e 	bx	lr
