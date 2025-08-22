
_uptime:     file format elf32-littlearm


Disassembly of section .text:

00000000 <main>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24dd008 	sub	sp, sp, #8
       c:	eb0001e4 	bl	7a4 <uptime>
      10:	e50b0008 	str	r0, [fp, #-8]
      14:	e51b2008 	ldr	r2, [fp, #-8]
      18:	e59f1008 	ldr	r1, [pc, #8]	; 28 <main+0x28>
      1c:	e3a00001 	mov	r0, #1
      20:	eb000253 	bl	974 <printf>
      24:	eb000133 	bl	4f8 <exit>
      28:	00001044 	.word	0x00001044

0000002c <strcpy>:
      2c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
      30:	e28db000 	add	fp, sp, #0
      34:	e24dd014 	sub	sp, sp, #20
      38:	e50b0010 	str	r0, [fp, #-16]
      3c:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
      40:	e51b3010 	ldr	r3, [fp, #-16]
      44:	e50b3008 	str	r3, [fp, #-8]
      48:	e1a00000 	nop			; (mov r0, r0)
      4c:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
      50:	e2823001 	add	r3, r2, #1
      54:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
      58:	e51b3010 	ldr	r3, [fp, #-16]
      5c:	e2831001 	add	r1, r3, #1
      60:	e50b1010 	str	r1, [fp, #-16]
      64:	e5d22000 	ldrb	r2, [r2]
      68:	e5c32000 	strb	r2, [r3]
      6c:	e5d33000 	ldrb	r3, [r3]
      70:	e3530000 	cmp	r3, #0
      74:	1afffff4 	bne	4c <strcpy+0x20>
      78:	e51b3008 	ldr	r3, [fp, #-8]
      7c:	e1a00003 	mov	r0, r3
      80:	e28bd000 	add	sp, fp, #0
      84:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
      88:	e12fff1e 	bx	lr

0000008c <strcmp>:
      8c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
      90:	e28db000 	add	fp, sp, #0
      94:	e24dd00c 	sub	sp, sp, #12
      98:	e50b0008 	str	r0, [fp, #-8]
      9c:	e50b100c 	str	r1, [fp, #-12]
      a0:	ea000005 	b	bc <strcmp+0x30>
      a4:	e51b3008 	ldr	r3, [fp, #-8]
      a8:	e2833001 	add	r3, r3, #1
      ac:	e50b3008 	str	r3, [fp, #-8]
      b0:	e51b300c 	ldr	r3, [fp, #-12]
      b4:	e2833001 	add	r3, r3, #1
      b8:	e50b300c 	str	r3, [fp, #-12]
      bc:	e51b3008 	ldr	r3, [fp, #-8]
      c0:	e5d33000 	ldrb	r3, [r3]
      c4:	e3530000 	cmp	r3, #0
      c8:	0a000005 	beq	e4 <strcmp+0x58>
      cc:	e51b3008 	ldr	r3, [fp, #-8]
      d0:	e5d32000 	ldrb	r2, [r3]
      d4:	e51b300c 	ldr	r3, [fp, #-12]
      d8:	e5d33000 	ldrb	r3, [r3]
      dc:	e1520003 	cmp	r2, r3
      e0:	0affffef 	beq	a4 <strcmp+0x18>
      e4:	e51b3008 	ldr	r3, [fp, #-8]
      e8:	e5d33000 	ldrb	r3, [r3]
      ec:	e1a02003 	mov	r2, r3
      f0:	e51b300c 	ldr	r3, [fp, #-12]
      f4:	e5d33000 	ldrb	r3, [r3]
      f8:	e0423003 	sub	r3, r2, r3
      fc:	e1a00003 	mov	r0, r3
     100:	e28bd000 	add	sp, fp, #0
     104:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     108:	e12fff1e 	bx	lr

0000010c <strncpy>:
     10c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     110:	e28db000 	add	fp, sp, #0
     114:	e24dd01c 	sub	sp, sp, #28
     118:	e50b0010 	str	r0, [fp, #-16]
     11c:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     120:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     124:	e51b3010 	ldr	r3, [fp, #-16]
     128:	e50b3008 	str	r3, [fp, #-8]
     12c:	e1a00000 	nop			; (mov r0, r0)
     130:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     134:	e2432001 	sub	r2, r3, #1
     138:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     13c:	e3530000 	cmp	r3, #0
     140:	da00000a 	ble	170 <strncpy+0x64>
     144:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     148:	e2823001 	add	r3, r2, #1
     14c:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     150:	e51b3010 	ldr	r3, [fp, #-16]
     154:	e2831001 	add	r1, r3, #1
     158:	e50b1010 	str	r1, [fp, #-16]
     15c:	e5d22000 	ldrb	r2, [r2]
     160:	e5c32000 	strb	r2, [r3]
     164:	e5d33000 	ldrb	r3, [r3]
     168:	e3530000 	cmp	r3, #0
     16c:	1affffef 	bne	130 <strncpy+0x24>
     170:	e51b3008 	ldr	r3, [fp, #-8]
     174:	e1a00003 	mov	r0, r3
     178:	e28bd000 	add	sp, fp, #0
     17c:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     180:	e12fff1e 	bx	lr

00000184 <memset>:
     184:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     188:	e28db000 	add	fp, sp, #0
     18c:	e24dd01c 	sub	sp, sp, #28
     190:	e50b0010 	str	r0, [fp, #-16]
     194:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     198:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     19c:	e51b3010 	ldr	r3, [fp, #-16]
     1a0:	e50b3008 	str	r3, [fp, #-8]
     1a4:	ea000005 	b	1c0 <memset+0x3c>
     1a8:	e51b3008 	ldr	r3, [fp, #-8]
     1ac:	e2832001 	add	r2, r3, #1
     1b0:	e50b2008 	str	r2, [fp, #-8]
     1b4:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     1b8:	e6ef2072 	uxtb	r2, r2
     1bc:	e5c32000 	strb	r2, [r3]
     1c0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     1c4:	e2432001 	sub	r2, r3, #1
     1c8:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     1cc:	e3530000 	cmp	r3, #0
     1d0:	1afffff4 	bne	1a8 <memset+0x24>
     1d4:	e51b3010 	ldr	r3, [fp, #-16]
     1d8:	e1a00003 	mov	r0, r3
     1dc:	e28bd000 	add	sp, fp, #0
     1e0:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     1e4:	e12fff1e 	bx	lr

000001e8 <strchr>:
     1e8:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     1ec:	e28db000 	add	fp, sp, #0
     1f0:	e24dd00c 	sub	sp, sp, #12
     1f4:	e50b0008 	str	r0, [fp, #-8]
     1f8:	e1a03001 	mov	r3, r1
     1fc:	e54b3009 	strb	r3, [fp, #-9]
     200:	ea000009 	b	22c <strchr+0x44>
     204:	e51b3008 	ldr	r3, [fp, #-8]
     208:	e5d33000 	ldrb	r3, [r3]
     20c:	e55b2009 	ldrb	r2, [fp, #-9]
     210:	e1520003 	cmp	r2, r3
     214:	1a000001 	bne	220 <strchr+0x38>
     218:	e51b3008 	ldr	r3, [fp, #-8]
     21c:	ea000007 	b	240 <strchr+0x58>
     220:	e51b3008 	ldr	r3, [fp, #-8]
     224:	e2833001 	add	r3, r3, #1
     228:	e50b3008 	str	r3, [fp, #-8]
     22c:	e51b3008 	ldr	r3, [fp, #-8]
     230:	e5d33000 	ldrb	r3, [r3]
     234:	e3530000 	cmp	r3, #0
     238:	1afffff1 	bne	204 <strchr+0x1c>
     23c:	e3a03000 	mov	r3, #0
     240:	e1a00003 	mov	r0, r3
     244:	e28bd000 	add	sp, fp, #0
     248:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     24c:	e12fff1e 	bx	lr

00000250 <atoi>:
     250:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     254:	e28db000 	add	fp, sp, #0
     258:	e24dd014 	sub	sp, sp, #20
     25c:	e50b0010 	str	r0, [fp, #-16]
     260:	e3a03000 	mov	r3, #0
     264:	e50b3008 	str	r3, [fp, #-8]
     268:	e3a03001 	mov	r3, #1
     26c:	e50b300c 	str	r3, [fp, #-12]
     270:	ea000002 	b	280 <atoi+0x30>
     274:	e51b3010 	ldr	r3, [fp, #-16]
     278:	e2833001 	add	r3, r3, #1
     27c:	e50b3010 	str	r3, [fp, #-16]
     280:	e51b3010 	ldr	r3, [fp, #-16]
     284:	e5d33000 	ldrb	r3, [r3]
     288:	e3530020 	cmp	r3, #32
     28c:	0afffff8 	beq	274 <atoi+0x24>
     290:	e51b3010 	ldr	r3, [fp, #-16]
     294:	e5d33000 	ldrb	r3, [r3]
     298:	e3530009 	cmp	r3, #9
     29c:	0afffff4 	beq	274 <atoi+0x24>
     2a0:	e51b3010 	ldr	r3, [fp, #-16]
     2a4:	e5d33000 	ldrb	r3, [r3]
     2a8:	e353002d 	cmp	r3, #45	; 0x2d
     2ac:	1a000013 	bne	300 <atoi+0xb0>
     2b0:	e3e03000 	mvn	r3, #0
     2b4:	e50b300c 	str	r3, [fp, #-12]
     2b8:	e51b3010 	ldr	r3, [fp, #-16]
     2bc:	e2833001 	add	r3, r3, #1
     2c0:	e50b3010 	str	r3, [fp, #-16]
     2c4:	ea00000d 	b	300 <atoi+0xb0>
     2c8:	e51b2008 	ldr	r2, [fp, #-8]
     2cc:	e1a03002 	mov	r3, r2
     2d0:	e1a03103 	lsl	r3, r3, #2
     2d4:	e0833002 	add	r3, r3, r2
     2d8:	e1a03083 	lsl	r3, r3, #1
     2dc:	e1a02003 	mov	r2, r3
     2e0:	e51b3010 	ldr	r3, [fp, #-16]
     2e4:	e5d33000 	ldrb	r3, [r3]
     2e8:	e2433030 	sub	r3, r3, #48	; 0x30
     2ec:	e0823003 	add	r3, r2, r3
     2f0:	e50b3008 	str	r3, [fp, #-8]
     2f4:	e51b3010 	ldr	r3, [fp, #-16]
     2f8:	e2833001 	add	r3, r3, #1
     2fc:	e50b3010 	str	r3, [fp, #-16]
     300:	e51b3010 	ldr	r3, [fp, #-16]
     304:	e5d33000 	ldrb	r3, [r3]
     308:	e353002f 	cmp	r3, #47	; 0x2f
     30c:	9a000003 	bls	320 <atoi+0xd0>
     310:	e51b3010 	ldr	r3, [fp, #-16]
     314:	e5d33000 	ldrb	r3, [r3]
     318:	e3530039 	cmp	r3, #57	; 0x39
     31c:	9affffe9 	bls	2c8 <atoi+0x78>
     320:	e51b300c 	ldr	r3, [fp, #-12]
     324:	e51b2008 	ldr	r2, [fp, #-8]
     328:	e0030392 	mul	r3, r2, r3
     32c:	e1a00003 	mov	r0, r3
     330:	e28bd000 	add	sp, fp, #0
     334:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     338:	e12fff1e 	bx	lr

0000033c <strlen>:
     33c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     340:	e28db000 	add	fp, sp, #0
     344:	e24dd014 	sub	sp, sp, #20
     348:	e50b0010 	str	r0, [fp, #-16]
     34c:	e3a03000 	mov	r3, #0
     350:	e50b3008 	str	r3, [fp, #-8]
     354:	ea000002 	b	364 <strlen+0x28>
     358:	e51b3008 	ldr	r3, [fp, #-8]
     35c:	e2833001 	add	r3, r3, #1
     360:	e50b3008 	str	r3, [fp, #-8]
     364:	e51b3008 	ldr	r3, [fp, #-8]
     368:	e51b2010 	ldr	r2, [fp, #-16]
     36c:	e0823003 	add	r3, r2, r3
     370:	e5d33000 	ldrb	r3, [r3]
     374:	e3530000 	cmp	r3, #0
     378:	1afffff6 	bne	358 <strlen+0x1c>
     37c:	e51b3008 	ldr	r3, [fp, #-8]
     380:	e1a00003 	mov	r0, r3
     384:	e28bd000 	add	sp, fp, #0
     388:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     38c:	e12fff1e 	bx	lr

00000390 <memmove>:
     390:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     394:	e28db000 	add	fp, sp, #0
     398:	e24dd01c 	sub	sp, sp, #28
     39c:	e50b0010 	str	r0, [fp, #-16]
     3a0:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     3a4:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     3a8:	e51b3010 	ldr	r3, [fp, #-16]
     3ac:	e50b3008 	str	r3, [fp, #-8]
     3b0:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     3b4:	e50b300c 	str	r3, [fp, #-12]
     3b8:	e51b200c 	ldr	r2, [fp, #-12]
     3bc:	e51b3008 	ldr	r3, [fp, #-8]
     3c0:	e1520003 	cmp	r2, r3
     3c4:	2a000020 	bcs	44c <memmove+0xbc>
     3c8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     3cc:	e51b200c 	ldr	r2, [fp, #-12]
     3d0:	e0823003 	add	r3, r2, r3
     3d4:	e50b300c 	str	r3, [fp, #-12]
     3d8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     3dc:	e51b2008 	ldr	r2, [fp, #-8]
     3e0:	e0823003 	add	r3, r2, r3
     3e4:	e50b3008 	str	r3, [fp, #-8]
     3e8:	ea000009 	b	414 <memmove+0x84>
     3ec:	e51b300c 	ldr	r3, [fp, #-12]
     3f0:	e2433001 	sub	r3, r3, #1
     3f4:	e50b300c 	str	r3, [fp, #-12]
     3f8:	e51b3008 	ldr	r3, [fp, #-8]
     3fc:	e2433001 	sub	r3, r3, #1
     400:	e50b3008 	str	r3, [fp, #-8]
     404:	e51b300c 	ldr	r3, [fp, #-12]
     408:	e5d32000 	ldrb	r2, [r3]
     40c:	e51b3008 	ldr	r3, [fp, #-8]
     410:	e5c32000 	strb	r2, [r3]
     414:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     418:	e2432001 	sub	r2, r3, #1
     41c:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     420:	e3530000 	cmp	r3, #0
     424:	cafffff0 	bgt	3ec <memmove+0x5c>
     428:	ea00000c 	b	460 <memmove+0xd0>
     42c:	e51b200c 	ldr	r2, [fp, #-12]
     430:	e2823001 	add	r3, r2, #1
     434:	e50b300c 	str	r3, [fp, #-12]
     438:	e51b3008 	ldr	r3, [fp, #-8]
     43c:	e2831001 	add	r1, r3, #1
     440:	e50b1008 	str	r1, [fp, #-8]
     444:	e5d22000 	ldrb	r2, [r2]
     448:	e5c32000 	strb	r2, [r3]
     44c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     450:	e2432001 	sub	r2, r3, #1
     454:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     458:	e3530000 	cmp	r3, #0
     45c:	cafffff2 	bgt	42c <memmove+0x9c>
     460:	e51b3010 	ldr	r3, [fp, #-16]
     464:	e1a00003 	mov	r0, r3
     468:	e28bd000 	add	sp, fp, #0
     46c:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     470:	e12fff1e 	bx	lr

00000474 <stat>:
     474:	e92d4800 	push	{fp, lr}
     478:	e28db004 	add	fp, sp, #4
     47c:	e24dd010 	sub	sp, sp, #16
     480:	e50b0010 	str	r0, [fp, #-16]
     484:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     488:	e3a01000 	mov	r1, #0
     48c:	e51b0010 	ldr	r0, [fp, #-16]
     490:	eb000060 	bl	618 <open>
     494:	e50b0008 	str	r0, [fp, #-8]
     498:	e51b3008 	ldr	r3, [fp, #-8]
     49c:	e3530000 	cmp	r3, #0
     4a0:	aa000001 	bge	4ac <stat+0x38>
     4a4:	e3e03000 	mvn	r3, #0
     4a8:	ea000006 	b	4c8 <stat+0x54>
     4ac:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
     4b0:	e51b0008 	ldr	r0, [fp, #-8]
     4b4:	eb000072 	bl	684 <fstat>
     4b8:	e50b000c 	str	r0, [fp, #-12]
     4bc:	e51b0008 	ldr	r0, [fp, #-8]
     4c0:	eb000039 	bl	5ac <close>
     4c4:	e51b300c 	ldr	r3, [fp, #-12]
     4c8:	e1a00003 	mov	r0, r3
     4cc:	e24bd004 	sub	sp, fp, #4
     4d0:	e8bd8800 	pop	{fp, pc}

000004d4 <fork>:
     4d4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     4d8:	e1a04003 	mov	r4, r3
     4dc:	e1a03002 	mov	r3, r2
     4e0:	e1a02001 	mov	r2, r1
     4e4:	e1a01000 	mov	r1, r0
     4e8:	e3a00001 	mov	r0, #1
     4ec:	ef000000 	svc	0x00000000
     4f0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     4f4:	e12fff1e 	bx	lr

000004f8 <exit>:
     4f8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     4fc:	e1a04003 	mov	r4, r3
     500:	e1a03002 	mov	r3, r2
     504:	e1a02001 	mov	r2, r1
     508:	e1a01000 	mov	r1, r0
     50c:	e3a00002 	mov	r0, #2
     510:	ef000000 	svc	0x00000000
     514:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     518:	e12fff1e 	bx	lr

0000051c <wait>:
     51c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     520:	e1a04003 	mov	r4, r3
     524:	e1a03002 	mov	r3, r2
     528:	e1a02001 	mov	r2, r1
     52c:	e1a01000 	mov	r1, r0
     530:	e3a00003 	mov	r0, #3
     534:	ef000000 	svc	0x00000000
     538:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     53c:	e12fff1e 	bx	lr

00000540 <pipe>:
     540:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     544:	e1a04003 	mov	r4, r3
     548:	e1a03002 	mov	r3, r2
     54c:	e1a02001 	mov	r2, r1
     550:	e1a01000 	mov	r1, r0
     554:	e3a00004 	mov	r0, #4
     558:	ef000000 	svc	0x00000000
     55c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     560:	e12fff1e 	bx	lr

00000564 <read>:
     564:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     568:	e1a04003 	mov	r4, r3
     56c:	e1a03002 	mov	r3, r2
     570:	e1a02001 	mov	r2, r1
     574:	e1a01000 	mov	r1, r0
     578:	e3a00005 	mov	r0, #5
     57c:	ef000000 	svc	0x00000000
     580:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     584:	e12fff1e 	bx	lr

00000588 <write>:
     588:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     58c:	e1a04003 	mov	r4, r3
     590:	e1a03002 	mov	r3, r2
     594:	e1a02001 	mov	r2, r1
     598:	e1a01000 	mov	r1, r0
     59c:	e3a00010 	mov	r0, #16
     5a0:	ef000000 	svc	0x00000000
     5a4:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     5a8:	e12fff1e 	bx	lr

000005ac <close>:
     5ac:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     5b0:	e1a04003 	mov	r4, r3
     5b4:	e1a03002 	mov	r3, r2
     5b8:	e1a02001 	mov	r2, r1
     5bc:	e1a01000 	mov	r1, r0
     5c0:	e3a00015 	mov	r0, #21
     5c4:	ef000000 	svc	0x00000000
     5c8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     5cc:	e12fff1e 	bx	lr

000005d0 <kill>:
     5d0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     5d4:	e1a04003 	mov	r4, r3
     5d8:	e1a03002 	mov	r3, r2
     5dc:	e1a02001 	mov	r2, r1
     5e0:	e1a01000 	mov	r1, r0
     5e4:	e3a00006 	mov	r0, #6
     5e8:	ef000000 	svc	0x00000000
     5ec:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     5f0:	e12fff1e 	bx	lr

000005f4 <exec>:
     5f4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     5f8:	e1a04003 	mov	r4, r3
     5fc:	e1a03002 	mov	r3, r2
     600:	e1a02001 	mov	r2, r1
     604:	e1a01000 	mov	r1, r0
     608:	e3a00007 	mov	r0, #7
     60c:	ef000000 	svc	0x00000000
     610:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     614:	e12fff1e 	bx	lr

00000618 <open>:
     618:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     61c:	e1a04003 	mov	r4, r3
     620:	e1a03002 	mov	r3, r2
     624:	e1a02001 	mov	r2, r1
     628:	e1a01000 	mov	r1, r0
     62c:	e3a0000f 	mov	r0, #15
     630:	ef000000 	svc	0x00000000
     634:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     638:	e12fff1e 	bx	lr

0000063c <mknod>:
     63c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     640:	e1a04003 	mov	r4, r3
     644:	e1a03002 	mov	r3, r2
     648:	e1a02001 	mov	r2, r1
     64c:	e1a01000 	mov	r1, r0
     650:	e3a00011 	mov	r0, #17
     654:	ef000000 	svc	0x00000000
     658:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     65c:	e12fff1e 	bx	lr

00000660 <unlink>:
     660:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     664:	e1a04003 	mov	r4, r3
     668:	e1a03002 	mov	r3, r2
     66c:	e1a02001 	mov	r2, r1
     670:	e1a01000 	mov	r1, r0
     674:	e3a00012 	mov	r0, #18
     678:	ef000000 	svc	0x00000000
     67c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     680:	e12fff1e 	bx	lr

00000684 <fstat>:
     684:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     688:	e1a04003 	mov	r4, r3
     68c:	e1a03002 	mov	r3, r2
     690:	e1a02001 	mov	r2, r1
     694:	e1a01000 	mov	r1, r0
     698:	e3a00008 	mov	r0, #8
     69c:	ef000000 	svc	0x00000000
     6a0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     6a4:	e12fff1e 	bx	lr

000006a8 <link>:
     6a8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6ac:	e1a04003 	mov	r4, r3
     6b0:	e1a03002 	mov	r3, r2
     6b4:	e1a02001 	mov	r2, r1
     6b8:	e1a01000 	mov	r1, r0
     6bc:	e3a00013 	mov	r0, #19
     6c0:	ef000000 	svc	0x00000000
     6c4:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     6c8:	e12fff1e 	bx	lr

000006cc <mkdir>:
     6cc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6d0:	e1a04003 	mov	r4, r3
     6d4:	e1a03002 	mov	r3, r2
     6d8:	e1a02001 	mov	r2, r1
     6dc:	e1a01000 	mov	r1, r0
     6e0:	e3a00014 	mov	r0, #20
     6e4:	ef000000 	svc	0x00000000
     6e8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     6ec:	e12fff1e 	bx	lr

000006f0 <chdir>:
     6f0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6f4:	e1a04003 	mov	r4, r3
     6f8:	e1a03002 	mov	r3, r2
     6fc:	e1a02001 	mov	r2, r1
     700:	e1a01000 	mov	r1, r0
     704:	e3a00009 	mov	r0, #9
     708:	ef000000 	svc	0x00000000
     70c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     710:	e12fff1e 	bx	lr

00000714 <dup>:
     714:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     718:	e1a04003 	mov	r4, r3
     71c:	e1a03002 	mov	r3, r2
     720:	e1a02001 	mov	r2, r1
     724:	e1a01000 	mov	r1, r0
     728:	e3a0000a 	mov	r0, #10
     72c:	ef000000 	svc	0x00000000
     730:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     734:	e12fff1e 	bx	lr

00000738 <getpid>:
     738:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     73c:	e1a04003 	mov	r4, r3
     740:	e1a03002 	mov	r3, r2
     744:	e1a02001 	mov	r2, r1
     748:	e1a01000 	mov	r1, r0
     74c:	e3a0000b 	mov	r0, #11
     750:	ef000000 	svc	0x00000000
     754:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     758:	e12fff1e 	bx	lr

0000075c <sbrk>:
     75c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     760:	e1a04003 	mov	r4, r3
     764:	e1a03002 	mov	r3, r2
     768:	e1a02001 	mov	r2, r1
     76c:	e1a01000 	mov	r1, r0
     770:	e3a0000c 	mov	r0, #12
     774:	ef000000 	svc	0x00000000
     778:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     77c:	e12fff1e 	bx	lr

00000780 <sleep>:
     780:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     784:	e1a04003 	mov	r4, r3
     788:	e1a03002 	mov	r3, r2
     78c:	e1a02001 	mov	r2, r1
     790:	e1a01000 	mov	r1, r0
     794:	e3a0000d 	mov	r0, #13
     798:	ef000000 	svc	0x00000000
     79c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7a0:	e12fff1e 	bx	lr

000007a4 <uptime>:
     7a4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7a8:	e1a04003 	mov	r4, r3
     7ac:	e1a03002 	mov	r3, r2
     7b0:	e1a02001 	mov	r2, r1
     7b4:	e1a01000 	mov	r1, r0
     7b8:	e3a0000e 	mov	r0, #14
     7bc:	ef000000 	svc	0x00000000
     7c0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7c4:	e12fff1e 	bx	lr

000007c8 <ps>:
     7c8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7cc:	e1a04003 	mov	r4, r3
     7d0:	e1a03002 	mov	r3, r2
     7d4:	e1a02001 	mov	r2, r1
     7d8:	e1a01000 	mov	r1, r0
     7dc:	e3a00016 	mov	r0, #22
     7e0:	ef000000 	svc	0x00000000
     7e4:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7e8:	e12fff1e 	bx	lr

000007ec <putc>:
     7ec:	e92d4800 	push	{fp, lr}
     7f0:	e28db004 	add	fp, sp, #4
     7f4:	e24dd008 	sub	sp, sp, #8
     7f8:	e50b0008 	str	r0, [fp, #-8]
     7fc:	e1a03001 	mov	r3, r1
     800:	e54b3009 	strb	r3, [fp, #-9]
     804:	e24b3009 	sub	r3, fp, #9
     808:	e3a02001 	mov	r2, #1
     80c:	e1a01003 	mov	r1, r3
     810:	e51b0008 	ldr	r0, [fp, #-8]
     814:	ebffff5b 	bl	588 <write>
     818:	e59f3018 	ldr	r3, [pc, #24]	; 838 <putc+0x4c>
     81c:	e5933000 	ldr	r3, [r3]
     820:	e2833001 	add	r3, r3, #1
     824:	e59f200c 	ldr	r2, [pc, #12]	; 838 <putc+0x4c>
     828:	e5823000 	str	r3, [r2]
     82c:	e1a00000 	nop			; (mov r0, r0)
     830:	e24bd004 	sub	sp, fp, #4
     834:	e8bd8800 	pop	{fp, pc}
     838:	0000107c 	.word	0x0000107c

0000083c <printint>:
     83c:	e92d4800 	push	{fp, lr}
     840:	e28db004 	add	fp, sp, #4
     844:	e24dd030 	sub	sp, sp, #48	; 0x30
     848:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
     84c:	e50b102c 	str	r1, [fp, #-44]	; 0xffffffd4
     850:	e50b2030 	str	r2, [fp, #-48]	; 0xffffffd0
     854:	e50b3034 	str	r3, [fp, #-52]	; 0xffffffcc
     858:	e3a03000 	mov	r3, #0
     85c:	e50b300c 	str	r3, [fp, #-12]
     860:	e51b3034 	ldr	r3, [fp, #-52]	; 0xffffffcc
     864:	e3530000 	cmp	r3, #0
     868:	0a000008 	beq	890 <printint+0x54>
     86c:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     870:	e3530000 	cmp	r3, #0
     874:	aa000005 	bge	890 <printint+0x54>
     878:	e3a03001 	mov	r3, #1
     87c:	e50b300c 	str	r3, [fp, #-12]
     880:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     884:	e2633000 	rsb	r3, r3, #0
     888:	e50b3010 	str	r3, [fp, #-16]
     88c:	ea000001 	b	898 <printint+0x5c>
     890:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     894:	e50b3010 	str	r3, [fp, #-16]
     898:	e3a03000 	mov	r3, #0
     89c:	e50b3008 	str	r3, [fp, #-8]
     8a0:	e51b2030 	ldr	r2, [fp, #-48]	; 0xffffffd0
     8a4:	e51b3010 	ldr	r3, [fp, #-16]
     8a8:	e1a01002 	mov	r1, r2
     8ac:	e1a00003 	mov	r0, r3
     8b0:	eb0001da 	bl	1020 <__aeabi_uidivmod>
     8b4:	e1a03001 	mov	r3, r1
     8b8:	e1a01003 	mov	r1, r3
     8bc:	e51b3008 	ldr	r3, [fp, #-8]
     8c0:	e2832001 	add	r2, r3, #1
     8c4:	e50b2008 	str	r2, [fp, #-8]
     8c8:	e59f20a0 	ldr	r2, [pc, #160]	; 970 <printint+0x134>
     8cc:	e7d22001 	ldrb	r2, [r2, r1]
     8d0:	e2433004 	sub	r3, r3, #4
     8d4:	e083300b 	add	r3, r3, fp
     8d8:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     8dc:	e51b3030 	ldr	r3, [fp, #-48]	; 0xffffffd0
     8e0:	e1a01003 	mov	r1, r3
     8e4:	e51b0010 	ldr	r0, [fp, #-16]
     8e8:	eb00018f 	bl	f2c <__udivsi3>
     8ec:	e1a03000 	mov	r3, r0
     8f0:	e50b3010 	str	r3, [fp, #-16]
     8f4:	e51b3010 	ldr	r3, [fp, #-16]
     8f8:	e3530000 	cmp	r3, #0
     8fc:	1affffe7 	bne	8a0 <printint+0x64>
     900:	e51b300c 	ldr	r3, [fp, #-12]
     904:	e3530000 	cmp	r3, #0
     908:	0a00000e 	beq	948 <printint+0x10c>
     90c:	e51b3008 	ldr	r3, [fp, #-8]
     910:	e2832001 	add	r2, r3, #1
     914:	e50b2008 	str	r2, [fp, #-8]
     918:	e2433004 	sub	r3, r3, #4
     91c:	e083300b 	add	r3, r3, fp
     920:	e3a0202d 	mov	r2, #45	; 0x2d
     924:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     928:	ea000006 	b	948 <printint+0x10c>
     92c:	e24b2020 	sub	r2, fp, #32
     930:	e51b3008 	ldr	r3, [fp, #-8]
     934:	e0823003 	add	r3, r2, r3
     938:	e5d33000 	ldrb	r3, [r3]
     93c:	e1a01003 	mov	r1, r3
     940:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
     944:	ebffffa8 	bl	7ec <putc>
     948:	e51b3008 	ldr	r3, [fp, #-8]
     94c:	e2433001 	sub	r3, r3, #1
     950:	e50b3008 	str	r3, [fp, #-8]
     954:	e51b3008 	ldr	r3, [fp, #-8]
     958:	e3530000 	cmp	r3, #0
     95c:	aafffff2 	bge	92c <printint+0xf0>
     960:	e1a00000 	nop			; (mov r0, r0)
     964:	e1a00000 	nop			; (mov r0, r0)
     968:	e24bd004 	sub	sp, fp, #4
     96c:	e8bd8800 	pop	{fp, pc}
     970:	00001068 	.word	0x00001068

00000974 <printf>:
     974:	e92d000e 	push	{r1, r2, r3}
     978:	e92d4800 	push	{fp, lr}
     97c:	e28db004 	add	fp, sp, #4
     980:	e24dd024 	sub	sp, sp, #36	; 0x24
     984:	e50b0024 	str	r0, [fp, #-36]	; 0xffffffdc
     988:	e59f3228 	ldr	r3, [pc, #552]	; bb8 <printf+0x244>
     98c:	e3a02000 	mov	r2, #0
     990:	e5832000 	str	r2, [r3]
     994:	e3a03000 	mov	r3, #0
     998:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     99c:	e28b3008 	add	r3, fp, #8
     9a0:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     9a4:	e3a03000 	mov	r3, #0
     9a8:	e50b3010 	str	r3, [fp, #-16]
     9ac:	ea000074 	b	b84 <printf+0x210>
     9b0:	e59b2004 	ldr	r2, [fp, #4]
     9b4:	e51b3010 	ldr	r3, [fp, #-16]
     9b8:	e0823003 	add	r3, r2, r3
     9bc:	e5d33000 	ldrb	r3, [r3]
     9c0:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
     9c4:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     9c8:	e3530000 	cmp	r3, #0
     9cc:	1a00000b 	bne	a00 <printf+0x8c>
     9d0:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     9d4:	e3530025 	cmp	r3, #37	; 0x25
     9d8:	1a000002 	bne	9e8 <printf+0x74>
     9dc:	e3a03025 	mov	r3, #37	; 0x25
     9e0:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     9e4:	ea000063 	b	b78 <printf+0x204>
     9e8:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     9ec:	e6ef3073 	uxtb	r3, r3
     9f0:	e1a01003 	mov	r1, r3
     9f4:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     9f8:	ebffff7b 	bl	7ec <putc>
     9fc:	ea00005d 	b	b78 <printf+0x204>
     a00:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     a04:	e3530025 	cmp	r3, #37	; 0x25
     a08:	1a00005a 	bne	b78 <printf+0x204>
     a0c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     a10:	e3530064 	cmp	r3, #100	; 0x64
     a14:	1a00000a 	bne	a44 <printf+0xd0>
     a18:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     a1c:	e5933000 	ldr	r3, [r3]
     a20:	e1a01003 	mov	r1, r3
     a24:	e3a03001 	mov	r3, #1
     a28:	e3a0200a 	mov	r2, #10
     a2c:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     a30:	ebffff81 	bl	83c <printint>
     a34:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     a38:	e2833004 	add	r3, r3, #4
     a3c:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     a40:	ea00004a 	b	b70 <printf+0x1fc>
     a44:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     a48:	e3530078 	cmp	r3, #120	; 0x78
     a4c:	0a000002 	beq	a5c <printf+0xe8>
     a50:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     a54:	e3530070 	cmp	r3, #112	; 0x70
     a58:	1a00000a 	bne	a88 <printf+0x114>
     a5c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     a60:	e5933000 	ldr	r3, [r3]
     a64:	e1a01003 	mov	r1, r3
     a68:	e3a03000 	mov	r3, #0
     a6c:	e3a02010 	mov	r2, #16
     a70:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     a74:	ebffff70 	bl	83c <printint>
     a78:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     a7c:	e2833004 	add	r3, r3, #4
     a80:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     a84:	ea000039 	b	b70 <printf+0x1fc>
     a88:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     a8c:	e3530073 	cmp	r3, #115	; 0x73
     a90:	1a000018 	bne	af8 <printf+0x184>
     a94:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     a98:	e5933000 	ldr	r3, [r3]
     a9c:	e50b300c 	str	r3, [fp, #-12]
     aa0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     aa4:	e2833004 	add	r3, r3, #4
     aa8:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     aac:	e51b300c 	ldr	r3, [fp, #-12]
     ab0:	e3530000 	cmp	r3, #0
     ab4:	1a00000a 	bne	ae4 <printf+0x170>
     ab8:	e59f30fc 	ldr	r3, [pc, #252]	; bbc <printf+0x248>
     abc:	e50b300c 	str	r3, [fp, #-12]
     ac0:	ea000007 	b	ae4 <printf+0x170>
     ac4:	e51b300c 	ldr	r3, [fp, #-12]
     ac8:	e5d33000 	ldrb	r3, [r3]
     acc:	e1a01003 	mov	r1, r3
     ad0:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     ad4:	ebffff44 	bl	7ec <putc>
     ad8:	e51b300c 	ldr	r3, [fp, #-12]
     adc:	e2833001 	add	r3, r3, #1
     ae0:	e50b300c 	str	r3, [fp, #-12]
     ae4:	e51b300c 	ldr	r3, [fp, #-12]
     ae8:	e5d33000 	ldrb	r3, [r3]
     aec:	e3530000 	cmp	r3, #0
     af0:	1afffff3 	bne	ac4 <printf+0x150>
     af4:	ea00001d 	b	b70 <printf+0x1fc>
     af8:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     afc:	e3530063 	cmp	r3, #99	; 0x63
     b00:	1a000009 	bne	b2c <printf+0x1b8>
     b04:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b08:	e5933000 	ldr	r3, [r3]
     b0c:	e6ef3073 	uxtb	r3, r3
     b10:	e1a01003 	mov	r1, r3
     b14:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b18:	ebffff33 	bl	7ec <putc>
     b1c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b20:	e2833004 	add	r3, r3, #4
     b24:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     b28:	ea000010 	b	b70 <printf+0x1fc>
     b2c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b30:	e3530025 	cmp	r3, #37	; 0x25
     b34:	1a000005 	bne	b50 <printf+0x1dc>
     b38:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b3c:	e6ef3073 	uxtb	r3, r3
     b40:	e1a01003 	mov	r1, r3
     b44:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b48:	ebffff27 	bl	7ec <putc>
     b4c:	ea000007 	b	b70 <printf+0x1fc>
     b50:	e3a01025 	mov	r1, #37	; 0x25
     b54:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b58:	ebffff23 	bl	7ec <putc>
     b5c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b60:	e6ef3073 	uxtb	r3, r3
     b64:	e1a01003 	mov	r1, r3
     b68:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b6c:	ebffff1e 	bl	7ec <putc>
     b70:	e3a03000 	mov	r3, #0
     b74:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     b78:	e51b3010 	ldr	r3, [fp, #-16]
     b7c:	e2833001 	add	r3, r3, #1
     b80:	e50b3010 	str	r3, [fp, #-16]
     b84:	e59b2004 	ldr	r2, [fp, #4]
     b88:	e51b3010 	ldr	r3, [fp, #-16]
     b8c:	e0823003 	add	r3, r2, r3
     b90:	e5d33000 	ldrb	r3, [r3]
     b94:	e3530000 	cmp	r3, #0
     b98:	1affff84 	bne	9b0 <printf+0x3c>
     b9c:	e59f3014 	ldr	r3, [pc, #20]	; bb8 <printf+0x244>
     ba0:	e5933000 	ldr	r3, [r3]
     ba4:	e1a00003 	mov	r0, r3
     ba8:	e24bd004 	sub	sp, fp, #4
     bac:	e8bd4800 	pop	{fp, lr}
     bb0:	e28dd00c 	add	sp, sp, #12
     bb4:	e12fff1e 	bx	lr
     bb8:	0000107c 	.word	0x0000107c
     bbc:	00001060 	.word	0x00001060

00000bc0 <free>:
     bc0:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     bc4:	e28db000 	add	fp, sp, #0
     bc8:	e24dd014 	sub	sp, sp, #20
     bcc:	e50b0010 	str	r0, [fp, #-16]
     bd0:	e51b3010 	ldr	r3, [fp, #-16]
     bd4:	e2433008 	sub	r3, r3, #8
     bd8:	e50b300c 	str	r3, [fp, #-12]
     bdc:	e59f3154 	ldr	r3, [pc, #340]	; d38 <free+0x178>
     be0:	e5933000 	ldr	r3, [r3]
     be4:	e50b3008 	str	r3, [fp, #-8]
     be8:	ea000010 	b	c30 <free+0x70>
     bec:	e51b3008 	ldr	r3, [fp, #-8]
     bf0:	e5933000 	ldr	r3, [r3]
     bf4:	e51b2008 	ldr	r2, [fp, #-8]
     bf8:	e1520003 	cmp	r2, r3
     bfc:	3a000008 	bcc	c24 <free+0x64>
     c00:	e51b200c 	ldr	r2, [fp, #-12]
     c04:	e51b3008 	ldr	r3, [fp, #-8]
     c08:	e1520003 	cmp	r2, r3
     c0c:	8a000010 	bhi	c54 <free+0x94>
     c10:	e51b3008 	ldr	r3, [fp, #-8]
     c14:	e5933000 	ldr	r3, [r3]
     c18:	e51b200c 	ldr	r2, [fp, #-12]
     c1c:	e1520003 	cmp	r2, r3
     c20:	3a00000b 	bcc	c54 <free+0x94>
     c24:	e51b3008 	ldr	r3, [fp, #-8]
     c28:	e5933000 	ldr	r3, [r3]
     c2c:	e50b3008 	str	r3, [fp, #-8]
     c30:	e51b200c 	ldr	r2, [fp, #-12]
     c34:	e51b3008 	ldr	r3, [fp, #-8]
     c38:	e1520003 	cmp	r2, r3
     c3c:	9affffea 	bls	bec <free+0x2c>
     c40:	e51b3008 	ldr	r3, [fp, #-8]
     c44:	e5933000 	ldr	r3, [r3]
     c48:	e51b200c 	ldr	r2, [fp, #-12]
     c4c:	e1520003 	cmp	r2, r3
     c50:	2affffe5 	bcs	bec <free+0x2c>
     c54:	e51b300c 	ldr	r3, [fp, #-12]
     c58:	e5933004 	ldr	r3, [r3, #4]
     c5c:	e1a03183 	lsl	r3, r3, #3
     c60:	e51b200c 	ldr	r2, [fp, #-12]
     c64:	e0822003 	add	r2, r2, r3
     c68:	e51b3008 	ldr	r3, [fp, #-8]
     c6c:	e5933000 	ldr	r3, [r3]
     c70:	e1520003 	cmp	r2, r3
     c74:	1a00000d 	bne	cb0 <free+0xf0>
     c78:	e51b300c 	ldr	r3, [fp, #-12]
     c7c:	e5932004 	ldr	r2, [r3, #4]
     c80:	e51b3008 	ldr	r3, [fp, #-8]
     c84:	e5933000 	ldr	r3, [r3]
     c88:	e5933004 	ldr	r3, [r3, #4]
     c8c:	e0822003 	add	r2, r2, r3
     c90:	e51b300c 	ldr	r3, [fp, #-12]
     c94:	e5832004 	str	r2, [r3, #4]
     c98:	e51b3008 	ldr	r3, [fp, #-8]
     c9c:	e5933000 	ldr	r3, [r3]
     ca0:	e5932000 	ldr	r2, [r3]
     ca4:	e51b300c 	ldr	r3, [fp, #-12]
     ca8:	e5832000 	str	r2, [r3]
     cac:	ea000003 	b	cc0 <free+0x100>
     cb0:	e51b3008 	ldr	r3, [fp, #-8]
     cb4:	e5932000 	ldr	r2, [r3]
     cb8:	e51b300c 	ldr	r3, [fp, #-12]
     cbc:	e5832000 	str	r2, [r3]
     cc0:	e51b3008 	ldr	r3, [fp, #-8]
     cc4:	e5933004 	ldr	r3, [r3, #4]
     cc8:	e1a03183 	lsl	r3, r3, #3
     ccc:	e51b2008 	ldr	r2, [fp, #-8]
     cd0:	e0823003 	add	r3, r2, r3
     cd4:	e51b200c 	ldr	r2, [fp, #-12]
     cd8:	e1520003 	cmp	r2, r3
     cdc:	1a00000b 	bne	d10 <free+0x150>
     ce0:	e51b3008 	ldr	r3, [fp, #-8]
     ce4:	e5932004 	ldr	r2, [r3, #4]
     ce8:	e51b300c 	ldr	r3, [fp, #-12]
     cec:	e5933004 	ldr	r3, [r3, #4]
     cf0:	e0822003 	add	r2, r2, r3
     cf4:	e51b3008 	ldr	r3, [fp, #-8]
     cf8:	e5832004 	str	r2, [r3, #4]
     cfc:	e51b300c 	ldr	r3, [fp, #-12]
     d00:	e5932000 	ldr	r2, [r3]
     d04:	e51b3008 	ldr	r3, [fp, #-8]
     d08:	e5832000 	str	r2, [r3]
     d0c:	ea000002 	b	d1c <free+0x15c>
     d10:	e51b3008 	ldr	r3, [fp, #-8]
     d14:	e51b200c 	ldr	r2, [fp, #-12]
     d18:	e5832000 	str	r2, [r3]
     d1c:	e59f2014 	ldr	r2, [pc, #20]	; d38 <free+0x178>
     d20:	e51b3008 	ldr	r3, [fp, #-8]
     d24:	e5823000 	str	r3, [r2]
     d28:	e1a00000 	nop			; (mov r0, r0)
     d2c:	e28bd000 	add	sp, fp, #0
     d30:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     d34:	e12fff1e 	bx	lr
     d38:	00001088 	.word	0x00001088

00000d3c <morecore>:
     d3c:	e92d4800 	push	{fp, lr}
     d40:	e28db004 	add	fp, sp, #4
     d44:	e24dd010 	sub	sp, sp, #16
     d48:	e50b0010 	str	r0, [fp, #-16]
     d4c:	e51b3010 	ldr	r3, [fp, #-16]
     d50:	e3530a01 	cmp	r3, #4096	; 0x1000
     d54:	2a000001 	bcs	d60 <morecore+0x24>
     d58:	e3a03a01 	mov	r3, #4096	; 0x1000
     d5c:	e50b3010 	str	r3, [fp, #-16]
     d60:	e51b3010 	ldr	r3, [fp, #-16]
     d64:	e1a03183 	lsl	r3, r3, #3
     d68:	e1a00003 	mov	r0, r3
     d6c:	ebfffe7a 	bl	75c <sbrk>
     d70:	e50b0008 	str	r0, [fp, #-8]
     d74:	e51b3008 	ldr	r3, [fp, #-8]
     d78:	e3730001 	cmn	r3, #1
     d7c:	1a000001 	bne	d88 <morecore+0x4c>
     d80:	e3a03000 	mov	r3, #0
     d84:	ea00000a 	b	db4 <morecore+0x78>
     d88:	e51b3008 	ldr	r3, [fp, #-8]
     d8c:	e50b300c 	str	r3, [fp, #-12]
     d90:	e51b300c 	ldr	r3, [fp, #-12]
     d94:	e51b2010 	ldr	r2, [fp, #-16]
     d98:	e5832004 	str	r2, [r3, #4]
     d9c:	e51b300c 	ldr	r3, [fp, #-12]
     da0:	e2833008 	add	r3, r3, #8
     da4:	e1a00003 	mov	r0, r3
     da8:	ebffff84 	bl	bc0 <free>
     dac:	e59f300c 	ldr	r3, [pc, #12]	; dc0 <morecore+0x84>
     db0:	e5933000 	ldr	r3, [r3]
     db4:	e1a00003 	mov	r0, r3
     db8:	e24bd004 	sub	sp, fp, #4
     dbc:	e8bd8800 	pop	{fp, pc}
     dc0:	00001088 	.word	0x00001088

00000dc4 <malloc>:
     dc4:	e92d4800 	push	{fp, lr}
     dc8:	e28db004 	add	fp, sp, #4
     dcc:	e24dd018 	sub	sp, sp, #24
     dd0:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
     dd4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     dd8:	e2833007 	add	r3, r3, #7
     ddc:	e1a031a3 	lsr	r3, r3, #3
     de0:	e2833001 	add	r3, r3, #1
     de4:	e50b3010 	str	r3, [fp, #-16]
     de8:	e59f3134 	ldr	r3, [pc, #308]	; f24 <malloc+0x160>
     dec:	e5933000 	ldr	r3, [r3]
     df0:	e50b300c 	str	r3, [fp, #-12]
     df4:	e51b300c 	ldr	r3, [fp, #-12]
     df8:	e3530000 	cmp	r3, #0
     dfc:	1a00000b 	bne	e30 <malloc+0x6c>
     e00:	e59f3120 	ldr	r3, [pc, #288]	; f28 <malloc+0x164>
     e04:	e50b300c 	str	r3, [fp, #-12]
     e08:	e59f2114 	ldr	r2, [pc, #276]	; f24 <malloc+0x160>
     e0c:	e51b300c 	ldr	r3, [fp, #-12]
     e10:	e5823000 	str	r3, [r2]
     e14:	e59f3108 	ldr	r3, [pc, #264]	; f24 <malloc+0x160>
     e18:	e5933000 	ldr	r3, [r3]
     e1c:	e59f2104 	ldr	r2, [pc, #260]	; f28 <malloc+0x164>
     e20:	e5823000 	str	r3, [r2]
     e24:	e59f30fc 	ldr	r3, [pc, #252]	; f28 <malloc+0x164>
     e28:	e3a02000 	mov	r2, #0
     e2c:	e5832004 	str	r2, [r3, #4]
     e30:	e51b300c 	ldr	r3, [fp, #-12]
     e34:	e5933000 	ldr	r3, [r3]
     e38:	e50b3008 	str	r3, [fp, #-8]
     e3c:	e51b3008 	ldr	r3, [fp, #-8]
     e40:	e5933004 	ldr	r3, [r3, #4]
     e44:	e51b2010 	ldr	r2, [fp, #-16]
     e48:	e1520003 	cmp	r2, r3
     e4c:	8a00001e 	bhi	ecc <malloc+0x108>
     e50:	e51b3008 	ldr	r3, [fp, #-8]
     e54:	e5933004 	ldr	r3, [r3, #4]
     e58:	e51b2010 	ldr	r2, [fp, #-16]
     e5c:	e1520003 	cmp	r2, r3
     e60:	1a000004 	bne	e78 <malloc+0xb4>
     e64:	e51b3008 	ldr	r3, [fp, #-8]
     e68:	e5932000 	ldr	r2, [r3]
     e6c:	e51b300c 	ldr	r3, [fp, #-12]
     e70:	e5832000 	str	r2, [r3]
     e74:	ea00000e 	b	eb4 <malloc+0xf0>
     e78:	e51b3008 	ldr	r3, [fp, #-8]
     e7c:	e5932004 	ldr	r2, [r3, #4]
     e80:	e51b3010 	ldr	r3, [fp, #-16]
     e84:	e0422003 	sub	r2, r2, r3
     e88:	e51b3008 	ldr	r3, [fp, #-8]
     e8c:	e5832004 	str	r2, [r3, #4]
     e90:	e51b3008 	ldr	r3, [fp, #-8]
     e94:	e5933004 	ldr	r3, [r3, #4]
     e98:	e1a03183 	lsl	r3, r3, #3
     e9c:	e51b2008 	ldr	r2, [fp, #-8]
     ea0:	e0823003 	add	r3, r2, r3
     ea4:	e50b3008 	str	r3, [fp, #-8]
     ea8:	e51b3008 	ldr	r3, [fp, #-8]
     eac:	e51b2010 	ldr	r2, [fp, #-16]
     eb0:	e5832004 	str	r2, [r3, #4]
     eb4:	e59f2068 	ldr	r2, [pc, #104]	; f24 <malloc+0x160>
     eb8:	e51b300c 	ldr	r3, [fp, #-12]
     ebc:	e5823000 	str	r3, [r2]
     ec0:	e51b3008 	ldr	r3, [fp, #-8]
     ec4:	e2833008 	add	r3, r3, #8
     ec8:	ea000012 	b	f18 <malloc+0x154>
     ecc:	e59f3050 	ldr	r3, [pc, #80]	; f24 <malloc+0x160>
     ed0:	e5933000 	ldr	r3, [r3]
     ed4:	e51b2008 	ldr	r2, [fp, #-8]
     ed8:	e1520003 	cmp	r2, r3
     edc:	1a000007 	bne	f00 <malloc+0x13c>
     ee0:	e51b0010 	ldr	r0, [fp, #-16]
     ee4:	ebffff94 	bl	d3c <morecore>
     ee8:	e50b0008 	str	r0, [fp, #-8]
     eec:	e51b3008 	ldr	r3, [fp, #-8]
     ef0:	e3530000 	cmp	r3, #0
     ef4:	1a000001 	bne	f00 <malloc+0x13c>
     ef8:	e3a03000 	mov	r3, #0
     efc:	ea000005 	b	f18 <malloc+0x154>
     f00:	e51b3008 	ldr	r3, [fp, #-8]
     f04:	e50b300c 	str	r3, [fp, #-12]
     f08:	e51b3008 	ldr	r3, [fp, #-8]
     f0c:	e5933000 	ldr	r3, [r3]
     f10:	e50b3008 	str	r3, [fp, #-8]
     f14:	eaffffc8 	b	e3c <malloc+0x78>
     f18:	e1a00003 	mov	r0, r3
     f1c:	e24bd004 	sub	sp, fp, #4
     f20:	e8bd8800 	pop	{fp, pc}
     f24:	00001088 	.word	0x00001088
     f28:	00001080 	.word	0x00001080

00000f2c <__udivsi3>:
     f2c:	e2512001 	subs	r2, r1, #1
     f30:	012fff1e 	bxeq	lr
     f34:	3a000036 	bcc	1014 <__udivsi3+0xe8>
     f38:	e1500001 	cmp	r0, r1
     f3c:	9a000022 	bls	fcc <__udivsi3+0xa0>
     f40:	e1110002 	tst	r1, r2
     f44:	0a000023 	beq	fd8 <__udivsi3+0xac>
     f48:	e311020e 	tst	r1, #-536870912	; 0xe0000000
     f4c:	01a01181 	lsleq	r1, r1, #3
     f50:	03a03008 	moveq	r3, #8
     f54:	13a03001 	movne	r3, #1
     f58:	e3510201 	cmp	r1, #268435456	; 0x10000000
     f5c:	31510000 	cmpcc	r1, r0
     f60:	31a01201 	lslcc	r1, r1, #4
     f64:	31a03203 	lslcc	r3, r3, #4
     f68:	3afffffa 	bcc	f58 <__udivsi3+0x2c>
     f6c:	e3510102 	cmp	r1, #-2147483648	; 0x80000000
     f70:	31510000 	cmpcc	r1, r0
     f74:	31a01081 	lslcc	r1, r1, #1
     f78:	31a03083 	lslcc	r3, r3, #1
     f7c:	3afffffa 	bcc	f6c <__udivsi3+0x40>
     f80:	e3a02000 	mov	r2, #0
     f84:	e1500001 	cmp	r0, r1
     f88:	20400001 	subcs	r0, r0, r1
     f8c:	21822003 	orrcs	r2, r2, r3
     f90:	e15000a1 	cmp	r0, r1, lsr #1
     f94:	204000a1 	subcs	r0, r0, r1, lsr #1
     f98:	218220a3 	orrcs	r2, r2, r3, lsr #1
     f9c:	e1500121 	cmp	r0, r1, lsr #2
     fa0:	20400121 	subcs	r0, r0, r1, lsr #2
     fa4:	21822123 	orrcs	r2, r2, r3, lsr #2
     fa8:	e15001a1 	cmp	r0, r1, lsr #3
     fac:	204001a1 	subcs	r0, r0, r1, lsr #3
     fb0:	218221a3 	orrcs	r2, r2, r3, lsr #3
     fb4:	e3500000 	cmp	r0, #0
     fb8:	11b03223 	lsrsne	r3, r3, #4
     fbc:	11a01221 	lsrne	r1, r1, #4
     fc0:	1affffef 	bne	f84 <__udivsi3+0x58>
     fc4:	e1a00002 	mov	r0, r2
     fc8:	e12fff1e 	bx	lr
     fcc:	03a00001 	moveq	r0, #1
     fd0:	13a00000 	movne	r0, #0
     fd4:	e12fff1e 	bx	lr
     fd8:	e3510801 	cmp	r1, #65536	; 0x10000
     fdc:	21a01821 	lsrcs	r1, r1, #16
     fe0:	23a02010 	movcs	r2, #16
     fe4:	33a02000 	movcc	r2, #0
     fe8:	e3510c01 	cmp	r1, #256	; 0x100
     fec:	21a01421 	lsrcs	r1, r1, #8
     ff0:	22822008 	addcs	r2, r2, #8
     ff4:	e3510010 	cmp	r1, #16
     ff8:	21a01221 	lsrcs	r1, r1, #4
     ffc:	22822004 	addcs	r2, r2, #4
    1000:	e3510004 	cmp	r1, #4
    1004:	82822003 	addhi	r2, r2, #3
    1008:	908220a1 	addls	r2, r2, r1, lsr #1
    100c:	e1a00230 	lsr	r0, r0, r2
    1010:	e12fff1e 	bx	lr
    1014:	e3500000 	cmp	r0, #0
    1018:	13e00000 	mvnne	r0, #0
    101c:	ea000007 	b	1040 <__aeabi_idiv0>

00001020 <__aeabi_uidivmod>:
    1020:	e3510000 	cmp	r1, #0
    1024:	0afffffa 	beq	1014 <__udivsi3+0xe8>
    1028:	e92d4003 	push	{r0, r1, lr}
    102c:	ebffffbe 	bl	f2c <__udivsi3>
    1030:	e8bd4006 	pop	{r1, r2, lr}
    1034:	e0030092 	mul	r3, r2, r0
    1038:	e0411003 	sub	r1, r1, r3
    103c:	e12fff1e 	bx	lr

00001040 <__aeabi_idiv0>:
    1040:	e12fff1e 	bx	lr
