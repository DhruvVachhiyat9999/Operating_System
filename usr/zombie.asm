
_zombie:     file format elf32-littlearm


Disassembly of section .text:

00000000 <main>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	eb00012f 	bl	4cc <fork>
       c:	e1a03000 	mov	r3, r0
      10:	e3530000 	cmp	r3, #0
      14:	da000001 	ble	20 <main+0x20>
      18:	e3a00005 	mov	r0, #5
      1c:	eb0001d5 	bl	778 <sleep>
      20:	eb000132 	bl	4f0 <exit>

00000024 <strcpy>:
      24:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
      28:	e28db000 	add	fp, sp, #0
      2c:	e24dd014 	sub	sp, sp, #20
      30:	e50b0010 	str	r0, [fp, #-16]
      34:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
      38:	e51b3010 	ldr	r3, [fp, #-16]
      3c:	e50b3008 	str	r3, [fp, #-8]
      40:	e1a00000 	nop			; (mov r0, r0)
      44:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
      48:	e2823001 	add	r3, r2, #1
      4c:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
      50:	e51b3010 	ldr	r3, [fp, #-16]
      54:	e2831001 	add	r1, r3, #1
      58:	e50b1010 	str	r1, [fp, #-16]
      5c:	e5d22000 	ldrb	r2, [r2]
      60:	e5c32000 	strb	r2, [r3]
      64:	e5d33000 	ldrb	r3, [r3]
      68:	e3530000 	cmp	r3, #0
      6c:	1afffff4 	bne	44 <strcpy+0x20>
      70:	e51b3008 	ldr	r3, [fp, #-8]
      74:	e1a00003 	mov	r0, r3
      78:	e28bd000 	add	sp, fp, #0
      7c:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
      80:	e12fff1e 	bx	lr

00000084 <strcmp>:
      84:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
      88:	e28db000 	add	fp, sp, #0
      8c:	e24dd00c 	sub	sp, sp, #12
      90:	e50b0008 	str	r0, [fp, #-8]
      94:	e50b100c 	str	r1, [fp, #-12]
      98:	ea000005 	b	b4 <strcmp+0x30>
      9c:	e51b3008 	ldr	r3, [fp, #-8]
      a0:	e2833001 	add	r3, r3, #1
      a4:	e50b3008 	str	r3, [fp, #-8]
      a8:	e51b300c 	ldr	r3, [fp, #-12]
      ac:	e2833001 	add	r3, r3, #1
      b0:	e50b300c 	str	r3, [fp, #-12]
      b4:	e51b3008 	ldr	r3, [fp, #-8]
      b8:	e5d33000 	ldrb	r3, [r3]
      bc:	e3530000 	cmp	r3, #0
      c0:	0a000005 	beq	dc <strcmp+0x58>
      c4:	e51b3008 	ldr	r3, [fp, #-8]
      c8:	e5d32000 	ldrb	r2, [r3]
      cc:	e51b300c 	ldr	r3, [fp, #-12]
      d0:	e5d33000 	ldrb	r3, [r3]
      d4:	e1520003 	cmp	r2, r3
      d8:	0affffef 	beq	9c <strcmp+0x18>
      dc:	e51b3008 	ldr	r3, [fp, #-8]
      e0:	e5d33000 	ldrb	r3, [r3]
      e4:	e1a02003 	mov	r2, r3
      e8:	e51b300c 	ldr	r3, [fp, #-12]
      ec:	e5d33000 	ldrb	r3, [r3]
      f0:	e0423003 	sub	r3, r2, r3
      f4:	e1a00003 	mov	r0, r3
      f8:	e28bd000 	add	sp, fp, #0
      fc:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     100:	e12fff1e 	bx	lr

00000104 <strncpy>:
     104:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     108:	e28db000 	add	fp, sp, #0
     10c:	e24dd01c 	sub	sp, sp, #28
     110:	e50b0010 	str	r0, [fp, #-16]
     114:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     118:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     11c:	e51b3010 	ldr	r3, [fp, #-16]
     120:	e50b3008 	str	r3, [fp, #-8]
     124:	e1a00000 	nop			; (mov r0, r0)
     128:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     12c:	e2432001 	sub	r2, r3, #1
     130:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     134:	e3530000 	cmp	r3, #0
     138:	da00000a 	ble	168 <strncpy+0x64>
     13c:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     140:	e2823001 	add	r3, r2, #1
     144:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     148:	e51b3010 	ldr	r3, [fp, #-16]
     14c:	e2831001 	add	r1, r3, #1
     150:	e50b1010 	str	r1, [fp, #-16]
     154:	e5d22000 	ldrb	r2, [r2]
     158:	e5c32000 	strb	r2, [r3]
     15c:	e5d33000 	ldrb	r3, [r3]
     160:	e3530000 	cmp	r3, #0
     164:	1affffef 	bne	128 <strncpy+0x24>
     168:	e51b3008 	ldr	r3, [fp, #-8]
     16c:	e1a00003 	mov	r0, r3
     170:	e28bd000 	add	sp, fp, #0
     174:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     178:	e12fff1e 	bx	lr

0000017c <memset>:
     17c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     180:	e28db000 	add	fp, sp, #0
     184:	e24dd01c 	sub	sp, sp, #28
     188:	e50b0010 	str	r0, [fp, #-16]
     18c:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     190:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     194:	e51b3010 	ldr	r3, [fp, #-16]
     198:	e50b3008 	str	r3, [fp, #-8]
     19c:	ea000005 	b	1b8 <memset+0x3c>
     1a0:	e51b3008 	ldr	r3, [fp, #-8]
     1a4:	e2832001 	add	r2, r3, #1
     1a8:	e50b2008 	str	r2, [fp, #-8]
     1ac:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     1b0:	e6ef2072 	uxtb	r2, r2
     1b4:	e5c32000 	strb	r2, [r3]
     1b8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     1bc:	e2432001 	sub	r2, r3, #1
     1c0:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     1c4:	e3530000 	cmp	r3, #0
     1c8:	1afffff4 	bne	1a0 <memset+0x24>
     1cc:	e51b3010 	ldr	r3, [fp, #-16]
     1d0:	e1a00003 	mov	r0, r3
     1d4:	e28bd000 	add	sp, fp, #0
     1d8:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     1dc:	e12fff1e 	bx	lr

000001e0 <strchr>:
     1e0:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     1e4:	e28db000 	add	fp, sp, #0
     1e8:	e24dd00c 	sub	sp, sp, #12
     1ec:	e50b0008 	str	r0, [fp, #-8]
     1f0:	e1a03001 	mov	r3, r1
     1f4:	e54b3009 	strb	r3, [fp, #-9]
     1f8:	ea000009 	b	224 <strchr+0x44>
     1fc:	e51b3008 	ldr	r3, [fp, #-8]
     200:	e5d33000 	ldrb	r3, [r3]
     204:	e55b2009 	ldrb	r2, [fp, #-9]
     208:	e1520003 	cmp	r2, r3
     20c:	1a000001 	bne	218 <strchr+0x38>
     210:	e51b3008 	ldr	r3, [fp, #-8]
     214:	ea000007 	b	238 <strchr+0x58>
     218:	e51b3008 	ldr	r3, [fp, #-8]
     21c:	e2833001 	add	r3, r3, #1
     220:	e50b3008 	str	r3, [fp, #-8]
     224:	e51b3008 	ldr	r3, [fp, #-8]
     228:	e5d33000 	ldrb	r3, [r3]
     22c:	e3530000 	cmp	r3, #0
     230:	1afffff1 	bne	1fc <strchr+0x1c>
     234:	e3a03000 	mov	r3, #0
     238:	e1a00003 	mov	r0, r3
     23c:	e28bd000 	add	sp, fp, #0
     240:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     244:	e12fff1e 	bx	lr

00000248 <atoi>:
     248:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     24c:	e28db000 	add	fp, sp, #0
     250:	e24dd014 	sub	sp, sp, #20
     254:	e50b0010 	str	r0, [fp, #-16]
     258:	e3a03000 	mov	r3, #0
     25c:	e50b3008 	str	r3, [fp, #-8]
     260:	e3a03001 	mov	r3, #1
     264:	e50b300c 	str	r3, [fp, #-12]
     268:	ea000002 	b	278 <atoi+0x30>
     26c:	e51b3010 	ldr	r3, [fp, #-16]
     270:	e2833001 	add	r3, r3, #1
     274:	e50b3010 	str	r3, [fp, #-16]
     278:	e51b3010 	ldr	r3, [fp, #-16]
     27c:	e5d33000 	ldrb	r3, [r3]
     280:	e3530020 	cmp	r3, #32
     284:	0afffff8 	beq	26c <atoi+0x24>
     288:	e51b3010 	ldr	r3, [fp, #-16]
     28c:	e5d33000 	ldrb	r3, [r3]
     290:	e3530009 	cmp	r3, #9
     294:	0afffff4 	beq	26c <atoi+0x24>
     298:	e51b3010 	ldr	r3, [fp, #-16]
     29c:	e5d33000 	ldrb	r3, [r3]
     2a0:	e353002d 	cmp	r3, #45	; 0x2d
     2a4:	1a000013 	bne	2f8 <atoi+0xb0>
     2a8:	e3e03000 	mvn	r3, #0
     2ac:	e50b300c 	str	r3, [fp, #-12]
     2b0:	e51b3010 	ldr	r3, [fp, #-16]
     2b4:	e2833001 	add	r3, r3, #1
     2b8:	e50b3010 	str	r3, [fp, #-16]
     2bc:	ea00000d 	b	2f8 <atoi+0xb0>
     2c0:	e51b2008 	ldr	r2, [fp, #-8]
     2c4:	e1a03002 	mov	r3, r2
     2c8:	e1a03103 	lsl	r3, r3, #2
     2cc:	e0833002 	add	r3, r3, r2
     2d0:	e1a03083 	lsl	r3, r3, #1
     2d4:	e1a02003 	mov	r2, r3
     2d8:	e51b3010 	ldr	r3, [fp, #-16]
     2dc:	e5d33000 	ldrb	r3, [r3]
     2e0:	e2433030 	sub	r3, r3, #48	; 0x30
     2e4:	e0823003 	add	r3, r2, r3
     2e8:	e50b3008 	str	r3, [fp, #-8]
     2ec:	e51b3010 	ldr	r3, [fp, #-16]
     2f0:	e2833001 	add	r3, r3, #1
     2f4:	e50b3010 	str	r3, [fp, #-16]
     2f8:	e51b3010 	ldr	r3, [fp, #-16]
     2fc:	e5d33000 	ldrb	r3, [r3]
     300:	e353002f 	cmp	r3, #47	; 0x2f
     304:	9a000003 	bls	318 <atoi+0xd0>
     308:	e51b3010 	ldr	r3, [fp, #-16]
     30c:	e5d33000 	ldrb	r3, [r3]
     310:	e3530039 	cmp	r3, #57	; 0x39
     314:	9affffe9 	bls	2c0 <atoi+0x78>
     318:	e51b300c 	ldr	r3, [fp, #-12]
     31c:	e51b2008 	ldr	r2, [fp, #-8]
     320:	e0030392 	mul	r3, r2, r3
     324:	e1a00003 	mov	r0, r3
     328:	e28bd000 	add	sp, fp, #0
     32c:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     330:	e12fff1e 	bx	lr

00000334 <strlen>:
     334:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     338:	e28db000 	add	fp, sp, #0
     33c:	e24dd014 	sub	sp, sp, #20
     340:	e50b0010 	str	r0, [fp, #-16]
     344:	e3a03000 	mov	r3, #0
     348:	e50b3008 	str	r3, [fp, #-8]
     34c:	ea000002 	b	35c <strlen+0x28>
     350:	e51b3008 	ldr	r3, [fp, #-8]
     354:	e2833001 	add	r3, r3, #1
     358:	e50b3008 	str	r3, [fp, #-8]
     35c:	e51b3008 	ldr	r3, [fp, #-8]
     360:	e51b2010 	ldr	r2, [fp, #-16]
     364:	e0823003 	add	r3, r2, r3
     368:	e5d33000 	ldrb	r3, [r3]
     36c:	e3530000 	cmp	r3, #0
     370:	1afffff6 	bne	350 <strlen+0x1c>
     374:	e51b3008 	ldr	r3, [fp, #-8]
     378:	e1a00003 	mov	r0, r3
     37c:	e28bd000 	add	sp, fp, #0
     380:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     384:	e12fff1e 	bx	lr

00000388 <memmove>:
     388:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     38c:	e28db000 	add	fp, sp, #0
     390:	e24dd01c 	sub	sp, sp, #28
     394:	e50b0010 	str	r0, [fp, #-16]
     398:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     39c:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     3a0:	e51b3010 	ldr	r3, [fp, #-16]
     3a4:	e50b3008 	str	r3, [fp, #-8]
     3a8:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     3ac:	e50b300c 	str	r3, [fp, #-12]
     3b0:	e51b200c 	ldr	r2, [fp, #-12]
     3b4:	e51b3008 	ldr	r3, [fp, #-8]
     3b8:	e1520003 	cmp	r2, r3
     3bc:	2a000020 	bcs	444 <memmove+0xbc>
     3c0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     3c4:	e51b200c 	ldr	r2, [fp, #-12]
     3c8:	e0823003 	add	r3, r2, r3
     3cc:	e50b300c 	str	r3, [fp, #-12]
     3d0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     3d4:	e51b2008 	ldr	r2, [fp, #-8]
     3d8:	e0823003 	add	r3, r2, r3
     3dc:	e50b3008 	str	r3, [fp, #-8]
     3e0:	ea000009 	b	40c <memmove+0x84>
     3e4:	e51b300c 	ldr	r3, [fp, #-12]
     3e8:	e2433001 	sub	r3, r3, #1
     3ec:	e50b300c 	str	r3, [fp, #-12]
     3f0:	e51b3008 	ldr	r3, [fp, #-8]
     3f4:	e2433001 	sub	r3, r3, #1
     3f8:	e50b3008 	str	r3, [fp, #-8]
     3fc:	e51b300c 	ldr	r3, [fp, #-12]
     400:	e5d32000 	ldrb	r2, [r3]
     404:	e51b3008 	ldr	r3, [fp, #-8]
     408:	e5c32000 	strb	r2, [r3]
     40c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     410:	e2432001 	sub	r2, r3, #1
     414:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     418:	e3530000 	cmp	r3, #0
     41c:	cafffff0 	bgt	3e4 <memmove+0x5c>
     420:	ea00000c 	b	458 <memmove+0xd0>
     424:	e51b200c 	ldr	r2, [fp, #-12]
     428:	e2823001 	add	r3, r2, #1
     42c:	e50b300c 	str	r3, [fp, #-12]
     430:	e51b3008 	ldr	r3, [fp, #-8]
     434:	e2831001 	add	r1, r3, #1
     438:	e50b1008 	str	r1, [fp, #-8]
     43c:	e5d22000 	ldrb	r2, [r2]
     440:	e5c32000 	strb	r2, [r3]
     444:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     448:	e2432001 	sub	r2, r3, #1
     44c:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     450:	e3530000 	cmp	r3, #0
     454:	cafffff2 	bgt	424 <memmove+0x9c>
     458:	e51b3010 	ldr	r3, [fp, #-16]
     45c:	e1a00003 	mov	r0, r3
     460:	e28bd000 	add	sp, fp, #0
     464:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     468:	e12fff1e 	bx	lr

0000046c <stat>:
     46c:	e92d4800 	push	{fp, lr}
     470:	e28db004 	add	fp, sp, #4
     474:	e24dd010 	sub	sp, sp, #16
     478:	e50b0010 	str	r0, [fp, #-16]
     47c:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     480:	e3a01000 	mov	r1, #0
     484:	e51b0010 	ldr	r0, [fp, #-16]
     488:	eb000060 	bl	610 <open>
     48c:	e50b0008 	str	r0, [fp, #-8]
     490:	e51b3008 	ldr	r3, [fp, #-8]
     494:	e3530000 	cmp	r3, #0
     498:	aa000001 	bge	4a4 <stat+0x38>
     49c:	e3e03000 	mvn	r3, #0
     4a0:	ea000006 	b	4c0 <stat+0x54>
     4a4:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
     4a8:	e51b0008 	ldr	r0, [fp, #-8]
     4ac:	eb000072 	bl	67c <fstat>
     4b0:	e50b000c 	str	r0, [fp, #-12]
     4b4:	e51b0008 	ldr	r0, [fp, #-8]
     4b8:	eb000039 	bl	5a4 <close>
     4bc:	e51b300c 	ldr	r3, [fp, #-12]
     4c0:	e1a00003 	mov	r0, r3
     4c4:	e24bd004 	sub	sp, fp, #4
     4c8:	e8bd8800 	pop	{fp, pc}

000004cc <fork>:
     4cc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     4d0:	e1a04003 	mov	r4, r3
     4d4:	e1a03002 	mov	r3, r2
     4d8:	e1a02001 	mov	r2, r1
     4dc:	e1a01000 	mov	r1, r0
     4e0:	e3a00001 	mov	r0, #1
     4e4:	ef000000 	svc	0x00000000
     4e8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     4ec:	e12fff1e 	bx	lr

000004f0 <exit>:
     4f0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     4f4:	e1a04003 	mov	r4, r3
     4f8:	e1a03002 	mov	r3, r2
     4fc:	e1a02001 	mov	r2, r1
     500:	e1a01000 	mov	r1, r0
     504:	e3a00002 	mov	r0, #2
     508:	ef000000 	svc	0x00000000
     50c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     510:	e12fff1e 	bx	lr

00000514 <wait>:
     514:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     518:	e1a04003 	mov	r4, r3
     51c:	e1a03002 	mov	r3, r2
     520:	e1a02001 	mov	r2, r1
     524:	e1a01000 	mov	r1, r0
     528:	e3a00003 	mov	r0, #3
     52c:	ef000000 	svc	0x00000000
     530:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     534:	e12fff1e 	bx	lr

00000538 <pipe>:
     538:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     53c:	e1a04003 	mov	r4, r3
     540:	e1a03002 	mov	r3, r2
     544:	e1a02001 	mov	r2, r1
     548:	e1a01000 	mov	r1, r0
     54c:	e3a00004 	mov	r0, #4
     550:	ef000000 	svc	0x00000000
     554:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     558:	e12fff1e 	bx	lr

0000055c <read>:
     55c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     560:	e1a04003 	mov	r4, r3
     564:	e1a03002 	mov	r3, r2
     568:	e1a02001 	mov	r2, r1
     56c:	e1a01000 	mov	r1, r0
     570:	e3a00005 	mov	r0, #5
     574:	ef000000 	svc	0x00000000
     578:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     57c:	e12fff1e 	bx	lr

00000580 <write>:
     580:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     584:	e1a04003 	mov	r4, r3
     588:	e1a03002 	mov	r3, r2
     58c:	e1a02001 	mov	r2, r1
     590:	e1a01000 	mov	r1, r0
     594:	e3a00010 	mov	r0, #16
     598:	ef000000 	svc	0x00000000
     59c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     5a0:	e12fff1e 	bx	lr

000005a4 <close>:
     5a4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     5a8:	e1a04003 	mov	r4, r3
     5ac:	e1a03002 	mov	r3, r2
     5b0:	e1a02001 	mov	r2, r1
     5b4:	e1a01000 	mov	r1, r0
     5b8:	e3a00015 	mov	r0, #21
     5bc:	ef000000 	svc	0x00000000
     5c0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     5c4:	e12fff1e 	bx	lr

000005c8 <kill>:
     5c8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     5cc:	e1a04003 	mov	r4, r3
     5d0:	e1a03002 	mov	r3, r2
     5d4:	e1a02001 	mov	r2, r1
     5d8:	e1a01000 	mov	r1, r0
     5dc:	e3a00006 	mov	r0, #6
     5e0:	ef000000 	svc	0x00000000
     5e4:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     5e8:	e12fff1e 	bx	lr

000005ec <exec>:
     5ec:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     5f0:	e1a04003 	mov	r4, r3
     5f4:	e1a03002 	mov	r3, r2
     5f8:	e1a02001 	mov	r2, r1
     5fc:	e1a01000 	mov	r1, r0
     600:	e3a00007 	mov	r0, #7
     604:	ef000000 	svc	0x00000000
     608:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     60c:	e12fff1e 	bx	lr

00000610 <open>:
     610:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     614:	e1a04003 	mov	r4, r3
     618:	e1a03002 	mov	r3, r2
     61c:	e1a02001 	mov	r2, r1
     620:	e1a01000 	mov	r1, r0
     624:	e3a0000f 	mov	r0, #15
     628:	ef000000 	svc	0x00000000
     62c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     630:	e12fff1e 	bx	lr

00000634 <mknod>:
     634:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     638:	e1a04003 	mov	r4, r3
     63c:	e1a03002 	mov	r3, r2
     640:	e1a02001 	mov	r2, r1
     644:	e1a01000 	mov	r1, r0
     648:	e3a00011 	mov	r0, #17
     64c:	ef000000 	svc	0x00000000
     650:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     654:	e12fff1e 	bx	lr

00000658 <unlink>:
     658:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     65c:	e1a04003 	mov	r4, r3
     660:	e1a03002 	mov	r3, r2
     664:	e1a02001 	mov	r2, r1
     668:	e1a01000 	mov	r1, r0
     66c:	e3a00012 	mov	r0, #18
     670:	ef000000 	svc	0x00000000
     674:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     678:	e12fff1e 	bx	lr

0000067c <fstat>:
     67c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     680:	e1a04003 	mov	r4, r3
     684:	e1a03002 	mov	r3, r2
     688:	e1a02001 	mov	r2, r1
     68c:	e1a01000 	mov	r1, r0
     690:	e3a00008 	mov	r0, #8
     694:	ef000000 	svc	0x00000000
     698:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     69c:	e12fff1e 	bx	lr

000006a0 <link>:
     6a0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6a4:	e1a04003 	mov	r4, r3
     6a8:	e1a03002 	mov	r3, r2
     6ac:	e1a02001 	mov	r2, r1
     6b0:	e1a01000 	mov	r1, r0
     6b4:	e3a00013 	mov	r0, #19
     6b8:	ef000000 	svc	0x00000000
     6bc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     6c0:	e12fff1e 	bx	lr

000006c4 <mkdir>:
     6c4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6c8:	e1a04003 	mov	r4, r3
     6cc:	e1a03002 	mov	r3, r2
     6d0:	e1a02001 	mov	r2, r1
     6d4:	e1a01000 	mov	r1, r0
     6d8:	e3a00014 	mov	r0, #20
     6dc:	ef000000 	svc	0x00000000
     6e0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     6e4:	e12fff1e 	bx	lr

000006e8 <chdir>:
     6e8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6ec:	e1a04003 	mov	r4, r3
     6f0:	e1a03002 	mov	r3, r2
     6f4:	e1a02001 	mov	r2, r1
     6f8:	e1a01000 	mov	r1, r0
     6fc:	e3a00009 	mov	r0, #9
     700:	ef000000 	svc	0x00000000
     704:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     708:	e12fff1e 	bx	lr

0000070c <dup>:
     70c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     710:	e1a04003 	mov	r4, r3
     714:	e1a03002 	mov	r3, r2
     718:	e1a02001 	mov	r2, r1
     71c:	e1a01000 	mov	r1, r0
     720:	e3a0000a 	mov	r0, #10
     724:	ef000000 	svc	0x00000000
     728:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     72c:	e12fff1e 	bx	lr

00000730 <getpid>:
     730:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     734:	e1a04003 	mov	r4, r3
     738:	e1a03002 	mov	r3, r2
     73c:	e1a02001 	mov	r2, r1
     740:	e1a01000 	mov	r1, r0
     744:	e3a0000b 	mov	r0, #11
     748:	ef000000 	svc	0x00000000
     74c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     750:	e12fff1e 	bx	lr

00000754 <sbrk>:
     754:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     758:	e1a04003 	mov	r4, r3
     75c:	e1a03002 	mov	r3, r2
     760:	e1a02001 	mov	r2, r1
     764:	e1a01000 	mov	r1, r0
     768:	e3a0000c 	mov	r0, #12
     76c:	ef000000 	svc	0x00000000
     770:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     774:	e12fff1e 	bx	lr

00000778 <sleep>:
     778:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     77c:	e1a04003 	mov	r4, r3
     780:	e1a03002 	mov	r3, r2
     784:	e1a02001 	mov	r2, r1
     788:	e1a01000 	mov	r1, r0
     78c:	e3a0000d 	mov	r0, #13
     790:	ef000000 	svc	0x00000000
     794:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     798:	e12fff1e 	bx	lr

0000079c <uptime>:
     79c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7a0:	e1a04003 	mov	r4, r3
     7a4:	e1a03002 	mov	r3, r2
     7a8:	e1a02001 	mov	r2, r1
     7ac:	e1a01000 	mov	r1, r0
     7b0:	e3a0000e 	mov	r0, #14
     7b4:	ef000000 	svc	0x00000000
     7b8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7bc:	e12fff1e 	bx	lr

000007c0 <ps>:
     7c0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7c4:	e1a04003 	mov	r4, r3
     7c8:	e1a03002 	mov	r3, r2
     7cc:	e1a02001 	mov	r2, r1
     7d0:	e1a01000 	mov	r1, r0
     7d4:	e3a00016 	mov	r0, #22
     7d8:	ef000000 	svc	0x00000000
     7dc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7e0:	e12fff1e 	bx	lr

000007e4 <putc>:
     7e4:	e92d4800 	push	{fp, lr}
     7e8:	e28db004 	add	fp, sp, #4
     7ec:	e24dd008 	sub	sp, sp, #8
     7f0:	e50b0008 	str	r0, [fp, #-8]
     7f4:	e1a03001 	mov	r3, r1
     7f8:	e54b3009 	strb	r3, [fp, #-9]
     7fc:	e24b3009 	sub	r3, fp, #9
     800:	e3a02001 	mov	r2, #1
     804:	e1a01003 	mov	r1, r3
     808:	e51b0008 	ldr	r0, [fp, #-8]
     80c:	ebffff5b 	bl	580 <write>
     810:	e59f3018 	ldr	r3, [pc, #24]	; 830 <putc+0x4c>
     814:	e5933000 	ldr	r3, [r3]
     818:	e2833001 	add	r3, r3, #1
     81c:	e59f200c 	ldr	r2, [pc, #12]	; 830 <putc+0x4c>
     820:	e5823000 	str	r3, [r2]
     824:	e1a00000 	nop			; (mov r0, r0)
     828:	e24bd004 	sub	sp, fp, #4
     82c:	e8bd8800 	pop	{fp, pc}
     830:	00001058 	.word	0x00001058

00000834 <printint>:
     834:	e92d4800 	push	{fp, lr}
     838:	e28db004 	add	fp, sp, #4
     83c:	e24dd030 	sub	sp, sp, #48	; 0x30
     840:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
     844:	e50b102c 	str	r1, [fp, #-44]	; 0xffffffd4
     848:	e50b2030 	str	r2, [fp, #-48]	; 0xffffffd0
     84c:	e50b3034 	str	r3, [fp, #-52]	; 0xffffffcc
     850:	e3a03000 	mov	r3, #0
     854:	e50b300c 	str	r3, [fp, #-12]
     858:	e51b3034 	ldr	r3, [fp, #-52]	; 0xffffffcc
     85c:	e3530000 	cmp	r3, #0
     860:	0a000008 	beq	888 <printint+0x54>
     864:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     868:	e3530000 	cmp	r3, #0
     86c:	aa000005 	bge	888 <printint+0x54>
     870:	e3a03001 	mov	r3, #1
     874:	e50b300c 	str	r3, [fp, #-12]
     878:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     87c:	e2633000 	rsb	r3, r3, #0
     880:	e50b3010 	str	r3, [fp, #-16]
     884:	ea000001 	b	890 <printint+0x5c>
     888:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     88c:	e50b3010 	str	r3, [fp, #-16]
     890:	e3a03000 	mov	r3, #0
     894:	e50b3008 	str	r3, [fp, #-8]
     898:	e51b2030 	ldr	r2, [fp, #-48]	; 0xffffffd0
     89c:	e51b3010 	ldr	r3, [fp, #-16]
     8a0:	e1a01002 	mov	r1, r2
     8a4:	e1a00003 	mov	r0, r3
     8a8:	eb0001da 	bl	1018 <__aeabi_uidivmod>
     8ac:	e1a03001 	mov	r3, r1
     8b0:	e1a01003 	mov	r1, r3
     8b4:	e51b3008 	ldr	r3, [fp, #-8]
     8b8:	e2832001 	add	r2, r3, #1
     8bc:	e50b2008 	str	r2, [fp, #-8]
     8c0:	e59f20a0 	ldr	r2, [pc, #160]	; 968 <printint+0x134>
     8c4:	e7d22001 	ldrb	r2, [r2, r1]
     8c8:	e2433004 	sub	r3, r3, #4
     8cc:	e083300b 	add	r3, r3, fp
     8d0:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     8d4:	e51b3030 	ldr	r3, [fp, #-48]	; 0xffffffd0
     8d8:	e1a01003 	mov	r1, r3
     8dc:	e51b0010 	ldr	r0, [fp, #-16]
     8e0:	eb00018f 	bl	f24 <__udivsi3>
     8e4:	e1a03000 	mov	r3, r0
     8e8:	e50b3010 	str	r3, [fp, #-16]
     8ec:	e51b3010 	ldr	r3, [fp, #-16]
     8f0:	e3530000 	cmp	r3, #0
     8f4:	1affffe7 	bne	898 <printint+0x64>
     8f8:	e51b300c 	ldr	r3, [fp, #-12]
     8fc:	e3530000 	cmp	r3, #0
     900:	0a00000e 	beq	940 <printint+0x10c>
     904:	e51b3008 	ldr	r3, [fp, #-8]
     908:	e2832001 	add	r2, r3, #1
     90c:	e50b2008 	str	r2, [fp, #-8]
     910:	e2433004 	sub	r3, r3, #4
     914:	e083300b 	add	r3, r3, fp
     918:	e3a0202d 	mov	r2, #45	; 0x2d
     91c:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     920:	ea000006 	b	940 <printint+0x10c>
     924:	e24b2020 	sub	r2, fp, #32
     928:	e51b3008 	ldr	r3, [fp, #-8]
     92c:	e0823003 	add	r3, r2, r3
     930:	e5d33000 	ldrb	r3, [r3]
     934:	e1a01003 	mov	r1, r3
     938:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
     93c:	ebffffa8 	bl	7e4 <putc>
     940:	e51b3008 	ldr	r3, [fp, #-8]
     944:	e2433001 	sub	r3, r3, #1
     948:	e50b3008 	str	r3, [fp, #-8]
     94c:	e51b3008 	ldr	r3, [fp, #-8]
     950:	e3530000 	cmp	r3, #0
     954:	aafffff2 	bge	924 <printint+0xf0>
     958:	e1a00000 	nop			; (mov r0, r0)
     95c:	e1a00000 	nop			; (mov r0, r0)
     960:	e24bd004 	sub	sp, fp, #4
     964:	e8bd8800 	pop	{fp, pc}
     968:	00001044 	.word	0x00001044

0000096c <printf>:
     96c:	e92d000e 	push	{r1, r2, r3}
     970:	e92d4800 	push	{fp, lr}
     974:	e28db004 	add	fp, sp, #4
     978:	e24dd024 	sub	sp, sp, #36	; 0x24
     97c:	e50b0024 	str	r0, [fp, #-36]	; 0xffffffdc
     980:	e59f3228 	ldr	r3, [pc, #552]	; bb0 <printf+0x244>
     984:	e3a02000 	mov	r2, #0
     988:	e5832000 	str	r2, [r3]
     98c:	e3a03000 	mov	r3, #0
     990:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     994:	e28b3008 	add	r3, fp, #8
     998:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     99c:	e3a03000 	mov	r3, #0
     9a0:	e50b3010 	str	r3, [fp, #-16]
     9a4:	ea000074 	b	b7c <printf+0x210>
     9a8:	e59b2004 	ldr	r2, [fp, #4]
     9ac:	e51b3010 	ldr	r3, [fp, #-16]
     9b0:	e0823003 	add	r3, r2, r3
     9b4:	e5d33000 	ldrb	r3, [r3]
     9b8:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
     9bc:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     9c0:	e3530000 	cmp	r3, #0
     9c4:	1a00000b 	bne	9f8 <printf+0x8c>
     9c8:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     9cc:	e3530025 	cmp	r3, #37	; 0x25
     9d0:	1a000002 	bne	9e0 <printf+0x74>
     9d4:	e3a03025 	mov	r3, #37	; 0x25
     9d8:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     9dc:	ea000063 	b	b70 <printf+0x204>
     9e0:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     9e4:	e6ef3073 	uxtb	r3, r3
     9e8:	e1a01003 	mov	r1, r3
     9ec:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     9f0:	ebffff7b 	bl	7e4 <putc>
     9f4:	ea00005d 	b	b70 <printf+0x204>
     9f8:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     9fc:	e3530025 	cmp	r3, #37	; 0x25
     a00:	1a00005a 	bne	b70 <printf+0x204>
     a04:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     a08:	e3530064 	cmp	r3, #100	; 0x64
     a0c:	1a00000a 	bne	a3c <printf+0xd0>
     a10:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     a14:	e5933000 	ldr	r3, [r3]
     a18:	e1a01003 	mov	r1, r3
     a1c:	e3a03001 	mov	r3, #1
     a20:	e3a0200a 	mov	r2, #10
     a24:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     a28:	ebffff81 	bl	834 <printint>
     a2c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     a30:	e2833004 	add	r3, r3, #4
     a34:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     a38:	ea00004a 	b	b68 <printf+0x1fc>
     a3c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     a40:	e3530078 	cmp	r3, #120	; 0x78
     a44:	0a000002 	beq	a54 <printf+0xe8>
     a48:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     a4c:	e3530070 	cmp	r3, #112	; 0x70
     a50:	1a00000a 	bne	a80 <printf+0x114>
     a54:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     a58:	e5933000 	ldr	r3, [r3]
     a5c:	e1a01003 	mov	r1, r3
     a60:	e3a03000 	mov	r3, #0
     a64:	e3a02010 	mov	r2, #16
     a68:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     a6c:	ebffff70 	bl	834 <printint>
     a70:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     a74:	e2833004 	add	r3, r3, #4
     a78:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     a7c:	ea000039 	b	b68 <printf+0x1fc>
     a80:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     a84:	e3530073 	cmp	r3, #115	; 0x73
     a88:	1a000018 	bne	af0 <printf+0x184>
     a8c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     a90:	e5933000 	ldr	r3, [r3]
     a94:	e50b300c 	str	r3, [fp, #-12]
     a98:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     a9c:	e2833004 	add	r3, r3, #4
     aa0:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     aa4:	e51b300c 	ldr	r3, [fp, #-12]
     aa8:	e3530000 	cmp	r3, #0
     aac:	1a00000a 	bne	adc <printf+0x170>
     ab0:	e59f30fc 	ldr	r3, [pc, #252]	; bb4 <printf+0x248>
     ab4:	e50b300c 	str	r3, [fp, #-12]
     ab8:	ea000007 	b	adc <printf+0x170>
     abc:	e51b300c 	ldr	r3, [fp, #-12]
     ac0:	e5d33000 	ldrb	r3, [r3]
     ac4:	e1a01003 	mov	r1, r3
     ac8:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     acc:	ebffff44 	bl	7e4 <putc>
     ad0:	e51b300c 	ldr	r3, [fp, #-12]
     ad4:	e2833001 	add	r3, r3, #1
     ad8:	e50b300c 	str	r3, [fp, #-12]
     adc:	e51b300c 	ldr	r3, [fp, #-12]
     ae0:	e5d33000 	ldrb	r3, [r3]
     ae4:	e3530000 	cmp	r3, #0
     ae8:	1afffff3 	bne	abc <printf+0x150>
     aec:	ea00001d 	b	b68 <printf+0x1fc>
     af0:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     af4:	e3530063 	cmp	r3, #99	; 0x63
     af8:	1a000009 	bne	b24 <printf+0x1b8>
     afc:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b00:	e5933000 	ldr	r3, [r3]
     b04:	e6ef3073 	uxtb	r3, r3
     b08:	e1a01003 	mov	r1, r3
     b0c:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b10:	ebffff33 	bl	7e4 <putc>
     b14:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b18:	e2833004 	add	r3, r3, #4
     b1c:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     b20:	ea000010 	b	b68 <printf+0x1fc>
     b24:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b28:	e3530025 	cmp	r3, #37	; 0x25
     b2c:	1a000005 	bne	b48 <printf+0x1dc>
     b30:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b34:	e6ef3073 	uxtb	r3, r3
     b38:	e1a01003 	mov	r1, r3
     b3c:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b40:	ebffff27 	bl	7e4 <putc>
     b44:	ea000007 	b	b68 <printf+0x1fc>
     b48:	e3a01025 	mov	r1, #37	; 0x25
     b4c:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b50:	ebffff23 	bl	7e4 <putc>
     b54:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b58:	e6ef3073 	uxtb	r3, r3
     b5c:	e1a01003 	mov	r1, r3
     b60:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b64:	ebffff1e 	bl	7e4 <putc>
     b68:	e3a03000 	mov	r3, #0
     b6c:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     b70:	e51b3010 	ldr	r3, [fp, #-16]
     b74:	e2833001 	add	r3, r3, #1
     b78:	e50b3010 	str	r3, [fp, #-16]
     b7c:	e59b2004 	ldr	r2, [fp, #4]
     b80:	e51b3010 	ldr	r3, [fp, #-16]
     b84:	e0823003 	add	r3, r2, r3
     b88:	e5d33000 	ldrb	r3, [r3]
     b8c:	e3530000 	cmp	r3, #0
     b90:	1affff84 	bne	9a8 <printf+0x3c>
     b94:	e59f3014 	ldr	r3, [pc, #20]	; bb0 <printf+0x244>
     b98:	e5933000 	ldr	r3, [r3]
     b9c:	e1a00003 	mov	r0, r3
     ba0:	e24bd004 	sub	sp, fp, #4
     ba4:	e8bd4800 	pop	{fp, lr}
     ba8:	e28dd00c 	add	sp, sp, #12
     bac:	e12fff1e 	bx	lr
     bb0:	00001058 	.word	0x00001058
     bb4:	0000103c 	.word	0x0000103c

00000bb8 <free>:
     bb8:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     bbc:	e28db000 	add	fp, sp, #0
     bc0:	e24dd014 	sub	sp, sp, #20
     bc4:	e50b0010 	str	r0, [fp, #-16]
     bc8:	e51b3010 	ldr	r3, [fp, #-16]
     bcc:	e2433008 	sub	r3, r3, #8
     bd0:	e50b300c 	str	r3, [fp, #-12]
     bd4:	e59f3154 	ldr	r3, [pc, #340]	; d30 <free+0x178>
     bd8:	e5933000 	ldr	r3, [r3]
     bdc:	e50b3008 	str	r3, [fp, #-8]
     be0:	ea000010 	b	c28 <free+0x70>
     be4:	e51b3008 	ldr	r3, [fp, #-8]
     be8:	e5933000 	ldr	r3, [r3]
     bec:	e51b2008 	ldr	r2, [fp, #-8]
     bf0:	e1520003 	cmp	r2, r3
     bf4:	3a000008 	bcc	c1c <free+0x64>
     bf8:	e51b200c 	ldr	r2, [fp, #-12]
     bfc:	e51b3008 	ldr	r3, [fp, #-8]
     c00:	e1520003 	cmp	r2, r3
     c04:	8a000010 	bhi	c4c <free+0x94>
     c08:	e51b3008 	ldr	r3, [fp, #-8]
     c0c:	e5933000 	ldr	r3, [r3]
     c10:	e51b200c 	ldr	r2, [fp, #-12]
     c14:	e1520003 	cmp	r2, r3
     c18:	3a00000b 	bcc	c4c <free+0x94>
     c1c:	e51b3008 	ldr	r3, [fp, #-8]
     c20:	e5933000 	ldr	r3, [r3]
     c24:	e50b3008 	str	r3, [fp, #-8]
     c28:	e51b200c 	ldr	r2, [fp, #-12]
     c2c:	e51b3008 	ldr	r3, [fp, #-8]
     c30:	e1520003 	cmp	r2, r3
     c34:	9affffea 	bls	be4 <free+0x2c>
     c38:	e51b3008 	ldr	r3, [fp, #-8]
     c3c:	e5933000 	ldr	r3, [r3]
     c40:	e51b200c 	ldr	r2, [fp, #-12]
     c44:	e1520003 	cmp	r2, r3
     c48:	2affffe5 	bcs	be4 <free+0x2c>
     c4c:	e51b300c 	ldr	r3, [fp, #-12]
     c50:	e5933004 	ldr	r3, [r3, #4]
     c54:	e1a03183 	lsl	r3, r3, #3
     c58:	e51b200c 	ldr	r2, [fp, #-12]
     c5c:	e0822003 	add	r2, r2, r3
     c60:	e51b3008 	ldr	r3, [fp, #-8]
     c64:	e5933000 	ldr	r3, [r3]
     c68:	e1520003 	cmp	r2, r3
     c6c:	1a00000d 	bne	ca8 <free+0xf0>
     c70:	e51b300c 	ldr	r3, [fp, #-12]
     c74:	e5932004 	ldr	r2, [r3, #4]
     c78:	e51b3008 	ldr	r3, [fp, #-8]
     c7c:	e5933000 	ldr	r3, [r3]
     c80:	e5933004 	ldr	r3, [r3, #4]
     c84:	e0822003 	add	r2, r2, r3
     c88:	e51b300c 	ldr	r3, [fp, #-12]
     c8c:	e5832004 	str	r2, [r3, #4]
     c90:	e51b3008 	ldr	r3, [fp, #-8]
     c94:	e5933000 	ldr	r3, [r3]
     c98:	e5932000 	ldr	r2, [r3]
     c9c:	e51b300c 	ldr	r3, [fp, #-12]
     ca0:	e5832000 	str	r2, [r3]
     ca4:	ea000003 	b	cb8 <free+0x100>
     ca8:	e51b3008 	ldr	r3, [fp, #-8]
     cac:	e5932000 	ldr	r2, [r3]
     cb0:	e51b300c 	ldr	r3, [fp, #-12]
     cb4:	e5832000 	str	r2, [r3]
     cb8:	e51b3008 	ldr	r3, [fp, #-8]
     cbc:	e5933004 	ldr	r3, [r3, #4]
     cc0:	e1a03183 	lsl	r3, r3, #3
     cc4:	e51b2008 	ldr	r2, [fp, #-8]
     cc8:	e0823003 	add	r3, r2, r3
     ccc:	e51b200c 	ldr	r2, [fp, #-12]
     cd0:	e1520003 	cmp	r2, r3
     cd4:	1a00000b 	bne	d08 <free+0x150>
     cd8:	e51b3008 	ldr	r3, [fp, #-8]
     cdc:	e5932004 	ldr	r2, [r3, #4]
     ce0:	e51b300c 	ldr	r3, [fp, #-12]
     ce4:	e5933004 	ldr	r3, [r3, #4]
     ce8:	e0822003 	add	r2, r2, r3
     cec:	e51b3008 	ldr	r3, [fp, #-8]
     cf0:	e5832004 	str	r2, [r3, #4]
     cf4:	e51b300c 	ldr	r3, [fp, #-12]
     cf8:	e5932000 	ldr	r2, [r3]
     cfc:	e51b3008 	ldr	r3, [fp, #-8]
     d00:	e5832000 	str	r2, [r3]
     d04:	ea000002 	b	d14 <free+0x15c>
     d08:	e51b3008 	ldr	r3, [fp, #-8]
     d0c:	e51b200c 	ldr	r2, [fp, #-12]
     d10:	e5832000 	str	r2, [r3]
     d14:	e59f2014 	ldr	r2, [pc, #20]	; d30 <free+0x178>
     d18:	e51b3008 	ldr	r3, [fp, #-8]
     d1c:	e5823000 	str	r3, [r2]
     d20:	e1a00000 	nop			; (mov r0, r0)
     d24:	e28bd000 	add	sp, fp, #0
     d28:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     d2c:	e12fff1e 	bx	lr
     d30:	00001064 	.word	0x00001064

00000d34 <morecore>:
     d34:	e92d4800 	push	{fp, lr}
     d38:	e28db004 	add	fp, sp, #4
     d3c:	e24dd010 	sub	sp, sp, #16
     d40:	e50b0010 	str	r0, [fp, #-16]
     d44:	e51b3010 	ldr	r3, [fp, #-16]
     d48:	e3530a01 	cmp	r3, #4096	; 0x1000
     d4c:	2a000001 	bcs	d58 <morecore+0x24>
     d50:	e3a03a01 	mov	r3, #4096	; 0x1000
     d54:	e50b3010 	str	r3, [fp, #-16]
     d58:	e51b3010 	ldr	r3, [fp, #-16]
     d5c:	e1a03183 	lsl	r3, r3, #3
     d60:	e1a00003 	mov	r0, r3
     d64:	ebfffe7a 	bl	754 <sbrk>
     d68:	e50b0008 	str	r0, [fp, #-8]
     d6c:	e51b3008 	ldr	r3, [fp, #-8]
     d70:	e3730001 	cmn	r3, #1
     d74:	1a000001 	bne	d80 <morecore+0x4c>
     d78:	e3a03000 	mov	r3, #0
     d7c:	ea00000a 	b	dac <morecore+0x78>
     d80:	e51b3008 	ldr	r3, [fp, #-8]
     d84:	e50b300c 	str	r3, [fp, #-12]
     d88:	e51b300c 	ldr	r3, [fp, #-12]
     d8c:	e51b2010 	ldr	r2, [fp, #-16]
     d90:	e5832004 	str	r2, [r3, #4]
     d94:	e51b300c 	ldr	r3, [fp, #-12]
     d98:	e2833008 	add	r3, r3, #8
     d9c:	e1a00003 	mov	r0, r3
     da0:	ebffff84 	bl	bb8 <free>
     da4:	e59f300c 	ldr	r3, [pc, #12]	; db8 <morecore+0x84>
     da8:	e5933000 	ldr	r3, [r3]
     dac:	e1a00003 	mov	r0, r3
     db0:	e24bd004 	sub	sp, fp, #4
     db4:	e8bd8800 	pop	{fp, pc}
     db8:	00001064 	.word	0x00001064

00000dbc <malloc>:
     dbc:	e92d4800 	push	{fp, lr}
     dc0:	e28db004 	add	fp, sp, #4
     dc4:	e24dd018 	sub	sp, sp, #24
     dc8:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
     dcc:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     dd0:	e2833007 	add	r3, r3, #7
     dd4:	e1a031a3 	lsr	r3, r3, #3
     dd8:	e2833001 	add	r3, r3, #1
     ddc:	e50b3010 	str	r3, [fp, #-16]
     de0:	e59f3134 	ldr	r3, [pc, #308]	; f1c <malloc+0x160>
     de4:	e5933000 	ldr	r3, [r3]
     de8:	e50b300c 	str	r3, [fp, #-12]
     dec:	e51b300c 	ldr	r3, [fp, #-12]
     df0:	e3530000 	cmp	r3, #0
     df4:	1a00000b 	bne	e28 <malloc+0x6c>
     df8:	e59f3120 	ldr	r3, [pc, #288]	; f20 <malloc+0x164>
     dfc:	e50b300c 	str	r3, [fp, #-12]
     e00:	e59f2114 	ldr	r2, [pc, #276]	; f1c <malloc+0x160>
     e04:	e51b300c 	ldr	r3, [fp, #-12]
     e08:	e5823000 	str	r3, [r2]
     e0c:	e59f3108 	ldr	r3, [pc, #264]	; f1c <malloc+0x160>
     e10:	e5933000 	ldr	r3, [r3]
     e14:	e59f2104 	ldr	r2, [pc, #260]	; f20 <malloc+0x164>
     e18:	e5823000 	str	r3, [r2]
     e1c:	e59f30fc 	ldr	r3, [pc, #252]	; f20 <malloc+0x164>
     e20:	e3a02000 	mov	r2, #0
     e24:	e5832004 	str	r2, [r3, #4]
     e28:	e51b300c 	ldr	r3, [fp, #-12]
     e2c:	e5933000 	ldr	r3, [r3]
     e30:	e50b3008 	str	r3, [fp, #-8]
     e34:	e51b3008 	ldr	r3, [fp, #-8]
     e38:	e5933004 	ldr	r3, [r3, #4]
     e3c:	e51b2010 	ldr	r2, [fp, #-16]
     e40:	e1520003 	cmp	r2, r3
     e44:	8a00001e 	bhi	ec4 <malloc+0x108>
     e48:	e51b3008 	ldr	r3, [fp, #-8]
     e4c:	e5933004 	ldr	r3, [r3, #4]
     e50:	e51b2010 	ldr	r2, [fp, #-16]
     e54:	e1520003 	cmp	r2, r3
     e58:	1a000004 	bne	e70 <malloc+0xb4>
     e5c:	e51b3008 	ldr	r3, [fp, #-8]
     e60:	e5932000 	ldr	r2, [r3]
     e64:	e51b300c 	ldr	r3, [fp, #-12]
     e68:	e5832000 	str	r2, [r3]
     e6c:	ea00000e 	b	eac <malloc+0xf0>
     e70:	e51b3008 	ldr	r3, [fp, #-8]
     e74:	e5932004 	ldr	r2, [r3, #4]
     e78:	e51b3010 	ldr	r3, [fp, #-16]
     e7c:	e0422003 	sub	r2, r2, r3
     e80:	e51b3008 	ldr	r3, [fp, #-8]
     e84:	e5832004 	str	r2, [r3, #4]
     e88:	e51b3008 	ldr	r3, [fp, #-8]
     e8c:	e5933004 	ldr	r3, [r3, #4]
     e90:	e1a03183 	lsl	r3, r3, #3
     e94:	e51b2008 	ldr	r2, [fp, #-8]
     e98:	e0823003 	add	r3, r2, r3
     e9c:	e50b3008 	str	r3, [fp, #-8]
     ea0:	e51b3008 	ldr	r3, [fp, #-8]
     ea4:	e51b2010 	ldr	r2, [fp, #-16]
     ea8:	e5832004 	str	r2, [r3, #4]
     eac:	e59f2068 	ldr	r2, [pc, #104]	; f1c <malloc+0x160>
     eb0:	e51b300c 	ldr	r3, [fp, #-12]
     eb4:	e5823000 	str	r3, [r2]
     eb8:	e51b3008 	ldr	r3, [fp, #-8]
     ebc:	e2833008 	add	r3, r3, #8
     ec0:	ea000012 	b	f10 <malloc+0x154>
     ec4:	e59f3050 	ldr	r3, [pc, #80]	; f1c <malloc+0x160>
     ec8:	e5933000 	ldr	r3, [r3]
     ecc:	e51b2008 	ldr	r2, [fp, #-8]
     ed0:	e1520003 	cmp	r2, r3
     ed4:	1a000007 	bne	ef8 <malloc+0x13c>
     ed8:	e51b0010 	ldr	r0, [fp, #-16]
     edc:	ebffff94 	bl	d34 <morecore>
     ee0:	e50b0008 	str	r0, [fp, #-8]
     ee4:	e51b3008 	ldr	r3, [fp, #-8]
     ee8:	e3530000 	cmp	r3, #0
     eec:	1a000001 	bne	ef8 <malloc+0x13c>
     ef0:	e3a03000 	mov	r3, #0
     ef4:	ea000005 	b	f10 <malloc+0x154>
     ef8:	e51b3008 	ldr	r3, [fp, #-8]
     efc:	e50b300c 	str	r3, [fp, #-12]
     f00:	e51b3008 	ldr	r3, [fp, #-8]
     f04:	e5933000 	ldr	r3, [r3]
     f08:	e50b3008 	str	r3, [fp, #-8]
     f0c:	eaffffc8 	b	e34 <malloc+0x78>
     f10:	e1a00003 	mov	r0, r3
     f14:	e24bd004 	sub	sp, fp, #4
     f18:	e8bd8800 	pop	{fp, pc}
     f1c:	00001064 	.word	0x00001064
     f20:	0000105c 	.word	0x0000105c

00000f24 <__udivsi3>:
     f24:	e2512001 	subs	r2, r1, #1
     f28:	012fff1e 	bxeq	lr
     f2c:	3a000036 	bcc	100c <__udivsi3+0xe8>
     f30:	e1500001 	cmp	r0, r1
     f34:	9a000022 	bls	fc4 <__udivsi3+0xa0>
     f38:	e1110002 	tst	r1, r2
     f3c:	0a000023 	beq	fd0 <__udivsi3+0xac>
     f40:	e311020e 	tst	r1, #-536870912	; 0xe0000000
     f44:	01a01181 	lsleq	r1, r1, #3
     f48:	03a03008 	moveq	r3, #8
     f4c:	13a03001 	movne	r3, #1
     f50:	e3510201 	cmp	r1, #268435456	; 0x10000000
     f54:	31510000 	cmpcc	r1, r0
     f58:	31a01201 	lslcc	r1, r1, #4
     f5c:	31a03203 	lslcc	r3, r3, #4
     f60:	3afffffa 	bcc	f50 <__udivsi3+0x2c>
     f64:	e3510102 	cmp	r1, #-2147483648	; 0x80000000
     f68:	31510000 	cmpcc	r1, r0
     f6c:	31a01081 	lslcc	r1, r1, #1
     f70:	31a03083 	lslcc	r3, r3, #1
     f74:	3afffffa 	bcc	f64 <__udivsi3+0x40>
     f78:	e3a02000 	mov	r2, #0
     f7c:	e1500001 	cmp	r0, r1
     f80:	20400001 	subcs	r0, r0, r1
     f84:	21822003 	orrcs	r2, r2, r3
     f88:	e15000a1 	cmp	r0, r1, lsr #1
     f8c:	204000a1 	subcs	r0, r0, r1, lsr #1
     f90:	218220a3 	orrcs	r2, r2, r3, lsr #1
     f94:	e1500121 	cmp	r0, r1, lsr #2
     f98:	20400121 	subcs	r0, r0, r1, lsr #2
     f9c:	21822123 	orrcs	r2, r2, r3, lsr #2
     fa0:	e15001a1 	cmp	r0, r1, lsr #3
     fa4:	204001a1 	subcs	r0, r0, r1, lsr #3
     fa8:	218221a3 	orrcs	r2, r2, r3, lsr #3
     fac:	e3500000 	cmp	r0, #0
     fb0:	11b03223 	lsrsne	r3, r3, #4
     fb4:	11a01221 	lsrne	r1, r1, #4
     fb8:	1affffef 	bne	f7c <__udivsi3+0x58>
     fbc:	e1a00002 	mov	r0, r2
     fc0:	e12fff1e 	bx	lr
     fc4:	03a00001 	moveq	r0, #1
     fc8:	13a00000 	movne	r0, #0
     fcc:	e12fff1e 	bx	lr
     fd0:	e3510801 	cmp	r1, #65536	; 0x10000
     fd4:	21a01821 	lsrcs	r1, r1, #16
     fd8:	23a02010 	movcs	r2, #16
     fdc:	33a02000 	movcc	r2, #0
     fe0:	e3510c01 	cmp	r1, #256	; 0x100
     fe4:	21a01421 	lsrcs	r1, r1, #8
     fe8:	22822008 	addcs	r2, r2, #8
     fec:	e3510010 	cmp	r1, #16
     ff0:	21a01221 	lsrcs	r1, r1, #4
     ff4:	22822004 	addcs	r2, r2, #4
     ff8:	e3510004 	cmp	r1, #4
     ffc:	82822003 	addhi	r2, r2, #3
    1000:	908220a1 	addls	r2, r2, r1, lsr #1
    1004:	e1a00230 	lsr	r0, r0, r2
    1008:	e12fff1e 	bx	lr
    100c:	e3500000 	cmp	r0, #0
    1010:	13e00000 	mvnne	r0, #0
    1014:	ea000007 	b	1038 <__aeabi_idiv0>

00001018 <__aeabi_uidivmod>:
    1018:	e3510000 	cmp	r1, #0
    101c:	0afffffa 	beq	100c <__udivsi3+0xe8>
    1020:	e92d4003 	push	{r0, r1, lr}
    1024:	ebffffbe 	bl	f24 <__udivsi3>
    1028:	e8bd4006 	pop	{r1, r2, lr}
    102c:	e0030092 	mul	r3, r2, r0
    1030:	e0411003 	sub	r1, r1, r3
    1034:	e12fff1e 	bx	lr

00001038 <__aeabi_idiv0>:
    1038:	e12fff1e 	bx	lr
