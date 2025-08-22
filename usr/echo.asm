
_echo:     file format elf32-littlearm


Disassembly of section .text:

00000000 <main>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24dd010 	sub	sp, sp, #16
       c:	e50b0010 	str	r0, [fp, #-16]
      10:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
      14:	e3a03001 	mov	r3, #1
      18:	e50b3008 	str	r3, [fp, #-8]
      1c:	ea000013 	b	70 <main+0x70>
      20:	e51b3008 	ldr	r3, [fp, #-8]
      24:	e1a03103 	lsl	r3, r3, #2
      28:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
      2c:	e0823003 	add	r3, r2, r3
      30:	e5931000 	ldr	r1, [r3]
      34:	e51b3008 	ldr	r3, [fp, #-8]
      38:	e2833001 	add	r3, r3, #1
      3c:	e51b2010 	ldr	r2, [fp, #-16]
      40:	e1520003 	cmp	r2, r3
      44:	da000001 	ble	50 <main+0x50>
      48:	e59f3034 	ldr	r3, [pc, #52]	; 84 <main+0x84>
      4c:	ea000000 	b	54 <main+0x54>
      50:	e59f3030 	ldr	r3, [pc, #48]	; 88 <main+0x88>
      54:	e1a02001 	mov	r2, r1
      58:	e59f102c 	ldr	r1, [pc, #44]	; 8c <main+0x8c>
      5c:	e3a00001 	mov	r0, #1
      60:	eb00025c 	bl	9d8 <printf>
      64:	e51b3008 	ldr	r3, [fp, #-8]
      68:	e2833001 	add	r3, r3, #1
      6c:	e50b3008 	str	r3, [fp, #-8]
      70:	e51b2008 	ldr	r2, [fp, #-8]
      74:	e51b3010 	ldr	r3, [fp, #-16]
      78:	e1520003 	cmp	r2, r3
      7c:	baffffe7 	blt	20 <main+0x20>
      80:	eb000135 	bl	55c <exit>
      84:	000010a8 	.word	0x000010a8
      88:	000010ac 	.word	0x000010ac
      8c:	000010b0 	.word	0x000010b0

00000090 <strcpy>:
      90:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
      94:	e28db000 	add	fp, sp, #0
      98:	e24dd014 	sub	sp, sp, #20
      9c:	e50b0010 	str	r0, [fp, #-16]
      a0:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
      a4:	e51b3010 	ldr	r3, [fp, #-16]
      a8:	e50b3008 	str	r3, [fp, #-8]
      ac:	e1a00000 	nop			; (mov r0, r0)
      b0:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
      b4:	e2823001 	add	r3, r2, #1
      b8:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
      bc:	e51b3010 	ldr	r3, [fp, #-16]
      c0:	e2831001 	add	r1, r3, #1
      c4:	e50b1010 	str	r1, [fp, #-16]
      c8:	e5d22000 	ldrb	r2, [r2]
      cc:	e5c32000 	strb	r2, [r3]
      d0:	e5d33000 	ldrb	r3, [r3]
      d4:	e3530000 	cmp	r3, #0
      d8:	1afffff4 	bne	b0 <strcpy+0x20>
      dc:	e51b3008 	ldr	r3, [fp, #-8]
      e0:	e1a00003 	mov	r0, r3
      e4:	e28bd000 	add	sp, fp, #0
      e8:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
      ec:	e12fff1e 	bx	lr

000000f0 <strcmp>:
      f0:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
      f4:	e28db000 	add	fp, sp, #0
      f8:	e24dd00c 	sub	sp, sp, #12
      fc:	e50b0008 	str	r0, [fp, #-8]
     100:	e50b100c 	str	r1, [fp, #-12]
     104:	ea000005 	b	120 <strcmp+0x30>
     108:	e51b3008 	ldr	r3, [fp, #-8]
     10c:	e2833001 	add	r3, r3, #1
     110:	e50b3008 	str	r3, [fp, #-8]
     114:	e51b300c 	ldr	r3, [fp, #-12]
     118:	e2833001 	add	r3, r3, #1
     11c:	e50b300c 	str	r3, [fp, #-12]
     120:	e51b3008 	ldr	r3, [fp, #-8]
     124:	e5d33000 	ldrb	r3, [r3]
     128:	e3530000 	cmp	r3, #0
     12c:	0a000005 	beq	148 <strcmp+0x58>
     130:	e51b3008 	ldr	r3, [fp, #-8]
     134:	e5d32000 	ldrb	r2, [r3]
     138:	e51b300c 	ldr	r3, [fp, #-12]
     13c:	e5d33000 	ldrb	r3, [r3]
     140:	e1520003 	cmp	r2, r3
     144:	0affffef 	beq	108 <strcmp+0x18>
     148:	e51b3008 	ldr	r3, [fp, #-8]
     14c:	e5d33000 	ldrb	r3, [r3]
     150:	e1a02003 	mov	r2, r3
     154:	e51b300c 	ldr	r3, [fp, #-12]
     158:	e5d33000 	ldrb	r3, [r3]
     15c:	e0423003 	sub	r3, r2, r3
     160:	e1a00003 	mov	r0, r3
     164:	e28bd000 	add	sp, fp, #0
     168:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     16c:	e12fff1e 	bx	lr

00000170 <strncpy>:
     170:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     174:	e28db000 	add	fp, sp, #0
     178:	e24dd01c 	sub	sp, sp, #28
     17c:	e50b0010 	str	r0, [fp, #-16]
     180:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     184:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     188:	e51b3010 	ldr	r3, [fp, #-16]
     18c:	e50b3008 	str	r3, [fp, #-8]
     190:	e1a00000 	nop			; (mov r0, r0)
     194:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     198:	e2432001 	sub	r2, r3, #1
     19c:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     1a0:	e3530000 	cmp	r3, #0
     1a4:	da00000a 	ble	1d4 <strncpy+0x64>
     1a8:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     1ac:	e2823001 	add	r3, r2, #1
     1b0:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     1b4:	e51b3010 	ldr	r3, [fp, #-16]
     1b8:	e2831001 	add	r1, r3, #1
     1bc:	e50b1010 	str	r1, [fp, #-16]
     1c0:	e5d22000 	ldrb	r2, [r2]
     1c4:	e5c32000 	strb	r2, [r3]
     1c8:	e5d33000 	ldrb	r3, [r3]
     1cc:	e3530000 	cmp	r3, #0
     1d0:	1affffef 	bne	194 <strncpy+0x24>
     1d4:	e51b3008 	ldr	r3, [fp, #-8]
     1d8:	e1a00003 	mov	r0, r3
     1dc:	e28bd000 	add	sp, fp, #0
     1e0:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     1e4:	e12fff1e 	bx	lr

000001e8 <memset>:
     1e8:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     1ec:	e28db000 	add	fp, sp, #0
     1f0:	e24dd01c 	sub	sp, sp, #28
     1f4:	e50b0010 	str	r0, [fp, #-16]
     1f8:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     1fc:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     200:	e51b3010 	ldr	r3, [fp, #-16]
     204:	e50b3008 	str	r3, [fp, #-8]
     208:	ea000005 	b	224 <memset+0x3c>
     20c:	e51b3008 	ldr	r3, [fp, #-8]
     210:	e2832001 	add	r2, r3, #1
     214:	e50b2008 	str	r2, [fp, #-8]
     218:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     21c:	e6ef2072 	uxtb	r2, r2
     220:	e5c32000 	strb	r2, [r3]
     224:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     228:	e2432001 	sub	r2, r3, #1
     22c:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     230:	e3530000 	cmp	r3, #0
     234:	1afffff4 	bne	20c <memset+0x24>
     238:	e51b3010 	ldr	r3, [fp, #-16]
     23c:	e1a00003 	mov	r0, r3
     240:	e28bd000 	add	sp, fp, #0
     244:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     248:	e12fff1e 	bx	lr

0000024c <strchr>:
     24c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     250:	e28db000 	add	fp, sp, #0
     254:	e24dd00c 	sub	sp, sp, #12
     258:	e50b0008 	str	r0, [fp, #-8]
     25c:	e1a03001 	mov	r3, r1
     260:	e54b3009 	strb	r3, [fp, #-9]
     264:	ea000009 	b	290 <strchr+0x44>
     268:	e51b3008 	ldr	r3, [fp, #-8]
     26c:	e5d33000 	ldrb	r3, [r3]
     270:	e55b2009 	ldrb	r2, [fp, #-9]
     274:	e1520003 	cmp	r2, r3
     278:	1a000001 	bne	284 <strchr+0x38>
     27c:	e51b3008 	ldr	r3, [fp, #-8]
     280:	ea000007 	b	2a4 <strchr+0x58>
     284:	e51b3008 	ldr	r3, [fp, #-8]
     288:	e2833001 	add	r3, r3, #1
     28c:	e50b3008 	str	r3, [fp, #-8]
     290:	e51b3008 	ldr	r3, [fp, #-8]
     294:	e5d33000 	ldrb	r3, [r3]
     298:	e3530000 	cmp	r3, #0
     29c:	1afffff1 	bne	268 <strchr+0x1c>
     2a0:	e3a03000 	mov	r3, #0
     2a4:	e1a00003 	mov	r0, r3
     2a8:	e28bd000 	add	sp, fp, #0
     2ac:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     2b0:	e12fff1e 	bx	lr

000002b4 <atoi>:
     2b4:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     2b8:	e28db000 	add	fp, sp, #0
     2bc:	e24dd014 	sub	sp, sp, #20
     2c0:	e50b0010 	str	r0, [fp, #-16]
     2c4:	e3a03000 	mov	r3, #0
     2c8:	e50b3008 	str	r3, [fp, #-8]
     2cc:	e3a03001 	mov	r3, #1
     2d0:	e50b300c 	str	r3, [fp, #-12]
     2d4:	ea000002 	b	2e4 <atoi+0x30>
     2d8:	e51b3010 	ldr	r3, [fp, #-16]
     2dc:	e2833001 	add	r3, r3, #1
     2e0:	e50b3010 	str	r3, [fp, #-16]
     2e4:	e51b3010 	ldr	r3, [fp, #-16]
     2e8:	e5d33000 	ldrb	r3, [r3]
     2ec:	e3530020 	cmp	r3, #32
     2f0:	0afffff8 	beq	2d8 <atoi+0x24>
     2f4:	e51b3010 	ldr	r3, [fp, #-16]
     2f8:	e5d33000 	ldrb	r3, [r3]
     2fc:	e3530009 	cmp	r3, #9
     300:	0afffff4 	beq	2d8 <atoi+0x24>
     304:	e51b3010 	ldr	r3, [fp, #-16]
     308:	e5d33000 	ldrb	r3, [r3]
     30c:	e353002d 	cmp	r3, #45	; 0x2d
     310:	1a000013 	bne	364 <atoi+0xb0>
     314:	e3e03000 	mvn	r3, #0
     318:	e50b300c 	str	r3, [fp, #-12]
     31c:	e51b3010 	ldr	r3, [fp, #-16]
     320:	e2833001 	add	r3, r3, #1
     324:	e50b3010 	str	r3, [fp, #-16]
     328:	ea00000d 	b	364 <atoi+0xb0>
     32c:	e51b2008 	ldr	r2, [fp, #-8]
     330:	e1a03002 	mov	r3, r2
     334:	e1a03103 	lsl	r3, r3, #2
     338:	e0833002 	add	r3, r3, r2
     33c:	e1a03083 	lsl	r3, r3, #1
     340:	e1a02003 	mov	r2, r3
     344:	e51b3010 	ldr	r3, [fp, #-16]
     348:	e5d33000 	ldrb	r3, [r3]
     34c:	e2433030 	sub	r3, r3, #48	; 0x30
     350:	e0823003 	add	r3, r2, r3
     354:	e50b3008 	str	r3, [fp, #-8]
     358:	e51b3010 	ldr	r3, [fp, #-16]
     35c:	e2833001 	add	r3, r3, #1
     360:	e50b3010 	str	r3, [fp, #-16]
     364:	e51b3010 	ldr	r3, [fp, #-16]
     368:	e5d33000 	ldrb	r3, [r3]
     36c:	e353002f 	cmp	r3, #47	; 0x2f
     370:	9a000003 	bls	384 <atoi+0xd0>
     374:	e51b3010 	ldr	r3, [fp, #-16]
     378:	e5d33000 	ldrb	r3, [r3]
     37c:	e3530039 	cmp	r3, #57	; 0x39
     380:	9affffe9 	bls	32c <atoi+0x78>
     384:	e51b300c 	ldr	r3, [fp, #-12]
     388:	e51b2008 	ldr	r2, [fp, #-8]
     38c:	e0030392 	mul	r3, r2, r3
     390:	e1a00003 	mov	r0, r3
     394:	e28bd000 	add	sp, fp, #0
     398:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     39c:	e12fff1e 	bx	lr

000003a0 <strlen>:
     3a0:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     3a4:	e28db000 	add	fp, sp, #0
     3a8:	e24dd014 	sub	sp, sp, #20
     3ac:	e50b0010 	str	r0, [fp, #-16]
     3b0:	e3a03000 	mov	r3, #0
     3b4:	e50b3008 	str	r3, [fp, #-8]
     3b8:	ea000002 	b	3c8 <strlen+0x28>
     3bc:	e51b3008 	ldr	r3, [fp, #-8]
     3c0:	e2833001 	add	r3, r3, #1
     3c4:	e50b3008 	str	r3, [fp, #-8]
     3c8:	e51b3008 	ldr	r3, [fp, #-8]
     3cc:	e51b2010 	ldr	r2, [fp, #-16]
     3d0:	e0823003 	add	r3, r2, r3
     3d4:	e5d33000 	ldrb	r3, [r3]
     3d8:	e3530000 	cmp	r3, #0
     3dc:	1afffff6 	bne	3bc <strlen+0x1c>
     3e0:	e51b3008 	ldr	r3, [fp, #-8]
     3e4:	e1a00003 	mov	r0, r3
     3e8:	e28bd000 	add	sp, fp, #0
     3ec:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     3f0:	e12fff1e 	bx	lr

000003f4 <memmove>:
     3f4:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     3f8:	e28db000 	add	fp, sp, #0
     3fc:	e24dd01c 	sub	sp, sp, #28
     400:	e50b0010 	str	r0, [fp, #-16]
     404:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     408:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     40c:	e51b3010 	ldr	r3, [fp, #-16]
     410:	e50b3008 	str	r3, [fp, #-8]
     414:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     418:	e50b300c 	str	r3, [fp, #-12]
     41c:	e51b200c 	ldr	r2, [fp, #-12]
     420:	e51b3008 	ldr	r3, [fp, #-8]
     424:	e1520003 	cmp	r2, r3
     428:	2a000020 	bcs	4b0 <memmove+0xbc>
     42c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     430:	e51b200c 	ldr	r2, [fp, #-12]
     434:	e0823003 	add	r3, r2, r3
     438:	e50b300c 	str	r3, [fp, #-12]
     43c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     440:	e51b2008 	ldr	r2, [fp, #-8]
     444:	e0823003 	add	r3, r2, r3
     448:	e50b3008 	str	r3, [fp, #-8]
     44c:	ea000009 	b	478 <memmove+0x84>
     450:	e51b300c 	ldr	r3, [fp, #-12]
     454:	e2433001 	sub	r3, r3, #1
     458:	e50b300c 	str	r3, [fp, #-12]
     45c:	e51b3008 	ldr	r3, [fp, #-8]
     460:	e2433001 	sub	r3, r3, #1
     464:	e50b3008 	str	r3, [fp, #-8]
     468:	e51b300c 	ldr	r3, [fp, #-12]
     46c:	e5d32000 	ldrb	r2, [r3]
     470:	e51b3008 	ldr	r3, [fp, #-8]
     474:	e5c32000 	strb	r2, [r3]
     478:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     47c:	e2432001 	sub	r2, r3, #1
     480:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     484:	e3530000 	cmp	r3, #0
     488:	cafffff0 	bgt	450 <memmove+0x5c>
     48c:	ea00000c 	b	4c4 <memmove+0xd0>
     490:	e51b200c 	ldr	r2, [fp, #-12]
     494:	e2823001 	add	r3, r2, #1
     498:	e50b300c 	str	r3, [fp, #-12]
     49c:	e51b3008 	ldr	r3, [fp, #-8]
     4a0:	e2831001 	add	r1, r3, #1
     4a4:	e50b1008 	str	r1, [fp, #-8]
     4a8:	e5d22000 	ldrb	r2, [r2]
     4ac:	e5c32000 	strb	r2, [r3]
     4b0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     4b4:	e2432001 	sub	r2, r3, #1
     4b8:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     4bc:	e3530000 	cmp	r3, #0
     4c0:	cafffff2 	bgt	490 <memmove+0x9c>
     4c4:	e51b3010 	ldr	r3, [fp, #-16]
     4c8:	e1a00003 	mov	r0, r3
     4cc:	e28bd000 	add	sp, fp, #0
     4d0:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     4d4:	e12fff1e 	bx	lr

000004d8 <stat>:
     4d8:	e92d4800 	push	{fp, lr}
     4dc:	e28db004 	add	fp, sp, #4
     4e0:	e24dd010 	sub	sp, sp, #16
     4e4:	e50b0010 	str	r0, [fp, #-16]
     4e8:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     4ec:	e3a01000 	mov	r1, #0
     4f0:	e51b0010 	ldr	r0, [fp, #-16]
     4f4:	eb000060 	bl	67c <open>
     4f8:	e50b0008 	str	r0, [fp, #-8]
     4fc:	e51b3008 	ldr	r3, [fp, #-8]
     500:	e3530000 	cmp	r3, #0
     504:	aa000001 	bge	510 <stat+0x38>
     508:	e3e03000 	mvn	r3, #0
     50c:	ea000006 	b	52c <stat+0x54>
     510:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
     514:	e51b0008 	ldr	r0, [fp, #-8]
     518:	eb000072 	bl	6e8 <fstat>
     51c:	e50b000c 	str	r0, [fp, #-12]
     520:	e51b0008 	ldr	r0, [fp, #-8]
     524:	eb000039 	bl	610 <close>
     528:	e51b300c 	ldr	r3, [fp, #-12]
     52c:	e1a00003 	mov	r0, r3
     530:	e24bd004 	sub	sp, fp, #4
     534:	e8bd8800 	pop	{fp, pc}

00000538 <fork>:
     538:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     53c:	e1a04003 	mov	r4, r3
     540:	e1a03002 	mov	r3, r2
     544:	e1a02001 	mov	r2, r1
     548:	e1a01000 	mov	r1, r0
     54c:	e3a00001 	mov	r0, #1
     550:	ef000000 	svc	0x00000000
     554:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     558:	e12fff1e 	bx	lr

0000055c <exit>:
     55c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     560:	e1a04003 	mov	r4, r3
     564:	e1a03002 	mov	r3, r2
     568:	e1a02001 	mov	r2, r1
     56c:	e1a01000 	mov	r1, r0
     570:	e3a00002 	mov	r0, #2
     574:	ef000000 	svc	0x00000000
     578:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     57c:	e12fff1e 	bx	lr

00000580 <wait>:
     580:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     584:	e1a04003 	mov	r4, r3
     588:	e1a03002 	mov	r3, r2
     58c:	e1a02001 	mov	r2, r1
     590:	e1a01000 	mov	r1, r0
     594:	e3a00003 	mov	r0, #3
     598:	ef000000 	svc	0x00000000
     59c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     5a0:	e12fff1e 	bx	lr

000005a4 <pipe>:
     5a4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     5a8:	e1a04003 	mov	r4, r3
     5ac:	e1a03002 	mov	r3, r2
     5b0:	e1a02001 	mov	r2, r1
     5b4:	e1a01000 	mov	r1, r0
     5b8:	e3a00004 	mov	r0, #4
     5bc:	ef000000 	svc	0x00000000
     5c0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     5c4:	e12fff1e 	bx	lr

000005c8 <read>:
     5c8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     5cc:	e1a04003 	mov	r4, r3
     5d0:	e1a03002 	mov	r3, r2
     5d4:	e1a02001 	mov	r2, r1
     5d8:	e1a01000 	mov	r1, r0
     5dc:	e3a00005 	mov	r0, #5
     5e0:	ef000000 	svc	0x00000000
     5e4:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     5e8:	e12fff1e 	bx	lr

000005ec <write>:
     5ec:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     5f0:	e1a04003 	mov	r4, r3
     5f4:	e1a03002 	mov	r3, r2
     5f8:	e1a02001 	mov	r2, r1
     5fc:	e1a01000 	mov	r1, r0
     600:	e3a00010 	mov	r0, #16
     604:	ef000000 	svc	0x00000000
     608:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     60c:	e12fff1e 	bx	lr

00000610 <close>:
     610:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     614:	e1a04003 	mov	r4, r3
     618:	e1a03002 	mov	r3, r2
     61c:	e1a02001 	mov	r2, r1
     620:	e1a01000 	mov	r1, r0
     624:	e3a00015 	mov	r0, #21
     628:	ef000000 	svc	0x00000000
     62c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     630:	e12fff1e 	bx	lr

00000634 <kill>:
     634:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     638:	e1a04003 	mov	r4, r3
     63c:	e1a03002 	mov	r3, r2
     640:	e1a02001 	mov	r2, r1
     644:	e1a01000 	mov	r1, r0
     648:	e3a00006 	mov	r0, #6
     64c:	ef000000 	svc	0x00000000
     650:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     654:	e12fff1e 	bx	lr

00000658 <exec>:
     658:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     65c:	e1a04003 	mov	r4, r3
     660:	e1a03002 	mov	r3, r2
     664:	e1a02001 	mov	r2, r1
     668:	e1a01000 	mov	r1, r0
     66c:	e3a00007 	mov	r0, #7
     670:	ef000000 	svc	0x00000000
     674:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     678:	e12fff1e 	bx	lr

0000067c <open>:
     67c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     680:	e1a04003 	mov	r4, r3
     684:	e1a03002 	mov	r3, r2
     688:	e1a02001 	mov	r2, r1
     68c:	e1a01000 	mov	r1, r0
     690:	e3a0000f 	mov	r0, #15
     694:	ef000000 	svc	0x00000000
     698:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     69c:	e12fff1e 	bx	lr

000006a0 <mknod>:
     6a0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6a4:	e1a04003 	mov	r4, r3
     6a8:	e1a03002 	mov	r3, r2
     6ac:	e1a02001 	mov	r2, r1
     6b0:	e1a01000 	mov	r1, r0
     6b4:	e3a00011 	mov	r0, #17
     6b8:	ef000000 	svc	0x00000000
     6bc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     6c0:	e12fff1e 	bx	lr

000006c4 <unlink>:
     6c4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6c8:	e1a04003 	mov	r4, r3
     6cc:	e1a03002 	mov	r3, r2
     6d0:	e1a02001 	mov	r2, r1
     6d4:	e1a01000 	mov	r1, r0
     6d8:	e3a00012 	mov	r0, #18
     6dc:	ef000000 	svc	0x00000000
     6e0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     6e4:	e12fff1e 	bx	lr

000006e8 <fstat>:
     6e8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6ec:	e1a04003 	mov	r4, r3
     6f0:	e1a03002 	mov	r3, r2
     6f4:	e1a02001 	mov	r2, r1
     6f8:	e1a01000 	mov	r1, r0
     6fc:	e3a00008 	mov	r0, #8
     700:	ef000000 	svc	0x00000000
     704:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     708:	e12fff1e 	bx	lr

0000070c <link>:
     70c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     710:	e1a04003 	mov	r4, r3
     714:	e1a03002 	mov	r3, r2
     718:	e1a02001 	mov	r2, r1
     71c:	e1a01000 	mov	r1, r0
     720:	e3a00013 	mov	r0, #19
     724:	ef000000 	svc	0x00000000
     728:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     72c:	e12fff1e 	bx	lr

00000730 <mkdir>:
     730:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     734:	e1a04003 	mov	r4, r3
     738:	e1a03002 	mov	r3, r2
     73c:	e1a02001 	mov	r2, r1
     740:	e1a01000 	mov	r1, r0
     744:	e3a00014 	mov	r0, #20
     748:	ef000000 	svc	0x00000000
     74c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     750:	e12fff1e 	bx	lr

00000754 <chdir>:
     754:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     758:	e1a04003 	mov	r4, r3
     75c:	e1a03002 	mov	r3, r2
     760:	e1a02001 	mov	r2, r1
     764:	e1a01000 	mov	r1, r0
     768:	e3a00009 	mov	r0, #9
     76c:	ef000000 	svc	0x00000000
     770:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     774:	e12fff1e 	bx	lr

00000778 <dup>:
     778:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     77c:	e1a04003 	mov	r4, r3
     780:	e1a03002 	mov	r3, r2
     784:	e1a02001 	mov	r2, r1
     788:	e1a01000 	mov	r1, r0
     78c:	e3a0000a 	mov	r0, #10
     790:	ef000000 	svc	0x00000000
     794:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     798:	e12fff1e 	bx	lr

0000079c <getpid>:
     79c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7a0:	e1a04003 	mov	r4, r3
     7a4:	e1a03002 	mov	r3, r2
     7a8:	e1a02001 	mov	r2, r1
     7ac:	e1a01000 	mov	r1, r0
     7b0:	e3a0000b 	mov	r0, #11
     7b4:	ef000000 	svc	0x00000000
     7b8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7bc:	e12fff1e 	bx	lr

000007c0 <sbrk>:
     7c0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7c4:	e1a04003 	mov	r4, r3
     7c8:	e1a03002 	mov	r3, r2
     7cc:	e1a02001 	mov	r2, r1
     7d0:	e1a01000 	mov	r1, r0
     7d4:	e3a0000c 	mov	r0, #12
     7d8:	ef000000 	svc	0x00000000
     7dc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7e0:	e12fff1e 	bx	lr

000007e4 <sleep>:
     7e4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7e8:	e1a04003 	mov	r4, r3
     7ec:	e1a03002 	mov	r3, r2
     7f0:	e1a02001 	mov	r2, r1
     7f4:	e1a01000 	mov	r1, r0
     7f8:	e3a0000d 	mov	r0, #13
     7fc:	ef000000 	svc	0x00000000
     800:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     804:	e12fff1e 	bx	lr

00000808 <uptime>:
     808:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     80c:	e1a04003 	mov	r4, r3
     810:	e1a03002 	mov	r3, r2
     814:	e1a02001 	mov	r2, r1
     818:	e1a01000 	mov	r1, r0
     81c:	e3a0000e 	mov	r0, #14
     820:	ef000000 	svc	0x00000000
     824:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     828:	e12fff1e 	bx	lr

0000082c <ps>:
     82c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     830:	e1a04003 	mov	r4, r3
     834:	e1a03002 	mov	r3, r2
     838:	e1a02001 	mov	r2, r1
     83c:	e1a01000 	mov	r1, r0
     840:	e3a00016 	mov	r0, #22
     844:	ef000000 	svc	0x00000000
     848:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     84c:	e12fff1e 	bx	lr

00000850 <putc>:
     850:	e92d4800 	push	{fp, lr}
     854:	e28db004 	add	fp, sp, #4
     858:	e24dd008 	sub	sp, sp, #8
     85c:	e50b0008 	str	r0, [fp, #-8]
     860:	e1a03001 	mov	r3, r1
     864:	e54b3009 	strb	r3, [fp, #-9]
     868:	e24b3009 	sub	r3, fp, #9
     86c:	e3a02001 	mov	r2, #1
     870:	e1a01003 	mov	r1, r3
     874:	e51b0008 	ldr	r0, [fp, #-8]
     878:	ebffff5b 	bl	5ec <write>
     87c:	e59f3018 	ldr	r3, [pc, #24]	; 89c <putc+0x4c>
     880:	e5933000 	ldr	r3, [r3]
     884:	e2833001 	add	r3, r3, #1
     888:	e59f200c 	ldr	r2, [pc, #12]	; 89c <putc+0x4c>
     88c:	e5823000 	str	r3, [r2]
     890:	e1a00000 	nop			; (mov r0, r0)
     894:	e24bd004 	sub	sp, fp, #4
     898:	e8bd8800 	pop	{fp, pc}
     89c:	000010d4 	.word	0x000010d4

000008a0 <printint>:
     8a0:	e92d4800 	push	{fp, lr}
     8a4:	e28db004 	add	fp, sp, #4
     8a8:	e24dd030 	sub	sp, sp, #48	; 0x30
     8ac:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
     8b0:	e50b102c 	str	r1, [fp, #-44]	; 0xffffffd4
     8b4:	e50b2030 	str	r2, [fp, #-48]	; 0xffffffd0
     8b8:	e50b3034 	str	r3, [fp, #-52]	; 0xffffffcc
     8bc:	e3a03000 	mov	r3, #0
     8c0:	e50b300c 	str	r3, [fp, #-12]
     8c4:	e51b3034 	ldr	r3, [fp, #-52]	; 0xffffffcc
     8c8:	e3530000 	cmp	r3, #0
     8cc:	0a000008 	beq	8f4 <printint+0x54>
     8d0:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     8d4:	e3530000 	cmp	r3, #0
     8d8:	aa000005 	bge	8f4 <printint+0x54>
     8dc:	e3a03001 	mov	r3, #1
     8e0:	e50b300c 	str	r3, [fp, #-12]
     8e4:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     8e8:	e2633000 	rsb	r3, r3, #0
     8ec:	e50b3010 	str	r3, [fp, #-16]
     8f0:	ea000001 	b	8fc <printint+0x5c>
     8f4:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     8f8:	e50b3010 	str	r3, [fp, #-16]
     8fc:	e3a03000 	mov	r3, #0
     900:	e50b3008 	str	r3, [fp, #-8]
     904:	e51b2030 	ldr	r2, [fp, #-48]	; 0xffffffd0
     908:	e51b3010 	ldr	r3, [fp, #-16]
     90c:	e1a01002 	mov	r1, r2
     910:	e1a00003 	mov	r0, r3
     914:	eb0001da 	bl	1084 <__aeabi_uidivmod>
     918:	e1a03001 	mov	r3, r1
     91c:	e1a01003 	mov	r1, r3
     920:	e51b3008 	ldr	r3, [fp, #-8]
     924:	e2832001 	add	r2, r3, #1
     928:	e50b2008 	str	r2, [fp, #-8]
     92c:	e59f20a0 	ldr	r2, [pc, #160]	; 9d4 <printint+0x134>
     930:	e7d22001 	ldrb	r2, [r2, r1]
     934:	e2433004 	sub	r3, r3, #4
     938:	e083300b 	add	r3, r3, fp
     93c:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     940:	e51b3030 	ldr	r3, [fp, #-48]	; 0xffffffd0
     944:	e1a01003 	mov	r1, r3
     948:	e51b0010 	ldr	r0, [fp, #-16]
     94c:	eb00018f 	bl	f90 <__udivsi3>
     950:	e1a03000 	mov	r3, r0
     954:	e50b3010 	str	r3, [fp, #-16]
     958:	e51b3010 	ldr	r3, [fp, #-16]
     95c:	e3530000 	cmp	r3, #0
     960:	1affffe7 	bne	904 <printint+0x64>
     964:	e51b300c 	ldr	r3, [fp, #-12]
     968:	e3530000 	cmp	r3, #0
     96c:	0a00000e 	beq	9ac <printint+0x10c>
     970:	e51b3008 	ldr	r3, [fp, #-8]
     974:	e2832001 	add	r2, r3, #1
     978:	e50b2008 	str	r2, [fp, #-8]
     97c:	e2433004 	sub	r3, r3, #4
     980:	e083300b 	add	r3, r3, fp
     984:	e3a0202d 	mov	r2, #45	; 0x2d
     988:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     98c:	ea000006 	b	9ac <printint+0x10c>
     990:	e24b2020 	sub	r2, fp, #32
     994:	e51b3008 	ldr	r3, [fp, #-8]
     998:	e0823003 	add	r3, r2, r3
     99c:	e5d33000 	ldrb	r3, [r3]
     9a0:	e1a01003 	mov	r1, r3
     9a4:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
     9a8:	ebffffa8 	bl	850 <putc>
     9ac:	e51b3008 	ldr	r3, [fp, #-8]
     9b0:	e2433001 	sub	r3, r3, #1
     9b4:	e50b3008 	str	r3, [fp, #-8]
     9b8:	e51b3008 	ldr	r3, [fp, #-8]
     9bc:	e3530000 	cmp	r3, #0
     9c0:	aafffff2 	bge	990 <printint+0xf0>
     9c4:	e1a00000 	nop			; (mov r0, r0)
     9c8:	e1a00000 	nop			; (mov r0, r0)
     9cc:	e24bd004 	sub	sp, fp, #4
     9d0:	e8bd8800 	pop	{fp, pc}
     9d4:	000010c0 	.word	0x000010c0

000009d8 <printf>:
     9d8:	e92d000e 	push	{r1, r2, r3}
     9dc:	e92d4800 	push	{fp, lr}
     9e0:	e28db004 	add	fp, sp, #4
     9e4:	e24dd024 	sub	sp, sp, #36	; 0x24
     9e8:	e50b0024 	str	r0, [fp, #-36]	; 0xffffffdc
     9ec:	e59f3228 	ldr	r3, [pc, #552]	; c1c <printf+0x244>
     9f0:	e3a02000 	mov	r2, #0
     9f4:	e5832000 	str	r2, [r3]
     9f8:	e3a03000 	mov	r3, #0
     9fc:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     a00:	e28b3008 	add	r3, fp, #8
     a04:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     a08:	e3a03000 	mov	r3, #0
     a0c:	e50b3010 	str	r3, [fp, #-16]
     a10:	ea000074 	b	be8 <printf+0x210>
     a14:	e59b2004 	ldr	r2, [fp, #4]
     a18:	e51b3010 	ldr	r3, [fp, #-16]
     a1c:	e0823003 	add	r3, r2, r3
     a20:	e5d33000 	ldrb	r3, [r3]
     a24:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
     a28:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     a2c:	e3530000 	cmp	r3, #0
     a30:	1a00000b 	bne	a64 <printf+0x8c>
     a34:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     a38:	e3530025 	cmp	r3, #37	; 0x25
     a3c:	1a000002 	bne	a4c <printf+0x74>
     a40:	e3a03025 	mov	r3, #37	; 0x25
     a44:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     a48:	ea000063 	b	bdc <printf+0x204>
     a4c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     a50:	e6ef3073 	uxtb	r3, r3
     a54:	e1a01003 	mov	r1, r3
     a58:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     a5c:	ebffff7b 	bl	850 <putc>
     a60:	ea00005d 	b	bdc <printf+0x204>
     a64:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     a68:	e3530025 	cmp	r3, #37	; 0x25
     a6c:	1a00005a 	bne	bdc <printf+0x204>
     a70:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     a74:	e3530064 	cmp	r3, #100	; 0x64
     a78:	1a00000a 	bne	aa8 <printf+0xd0>
     a7c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     a80:	e5933000 	ldr	r3, [r3]
     a84:	e1a01003 	mov	r1, r3
     a88:	e3a03001 	mov	r3, #1
     a8c:	e3a0200a 	mov	r2, #10
     a90:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     a94:	ebffff81 	bl	8a0 <printint>
     a98:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     a9c:	e2833004 	add	r3, r3, #4
     aa0:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     aa4:	ea00004a 	b	bd4 <printf+0x1fc>
     aa8:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     aac:	e3530078 	cmp	r3, #120	; 0x78
     ab0:	0a000002 	beq	ac0 <printf+0xe8>
     ab4:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     ab8:	e3530070 	cmp	r3, #112	; 0x70
     abc:	1a00000a 	bne	aec <printf+0x114>
     ac0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     ac4:	e5933000 	ldr	r3, [r3]
     ac8:	e1a01003 	mov	r1, r3
     acc:	e3a03000 	mov	r3, #0
     ad0:	e3a02010 	mov	r2, #16
     ad4:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     ad8:	ebffff70 	bl	8a0 <printint>
     adc:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     ae0:	e2833004 	add	r3, r3, #4
     ae4:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     ae8:	ea000039 	b	bd4 <printf+0x1fc>
     aec:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     af0:	e3530073 	cmp	r3, #115	; 0x73
     af4:	1a000018 	bne	b5c <printf+0x184>
     af8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     afc:	e5933000 	ldr	r3, [r3]
     b00:	e50b300c 	str	r3, [fp, #-12]
     b04:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b08:	e2833004 	add	r3, r3, #4
     b0c:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     b10:	e51b300c 	ldr	r3, [fp, #-12]
     b14:	e3530000 	cmp	r3, #0
     b18:	1a00000a 	bne	b48 <printf+0x170>
     b1c:	e59f30fc 	ldr	r3, [pc, #252]	; c20 <printf+0x248>
     b20:	e50b300c 	str	r3, [fp, #-12]
     b24:	ea000007 	b	b48 <printf+0x170>
     b28:	e51b300c 	ldr	r3, [fp, #-12]
     b2c:	e5d33000 	ldrb	r3, [r3]
     b30:	e1a01003 	mov	r1, r3
     b34:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b38:	ebffff44 	bl	850 <putc>
     b3c:	e51b300c 	ldr	r3, [fp, #-12]
     b40:	e2833001 	add	r3, r3, #1
     b44:	e50b300c 	str	r3, [fp, #-12]
     b48:	e51b300c 	ldr	r3, [fp, #-12]
     b4c:	e5d33000 	ldrb	r3, [r3]
     b50:	e3530000 	cmp	r3, #0
     b54:	1afffff3 	bne	b28 <printf+0x150>
     b58:	ea00001d 	b	bd4 <printf+0x1fc>
     b5c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b60:	e3530063 	cmp	r3, #99	; 0x63
     b64:	1a000009 	bne	b90 <printf+0x1b8>
     b68:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b6c:	e5933000 	ldr	r3, [r3]
     b70:	e6ef3073 	uxtb	r3, r3
     b74:	e1a01003 	mov	r1, r3
     b78:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b7c:	ebffff33 	bl	850 <putc>
     b80:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b84:	e2833004 	add	r3, r3, #4
     b88:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     b8c:	ea000010 	b	bd4 <printf+0x1fc>
     b90:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b94:	e3530025 	cmp	r3, #37	; 0x25
     b98:	1a000005 	bne	bb4 <printf+0x1dc>
     b9c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     ba0:	e6ef3073 	uxtb	r3, r3
     ba4:	e1a01003 	mov	r1, r3
     ba8:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     bac:	ebffff27 	bl	850 <putc>
     bb0:	ea000007 	b	bd4 <printf+0x1fc>
     bb4:	e3a01025 	mov	r1, #37	; 0x25
     bb8:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     bbc:	ebffff23 	bl	850 <putc>
     bc0:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     bc4:	e6ef3073 	uxtb	r3, r3
     bc8:	e1a01003 	mov	r1, r3
     bcc:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     bd0:	ebffff1e 	bl	850 <putc>
     bd4:	e3a03000 	mov	r3, #0
     bd8:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     bdc:	e51b3010 	ldr	r3, [fp, #-16]
     be0:	e2833001 	add	r3, r3, #1
     be4:	e50b3010 	str	r3, [fp, #-16]
     be8:	e59b2004 	ldr	r2, [fp, #4]
     bec:	e51b3010 	ldr	r3, [fp, #-16]
     bf0:	e0823003 	add	r3, r2, r3
     bf4:	e5d33000 	ldrb	r3, [r3]
     bf8:	e3530000 	cmp	r3, #0
     bfc:	1affff84 	bne	a14 <printf+0x3c>
     c00:	e59f3014 	ldr	r3, [pc, #20]	; c1c <printf+0x244>
     c04:	e5933000 	ldr	r3, [r3]
     c08:	e1a00003 	mov	r0, r3
     c0c:	e24bd004 	sub	sp, fp, #4
     c10:	e8bd4800 	pop	{fp, lr}
     c14:	e28dd00c 	add	sp, sp, #12
     c18:	e12fff1e 	bx	lr
     c1c:	000010d4 	.word	0x000010d4
     c20:	000010b8 	.word	0x000010b8

00000c24 <free>:
     c24:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     c28:	e28db000 	add	fp, sp, #0
     c2c:	e24dd014 	sub	sp, sp, #20
     c30:	e50b0010 	str	r0, [fp, #-16]
     c34:	e51b3010 	ldr	r3, [fp, #-16]
     c38:	e2433008 	sub	r3, r3, #8
     c3c:	e50b300c 	str	r3, [fp, #-12]
     c40:	e59f3154 	ldr	r3, [pc, #340]	; d9c <free+0x178>
     c44:	e5933000 	ldr	r3, [r3]
     c48:	e50b3008 	str	r3, [fp, #-8]
     c4c:	ea000010 	b	c94 <free+0x70>
     c50:	e51b3008 	ldr	r3, [fp, #-8]
     c54:	e5933000 	ldr	r3, [r3]
     c58:	e51b2008 	ldr	r2, [fp, #-8]
     c5c:	e1520003 	cmp	r2, r3
     c60:	3a000008 	bcc	c88 <free+0x64>
     c64:	e51b200c 	ldr	r2, [fp, #-12]
     c68:	e51b3008 	ldr	r3, [fp, #-8]
     c6c:	e1520003 	cmp	r2, r3
     c70:	8a000010 	bhi	cb8 <free+0x94>
     c74:	e51b3008 	ldr	r3, [fp, #-8]
     c78:	e5933000 	ldr	r3, [r3]
     c7c:	e51b200c 	ldr	r2, [fp, #-12]
     c80:	e1520003 	cmp	r2, r3
     c84:	3a00000b 	bcc	cb8 <free+0x94>
     c88:	e51b3008 	ldr	r3, [fp, #-8]
     c8c:	e5933000 	ldr	r3, [r3]
     c90:	e50b3008 	str	r3, [fp, #-8]
     c94:	e51b200c 	ldr	r2, [fp, #-12]
     c98:	e51b3008 	ldr	r3, [fp, #-8]
     c9c:	e1520003 	cmp	r2, r3
     ca0:	9affffea 	bls	c50 <free+0x2c>
     ca4:	e51b3008 	ldr	r3, [fp, #-8]
     ca8:	e5933000 	ldr	r3, [r3]
     cac:	e51b200c 	ldr	r2, [fp, #-12]
     cb0:	e1520003 	cmp	r2, r3
     cb4:	2affffe5 	bcs	c50 <free+0x2c>
     cb8:	e51b300c 	ldr	r3, [fp, #-12]
     cbc:	e5933004 	ldr	r3, [r3, #4]
     cc0:	e1a03183 	lsl	r3, r3, #3
     cc4:	e51b200c 	ldr	r2, [fp, #-12]
     cc8:	e0822003 	add	r2, r2, r3
     ccc:	e51b3008 	ldr	r3, [fp, #-8]
     cd0:	e5933000 	ldr	r3, [r3]
     cd4:	e1520003 	cmp	r2, r3
     cd8:	1a00000d 	bne	d14 <free+0xf0>
     cdc:	e51b300c 	ldr	r3, [fp, #-12]
     ce0:	e5932004 	ldr	r2, [r3, #4]
     ce4:	e51b3008 	ldr	r3, [fp, #-8]
     ce8:	e5933000 	ldr	r3, [r3]
     cec:	e5933004 	ldr	r3, [r3, #4]
     cf0:	e0822003 	add	r2, r2, r3
     cf4:	e51b300c 	ldr	r3, [fp, #-12]
     cf8:	e5832004 	str	r2, [r3, #4]
     cfc:	e51b3008 	ldr	r3, [fp, #-8]
     d00:	e5933000 	ldr	r3, [r3]
     d04:	e5932000 	ldr	r2, [r3]
     d08:	e51b300c 	ldr	r3, [fp, #-12]
     d0c:	e5832000 	str	r2, [r3]
     d10:	ea000003 	b	d24 <free+0x100>
     d14:	e51b3008 	ldr	r3, [fp, #-8]
     d18:	e5932000 	ldr	r2, [r3]
     d1c:	e51b300c 	ldr	r3, [fp, #-12]
     d20:	e5832000 	str	r2, [r3]
     d24:	e51b3008 	ldr	r3, [fp, #-8]
     d28:	e5933004 	ldr	r3, [r3, #4]
     d2c:	e1a03183 	lsl	r3, r3, #3
     d30:	e51b2008 	ldr	r2, [fp, #-8]
     d34:	e0823003 	add	r3, r2, r3
     d38:	e51b200c 	ldr	r2, [fp, #-12]
     d3c:	e1520003 	cmp	r2, r3
     d40:	1a00000b 	bne	d74 <free+0x150>
     d44:	e51b3008 	ldr	r3, [fp, #-8]
     d48:	e5932004 	ldr	r2, [r3, #4]
     d4c:	e51b300c 	ldr	r3, [fp, #-12]
     d50:	e5933004 	ldr	r3, [r3, #4]
     d54:	e0822003 	add	r2, r2, r3
     d58:	e51b3008 	ldr	r3, [fp, #-8]
     d5c:	e5832004 	str	r2, [r3, #4]
     d60:	e51b300c 	ldr	r3, [fp, #-12]
     d64:	e5932000 	ldr	r2, [r3]
     d68:	e51b3008 	ldr	r3, [fp, #-8]
     d6c:	e5832000 	str	r2, [r3]
     d70:	ea000002 	b	d80 <free+0x15c>
     d74:	e51b3008 	ldr	r3, [fp, #-8]
     d78:	e51b200c 	ldr	r2, [fp, #-12]
     d7c:	e5832000 	str	r2, [r3]
     d80:	e59f2014 	ldr	r2, [pc, #20]	; d9c <free+0x178>
     d84:	e51b3008 	ldr	r3, [fp, #-8]
     d88:	e5823000 	str	r3, [r2]
     d8c:	e1a00000 	nop			; (mov r0, r0)
     d90:	e28bd000 	add	sp, fp, #0
     d94:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     d98:	e12fff1e 	bx	lr
     d9c:	000010e0 	.word	0x000010e0

00000da0 <morecore>:
     da0:	e92d4800 	push	{fp, lr}
     da4:	e28db004 	add	fp, sp, #4
     da8:	e24dd010 	sub	sp, sp, #16
     dac:	e50b0010 	str	r0, [fp, #-16]
     db0:	e51b3010 	ldr	r3, [fp, #-16]
     db4:	e3530a01 	cmp	r3, #4096	; 0x1000
     db8:	2a000001 	bcs	dc4 <morecore+0x24>
     dbc:	e3a03a01 	mov	r3, #4096	; 0x1000
     dc0:	e50b3010 	str	r3, [fp, #-16]
     dc4:	e51b3010 	ldr	r3, [fp, #-16]
     dc8:	e1a03183 	lsl	r3, r3, #3
     dcc:	e1a00003 	mov	r0, r3
     dd0:	ebfffe7a 	bl	7c0 <sbrk>
     dd4:	e50b0008 	str	r0, [fp, #-8]
     dd8:	e51b3008 	ldr	r3, [fp, #-8]
     ddc:	e3730001 	cmn	r3, #1
     de0:	1a000001 	bne	dec <morecore+0x4c>
     de4:	e3a03000 	mov	r3, #0
     de8:	ea00000a 	b	e18 <morecore+0x78>
     dec:	e51b3008 	ldr	r3, [fp, #-8]
     df0:	e50b300c 	str	r3, [fp, #-12]
     df4:	e51b300c 	ldr	r3, [fp, #-12]
     df8:	e51b2010 	ldr	r2, [fp, #-16]
     dfc:	e5832004 	str	r2, [r3, #4]
     e00:	e51b300c 	ldr	r3, [fp, #-12]
     e04:	e2833008 	add	r3, r3, #8
     e08:	e1a00003 	mov	r0, r3
     e0c:	ebffff84 	bl	c24 <free>
     e10:	e59f300c 	ldr	r3, [pc, #12]	; e24 <morecore+0x84>
     e14:	e5933000 	ldr	r3, [r3]
     e18:	e1a00003 	mov	r0, r3
     e1c:	e24bd004 	sub	sp, fp, #4
     e20:	e8bd8800 	pop	{fp, pc}
     e24:	000010e0 	.word	0x000010e0

00000e28 <malloc>:
     e28:	e92d4800 	push	{fp, lr}
     e2c:	e28db004 	add	fp, sp, #4
     e30:	e24dd018 	sub	sp, sp, #24
     e34:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
     e38:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     e3c:	e2833007 	add	r3, r3, #7
     e40:	e1a031a3 	lsr	r3, r3, #3
     e44:	e2833001 	add	r3, r3, #1
     e48:	e50b3010 	str	r3, [fp, #-16]
     e4c:	e59f3134 	ldr	r3, [pc, #308]	; f88 <malloc+0x160>
     e50:	e5933000 	ldr	r3, [r3]
     e54:	e50b300c 	str	r3, [fp, #-12]
     e58:	e51b300c 	ldr	r3, [fp, #-12]
     e5c:	e3530000 	cmp	r3, #0
     e60:	1a00000b 	bne	e94 <malloc+0x6c>
     e64:	e59f3120 	ldr	r3, [pc, #288]	; f8c <malloc+0x164>
     e68:	e50b300c 	str	r3, [fp, #-12]
     e6c:	e59f2114 	ldr	r2, [pc, #276]	; f88 <malloc+0x160>
     e70:	e51b300c 	ldr	r3, [fp, #-12]
     e74:	e5823000 	str	r3, [r2]
     e78:	e59f3108 	ldr	r3, [pc, #264]	; f88 <malloc+0x160>
     e7c:	e5933000 	ldr	r3, [r3]
     e80:	e59f2104 	ldr	r2, [pc, #260]	; f8c <malloc+0x164>
     e84:	e5823000 	str	r3, [r2]
     e88:	e59f30fc 	ldr	r3, [pc, #252]	; f8c <malloc+0x164>
     e8c:	e3a02000 	mov	r2, #0
     e90:	e5832004 	str	r2, [r3, #4]
     e94:	e51b300c 	ldr	r3, [fp, #-12]
     e98:	e5933000 	ldr	r3, [r3]
     e9c:	e50b3008 	str	r3, [fp, #-8]
     ea0:	e51b3008 	ldr	r3, [fp, #-8]
     ea4:	e5933004 	ldr	r3, [r3, #4]
     ea8:	e51b2010 	ldr	r2, [fp, #-16]
     eac:	e1520003 	cmp	r2, r3
     eb0:	8a00001e 	bhi	f30 <malloc+0x108>
     eb4:	e51b3008 	ldr	r3, [fp, #-8]
     eb8:	e5933004 	ldr	r3, [r3, #4]
     ebc:	e51b2010 	ldr	r2, [fp, #-16]
     ec0:	e1520003 	cmp	r2, r3
     ec4:	1a000004 	bne	edc <malloc+0xb4>
     ec8:	e51b3008 	ldr	r3, [fp, #-8]
     ecc:	e5932000 	ldr	r2, [r3]
     ed0:	e51b300c 	ldr	r3, [fp, #-12]
     ed4:	e5832000 	str	r2, [r3]
     ed8:	ea00000e 	b	f18 <malloc+0xf0>
     edc:	e51b3008 	ldr	r3, [fp, #-8]
     ee0:	e5932004 	ldr	r2, [r3, #4]
     ee4:	e51b3010 	ldr	r3, [fp, #-16]
     ee8:	e0422003 	sub	r2, r2, r3
     eec:	e51b3008 	ldr	r3, [fp, #-8]
     ef0:	e5832004 	str	r2, [r3, #4]
     ef4:	e51b3008 	ldr	r3, [fp, #-8]
     ef8:	e5933004 	ldr	r3, [r3, #4]
     efc:	e1a03183 	lsl	r3, r3, #3
     f00:	e51b2008 	ldr	r2, [fp, #-8]
     f04:	e0823003 	add	r3, r2, r3
     f08:	e50b3008 	str	r3, [fp, #-8]
     f0c:	e51b3008 	ldr	r3, [fp, #-8]
     f10:	e51b2010 	ldr	r2, [fp, #-16]
     f14:	e5832004 	str	r2, [r3, #4]
     f18:	e59f2068 	ldr	r2, [pc, #104]	; f88 <malloc+0x160>
     f1c:	e51b300c 	ldr	r3, [fp, #-12]
     f20:	e5823000 	str	r3, [r2]
     f24:	e51b3008 	ldr	r3, [fp, #-8]
     f28:	e2833008 	add	r3, r3, #8
     f2c:	ea000012 	b	f7c <malloc+0x154>
     f30:	e59f3050 	ldr	r3, [pc, #80]	; f88 <malloc+0x160>
     f34:	e5933000 	ldr	r3, [r3]
     f38:	e51b2008 	ldr	r2, [fp, #-8]
     f3c:	e1520003 	cmp	r2, r3
     f40:	1a000007 	bne	f64 <malloc+0x13c>
     f44:	e51b0010 	ldr	r0, [fp, #-16]
     f48:	ebffff94 	bl	da0 <morecore>
     f4c:	e50b0008 	str	r0, [fp, #-8]
     f50:	e51b3008 	ldr	r3, [fp, #-8]
     f54:	e3530000 	cmp	r3, #0
     f58:	1a000001 	bne	f64 <malloc+0x13c>
     f5c:	e3a03000 	mov	r3, #0
     f60:	ea000005 	b	f7c <malloc+0x154>
     f64:	e51b3008 	ldr	r3, [fp, #-8]
     f68:	e50b300c 	str	r3, [fp, #-12]
     f6c:	e51b3008 	ldr	r3, [fp, #-8]
     f70:	e5933000 	ldr	r3, [r3]
     f74:	e50b3008 	str	r3, [fp, #-8]
     f78:	eaffffc8 	b	ea0 <malloc+0x78>
     f7c:	e1a00003 	mov	r0, r3
     f80:	e24bd004 	sub	sp, fp, #4
     f84:	e8bd8800 	pop	{fp, pc}
     f88:	000010e0 	.word	0x000010e0
     f8c:	000010d8 	.word	0x000010d8

00000f90 <__udivsi3>:
     f90:	e2512001 	subs	r2, r1, #1
     f94:	012fff1e 	bxeq	lr
     f98:	3a000036 	bcc	1078 <__udivsi3+0xe8>
     f9c:	e1500001 	cmp	r0, r1
     fa0:	9a000022 	bls	1030 <__udivsi3+0xa0>
     fa4:	e1110002 	tst	r1, r2
     fa8:	0a000023 	beq	103c <__udivsi3+0xac>
     fac:	e311020e 	tst	r1, #-536870912	; 0xe0000000
     fb0:	01a01181 	lsleq	r1, r1, #3
     fb4:	03a03008 	moveq	r3, #8
     fb8:	13a03001 	movne	r3, #1
     fbc:	e3510201 	cmp	r1, #268435456	; 0x10000000
     fc0:	31510000 	cmpcc	r1, r0
     fc4:	31a01201 	lslcc	r1, r1, #4
     fc8:	31a03203 	lslcc	r3, r3, #4
     fcc:	3afffffa 	bcc	fbc <__udivsi3+0x2c>
     fd0:	e3510102 	cmp	r1, #-2147483648	; 0x80000000
     fd4:	31510000 	cmpcc	r1, r0
     fd8:	31a01081 	lslcc	r1, r1, #1
     fdc:	31a03083 	lslcc	r3, r3, #1
     fe0:	3afffffa 	bcc	fd0 <__udivsi3+0x40>
     fe4:	e3a02000 	mov	r2, #0
     fe8:	e1500001 	cmp	r0, r1
     fec:	20400001 	subcs	r0, r0, r1
     ff0:	21822003 	orrcs	r2, r2, r3
     ff4:	e15000a1 	cmp	r0, r1, lsr #1
     ff8:	204000a1 	subcs	r0, r0, r1, lsr #1
     ffc:	218220a3 	orrcs	r2, r2, r3, lsr #1
    1000:	e1500121 	cmp	r0, r1, lsr #2
    1004:	20400121 	subcs	r0, r0, r1, lsr #2
    1008:	21822123 	orrcs	r2, r2, r3, lsr #2
    100c:	e15001a1 	cmp	r0, r1, lsr #3
    1010:	204001a1 	subcs	r0, r0, r1, lsr #3
    1014:	218221a3 	orrcs	r2, r2, r3, lsr #3
    1018:	e3500000 	cmp	r0, #0
    101c:	11b03223 	lsrsne	r3, r3, #4
    1020:	11a01221 	lsrne	r1, r1, #4
    1024:	1affffef 	bne	fe8 <__udivsi3+0x58>
    1028:	e1a00002 	mov	r0, r2
    102c:	e12fff1e 	bx	lr
    1030:	03a00001 	moveq	r0, #1
    1034:	13a00000 	movne	r0, #0
    1038:	e12fff1e 	bx	lr
    103c:	e3510801 	cmp	r1, #65536	; 0x10000
    1040:	21a01821 	lsrcs	r1, r1, #16
    1044:	23a02010 	movcs	r2, #16
    1048:	33a02000 	movcc	r2, #0
    104c:	e3510c01 	cmp	r1, #256	; 0x100
    1050:	21a01421 	lsrcs	r1, r1, #8
    1054:	22822008 	addcs	r2, r2, #8
    1058:	e3510010 	cmp	r1, #16
    105c:	21a01221 	lsrcs	r1, r1, #4
    1060:	22822004 	addcs	r2, r2, #4
    1064:	e3510004 	cmp	r1, #4
    1068:	82822003 	addhi	r2, r2, #3
    106c:	908220a1 	addls	r2, r2, r1, lsr #1
    1070:	e1a00230 	lsr	r0, r0, r2
    1074:	e12fff1e 	bx	lr
    1078:	e3500000 	cmp	r0, #0
    107c:	13e00000 	mvnne	r0, #0
    1080:	ea000007 	b	10a4 <__aeabi_idiv0>

00001084 <__aeabi_uidivmod>:
    1084:	e3510000 	cmp	r1, #0
    1088:	0afffffa 	beq	1078 <__udivsi3+0xe8>
    108c:	e92d4003 	push	{r0, r1, lr}
    1090:	ebffffbe 	bl	f90 <__udivsi3>
    1094:	e8bd4006 	pop	{r1, r2, lr}
    1098:	e0030092 	mul	r3, r2, r0
    109c:	e0411003 	sub	r1, r1, r3
    10a0:	e12fff1e 	bx	lr

000010a4 <__aeabi_idiv0>:
    10a4:	e12fff1e 	bx	lr
