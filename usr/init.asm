
_init:     file format elf32-littlearm


Disassembly of section .text:

00000000 <main>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24dd008 	sub	sp, sp, #8
       c:	e3a01002 	mov	r1, #2
      10:	e59f00c4 	ldr	r0, [pc, #196]	; dc <main+0xdc>
      14:	eb0001b2 	bl	6e4 <open>
      18:	e1a03000 	mov	r3, r0
      1c:	e3530000 	cmp	r3, #0
      20:	aa000006 	bge	40 <main+0x40>
      24:	e3a02001 	mov	r2, #1
      28:	e3a01001 	mov	r1, #1
      2c:	e59f00a8 	ldr	r0, [pc, #168]	; dc <main+0xdc>
      30:	eb0001b4 	bl	708 <mknod>
      34:	e3a01002 	mov	r1, #2
      38:	e59f009c 	ldr	r0, [pc, #156]	; dc <main+0xdc>
      3c:	eb0001a8 	bl	6e4 <open>
      40:	e3a00000 	mov	r0, #0
      44:	eb0001e5 	bl	7e0 <dup>
      48:	e3a00000 	mov	r0, #0
      4c:	eb0001e3 	bl	7e0 <dup>
      50:	e59f1088 	ldr	r1, [pc, #136]	; e0 <main+0xe0>
      54:	e3a00001 	mov	r0, #1
      58:	eb000278 	bl	a40 <printf>
      5c:	eb00014f 	bl	5a0 <fork>
      60:	e50b0008 	str	r0, [fp, #-8]
      64:	e51b3008 	ldr	r3, [fp, #-8]
      68:	e3530000 	cmp	r3, #0
      6c:	aa000003 	bge	80 <main+0x80>
      70:	e59f106c 	ldr	r1, [pc, #108]	; e4 <main+0xe4>
      74:	e3a00001 	mov	r0, #1
      78:	eb000270 	bl	a40 <printf>
      7c:	eb000150 	bl	5c4 <exit>
      80:	e51b3008 	ldr	r3, [fp, #-8]
      84:	e3530000 	cmp	r3, #0
      88:	1a000009 	bne	b4 <main+0xb4>
      8c:	e59f1054 	ldr	r1, [pc, #84]	; e8 <main+0xe8>
      90:	e59f0054 	ldr	r0, [pc, #84]	; ec <main+0xec>
      94:	eb000189 	bl	6c0 <exec>
      98:	e59f1050 	ldr	r1, [pc, #80]	; f0 <main+0xf0>
      9c:	e3a00001 	mov	r0, #1
      a0:	eb000266 	bl	a40 <printf>
      a4:	eb000146 	bl	5c4 <exit>
      a8:	e59f1044 	ldr	r1, [pc, #68]	; f4 <main+0xf4>
      ac:	e3a00001 	mov	r0, #1
      b0:	eb000262 	bl	a40 <printf>
      b4:	eb00014b 	bl	5e8 <wait>
      b8:	e50b000c 	str	r0, [fp, #-12]
      bc:	e51b300c 	ldr	r3, [fp, #-12]
      c0:	e3530000 	cmp	r3, #0
      c4:	baffffe1 	blt	50 <main+0x50>
      c8:	e51b200c 	ldr	r2, [fp, #-12]
      cc:	e51b3008 	ldr	r3, [fp, #-8]
      d0:	e1520003 	cmp	r2, r3
      d4:	1afffff3 	bne	a8 <main+0xa8>
      d8:	eaffffdc 	b	50 <main+0x50>
      dc:	00001114 	.word	0x00001114
      e0:	0000111c 	.word	0x0000111c
      e4:	00001130 	.word	0x00001130
      e8:	00001170 	.word	0x00001170
      ec:	00001110 	.word	0x00001110
      f0:	00001144 	.word	0x00001144
      f4:	0000115c 	.word	0x0000115c

000000f8 <strcpy>:
      f8:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
      fc:	e28db000 	add	fp, sp, #0
     100:	e24dd014 	sub	sp, sp, #20
     104:	e50b0010 	str	r0, [fp, #-16]
     108:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     10c:	e51b3010 	ldr	r3, [fp, #-16]
     110:	e50b3008 	str	r3, [fp, #-8]
     114:	e1a00000 	nop			; (mov r0, r0)
     118:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     11c:	e2823001 	add	r3, r2, #1
     120:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     124:	e51b3010 	ldr	r3, [fp, #-16]
     128:	e2831001 	add	r1, r3, #1
     12c:	e50b1010 	str	r1, [fp, #-16]
     130:	e5d22000 	ldrb	r2, [r2]
     134:	e5c32000 	strb	r2, [r3]
     138:	e5d33000 	ldrb	r3, [r3]
     13c:	e3530000 	cmp	r3, #0
     140:	1afffff4 	bne	118 <strcpy+0x20>
     144:	e51b3008 	ldr	r3, [fp, #-8]
     148:	e1a00003 	mov	r0, r3
     14c:	e28bd000 	add	sp, fp, #0
     150:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     154:	e12fff1e 	bx	lr

00000158 <strcmp>:
     158:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     15c:	e28db000 	add	fp, sp, #0
     160:	e24dd00c 	sub	sp, sp, #12
     164:	e50b0008 	str	r0, [fp, #-8]
     168:	e50b100c 	str	r1, [fp, #-12]
     16c:	ea000005 	b	188 <strcmp+0x30>
     170:	e51b3008 	ldr	r3, [fp, #-8]
     174:	e2833001 	add	r3, r3, #1
     178:	e50b3008 	str	r3, [fp, #-8]
     17c:	e51b300c 	ldr	r3, [fp, #-12]
     180:	e2833001 	add	r3, r3, #1
     184:	e50b300c 	str	r3, [fp, #-12]
     188:	e51b3008 	ldr	r3, [fp, #-8]
     18c:	e5d33000 	ldrb	r3, [r3]
     190:	e3530000 	cmp	r3, #0
     194:	0a000005 	beq	1b0 <strcmp+0x58>
     198:	e51b3008 	ldr	r3, [fp, #-8]
     19c:	e5d32000 	ldrb	r2, [r3]
     1a0:	e51b300c 	ldr	r3, [fp, #-12]
     1a4:	e5d33000 	ldrb	r3, [r3]
     1a8:	e1520003 	cmp	r2, r3
     1ac:	0affffef 	beq	170 <strcmp+0x18>
     1b0:	e51b3008 	ldr	r3, [fp, #-8]
     1b4:	e5d33000 	ldrb	r3, [r3]
     1b8:	e1a02003 	mov	r2, r3
     1bc:	e51b300c 	ldr	r3, [fp, #-12]
     1c0:	e5d33000 	ldrb	r3, [r3]
     1c4:	e0423003 	sub	r3, r2, r3
     1c8:	e1a00003 	mov	r0, r3
     1cc:	e28bd000 	add	sp, fp, #0
     1d0:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     1d4:	e12fff1e 	bx	lr

000001d8 <strncpy>:
     1d8:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     1dc:	e28db000 	add	fp, sp, #0
     1e0:	e24dd01c 	sub	sp, sp, #28
     1e4:	e50b0010 	str	r0, [fp, #-16]
     1e8:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     1ec:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     1f0:	e51b3010 	ldr	r3, [fp, #-16]
     1f4:	e50b3008 	str	r3, [fp, #-8]
     1f8:	e1a00000 	nop			; (mov r0, r0)
     1fc:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     200:	e2432001 	sub	r2, r3, #1
     204:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     208:	e3530000 	cmp	r3, #0
     20c:	da00000a 	ble	23c <strncpy+0x64>
     210:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     214:	e2823001 	add	r3, r2, #1
     218:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     21c:	e51b3010 	ldr	r3, [fp, #-16]
     220:	e2831001 	add	r1, r3, #1
     224:	e50b1010 	str	r1, [fp, #-16]
     228:	e5d22000 	ldrb	r2, [r2]
     22c:	e5c32000 	strb	r2, [r3]
     230:	e5d33000 	ldrb	r3, [r3]
     234:	e3530000 	cmp	r3, #0
     238:	1affffef 	bne	1fc <strncpy+0x24>
     23c:	e51b3008 	ldr	r3, [fp, #-8]
     240:	e1a00003 	mov	r0, r3
     244:	e28bd000 	add	sp, fp, #0
     248:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     24c:	e12fff1e 	bx	lr

00000250 <memset>:
     250:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     254:	e28db000 	add	fp, sp, #0
     258:	e24dd01c 	sub	sp, sp, #28
     25c:	e50b0010 	str	r0, [fp, #-16]
     260:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     264:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     268:	e51b3010 	ldr	r3, [fp, #-16]
     26c:	e50b3008 	str	r3, [fp, #-8]
     270:	ea000005 	b	28c <memset+0x3c>
     274:	e51b3008 	ldr	r3, [fp, #-8]
     278:	e2832001 	add	r2, r3, #1
     27c:	e50b2008 	str	r2, [fp, #-8]
     280:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     284:	e6ef2072 	uxtb	r2, r2
     288:	e5c32000 	strb	r2, [r3]
     28c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     290:	e2432001 	sub	r2, r3, #1
     294:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     298:	e3530000 	cmp	r3, #0
     29c:	1afffff4 	bne	274 <memset+0x24>
     2a0:	e51b3010 	ldr	r3, [fp, #-16]
     2a4:	e1a00003 	mov	r0, r3
     2a8:	e28bd000 	add	sp, fp, #0
     2ac:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     2b0:	e12fff1e 	bx	lr

000002b4 <strchr>:
     2b4:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     2b8:	e28db000 	add	fp, sp, #0
     2bc:	e24dd00c 	sub	sp, sp, #12
     2c0:	e50b0008 	str	r0, [fp, #-8]
     2c4:	e1a03001 	mov	r3, r1
     2c8:	e54b3009 	strb	r3, [fp, #-9]
     2cc:	ea000009 	b	2f8 <strchr+0x44>
     2d0:	e51b3008 	ldr	r3, [fp, #-8]
     2d4:	e5d33000 	ldrb	r3, [r3]
     2d8:	e55b2009 	ldrb	r2, [fp, #-9]
     2dc:	e1520003 	cmp	r2, r3
     2e0:	1a000001 	bne	2ec <strchr+0x38>
     2e4:	e51b3008 	ldr	r3, [fp, #-8]
     2e8:	ea000007 	b	30c <strchr+0x58>
     2ec:	e51b3008 	ldr	r3, [fp, #-8]
     2f0:	e2833001 	add	r3, r3, #1
     2f4:	e50b3008 	str	r3, [fp, #-8]
     2f8:	e51b3008 	ldr	r3, [fp, #-8]
     2fc:	e5d33000 	ldrb	r3, [r3]
     300:	e3530000 	cmp	r3, #0
     304:	1afffff1 	bne	2d0 <strchr+0x1c>
     308:	e3a03000 	mov	r3, #0
     30c:	e1a00003 	mov	r0, r3
     310:	e28bd000 	add	sp, fp, #0
     314:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     318:	e12fff1e 	bx	lr

0000031c <atoi>:
     31c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     320:	e28db000 	add	fp, sp, #0
     324:	e24dd014 	sub	sp, sp, #20
     328:	e50b0010 	str	r0, [fp, #-16]
     32c:	e3a03000 	mov	r3, #0
     330:	e50b3008 	str	r3, [fp, #-8]
     334:	e3a03001 	mov	r3, #1
     338:	e50b300c 	str	r3, [fp, #-12]
     33c:	ea000002 	b	34c <atoi+0x30>
     340:	e51b3010 	ldr	r3, [fp, #-16]
     344:	e2833001 	add	r3, r3, #1
     348:	e50b3010 	str	r3, [fp, #-16]
     34c:	e51b3010 	ldr	r3, [fp, #-16]
     350:	e5d33000 	ldrb	r3, [r3]
     354:	e3530020 	cmp	r3, #32
     358:	0afffff8 	beq	340 <atoi+0x24>
     35c:	e51b3010 	ldr	r3, [fp, #-16]
     360:	e5d33000 	ldrb	r3, [r3]
     364:	e3530009 	cmp	r3, #9
     368:	0afffff4 	beq	340 <atoi+0x24>
     36c:	e51b3010 	ldr	r3, [fp, #-16]
     370:	e5d33000 	ldrb	r3, [r3]
     374:	e353002d 	cmp	r3, #45	; 0x2d
     378:	1a000013 	bne	3cc <atoi+0xb0>
     37c:	e3e03000 	mvn	r3, #0
     380:	e50b300c 	str	r3, [fp, #-12]
     384:	e51b3010 	ldr	r3, [fp, #-16]
     388:	e2833001 	add	r3, r3, #1
     38c:	e50b3010 	str	r3, [fp, #-16]
     390:	ea00000d 	b	3cc <atoi+0xb0>
     394:	e51b2008 	ldr	r2, [fp, #-8]
     398:	e1a03002 	mov	r3, r2
     39c:	e1a03103 	lsl	r3, r3, #2
     3a0:	e0833002 	add	r3, r3, r2
     3a4:	e1a03083 	lsl	r3, r3, #1
     3a8:	e1a02003 	mov	r2, r3
     3ac:	e51b3010 	ldr	r3, [fp, #-16]
     3b0:	e5d33000 	ldrb	r3, [r3]
     3b4:	e2433030 	sub	r3, r3, #48	; 0x30
     3b8:	e0823003 	add	r3, r2, r3
     3bc:	e50b3008 	str	r3, [fp, #-8]
     3c0:	e51b3010 	ldr	r3, [fp, #-16]
     3c4:	e2833001 	add	r3, r3, #1
     3c8:	e50b3010 	str	r3, [fp, #-16]
     3cc:	e51b3010 	ldr	r3, [fp, #-16]
     3d0:	e5d33000 	ldrb	r3, [r3]
     3d4:	e353002f 	cmp	r3, #47	; 0x2f
     3d8:	9a000003 	bls	3ec <atoi+0xd0>
     3dc:	e51b3010 	ldr	r3, [fp, #-16]
     3e0:	e5d33000 	ldrb	r3, [r3]
     3e4:	e3530039 	cmp	r3, #57	; 0x39
     3e8:	9affffe9 	bls	394 <atoi+0x78>
     3ec:	e51b300c 	ldr	r3, [fp, #-12]
     3f0:	e51b2008 	ldr	r2, [fp, #-8]
     3f4:	e0030392 	mul	r3, r2, r3
     3f8:	e1a00003 	mov	r0, r3
     3fc:	e28bd000 	add	sp, fp, #0
     400:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     404:	e12fff1e 	bx	lr

00000408 <strlen>:
     408:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     40c:	e28db000 	add	fp, sp, #0
     410:	e24dd014 	sub	sp, sp, #20
     414:	e50b0010 	str	r0, [fp, #-16]
     418:	e3a03000 	mov	r3, #0
     41c:	e50b3008 	str	r3, [fp, #-8]
     420:	ea000002 	b	430 <strlen+0x28>
     424:	e51b3008 	ldr	r3, [fp, #-8]
     428:	e2833001 	add	r3, r3, #1
     42c:	e50b3008 	str	r3, [fp, #-8]
     430:	e51b3008 	ldr	r3, [fp, #-8]
     434:	e51b2010 	ldr	r2, [fp, #-16]
     438:	e0823003 	add	r3, r2, r3
     43c:	e5d33000 	ldrb	r3, [r3]
     440:	e3530000 	cmp	r3, #0
     444:	1afffff6 	bne	424 <strlen+0x1c>
     448:	e51b3008 	ldr	r3, [fp, #-8]
     44c:	e1a00003 	mov	r0, r3
     450:	e28bd000 	add	sp, fp, #0
     454:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     458:	e12fff1e 	bx	lr

0000045c <memmove>:
     45c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     460:	e28db000 	add	fp, sp, #0
     464:	e24dd01c 	sub	sp, sp, #28
     468:	e50b0010 	str	r0, [fp, #-16]
     46c:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     470:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     474:	e51b3010 	ldr	r3, [fp, #-16]
     478:	e50b3008 	str	r3, [fp, #-8]
     47c:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     480:	e50b300c 	str	r3, [fp, #-12]
     484:	e51b200c 	ldr	r2, [fp, #-12]
     488:	e51b3008 	ldr	r3, [fp, #-8]
     48c:	e1520003 	cmp	r2, r3
     490:	2a000020 	bcs	518 <memmove+0xbc>
     494:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     498:	e51b200c 	ldr	r2, [fp, #-12]
     49c:	e0823003 	add	r3, r2, r3
     4a0:	e50b300c 	str	r3, [fp, #-12]
     4a4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     4a8:	e51b2008 	ldr	r2, [fp, #-8]
     4ac:	e0823003 	add	r3, r2, r3
     4b0:	e50b3008 	str	r3, [fp, #-8]
     4b4:	ea000009 	b	4e0 <memmove+0x84>
     4b8:	e51b300c 	ldr	r3, [fp, #-12]
     4bc:	e2433001 	sub	r3, r3, #1
     4c0:	e50b300c 	str	r3, [fp, #-12]
     4c4:	e51b3008 	ldr	r3, [fp, #-8]
     4c8:	e2433001 	sub	r3, r3, #1
     4cc:	e50b3008 	str	r3, [fp, #-8]
     4d0:	e51b300c 	ldr	r3, [fp, #-12]
     4d4:	e5d32000 	ldrb	r2, [r3]
     4d8:	e51b3008 	ldr	r3, [fp, #-8]
     4dc:	e5c32000 	strb	r2, [r3]
     4e0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     4e4:	e2432001 	sub	r2, r3, #1
     4e8:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     4ec:	e3530000 	cmp	r3, #0
     4f0:	cafffff0 	bgt	4b8 <memmove+0x5c>
     4f4:	ea00000c 	b	52c <memmove+0xd0>
     4f8:	e51b200c 	ldr	r2, [fp, #-12]
     4fc:	e2823001 	add	r3, r2, #1
     500:	e50b300c 	str	r3, [fp, #-12]
     504:	e51b3008 	ldr	r3, [fp, #-8]
     508:	e2831001 	add	r1, r3, #1
     50c:	e50b1008 	str	r1, [fp, #-8]
     510:	e5d22000 	ldrb	r2, [r2]
     514:	e5c32000 	strb	r2, [r3]
     518:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     51c:	e2432001 	sub	r2, r3, #1
     520:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     524:	e3530000 	cmp	r3, #0
     528:	cafffff2 	bgt	4f8 <memmove+0x9c>
     52c:	e51b3010 	ldr	r3, [fp, #-16]
     530:	e1a00003 	mov	r0, r3
     534:	e28bd000 	add	sp, fp, #0
     538:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     53c:	e12fff1e 	bx	lr

00000540 <stat>:
     540:	e92d4800 	push	{fp, lr}
     544:	e28db004 	add	fp, sp, #4
     548:	e24dd010 	sub	sp, sp, #16
     54c:	e50b0010 	str	r0, [fp, #-16]
     550:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     554:	e3a01000 	mov	r1, #0
     558:	e51b0010 	ldr	r0, [fp, #-16]
     55c:	eb000060 	bl	6e4 <open>
     560:	e50b0008 	str	r0, [fp, #-8]
     564:	e51b3008 	ldr	r3, [fp, #-8]
     568:	e3530000 	cmp	r3, #0
     56c:	aa000001 	bge	578 <stat+0x38>
     570:	e3e03000 	mvn	r3, #0
     574:	ea000006 	b	594 <stat+0x54>
     578:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
     57c:	e51b0008 	ldr	r0, [fp, #-8]
     580:	eb000072 	bl	750 <fstat>
     584:	e50b000c 	str	r0, [fp, #-12]
     588:	e51b0008 	ldr	r0, [fp, #-8]
     58c:	eb000039 	bl	678 <close>
     590:	e51b300c 	ldr	r3, [fp, #-12]
     594:	e1a00003 	mov	r0, r3
     598:	e24bd004 	sub	sp, fp, #4
     59c:	e8bd8800 	pop	{fp, pc}

000005a0 <fork>:
     5a0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     5a4:	e1a04003 	mov	r4, r3
     5a8:	e1a03002 	mov	r3, r2
     5ac:	e1a02001 	mov	r2, r1
     5b0:	e1a01000 	mov	r1, r0
     5b4:	e3a00001 	mov	r0, #1
     5b8:	ef000000 	svc	0x00000000
     5bc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     5c0:	e12fff1e 	bx	lr

000005c4 <exit>:
     5c4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     5c8:	e1a04003 	mov	r4, r3
     5cc:	e1a03002 	mov	r3, r2
     5d0:	e1a02001 	mov	r2, r1
     5d4:	e1a01000 	mov	r1, r0
     5d8:	e3a00002 	mov	r0, #2
     5dc:	ef000000 	svc	0x00000000
     5e0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     5e4:	e12fff1e 	bx	lr

000005e8 <wait>:
     5e8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     5ec:	e1a04003 	mov	r4, r3
     5f0:	e1a03002 	mov	r3, r2
     5f4:	e1a02001 	mov	r2, r1
     5f8:	e1a01000 	mov	r1, r0
     5fc:	e3a00003 	mov	r0, #3
     600:	ef000000 	svc	0x00000000
     604:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     608:	e12fff1e 	bx	lr

0000060c <pipe>:
     60c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     610:	e1a04003 	mov	r4, r3
     614:	e1a03002 	mov	r3, r2
     618:	e1a02001 	mov	r2, r1
     61c:	e1a01000 	mov	r1, r0
     620:	e3a00004 	mov	r0, #4
     624:	ef000000 	svc	0x00000000
     628:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     62c:	e12fff1e 	bx	lr

00000630 <read>:
     630:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     634:	e1a04003 	mov	r4, r3
     638:	e1a03002 	mov	r3, r2
     63c:	e1a02001 	mov	r2, r1
     640:	e1a01000 	mov	r1, r0
     644:	e3a00005 	mov	r0, #5
     648:	ef000000 	svc	0x00000000
     64c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     650:	e12fff1e 	bx	lr

00000654 <write>:
     654:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     658:	e1a04003 	mov	r4, r3
     65c:	e1a03002 	mov	r3, r2
     660:	e1a02001 	mov	r2, r1
     664:	e1a01000 	mov	r1, r0
     668:	e3a00010 	mov	r0, #16
     66c:	ef000000 	svc	0x00000000
     670:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     674:	e12fff1e 	bx	lr

00000678 <close>:
     678:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     67c:	e1a04003 	mov	r4, r3
     680:	e1a03002 	mov	r3, r2
     684:	e1a02001 	mov	r2, r1
     688:	e1a01000 	mov	r1, r0
     68c:	e3a00015 	mov	r0, #21
     690:	ef000000 	svc	0x00000000
     694:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     698:	e12fff1e 	bx	lr

0000069c <kill>:
     69c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6a0:	e1a04003 	mov	r4, r3
     6a4:	e1a03002 	mov	r3, r2
     6a8:	e1a02001 	mov	r2, r1
     6ac:	e1a01000 	mov	r1, r0
     6b0:	e3a00006 	mov	r0, #6
     6b4:	ef000000 	svc	0x00000000
     6b8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     6bc:	e12fff1e 	bx	lr

000006c0 <exec>:
     6c0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6c4:	e1a04003 	mov	r4, r3
     6c8:	e1a03002 	mov	r3, r2
     6cc:	e1a02001 	mov	r2, r1
     6d0:	e1a01000 	mov	r1, r0
     6d4:	e3a00007 	mov	r0, #7
     6d8:	ef000000 	svc	0x00000000
     6dc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     6e0:	e12fff1e 	bx	lr

000006e4 <open>:
     6e4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6e8:	e1a04003 	mov	r4, r3
     6ec:	e1a03002 	mov	r3, r2
     6f0:	e1a02001 	mov	r2, r1
     6f4:	e1a01000 	mov	r1, r0
     6f8:	e3a0000f 	mov	r0, #15
     6fc:	ef000000 	svc	0x00000000
     700:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     704:	e12fff1e 	bx	lr

00000708 <mknod>:
     708:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     70c:	e1a04003 	mov	r4, r3
     710:	e1a03002 	mov	r3, r2
     714:	e1a02001 	mov	r2, r1
     718:	e1a01000 	mov	r1, r0
     71c:	e3a00011 	mov	r0, #17
     720:	ef000000 	svc	0x00000000
     724:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     728:	e12fff1e 	bx	lr

0000072c <unlink>:
     72c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     730:	e1a04003 	mov	r4, r3
     734:	e1a03002 	mov	r3, r2
     738:	e1a02001 	mov	r2, r1
     73c:	e1a01000 	mov	r1, r0
     740:	e3a00012 	mov	r0, #18
     744:	ef000000 	svc	0x00000000
     748:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     74c:	e12fff1e 	bx	lr

00000750 <fstat>:
     750:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     754:	e1a04003 	mov	r4, r3
     758:	e1a03002 	mov	r3, r2
     75c:	e1a02001 	mov	r2, r1
     760:	e1a01000 	mov	r1, r0
     764:	e3a00008 	mov	r0, #8
     768:	ef000000 	svc	0x00000000
     76c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     770:	e12fff1e 	bx	lr

00000774 <link>:
     774:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     778:	e1a04003 	mov	r4, r3
     77c:	e1a03002 	mov	r3, r2
     780:	e1a02001 	mov	r2, r1
     784:	e1a01000 	mov	r1, r0
     788:	e3a00013 	mov	r0, #19
     78c:	ef000000 	svc	0x00000000
     790:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     794:	e12fff1e 	bx	lr

00000798 <mkdir>:
     798:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     79c:	e1a04003 	mov	r4, r3
     7a0:	e1a03002 	mov	r3, r2
     7a4:	e1a02001 	mov	r2, r1
     7a8:	e1a01000 	mov	r1, r0
     7ac:	e3a00014 	mov	r0, #20
     7b0:	ef000000 	svc	0x00000000
     7b4:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7b8:	e12fff1e 	bx	lr

000007bc <chdir>:
     7bc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7c0:	e1a04003 	mov	r4, r3
     7c4:	e1a03002 	mov	r3, r2
     7c8:	e1a02001 	mov	r2, r1
     7cc:	e1a01000 	mov	r1, r0
     7d0:	e3a00009 	mov	r0, #9
     7d4:	ef000000 	svc	0x00000000
     7d8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7dc:	e12fff1e 	bx	lr

000007e0 <dup>:
     7e0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7e4:	e1a04003 	mov	r4, r3
     7e8:	e1a03002 	mov	r3, r2
     7ec:	e1a02001 	mov	r2, r1
     7f0:	e1a01000 	mov	r1, r0
     7f4:	e3a0000a 	mov	r0, #10
     7f8:	ef000000 	svc	0x00000000
     7fc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     800:	e12fff1e 	bx	lr

00000804 <getpid>:
     804:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     808:	e1a04003 	mov	r4, r3
     80c:	e1a03002 	mov	r3, r2
     810:	e1a02001 	mov	r2, r1
     814:	e1a01000 	mov	r1, r0
     818:	e3a0000b 	mov	r0, #11
     81c:	ef000000 	svc	0x00000000
     820:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     824:	e12fff1e 	bx	lr

00000828 <sbrk>:
     828:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     82c:	e1a04003 	mov	r4, r3
     830:	e1a03002 	mov	r3, r2
     834:	e1a02001 	mov	r2, r1
     838:	e1a01000 	mov	r1, r0
     83c:	e3a0000c 	mov	r0, #12
     840:	ef000000 	svc	0x00000000
     844:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     848:	e12fff1e 	bx	lr

0000084c <sleep>:
     84c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     850:	e1a04003 	mov	r4, r3
     854:	e1a03002 	mov	r3, r2
     858:	e1a02001 	mov	r2, r1
     85c:	e1a01000 	mov	r1, r0
     860:	e3a0000d 	mov	r0, #13
     864:	ef000000 	svc	0x00000000
     868:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     86c:	e12fff1e 	bx	lr

00000870 <uptime>:
     870:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     874:	e1a04003 	mov	r4, r3
     878:	e1a03002 	mov	r3, r2
     87c:	e1a02001 	mov	r2, r1
     880:	e1a01000 	mov	r1, r0
     884:	e3a0000e 	mov	r0, #14
     888:	ef000000 	svc	0x00000000
     88c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     890:	e12fff1e 	bx	lr

00000894 <ps>:
     894:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     898:	e1a04003 	mov	r4, r3
     89c:	e1a03002 	mov	r3, r2
     8a0:	e1a02001 	mov	r2, r1
     8a4:	e1a01000 	mov	r1, r0
     8a8:	e3a00016 	mov	r0, #22
     8ac:	ef000000 	svc	0x00000000
     8b0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     8b4:	e12fff1e 	bx	lr

000008b8 <putc>:
     8b8:	e92d4800 	push	{fp, lr}
     8bc:	e28db004 	add	fp, sp, #4
     8c0:	e24dd008 	sub	sp, sp, #8
     8c4:	e50b0008 	str	r0, [fp, #-8]
     8c8:	e1a03001 	mov	r3, r1
     8cc:	e54b3009 	strb	r3, [fp, #-9]
     8d0:	e24b3009 	sub	r3, fp, #9
     8d4:	e3a02001 	mov	r2, #1
     8d8:	e1a01003 	mov	r1, r3
     8dc:	e51b0008 	ldr	r0, [fp, #-8]
     8e0:	ebffff5b 	bl	654 <write>
     8e4:	e59f3018 	ldr	r3, [pc, #24]	; 904 <putc+0x4c>
     8e8:	e5933000 	ldr	r3, [r3]
     8ec:	e2833001 	add	r3, r3, #1
     8f0:	e59f200c 	ldr	r2, [pc, #12]	; 904 <putc+0x4c>
     8f4:	e5823000 	str	r3, [r2]
     8f8:	e1a00000 	nop			; (mov r0, r0)
     8fc:	e24bd004 	sub	sp, fp, #4
     900:	e8bd8800 	pop	{fp, pc}
     904:	0000118c 	.word	0x0000118c

00000908 <printint>:
     908:	e92d4800 	push	{fp, lr}
     90c:	e28db004 	add	fp, sp, #4
     910:	e24dd030 	sub	sp, sp, #48	; 0x30
     914:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
     918:	e50b102c 	str	r1, [fp, #-44]	; 0xffffffd4
     91c:	e50b2030 	str	r2, [fp, #-48]	; 0xffffffd0
     920:	e50b3034 	str	r3, [fp, #-52]	; 0xffffffcc
     924:	e3a03000 	mov	r3, #0
     928:	e50b300c 	str	r3, [fp, #-12]
     92c:	e51b3034 	ldr	r3, [fp, #-52]	; 0xffffffcc
     930:	e3530000 	cmp	r3, #0
     934:	0a000008 	beq	95c <printint+0x54>
     938:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     93c:	e3530000 	cmp	r3, #0
     940:	aa000005 	bge	95c <printint+0x54>
     944:	e3a03001 	mov	r3, #1
     948:	e50b300c 	str	r3, [fp, #-12]
     94c:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     950:	e2633000 	rsb	r3, r3, #0
     954:	e50b3010 	str	r3, [fp, #-16]
     958:	ea000001 	b	964 <printint+0x5c>
     95c:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     960:	e50b3010 	str	r3, [fp, #-16]
     964:	e3a03000 	mov	r3, #0
     968:	e50b3008 	str	r3, [fp, #-8]
     96c:	e51b2030 	ldr	r2, [fp, #-48]	; 0xffffffd0
     970:	e51b3010 	ldr	r3, [fp, #-16]
     974:	e1a01002 	mov	r1, r2
     978:	e1a00003 	mov	r0, r3
     97c:	eb0001da 	bl	10ec <__aeabi_uidivmod>
     980:	e1a03001 	mov	r3, r1
     984:	e1a01003 	mov	r1, r3
     988:	e51b3008 	ldr	r3, [fp, #-8]
     98c:	e2832001 	add	r2, r3, #1
     990:	e50b2008 	str	r2, [fp, #-8]
     994:	e59f20a0 	ldr	r2, [pc, #160]	; a3c <printint+0x134>
     998:	e7d22001 	ldrb	r2, [r2, r1]
     99c:	e2433004 	sub	r3, r3, #4
     9a0:	e083300b 	add	r3, r3, fp
     9a4:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     9a8:	e51b3030 	ldr	r3, [fp, #-48]	; 0xffffffd0
     9ac:	e1a01003 	mov	r1, r3
     9b0:	e51b0010 	ldr	r0, [fp, #-16]
     9b4:	eb00018f 	bl	ff8 <__udivsi3>
     9b8:	e1a03000 	mov	r3, r0
     9bc:	e50b3010 	str	r3, [fp, #-16]
     9c0:	e51b3010 	ldr	r3, [fp, #-16]
     9c4:	e3530000 	cmp	r3, #0
     9c8:	1affffe7 	bne	96c <printint+0x64>
     9cc:	e51b300c 	ldr	r3, [fp, #-12]
     9d0:	e3530000 	cmp	r3, #0
     9d4:	0a00000e 	beq	a14 <printint+0x10c>
     9d8:	e51b3008 	ldr	r3, [fp, #-8]
     9dc:	e2832001 	add	r2, r3, #1
     9e0:	e50b2008 	str	r2, [fp, #-8]
     9e4:	e2433004 	sub	r3, r3, #4
     9e8:	e083300b 	add	r3, r3, fp
     9ec:	e3a0202d 	mov	r2, #45	; 0x2d
     9f0:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     9f4:	ea000006 	b	a14 <printint+0x10c>
     9f8:	e24b2020 	sub	r2, fp, #32
     9fc:	e51b3008 	ldr	r3, [fp, #-8]
     a00:	e0823003 	add	r3, r2, r3
     a04:	e5d33000 	ldrb	r3, [r3]
     a08:	e1a01003 	mov	r1, r3
     a0c:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
     a10:	ebffffa8 	bl	8b8 <putc>
     a14:	e51b3008 	ldr	r3, [fp, #-8]
     a18:	e2433001 	sub	r3, r3, #1
     a1c:	e50b3008 	str	r3, [fp, #-8]
     a20:	e51b3008 	ldr	r3, [fp, #-8]
     a24:	e3530000 	cmp	r3, #0
     a28:	aafffff2 	bge	9f8 <printint+0xf0>
     a2c:	e1a00000 	nop			; (mov r0, r0)
     a30:	e1a00000 	nop			; (mov r0, r0)
     a34:	e24bd004 	sub	sp, fp, #4
     a38:	e8bd8800 	pop	{fp, pc}
     a3c:	00001178 	.word	0x00001178

00000a40 <printf>:
     a40:	e92d000e 	push	{r1, r2, r3}
     a44:	e92d4800 	push	{fp, lr}
     a48:	e28db004 	add	fp, sp, #4
     a4c:	e24dd024 	sub	sp, sp, #36	; 0x24
     a50:	e50b0024 	str	r0, [fp, #-36]	; 0xffffffdc
     a54:	e59f3228 	ldr	r3, [pc, #552]	; c84 <printf+0x244>
     a58:	e3a02000 	mov	r2, #0
     a5c:	e5832000 	str	r2, [r3]
     a60:	e3a03000 	mov	r3, #0
     a64:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     a68:	e28b3008 	add	r3, fp, #8
     a6c:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     a70:	e3a03000 	mov	r3, #0
     a74:	e50b3010 	str	r3, [fp, #-16]
     a78:	ea000074 	b	c50 <printf+0x210>
     a7c:	e59b2004 	ldr	r2, [fp, #4]
     a80:	e51b3010 	ldr	r3, [fp, #-16]
     a84:	e0823003 	add	r3, r2, r3
     a88:	e5d33000 	ldrb	r3, [r3]
     a8c:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
     a90:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     a94:	e3530000 	cmp	r3, #0
     a98:	1a00000b 	bne	acc <printf+0x8c>
     a9c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     aa0:	e3530025 	cmp	r3, #37	; 0x25
     aa4:	1a000002 	bne	ab4 <printf+0x74>
     aa8:	e3a03025 	mov	r3, #37	; 0x25
     aac:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     ab0:	ea000063 	b	c44 <printf+0x204>
     ab4:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     ab8:	e6ef3073 	uxtb	r3, r3
     abc:	e1a01003 	mov	r1, r3
     ac0:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     ac4:	ebffff7b 	bl	8b8 <putc>
     ac8:	ea00005d 	b	c44 <printf+0x204>
     acc:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     ad0:	e3530025 	cmp	r3, #37	; 0x25
     ad4:	1a00005a 	bne	c44 <printf+0x204>
     ad8:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     adc:	e3530064 	cmp	r3, #100	; 0x64
     ae0:	1a00000a 	bne	b10 <printf+0xd0>
     ae4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     ae8:	e5933000 	ldr	r3, [r3]
     aec:	e1a01003 	mov	r1, r3
     af0:	e3a03001 	mov	r3, #1
     af4:	e3a0200a 	mov	r2, #10
     af8:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     afc:	ebffff81 	bl	908 <printint>
     b00:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b04:	e2833004 	add	r3, r3, #4
     b08:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     b0c:	ea00004a 	b	c3c <printf+0x1fc>
     b10:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b14:	e3530078 	cmp	r3, #120	; 0x78
     b18:	0a000002 	beq	b28 <printf+0xe8>
     b1c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b20:	e3530070 	cmp	r3, #112	; 0x70
     b24:	1a00000a 	bne	b54 <printf+0x114>
     b28:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b2c:	e5933000 	ldr	r3, [r3]
     b30:	e1a01003 	mov	r1, r3
     b34:	e3a03000 	mov	r3, #0
     b38:	e3a02010 	mov	r2, #16
     b3c:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b40:	ebffff70 	bl	908 <printint>
     b44:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b48:	e2833004 	add	r3, r3, #4
     b4c:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     b50:	ea000039 	b	c3c <printf+0x1fc>
     b54:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b58:	e3530073 	cmp	r3, #115	; 0x73
     b5c:	1a000018 	bne	bc4 <printf+0x184>
     b60:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b64:	e5933000 	ldr	r3, [r3]
     b68:	e50b300c 	str	r3, [fp, #-12]
     b6c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b70:	e2833004 	add	r3, r3, #4
     b74:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     b78:	e51b300c 	ldr	r3, [fp, #-12]
     b7c:	e3530000 	cmp	r3, #0
     b80:	1a00000a 	bne	bb0 <printf+0x170>
     b84:	e59f30fc 	ldr	r3, [pc, #252]	; c88 <printf+0x248>
     b88:	e50b300c 	str	r3, [fp, #-12]
     b8c:	ea000007 	b	bb0 <printf+0x170>
     b90:	e51b300c 	ldr	r3, [fp, #-12]
     b94:	e5d33000 	ldrb	r3, [r3]
     b98:	e1a01003 	mov	r1, r3
     b9c:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     ba0:	ebffff44 	bl	8b8 <putc>
     ba4:	e51b300c 	ldr	r3, [fp, #-12]
     ba8:	e2833001 	add	r3, r3, #1
     bac:	e50b300c 	str	r3, [fp, #-12]
     bb0:	e51b300c 	ldr	r3, [fp, #-12]
     bb4:	e5d33000 	ldrb	r3, [r3]
     bb8:	e3530000 	cmp	r3, #0
     bbc:	1afffff3 	bne	b90 <printf+0x150>
     bc0:	ea00001d 	b	c3c <printf+0x1fc>
     bc4:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     bc8:	e3530063 	cmp	r3, #99	; 0x63
     bcc:	1a000009 	bne	bf8 <printf+0x1b8>
     bd0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     bd4:	e5933000 	ldr	r3, [r3]
     bd8:	e6ef3073 	uxtb	r3, r3
     bdc:	e1a01003 	mov	r1, r3
     be0:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     be4:	ebffff33 	bl	8b8 <putc>
     be8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     bec:	e2833004 	add	r3, r3, #4
     bf0:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     bf4:	ea000010 	b	c3c <printf+0x1fc>
     bf8:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     bfc:	e3530025 	cmp	r3, #37	; 0x25
     c00:	1a000005 	bne	c1c <printf+0x1dc>
     c04:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     c08:	e6ef3073 	uxtb	r3, r3
     c0c:	e1a01003 	mov	r1, r3
     c10:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     c14:	ebffff27 	bl	8b8 <putc>
     c18:	ea000007 	b	c3c <printf+0x1fc>
     c1c:	e3a01025 	mov	r1, #37	; 0x25
     c20:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     c24:	ebffff23 	bl	8b8 <putc>
     c28:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     c2c:	e6ef3073 	uxtb	r3, r3
     c30:	e1a01003 	mov	r1, r3
     c34:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     c38:	ebffff1e 	bl	8b8 <putc>
     c3c:	e3a03000 	mov	r3, #0
     c40:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     c44:	e51b3010 	ldr	r3, [fp, #-16]
     c48:	e2833001 	add	r3, r3, #1
     c4c:	e50b3010 	str	r3, [fp, #-16]
     c50:	e59b2004 	ldr	r2, [fp, #4]
     c54:	e51b3010 	ldr	r3, [fp, #-16]
     c58:	e0823003 	add	r3, r2, r3
     c5c:	e5d33000 	ldrb	r3, [r3]
     c60:	e3530000 	cmp	r3, #0
     c64:	1affff84 	bne	a7c <printf+0x3c>
     c68:	e59f3014 	ldr	r3, [pc, #20]	; c84 <printf+0x244>
     c6c:	e5933000 	ldr	r3, [r3]
     c70:	e1a00003 	mov	r0, r3
     c74:	e24bd004 	sub	sp, fp, #4
     c78:	e8bd4800 	pop	{fp, lr}
     c7c:	e28dd00c 	add	sp, sp, #12
     c80:	e12fff1e 	bx	lr
     c84:	0000118c 	.word	0x0000118c
     c88:	00001168 	.word	0x00001168

00000c8c <free>:
     c8c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     c90:	e28db000 	add	fp, sp, #0
     c94:	e24dd014 	sub	sp, sp, #20
     c98:	e50b0010 	str	r0, [fp, #-16]
     c9c:	e51b3010 	ldr	r3, [fp, #-16]
     ca0:	e2433008 	sub	r3, r3, #8
     ca4:	e50b300c 	str	r3, [fp, #-12]
     ca8:	e59f3154 	ldr	r3, [pc, #340]	; e04 <free+0x178>
     cac:	e5933000 	ldr	r3, [r3]
     cb0:	e50b3008 	str	r3, [fp, #-8]
     cb4:	ea000010 	b	cfc <free+0x70>
     cb8:	e51b3008 	ldr	r3, [fp, #-8]
     cbc:	e5933000 	ldr	r3, [r3]
     cc0:	e51b2008 	ldr	r2, [fp, #-8]
     cc4:	e1520003 	cmp	r2, r3
     cc8:	3a000008 	bcc	cf0 <free+0x64>
     ccc:	e51b200c 	ldr	r2, [fp, #-12]
     cd0:	e51b3008 	ldr	r3, [fp, #-8]
     cd4:	e1520003 	cmp	r2, r3
     cd8:	8a000010 	bhi	d20 <free+0x94>
     cdc:	e51b3008 	ldr	r3, [fp, #-8]
     ce0:	e5933000 	ldr	r3, [r3]
     ce4:	e51b200c 	ldr	r2, [fp, #-12]
     ce8:	e1520003 	cmp	r2, r3
     cec:	3a00000b 	bcc	d20 <free+0x94>
     cf0:	e51b3008 	ldr	r3, [fp, #-8]
     cf4:	e5933000 	ldr	r3, [r3]
     cf8:	e50b3008 	str	r3, [fp, #-8]
     cfc:	e51b200c 	ldr	r2, [fp, #-12]
     d00:	e51b3008 	ldr	r3, [fp, #-8]
     d04:	e1520003 	cmp	r2, r3
     d08:	9affffea 	bls	cb8 <free+0x2c>
     d0c:	e51b3008 	ldr	r3, [fp, #-8]
     d10:	e5933000 	ldr	r3, [r3]
     d14:	e51b200c 	ldr	r2, [fp, #-12]
     d18:	e1520003 	cmp	r2, r3
     d1c:	2affffe5 	bcs	cb8 <free+0x2c>
     d20:	e51b300c 	ldr	r3, [fp, #-12]
     d24:	e5933004 	ldr	r3, [r3, #4]
     d28:	e1a03183 	lsl	r3, r3, #3
     d2c:	e51b200c 	ldr	r2, [fp, #-12]
     d30:	e0822003 	add	r2, r2, r3
     d34:	e51b3008 	ldr	r3, [fp, #-8]
     d38:	e5933000 	ldr	r3, [r3]
     d3c:	e1520003 	cmp	r2, r3
     d40:	1a00000d 	bne	d7c <free+0xf0>
     d44:	e51b300c 	ldr	r3, [fp, #-12]
     d48:	e5932004 	ldr	r2, [r3, #4]
     d4c:	e51b3008 	ldr	r3, [fp, #-8]
     d50:	e5933000 	ldr	r3, [r3]
     d54:	e5933004 	ldr	r3, [r3, #4]
     d58:	e0822003 	add	r2, r2, r3
     d5c:	e51b300c 	ldr	r3, [fp, #-12]
     d60:	e5832004 	str	r2, [r3, #4]
     d64:	e51b3008 	ldr	r3, [fp, #-8]
     d68:	e5933000 	ldr	r3, [r3]
     d6c:	e5932000 	ldr	r2, [r3]
     d70:	e51b300c 	ldr	r3, [fp, #-12]
     d74:	e5832000 	str	r2, [r3]
     d78:	ea000003 	b	d8c <free+0x100>
     d7c:	e51b3008 	ldr	r3, [fp, #-8]
     d80:	e5932000 	ldr	r2, [r3]
     d84:	e51b300c 	ldr	r3, [fp, #-12]
     d88:	e5832000 	str	r2, [r3]
     d8c:	e51b3008 	ldr	r3, [fp, #-8]
     d90:	e5933004 	ldr	r3, [r3, #4]
     d94:	e1a03183 	lsl	r3, r3, #3
     d98:	e51b2008 	ldr	r2, [fp, #-8]
     d9c:	e0823003 	add	r3, r2, r3
     da0:	e51b200c 	ldr	r2, [fp, #-12]
     da4:	e1520003 	cmp	r2, r3
     da8:	1a00000b 	bne	ddc <free+0x150>
     dac:	e51b3008 	ldr	r3, [fp, #-8]
     db0:	e5932004 	ldr	r2, [r3, #4]
     db4:	e51b300c 	ldr	r3, [fp, #-12]
     db8:	e5933004 	ldr	r3, [r3, #4]
     dbc:	e0822003 	add	r2, r2, r3
     dc0:	e51b3008 	ldr	r3, [fp, #-8]
     dc4:	e5832004 	str	r2, [r3, #4]
     dc8:	e51b300c 	ldr	r3, [fp, #-12]
     dcc:	e5932000 	ldr	r2, [r3]
     dd0:	e51b3008 	ldr	r3, [fp, #-8]
     dd4:	e5832000 	str	r2, [r3]
     dd8:	ea000002 	b	de8 <free+0x15c>
     ddc:	e51b3008 	ldr	r3, [fp, #-8]
     de0:	e51b200c 	ldr	r2, [fp, #-12]
     de4:	e5832000 	str	r2, [r3]
     de8:	e59f2014 	ldr	r2, [pc, #20]	; e04 <free+0x178>
     dec:	e51b3008 	ldr	r3, [fp, #-8]
     df0:	e5823000 	str	r3, [r2]
     df4:	e1a00000 	nop			; (mov r0, r0)
     df8:	e28bd000 	add	sp, fp, #0
     dfc:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     e00:	e12fff1e 	bx	lr
     e04:	00001198 	.word	0x00001198

00000e08 <morecore>:
     e08:	e92d4800 	push	{fp, lr}
     e0c:	e28db004 	add	fp, sp, #4
     e10:	e24dd010 	sub	sp, sp, #16
     e14:	e50b0010 	str	r0, [fp, #-16]
     e18:	e51b3010 	ldr	r3, [fp, #-16]
     e1c:	e3530a01 	cmp	r3, #4096	; 0x1000
     e20:	2a000001 	bcs	e2c <morecore+0x24>
     e24:	e3a03a01 	mov	r3, #4096	; 0x1000
     e28:	e50b3010 	str	r3, [fp, #-16]
     e2c:	e51b3010 	ldr	r3, [fp, #-16]
     e30:	e1a03183 	lsl	r3, r3, #3
     e34:	e1a00003 	mov	r0, r3
     e38:	ebfffe7a 	bl	828 <sbrk>
     e3c:	e50b0008 	str	r0, [fp, #-8]
     e40:	e51b3008 	ldr	r3, [fp, #-8]
     e44:	e3730001 	cmn	r3, #1
     e48:	1a000001 	bne	e54 <morecore+0x4c>
     e4c:	e3a03000 	mov	r3, #0
     e50:	ea00000a 	b	e80 <morecore+0x78>
     e54:	e51b3008 	ldr	r3, [fp, #-8]
     e58:	e50b300c 	str	r3, [fp, #-12]
     e5c:	e51b300c 	ldr	r3, [fp, #-12]
     e60:	e51b2010 	ldr	r2, [fp, #-16]
     e64:	e5832004 	str	r2, [r3, #4]
     e68:	e51b300c 	ldr	r3, [fp, #-12]
     e6c:	e2833008 	add	r3, r3, #8
     e70:	e1a00003 	mov	r0, r3
     e74:	ebffff84 	bl	c8c <free>
     e78:	e59f300c 	ldr	r3, [pc, #12]	; e8c <morecore+0x84>
     e7c:	e5933000 	ldr	r3, [r3]
     e80:	e1a00003 	mov	r0, r3
     e84:	e24bd004 	sub	sp, fp, #4
     e88:	e8bd8800 	pop	{fp, pc}
     e8c:	00001198 	.word	0x00001198

00000e90 <malloc>:
     e90:	e92d4800 	push	{fp, lr}
     e94:	e28db004 	add	fp, sp, #4
     e98:	e24dd018 	sub	sp, sp, #24
     e9c:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
     ea0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     ea4:	e2833007 	add	r3, r3, #7
     ea8:	e1a031a3 	lsr	r3, r3, #3
     eac:	e2833001 	add	r3, r3, #1
     eb0:	e50b3010 	str	r3, [fp, #-16]
     eb4:	e59f3134 	ldr	r3, [pc, #308]	; ff0 <malloc+0x160>
     eb8:	e5933000 	ldr	r3, [r3]
     ebc:	e50b300c 	str	r3, [fp, #-12]
     ec0:	e51b300c 	ldr	r3, [fp, #-12]
     ec4:	e3530000 	cmp	r3, #0
     ec8:	1a00000b 	bne	efc <malloc+0x6c>
     ecc:	e59f3120 	ldr	r3, [pc, #288]	; ff4 <malloc+0x164>
     ed0:	e50b300c 	str	r3, [fp, #-12]
     ed4:	e59f2114 	ldr	r2, [pc, #276]	; ff0 <malloc+0x160>
     ed8:	e51b300c 	ldr	r3, [fp, #-12]
     edc:	e5823000 	str	r3, [r2]
     ee0:	e59f3108 	ldr	r3, [pc, #264]	; ff0 <malloc+0x160>
     ee4:	e5933000 	ldr	r3, [r3]
     ee8:	e59f2104 	ldr	r2, [pc, #260]	; ff4 <malloc+0x164>
     eec:	e5823000 	str	r3, [r2]
     ef0:	e59f30fc 	ldr	r3, [pc, #252]	; ff4 <malloc+0x164>
     ef4:	e3a02000 	mov	r2, #0
     ef8:	e5832004 	str	r2, [r3, #4]
     efc:	e51b300c 	ldr	r3, [fp, #-12]
     f00:	e5933000 	ldr	r3, [r3]
     f04:	e50b3008 	str	r3, [fp, #-8]
     f08:	e51b3008 	ldr	r3, [fp, #-8]
     f0c:	e5933004 	ldr	r3, [r3, #4]
     f10:	e51b2010 	ldr	r2, [fp, #-16]
     f14:	e1520003 	cmp	r2, r3
     f18:	8a00001e 	bhi	f98 <malloc+0x108>
     f1c:	e51b3008 	ldr	r3, [fp, #-8]
     f20:	e5933004 	ldr	r3, [r3, #4]
     f24:	e51b2010 	ldr	r2, [fp, #-16]
     f28:	e1520003 	cmp	r2, r3
     f2c:	1a000004 	bne	f44 <malloc+0xb4>
     f30:	e51b3008 	ldr	r3, [fp, #-8]
     f34:	e5932000 	ldr	r2, [r3]
     f38:	e51b300c 	ldr	r3, [fp, #-12]
     f3c:	e5832000 	str	r2, [r3]
     f40:	ea00000e 	b	f80 <malloc+0xf0>
     f44:	e51b3008 	ldr	r3, [fp, #-8]
     f48:	e5932004 	ldr	r2, [r3, #4]
     f4c:	e51b3010 	ldr	r3, [fp, #-16]
     f50:	e0422003 	sub	r2, r2, r3
     f54:	e51b3008 	ldr	r3, [fp, #-8]
     f58:	e5832004 	str	r2, [r3, #4]
     f5c:	e51b3008 	ldr	r3, [fp, #-8]
     f60:	e5933004 	ldr	r3, [r3, #4]
     f64:	e1a03183 	lsl	r3, r3, #3
     f68:	e51b2008 	ldr	r2, [fp, #-8]
     f6c:	e0823003 	add	r3, r2, r3
     f70:	e50b3008 	str	r3, [fp, #-8]
     f74:	e51b3008 	ldr	r3, [fp, #-8]
     f78:	e51b2010 	ldr	r2, [fp, #-16]
     f7c:	e5832004 	str	r2, [r3, #4]
     f80:	e59f2068 	ldr	r2, [pc, #104]	; ff0 <malloc+0x160>
     f84:	e51b300c 	ldr	r3, [fp, #-12]
     f88:	e5823000 	str	r3, [r2]
     f8c:	e51b3008 	ldr	r3, [fp, #-8]
     f90:	e2833008 	add	r3, r3, #8
     f94:	ea000012 	b	fe4 <malloc+0x154>
     f98:	e59f3050 	ldr	r3, [pc, #80]	; ff0 <malloc+0x160>
     f9c:	e5933000 	ldr	r3, [r3]
     fa0:	e51b2008 	ldr	r2, [fp, #-8]
     fa4:	e1520003 	cmp	r2, r3
     fa8:	1a000007 	bne	fcc <malloc+0x13c>
     fac:	e51b0010 	ldr	r0, [fp, #-16]
     fb0:	ebffff94 	bl	e08 <morecore>
     fb4:	e50b0008 	str	r0, [fp, #-8]
     fb8:	e51b3008 	ldr	r3, [fp, #-8]
     fbc:	e3530000 	cmp	r3, #0
     fc0:	1a000001 	bne	fcc <malloc+0x13c>
     fc4:	e3a03000 	mov	r3, #0
     fc8:	ea000005 	b	fe4 <malloc+0x154>
     fcc:	e51b3008 	ldr	r3, [fp, #-8]
     fd0:	e50b300c 	str	r3, [fp, #-12]
     fd4:	e51b3008 	ldr	r3, [fp, #-8]
     fd8:	e5933000 	ldr	r3, [r3]
     fdc:	e50b3008 	str	r3, [fp, #-8]
     fe0:	eaffffc8 	b	f08 <malloc+0x78>
     fe4:	e1a00003 	mov	r0, r3
     fe8:	e24bd004 	sub	sp, fp, #4
     fec:	e8bd8800 	pop	{fp, pc}
     ff0:	00001198 	.word	0x00001198
     ff4:	00001190 	.word	0x00001190

00000ff8 <__udivsi3>:
     ff8:	e2512001 	subs	r2, r1, #1
     ffc:	012fff1e 	bxeq	lr
    1000:	3a000036 	bcc	10e0 <__udivsi3+0xe8>
    1004:	e1500001 	cmp	r0, r1
    1008:	9a000022 	bls	1098 <__udivsi3+0xa0>
    100c:	e1110002 	tst	r1, r2
    1010:	0a000023 	beq	10a4 <__udivsi3+0xac>
    1014:	e311020e 	tst	r1, #-536870912	; 0xe0000000
    1018:	01a01181 	lsleq	r1, r1, #3
    101c:	03a03008 	moveq	r3, #8
    1020:	13a03001 	movne	r3, #1
    1024:	e3510201 	cmp	r1, #268435456	; 0x10000000
    1028:	31510000 	cmpcc	r1, r0
    102c:	31a01201 	lslcc	r1, r1, #4
    1030:	31a03203 	lslcc	r3, r3, #4
    1034:	3afffffa 	bcc	1024 <__udivsi3+0x2c>
    1038:	e3510102 	cmp	r1, #-2147483648	; 0x80000000
    103c:	31510000 	cmpcc	r1, r0
    1040:	31a01081 	lslcc	r1, r1, #1
    1044:	31a03083 	lslcc	r3, r3, #1
    1048:	3afffffa 	bcc	1038 <__udivsi3+0x40>
    104c:	e3a02000 	mov	r2, #0
    1050:	e1500001 	cmp	r0, r1
    1054:	20400001 	subcs	r0, r0, r1
    1058:	21822003 	orrcs	r2, r2, r3
    105c:	e15000a1 	cmp	r0, r1, lsr #1
    1060:	204000a1 	subcs	r0, r0, r1, lsr #1
    1064:	218220a3 	orrcs	r2, r2, r3, lsr #1
    1068:	e1500121 	cmp	r0, r1, lsr #2
    106c:	20400121 	subcs	r0, r0, r1, lsr #2
    1070:	21822123 	orrcs	r2, r2, r3, lsr #2
    1074:	e15001a1 	cmp	r0, r1, lsr #3
    1078:	204001a1 	subcs	r0, r0, r1, lsr #3
    107c:	218221a3 	orrcs	r2, r2, r3, lsr #3
    1080:	e3500000 	cmp	r0, #0
    1084:	11b03223 	lsrsne	r3, r3, #4
    1088:	11a01221 	lsrne	r1, r1, #4
    108c:	1affffef 	bne	1050 <__udivsi3+0x58>
    1090:	e1a00002 	mov	r0, r2
    1094:	e12fff1e 	bx	lr
    1098:	03a00001 	moveq	r0, #1
    109c:	13a00000 	movne	r0, #0
    10a0:	e12fff1e 	bx	lr
    10a4:	e3510801 	cmp	r1, #65536	; 0x10000
    10a8:	21a01821 	lsrcs	r1, r1, #16
    10ac:	23a02010 	movcs	r2, #16
    10b0:	33a02000 	movcc	r2, #0
    10b4:	e3510c01 	cmp	r1, #256	; 0x100
    10b8:	21a01421 	lsrcs	r1, r1, #8
    10bc:	22822008 	addcs	r2, r2, #8
    10c0:	e3510010 	cmp	r1, #16
    10c4:	21a01221 	lsrcs	r1, r1, #4
    10c8:	22822004 	addcs	r2, r2, #4
    10cc:	e3510004 	cmp	r1, #4
    10d0:	82822003 	addhi	r2, r2, #3
    10d4:	908220a1 	addls	r2, r2, r1, lsr #1
    10d8:	e1a00230 	lsr	r0, r0, r2
    10dc:	e12fff1e 	bx	lr
    10e0:	e3500000 	cmp	r0, #0
    10e4:	13e00000 	mvnne	r0, #0
    10e8:	ea000007 	b	110c <__aeabi_idiv0>

000010ec <__aeabi_uidivmod>:
    10ec:	e3510000 	cmp	r1, #0
    10f0:	0afffffa 	beq	10e0 <__udivsi3+0xe8>
    10f4:	e92d4003 	push	{r0, r1, lr}
    10f8:	ebffffbe 	bl	ff8 <__udivsi3>
    10fc:	e8bd4006 	pop	{r1, r2, lr}
    1100:	e0030092 	mul	r3, r2, r0
    1104:	e0411003 	sub	r1, r1, r3
    1108:	e12fff1e 	bx	lr

0000110c <__aeabi_idiv0>:
    110c:	e12fff1e 	bx	lr
