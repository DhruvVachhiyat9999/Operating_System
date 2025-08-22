
_pause:     file format elf32-littlearm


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
      20:	e59f1070 	ldr	r1, [pc, #112]	; 98 <main+0x98>
      24:	e3a00002 	mov	r0, #2
      28:	eb00026e 	bl	9e8 <printf>
      2c:	eb00014e 	bl	56c <exit>
      30:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
      34:	e2833004 	add	r3, r3, #4
      38:	e5933000 	ldr	r3, [r3]
      3c:	e1a00003 	mov	r0, r3
      40:	eb00009f 	bl	2c4 <atoi>
      44:	e50b0008 	str	r0, [fp, #-8]
      48:	e51b3008 	ldr	r3, [fp, #-8]
      4c:	e3530000 	cmp	r3, #0
      50:	aa000007 	bge	74 <main+0x74>
      54:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
      58:	e2833004 	add	r3, r3, #4
      5c:	e5933000 	ldr	r3, [r3]
      60:	e1a02003 	mov	r2, r3
      64:	e59f1030 	ldr	r1, [pc, #48]	; 9c <main+0x9c>
      68:	e3a00002 	mov	r0, #2
      6c:	eb00025d 	bl	9e8 <printf>
      70:	eb00013d 	bl	56c <exit>
      74:	e51b2008 	ldr	r2, [fp, #-8]
      78:	e1a03002 	mov	r3, r2
      7c:	e1a03103 	lsl	r3, r3, #2
      80:	e0833002 	add	r3, r3, r2
      84:	e1a03083 	lsl	r3, r3, #1
      88:	e50b300c 	str	r3, [fp, #-12]
      8c:	e51b000c 	ldr	r0, [fp, #-12]
      90:	eb0001d7 	bl	7f4 <sleep>
      94:	eb000134 	bl	56c <exit>
      98:	000010b8 	.word	0x000010b8
      9c:	000010ec 	.word	0x000010ec

000000a0 <strcpy>:
      a0:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
      a4:	e28db000 	add	fp, sp, #0
      a8:	e24dd014 	sub	sp, sp, #20
      ac:	e50b0010 	str	r0, [fp, #-16]
      b0:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
      b4:	e51b3010 	ldr	r3, [fp, #-16]
      b8:	e50b3008 	str	r3, [fp, #-8]
      bc:	e1a00000 	nop			; (mov r0, r0)
      c0:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
      c4:	e2823001 	add	r3, r2, #1
      c8:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
      cc:	e51b3010 	ldr	r3, [fp, #-16]
      d0:	e2831001 	add	r1, r3, #1
      d4:	e50b1010 	str	r1, [fp, #-16]
      d8:	e5d22000 	ldrb	r2, [r2]
      dc:	e5c32000 	strb	r2, [r3]
      e0:	e5d33000 	ldrb	r3, [r3]
      e4:	e3530000 	cmp	r3, #0
      e8:	1afffff4 	bne	c0 <strcpy+0x20>
      ec:	e51b3008 	ldr	r3, [fp, #-8]
      f0:	e1a00003 	mov	r0, r3
      f4:	e28bd000 	add	sp, fp, #0
      f8:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
      fc:	e12fff1e 	bx	lr

00000100 <strcmp>:
     100:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     104:	e28db000 	add	fp, sp, #0
     108:	e24dd00c 	sub	sp, sp, #12
     10c:	e50b0008 	str	r0, [fp, #-8]
     110:	e50b100c 	str	r1, [fp, #-12]
     114:	ea000005 	b	130 <strcmp+0x30>
     118:	e51b3008 	ldr	r3, [fp, #-8]
     11c:	e2833001 	add	r3, r3, #1
     120:	e50b3008 	str	r3, [fp, #-8]
     124:	e51b300c 	ldr	r3, [fp, #-12]
     128:	e2833001 	add	r3, r3, #1
     12c:	e50b300c 	str	r3, [fp, #-12]
     130:	e51b3008 	ldr	r3, [fp, #-8]
     134:	e5d33000 	ldrb	r3, [r3]
     138:	e3530000 	cmp	r3, #0
     13c:	0a000005 	beq	158 <strcmp+0x58>
     140:	e51b3008 	ldr	r3, [fp, #-8]
     144:	e5d32000 	ldrb	r2, [r3]
     148:	e51b300c 	ldr	r3, [fp, #-12]
     14c:	e5d33000 	ldrb	r3, [r3]
     150:	e1520003 	cmp	r2, r3
     154:	0affffef 	beq	118 <strcmp+0x18>
     158:	e51b3008 	ldr	r3, [fp, #-8]
     15c:	e5d33000 	ldrb	r3, [r3]
     160:	e1a02003 	mov	r2, r3
     164:	e51b300c 	ldr	r3, [fp, #-12]
     168:	e5d33000 	ldrb	r3, [r3]
     16c:	e0423003 	sub	r3, r2, r3
     170:	e1a00003 	mov	r0, r3
     174:	e28bd000 	add	sp, fp, #0
     178:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     17c:	e12fff1e 	bx	lr

00000180 <strncpy>:
     180:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     184:	e28db000 	add	fp, sp, #0
     188:	e24dd01c 	sub	sp, sp, #28
     18c:	e50b0010 	str	r0, [fp, #-16]
     190:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     194:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     198:	e51b3010 	ldr	r3, [fp, #-16]
     19c:	e50b3008 	str	r3, [fp, #-8]
     1a0:	e1a00000 	nop			; (mov r0, r0)
     1a4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     1a8:	e2432001 	sub	r2, r3, #1
     1ac:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     1b0:	e3530000 	cmp	r3, #0
     1b4:	da00000a 	ble	1e4 <strncpy+0x64>
     1b8:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     1bc:	e2823001 	add	r3, r2, #1
     1c0:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     1c4:	e51b3010 	ldr	r3, [fp, #-16]
     1c8:	e2831001 	add	r1, r3, #1
     1cc:	e50b1010 	str	r1, [fp, #-16]
     1d0:	e5d22000 	ldrb	r2, [r2]
     1d4:	e5c32000 	strb	r2, [r3]
     1d8:	e5d33000 	ldrb	r3, [r3]
     1dc:	e3530000 	cmp	r3, #0
     1e0:	1affffef 	bne	1a4 <strncpy+0x24>
     1e4:	e51b3008 	ldr	r3, [fp, #-8]
     1e8:	e1a00003 	mov	r0, r3
     1ec:	e28bd000 	add	sp, fp, #0
     1f0:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     1f4:	e12fff1e 	bx	lr

000001f8 <memset>:
     1f8:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     1fc:	e28db000 	add	fp, sp, #0
     200:	e24dd01c 	sub	sp, sp, #28
     204:	e50b0010 	str	r0, [fp, #-16]
     208:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     20c:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     210:	e51b3010 	ldr	r3, [fp, #-16]
     214:	e50b3008 	str	r3, [fp, #-8]
     218:	ea000005 	b	234 <memset+0x3c>
     21c:	e51b3008 	ldr	r3, [fp, #-8]
     220:	e2832001 	add	r2, r3, #1
     224:	e50b2008 	str	r2, [fp, #-8]
     228:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     22c:	e6ef2072 	uxtb	r2, r2
     230:	e5c32000 	strb	r2, [r3]
     234:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     238:	e2432001 	sub	r2, r3, #1
     23c:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     240:	e3530000 	cmp	r3, #0
     244:	1afffff4 	bne	21c <memset+0x24>
     248:	e51b3010 	ldr	r3, [fp, #-16]
     24c:	e1a00003 	mov	r0, r3
     250:	e28bd000 	add	sp, fp, #0
     254:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     258:	e12fff1e 	bx	lr

0000025c <strchr>:
     25c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     260:	e28db000 	add	fp, sp, #0
     264:	e24dd00c 	sub	sp, sp, #12
     268:	e50b0008 	str	r0, [fp, #-8]
     26c:	e1a03001 	mov	r3, r1
     270:	e54b3009 	strb	r3, [fp, #-9]
     274:	ea000009 	b	2a0 <strchr+0x44>
     278:	e51b3008 	ldr	r3, [fp, #-8]
     27c:	e5d33000 	ldrb	r3, [r3]
     280:	e55b2009 	ldrb	r2, [fp, #-9]
     284:	e1520003 	cmp	r2, r3
     288:	1a000001 	bne	294 <strchr+0x38>
     28c:	e51b3008 	ldr	r3, [fp, #-8]
     290:	ea000007 	b	2b4 <strchr+0x58>
     294:	e51b3008 	ldr	r3, [fp, #-8]
     298:	e2833001 	add	r3, r3, #1
     29c:	e50b3008 	str	r3, [fp, #-8]
     2a0:	e51b3008 	ldr	r3, [fp, #-8]
     2a4:	e5d33000 	ldrb	r3, [r3]
     2a8:	e3530000 	cmp	r3, #0
     2ac:	1afffff1 	bne	278 <strchr+0x1c>
     2b0:	e3a03000 	mov	r3, #0
     2b4:	e1a00003 	mov	r0, r3
     2b8:	e28bd000 	add	sp, fp, #0
     2bc:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     2c0:	e12fff1e 	bx	lr

000002c4 <atoi>:
     2c4:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     2c8:	e28db000 	add	fp, sp, #0
     2cc:	e24dd014 	sub	sp, sp, #20
     2d0:	e50b0010 	str	r0, [fp, #-16]
     2d4:	e3a03000 	mov	r3, #0
     2d8:	e50b3008 	str	r3, [fp, #-8]
     2dc:	e3a03001 	mov	r3, #1
     2e0:	e50b300c 	str	r3, [fp, #-12]
     2e4:	ea000002 	b	2f4 <atoi+0x30>
     2e8:	e51b3010 	ldr	r3, [fp, #-16]
     2ec:	e2833001 	add	r3, r3, #1
     2f0:	e50b3010 	str	r3, [fp, #-16]
     2f4:	e51b3010 	ldr	r3, [fp, #-16]
     2f8:	e5d33000 	ldrb	r3, [r3]
     2fc:	e3530020 	cmp	r3, #32
     300:	0afffff8 	beq	2e8 <atoi+0x24>
     304:	e51b3010 	ldr	r3, [fp, #-16]
     308:	e5d33000 	ldrb	r3, [r3]
     30c:	e3530009 	cmp	r3, #9
     310:	0afffff4 	beq	2e8 <atoi+0x24>
     314:	e51b3010 	ldr	r3, [fp, #-16]
     318:	e5d33000 	ldrb	r3, [r3]
     31c:	e353002d 	cmp	r3, #45	; 0x2d
     320:	1a000013 	bne	374 <atoi+0xb0>
     324:	e3e03000 	mvn	r3, #0
     328:	e50b300c 	str	r3, [fp, #-12]
     32c:	e51b3010 	ldr	r3, [fp, #-16]
     330:	e2833001 	add	r3, r3, #1
     334:	e50b3010 	str	r3, [fp, #-16]
     338:	ea00000d 	b	374 <atoi+0xb0>
     33c:	e51b2008 	ldr	r2, [fp, #-8]
     340:	e1a03002 	mov	r3, r2
     344:	e1a03103 	lsl	r3, r3, #2
     348:	e0833002 	add	r3, r3, r2
     34c:	e1a03083 	lsl	r3, r3, #1
     350:	e1a02003 	mov	r2, r3
     354:	e51b3010 	ldr	r3, [fp, #-16]
     358:	e5d33000 	ldrb	r3, [r3]
     35c:	e2433030 	sub	r3, r3, #48	; 0x30
     360:	e0823003 	add	r3, r2, r3
     364:	e50b3008 	str	r3, [fp, #-8]
     368:	e51b3010 	ldr	r3, [fp, #-16]
     36c:	e2833001 	add	r3, r3, #1
     370:	e50b3010 	str	r3, [fp, #-16]
     374:	e51b3010 	ldr	r3, [fp, #-16]
     378:	e5d33000 	ldrb	r3, [r3]
     37c:	e353002f 	cmp	r3, #47	; 0x2f
     380:	9a000003 	bls	394 <atoi+0xd0>
     384:	e51b3010 	ldr	r3, [fp, #-16]
     388:	e5d33000 	ldrb	r3, [r3]
     38c:	e3530039 	cmp	r3, #57	; 0x39
     390:	9affffe9 	bls	33c <atoi+0x78>
     394:	e51b300c 	ldr	r3, [fp, #-12]
     398:	e51b2008 	ldr	r2, [fp, #-8]
     39c:	e0030392 	mul	r3, r2, r3
     3a0:	e1a00003 	mov	r0, r3
     3a4:	e28bd000 	add	sp, fp, #0
     3a8:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     3ac:	e12fff1e 	bx	lr

000003b0 <strlen>:
     3b0:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     3b4:	e28db000 	add	fp, sp, #0
     3b8:	e24dd014 	sub	sp, sp, #20
     3bc:	e50b0010 	str	r0, [fp, #-16]
     3c0:	e3a03000 	mov	r3, #0
     3c4:	e50b3008 	str	r3, [fp, #-8]
     3c8:	ea000002 	b	3d8 <strlen+0x28>
     3cc:	e51b3008 	ldr	r3, [fp, #-8]
     3d0:	e2833001 	add	r3, r3, #1
     3d4:	e50b3008 	str	r3, [fp, #-8]
     3d8:	e51b3008 	ldr	r3, [fp, #-8]
     3dc:	e51b2010 	ldr	r2, [fp, #-16]
     3e0:	e0823003 	add	r3, r2, r3
     3e4:	e5d33000 	ldrb	r3, [r3]
     3e8:	e3530000 	cmp	r3, #0
     3ec:	1afffff6 	bne	3cc <strlen+0x1c>
     3f0:	e51b3008 	ldr	r3, [fp, #-8]
     3f4:	e1a00003 	mov	r0, r3
     3f8:	e28bd000 	add	sp, fp, #0
     3fc:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     400:	e12fff1e 	bx	lr

00000404 <memmove>:
     404:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     408:	e28db000 	add	fp, sp, #0
     40c:	e24dd01c 	sub	sp, sp, #28
     410:	e50b0010 	str	r0, [fp, #-16]
     414:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     418:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     41c:	e51b3010 	ldr	r3, [fp, #-16]
     420:	e50b3008 	str	r3, [fp, #-8]
     424:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     428:	e50b300c 	str	r3, [fp, #-12]
     42c:	e51b200c 	ldr	r2, [fp, #-12]
     430:	e51b3008 	ldr	r3, [fp, #-8]
     434:	e1520003 	cmp	r2, r3
     438:	2a000020 	bcs	4c0 <memmove+0xbc>
     43c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     440:	e51b200c 	ldr	r2, [fp, #-12]
     444:	e0823003 	add	r3, r2, r3
     448:	e50b300c 	str	r3, [fp, #-12]
     44c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     450:	e51b2008 	ldr	r2, [fp, #-8]
     454:	e0823003 	add	r3, r2, r3
     458:	e50b3008 	str	r3, [fp, #-8]
     45c:	ea000009 	b	488 <memmove+0x84>
     460:	e51b300c 	ldr	r3, [fp, #-12]
     464:	e2433001 	sub	r3, r3, #1
     468:	e50b300c 	str	r3, [fp, #-12]
     46c:	e51b3008 	ldr	r3, [fp, #-8]
     470:	e2433001 	sub	r3, r3, #1
     474:	e50b3008 	str	r3, [fp, #-8]
     478:	e51b300c 	ldr	r3, [fp, #-12]
     47c:	e5d32000 	ldrb	r2, [r3]
     480:	e51b3008 	ldr	r3, [fp, #-8]
     484:	e5c32000 	strb	r2, [r3]
     488:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     48c:	e2432001 	sub	r2, r3, #1
     490:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     494:	e3530000 	cmp	r3, #0
     498:	cafffff0 	bgt	460 <memmove+0x5c>
     49c:	ea00000c 	b	4d4 <memmove+0xd0>
     4a0:	e51b200c 	ldr	r2, [fp, #-12]
     4a4:	e2823001 	add	r3, r2, #1
     4a8:	e50b300c 	str	r3, [fp, #-12]
     4ac:	e51b3008 	ldr	r3, [fp, #-8]
     4b0:	e2831001 	add	r1, r3, #1
     4b4:	e50b1008 	str	r1, [fp, #-8]
     4b8:	e5d22000 	ldrb	r2, [r2]
     4bc:	e5c32000 	strb	r2, [r3]
     4c0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     4c4:	e2432001 	sub	r2, r3, #1
     4c8:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     4cc:	e3530000 	cmp	r3, #0
     4d0:	cafffff2 	bgt	4a0 <memmove+0x9c>
     4d4:	e51b3010 	ldr	r3, [fp, #-16]
     4d8:	e1a00003 	mov	r0, r3
     4dc:	e28bd000 	add	sp, fp, #0
     4e0:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     4e4:	e12fff1e 	bx	lr

000004e8 <stat>:
     4e8:	e92d4800 	push	{fp, lr}
     4ec:	e28db004 	add	fp, sp, #4
     4f0:	e24dd010 	sub	sp, sp, #16
     4f4:	e50b0010 	str	r0, [fp, #-16]
     4f8:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     4fc:	e3a01000 	mov	r1, #0
     500:	e51b0010 	ldr	r0, [fp, #-16]
     504:	eb000060 	bl	68c <open>
     508:	e50b0008 	str	r0, [fp, #-8]
     50c:	e51b3008 	ldr	r3, [fp, #-8]
     510:	e3530000 	cmp	r3, #0
     514:	aa000001 	bge	520 <stat+0x38>
     518:	e3e03000 	mvn	r3, #0
     51c:	ea000006 	b	53c <stat+0x54>
     520:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
     524:	e51b0008 	ldr	r0, [fp, #-8]
     528:	eb000072 	bl	6f8 <fstat>
     52c:	e50b000c 	str	r0, [fp, #-12]
     530:	e51b0008 	ldr	r0, [fp, #-8]
     534:	eb000039 	bl	620 <close>
     538:	e51b300c 	ldr	r3, [fp, #-12]
     53c:	e1a00003 	mov	r0, r3
     540:	e24bd004 	sub	sp, fp, #4
     544:	e8bd8800 	pop	{fp, pc}

00000548 <fork>:
     548:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     54c:	e1a04003 	mov	r4, r3
     550:	e1a03002 	mov	r3, r2
     554:	e1a02001 	mov	r2, r1
     558:	e1a01000 	mov	r1, r0
     55c:	e3a00001 	mov	r0, #1
     560:	ef000000 	svc	0x00000000
     564:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     568:	e12fff1e 	bx	lr

0000056c <exit>:
     56c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     570:	e1a04003 	mov	r4, r3
     574:	e1a03002 	mov	r3, r2
     578:	e1a02001 	mov	r2, r1
     57c:	e1a01000 	mov	r1, r0
     580:	e3a00002 	mov	r0, #2
     584:	ef000000 	svc	0x00000000
     588:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     58c:	e12fff1e 	bx	lr

00000590 <wait>:
     590:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     594:	e1a04003 	mov	r4, r3
     598:	e1a03002 	mov	r3, r2
     59c:	e1a02001 	mov	r2, r1
     5a0:	e1a01000 	mov	r1, r0
     5a4:	e3a00003 	mov	r0, #3
     5a8:	ef000000 	svc	0x00000000
     5ac:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     5b0:	e12fff1e 	bx	lr

000005b4 <pipe>:
     5b4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     5b8:	e1a04003 	mov	r4, r3
     5bc:	e1a03002 	mov	r3, r2
     5c0:	e1a02001 	mov	r2, r1
     5c4:	e1a01000 	mov	r1, r0
     5c8:	e3a00004 	mov	r0, #4
     5cc:	ef000000 	svc	0x00000000
     5d0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     5d4:	e12fff1e 	bx	lr

000005d8 <read>:
     5d8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     5dc:	e1a04003 	mov	r4, r3
     5e0:	e1a03002 	mov	r3, r2
     5e4:	e1a02001 	mov	r2, r1
     5e8:	e1a01000 	mov	r1, r0
     5ec:	e3a00005 	mov	r0, #5
     5f0:	ef000000 	svc	0x00000000
     5f4:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     5f8:	e12fff1e 	bx	lr

000005fc <write>:
     5fc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     600:	e1a04003 	mov	r4, r3
     604:	e1a03002 	mov	r3, r2
     608:	e1a02001 	mov	r2, r1
     60c:	e1a01000 	mov	r1, r0
     610:	e3a00010 	mov	r0, #16
     614:	ef000000 	svc	0x00000000
     618:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     61c:	e12fff1e 	bx	lr

00000620 <close>:
     620:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     624:	e1a04003 	mov	r4, r3
     628:	e1a03002 	mov	r3, r2
     62c:	e1a02001 	mov	r2, r1
     630:	e1a01000 	mov	r1, r0
     634:	e3a00015 	mov	r0, #21
     638:	ef000000 	svc	0x00000000
     63c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     640:	e12fff1e 	bx	lr

00000644 <kill>:
     644:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     648:	e1a04003 	mov	r4, r3
     64c:	e1a03002 	mov	r3, r2
     650:	e1a02001 	mov	r2, r1
     654:	e1a01000 	mov	r1, r0
     658:	e3a00006 	mov	r0, #6
     65c:	ef000000 	svc	0x00000000
     660:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     664:	e12fff1e 	bx	lr

00000668 <exec>:
     668:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     66c:	e1a04003 	mov	r4, r3
     670:	e1a03002 	mov	r3, r2
     674:	e1a02001 	mov	r2, r1
     678:	e1a01000 	mov	r1, r0
     67c:	e3a00007 	mov	r0, #7
     680:	ef000000 	svc	0x00000000
     684:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     688:	e12fff1e 	bx	lr

0000068c <open>:
     68c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     690:	e1a04003 	mov	r4, r3
     694:	e1a03002 	mov	r3, r2
     698:	e1a02001 	mov	r2, r1
     69c:	e1a01000 	mov	r1, r0
     6a0:	e3a0000f 	mov	r0, #15
     6a4:	ef000000 	svc	0x00000000
     6a8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     6ac:	e12fff1e 	bx	lr

000006b0 <mknod>:
     6b0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6b4:	e1a04003 	mov	r4, r3
     6b8:	e1a03002 	mov	r3, r2
     6bc:	e1a02001 	mov	r2, r1
     6c0:	e1a01000 	mov	r1, r0
     6c4:	e3a00011 	mov	r0, #17
     6c8:	ef000000 	svc	0x00000000
     6cc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     6d0:	e12fff1e 	bx	lr

000006d4 <unlink>:
     6d4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6d8:	e1a04003 	mov	r4, r3
     6dc:	e1a03002 	mov	r3, r2
     6e0:	e1a02001 	mov	r2, r1
     6e4:	e1a01000 	mov	r1, r0
     6e8:	e3a00012 	mov	r0, #18
     6ec:	ef000000 	svc	0x00000000
     6f0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     6f4:	e12fff1e 	bx	lr

000006f8 <fstat>:
     6f8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6fc:	e1a04003 	mov	r4, r3
     700:	e1a03002 	mov	r3, r2
     704:	e1a02001 	mov	r2, r1
     708:	e1a01000 	mov	r1, r0
     70c:	e3a00008 	mov	r0, #8
     710:	ef000000 	svc	0x00000000
     714:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     718:	e12fff1e 	bx	lr

0000071c <link>:
     71c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     720:	e1a04003 	mov	r4, r3
     724:	e1a03002 	mov	r3, r2
     728:	e1a02001 	mov	r2, r1
     72c:	e1a01000 	mov	r1, r0
     730:	e3a00013 	mov	r0, #19
     734:	ef000000 	svc	0x00000000
     738:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     73c:	e12fff1e 	bx	lr

00000740 <mkdir>:
     740:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     744:	e1a04003 	mov	r4, r3
     748:	e1a03002 	mov	r3, r2
     74c:	e1a02001 	mov	r2, r1
     750:	e1a01000 	mov	r1, r0
     754:	e3a00014 	mov	r0, #20
     758:	ef000000 	svc	0x00000000
     75c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     760:	e12fff1e 	bx	lr

00000764 <chdir>:
     764:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     768:	e1a04003 	mov	r4, r3
     76c:	e1a03002 	mov	r3, r2
     770:	e1a02001 	mov	r2, r1
     774:	e1a01000 	mov	r1, r0
     778:	e3a00009 	mov	r0, #9
     77c:	ef000000 	svc	0x00000000
     780:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     784:	e12fff1e 	bx	lr

00000788 <dup>:
     788:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     78c:	e1a04003 	mov	r4, r3
     790:	e1a03002 	mov	r3, r2
     794:	e1a02001 	mov	r2, r1
     798:	e1a01000 	mov	r1, r0
     79c:	e3a0000a 	mov	r0, #10
     7a0:	ef000000 	svc	0x00000000
     7a4:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7a8:	e12fff1e 	bx	lr

000007ac <getpid>:
     7ac:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7b0:	e1a04003 	mov	r4, r3
     7b4:	e1a03002 	mov	r3, r2
     7b8:	e1a02001 	mov	r2, r1
     7bc:	e1a01000 	mov	r1, r0
     7c0:	e3a0000b 	mov	r0, #11
     7c4:	ef000000 	svc	0x00000000
     7c8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7cc:	e12fff1e 	bx	lr

000007d0 <sbrk>:
     7d0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7d4:	e1a04003 	mov	r4, r3
     7d8:	e1a03002 	mov	r3, r2
     7dc:	e1a02001 	mov	r2, r1
     7e0:	e1a01000 	mov	r1, r0
     7e4:	e3a0000c 	mov	r0, #12
     7e8:	ef000000 	svc	0x00000000
     7ec:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7f0:	e12fff1e 	bx	lr

000007f4 <sleep>:
     7f4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7f8:	e1a04003 	mov	r4, r3
     7fc:	e1a03002 	mov	r3, r2
     800:	e1a02001 	mov	r2, r1
     804:	e1a01000 	mov	r1, r0
     808:	e3a0000d 	mov	r0, #13
     80c:	ef000000 	svc	0x00000000
     810:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     814:	e12fff1e 	bx	lr

00000818 <uptime>:
     818:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     81c:	e1a04003 	mov	r4, r3
     820:	e1a03002 	mov	r3, r2
     824:	e1a02001 	mov	r2, r1
     828:	e1a01000 	mov	r1, r0
     82c:	e3a0000e 	mov	r0, #14
     830:	ef000000 	svc	0x00000000
     834:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     838:	e12fff1e 	bx	lr

0000083c <ps>:
     83c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     840:	e1a04003 	mov	r4, r3
     844:	e1a03002 	mov	r3, r2
     848:	e1a02001 	mov	r2, r1
     84c:	e1a01000 	mov	r1, r0
     850:	e3a00016 	mov	r0, #22
     854:	ef000000 	svc	0x00000000
     858:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     85c:	e12fff1e 	bx	lr

00000860 <putc>:
     860:	e92d4800 	push	{fp, lr}
     864:	e28db004 	add	fp, sp, #4
     868:	e24dd008 	sub	sp, sp, #8
     86c:	e50b0008 	str	r0, [fp, #-8]
     870:	e1a03001 	mov	r3, r1
     874:	e54b3009 	strb	r3, [fp, #-9]
     878:	e24b3009 	sub	r3, fp, #9
     87c:	e3a02001 	mov	r2, #1
     880:	e1a01003 	mov	r1, r3
     884:	e51b0008 	ldr	r0, [fp, #-8]
     888:	ebffff5b 	bl	5fc <write>
     88c:	e59f3018 	ldr	r3, [pc, #24]	; 8ac <putc+0x4c>
     890:	e5933000 	ldr	r3, [r3]
     894:	e2833001 	add	r3, r3, #1
     898:	e59f200c 	ldr	r2, [pc, #12]	; 8ac <putc+0x4c>
     89c:	e5823000 	str	r3, [r2]
     8a0:	e1a00000 	nop			; (mov r0, r0)
     8a4:	e24bd004 	sub	sp, fp, #4
     8a8:	e8bd8800 	pop	{fp, pc}
     8ac:	00001124 	.word	0x00001124

000008b0 <printint>:
     8b0:	e92d4800 	push	{fp, lr}
     8b4:	e28db004 	add	fp, sp, #4
     8b8:	e24dd030 	sub	sp, sp, #48	; 0x30
     8bc:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
     8c0:	e50b102c 	str	r1, [fp, #-44]	; 0xffffffd4
     8c4:	e50b2030 	str	r2, [fp, #-48]	; 0xffffffd0
     8c8:	e50b3034 	str	r3, [fp, #-52]	; 0xffffffcc
     8cc:	e3a03000 	mov	r3, #0
     8d0:	e50b300c 	str	r3, [fp, #-12]
     8d4:	e51b3034 	ldr	r3, [fp, #-52]	; 0xffffffcc
     8d8:	e3530000 	cmp	r3, #0
     8dc:	0a000008 	beq	904 <printint+0x54>
     8e0:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     8e4:	e3530000 	cmp	r3, #0
     8e8:	aa000005 	bge	904 <printint+0x54>
     8ec:	e3a03001 	mov	r3, #1
     8f0:	e50b300c 	str	r3, [fp, #-12]
     8f4:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     8f8:	e2633000 	rsb	r3, r3, #0
     8fc:	e50b3010 	str	r3, [fp, #-16]
     900:	ea000001 	b	90c <printint+0x5c>
     904:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     908:	e50b3010 	str	r3, [fp, #-16]
     90c:	e3a03000 	mov	r3, #0
     910:	e50b3008 	str	r3, [fp, #-8]
     914:	e51b2030 	ldr	r2, [fp, #-48]	; 0xffffffd0
     918:	e51b3010 	ldr	r3, [fp, #-16]
     91c:	e1a01002 	mov	r1, r2
     920:	e1a00003 	mov	r0, r3
     924:	eb0001da 	bl	1094 <__aeabi_uidivmod>
     928:	e1a03001 	mov	r3, r1
     92c:	e1a01003 	mov	r1, r3
     930:	e51b3008 	ldr	r3, [fp, #-8]
     934:	e2832001 	add	r2, r3, #1
     938:	e50b2008 	str	r2, [fp, #-8]
     93c:	e59f20a0 	ldr	r2, [pc, #160]	; 9e4 <printint+0x134>
     940:	e7d22001 	ldrb	r2, [r2, r1]
     944:	e2433004 	sub	r3, r3, #4
     948:	e083300b 	add	r3, r3, fp
     94c:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     950:	e51b3030 	ldr	r3, [fp, #-48]	; 0xffffffd0
     954:	e1a01003 	mov	r1, r3
     958:	e51b0010 	ldr	r0, [fp, #-16]
     95c:	eb00018f 	bl	fa0 <__udivsi3>
     960:	e1a03000 	mov	r3, r0
     964:	e50b3010 	str	r3, [fp, #-16]
     968:	e51b3010 	ldr	r3, [fp, #-16]
     96c:	e3530000 	cmp	r3, #0
     970:	1affffe7 	bne	914 <printint+0x64>
     974:	e51b300c 	ldr	r3, [fp, #-12]
     978:	e3530000 	cmp	r3, #0
     97c:	0a00000e 	beq	9bc <printint+0x10c>
     980:	e51b3008 	ldr	r3, [fp, #-8]
     984:	e2832001 	add	r2, r3, #1
     988:	e50b2008 	str	r2, [fp, #-8]
     98c:	e2433004 	sub	r3, r3, #4
     990:	e083300b 	add	r3, r3, fp
     994:	e3a0202d 	mov	r2, #45	; 0x2d
     998:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     99c:	ea000006 	b	9bc <printint+0x10c>
     9a0:	e24b2020 	sub	r2, fp, #32
     9a4:	e51b3008 	ldr	r3, [fp, #-8]
     9a8:	e0823003 	add	r3, r2, r3
     9ac:	e5d33000 	ldrb	r3, [r3]
     9b0:	e1a01003 	mov	r1, r3
     9b4:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
     9b8:	ebffffa8 	bl	860 <putc>
     9bc:	e51b3008 	ldr	r3, [fp, #-8]
     9c0:	e2433001 	sub	r3, r3, #1
     9c4:	e50b3008 	str	r3, [fp, #-8]
     9c8:	e51b3008 	ldr	r3, [fp, #-8]
     9cc:	e3530000 	cmp	r3, #0
     9d0:	aafffff2 	bge	9a0 <printint+0xf0>
     9d4:	e1a00000 	nop			; (mov r0, r0)
     9d8:	e1a00000 	nop			; (mov r0, r0)
     9dc:	e24bd004 	sub	sp, fp, #4
     9e0:	e8bd8800 	pop	{fp, pc}
     9e4:	00001110 	.word	0x00001110

000009e8 <printf>:
     9e8:	e92d000e 	push	{r1, r2, r3}
     9ec:	e92d4800 	push	{fp, lr}
     9f0:	e28db004 	add	fp, sp, #4
     9f4:	e24dd024 	sub	sp, sp, #36	; 0x24
     9f8:	e50b0024 	str	r0, [fp, #-36]	; 0xffffffdc
     9fc:	e59f3228 	ldr	r3, [pc, #552]	; c2c <printf+0x244>
     a00:	e3a02000 	mov	r2, #0
     a04:	e5832000 	str	r2, [r3]
     a08:	e3a03000 	mov	r3, #0
     a0c:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     a10:	e28b3008 	add	r3, fp, #8
     a14:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     a18:	e3a03000 	mov	r3, #0
     a1c:	e50b3010 	str	r3, [fp, #-16]
     a20:	ea000074 	b	bf8 <printf+0x210>
     a24:	e59b2004 	ldr	r2, [fp, #4]
     a28:	e51b3010 	ldr	r3, [fp, #-16]
     a2c:	e0823003 	add	r3, r2, r3
     a30:	e5d33000 	ldrb	r3, [r3]
     a34:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
     a38:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     a3c:	e3530000 	cmp	r3, #0
     a40:	1a00000b 	bne	a74 <printf+0x8c>
     a44:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     a48:	e3530025 	cmp	r3, #37	; 0x25
     a4c:	1a000002 	bne	a5c <printf+0x74>
     a50:	e3a03025 	mov	r3, #37	; 0x25
     a54:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     a58:	ea000063 	b	bec <printf+0x204>
     a5c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     a60:	e6ef3073 	uxtb	r3, r3
     a64:	e1a01003 	mov	r1, r3
     a68:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     a6c:	ebffff7b 	bl	860 <putc>
     a70:	ea00005d 	b	bec <printf+0x204>
     a74:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     a78:	e3530025 	cmp	r3, #37	; 0x25
     a7c:	1a00005a 	bne	bec <printf+0x204>
     a80:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     a84:	e3530064 	cmp	r3, #100	; 0x64
     a88:	1a00000a 	bne	ab8 <printf+0xd0>
     a8c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     a90:	e5933000 	ldr	r3, [r3]
     a94:	e1a01003 	mov	r1, r3
     a98:	e3a03001 	mov	r3, #1
     a9c:	e3a0200a 	mov	r2, #10
     aa0:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     aa4:	ebffff81 	bl	8b0 <printint>
     aa8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     aac:	e2833004 	add	r3, r3, #4
     ab0:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     ab4:	ea00004a 	b	be4 <printf+0x1fc>
     ab8:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     abc:	e3530078 	cmp	r3, #120	; 0x78
     ac0:	0a000002 	beq	ad0 <printf+0xe8>
     ac4:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     ac8:	e3530070 	cmp	r3, #112	; 0x70
     acc:	1a00000a 	bne	afc <printf+0x114>
     ad0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     ad4:	e5933000 	ldr	r3, [r3]
     ad8:	e1a01003 	mov	r1, r3
     adc:	e3a03000 	mov	r3, #0
     ae0:	e3a02010 	mov	r2, #16
     ae4:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     ae8:	ebffff70 	bl	8b0 <printint>
     aec:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     af0:	e2833004 	add	r3, r3, #4
     af4:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     af8:	ea000039 	b	be4 <printf+0x1fc>
     afc:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b00:	e3530073 	cmp	r3, #115	; 0x73
     b04:	1a000018 	bne	b6c <printf+0x184>
     b08:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b0c:	e5933000 	ldr	r3, [r3]
     b10:	e50b300c 	str	r3, [fp, #-12]
     b14:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b18:	e2833004 	add	r3, r3, #4
     b1c:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     b20:	e51b300c 	ldr	r3, [fp, #-12]
     b24:	e3530000 	cmp	r3, #0
     b28:	1a00000a 	bne	b58 <printf+0x170>
     b2c:	e59f30fc 	ldr	r3, [pc, #252]	; c30 <printf+0x248>
     b30:	e50b300c 	str	r3, [fp, #-12]
     b34:	ea000007 	b	b58 <printf+0x170>
     b38:	e51b300c 	ldr	r3, [fp, #-12]
     b3c:	e5d33000 	ldrb	r3, [r3]
     b40:	e1a01003 	mov	r1, r3
     b44:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b48:	ebffff44 	bl	860 <putc>
     b4c:	e51b300c 	ldr	r3, [fp, #-12]
     b50:	e2833001 	add	r3, r3, #1
     b54:	e50b300c 	str	r3, [fp, #-12]
     b58:	e51b300c 	ldr	r3, [fp, #-12]
     b5c:	e5d33000 	ldrb	r3, [r3]
     b60:	e3530000 	cmp	r3, #0
     b64:	1afffff3 	bne	b38 <printf+0x150>
     b68:	ea00001d 	b	be4 <printf+0x1fc>
     b6c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b70:	e3530063 	cmp	r3, #99	; 0x63
     b74:	1a000009 	bne	ba0 <printf+0x1b8>
     b78:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b7c:	e5933000 	ldr	r3, [r3]
     b80:	e6ef3073 	uxtb	r3, r3
     b84:	e1a01003 	mov	r1, r3
     b88:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b8c:	ebffff33 	bl	860 <putc>
     b90:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b94:	e2833004 	add	r3, r3, #4
     b98:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     b9c:	ea000010 	b	be4 <printf+0x1fc>
     ba0:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     ba4:	e3530025 	cmp	r3, #37	; 0x25
     ba8:	1a000005 	bne	bc4 <printf+0x1dc>
     bac:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     bb0:	e6ef3073 	uxtb	r3, r3
     bb4:	e1a01003 	mov	r1, r3
     bb8:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     bbc:	ebffff27 	bl	860 <putc>
     bc0:	ea000007 	b	be4 <printf+0x1fc>
     bc4:	e3a01025 	mov	r1, #37	; 0x25
     bc8:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     bcc:	ebffff23 	bl	860 <putc>
     bd0:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     bd4:	e6ef3073 	uxtb	r3, r3
     bd8:	e1a01003 	mov	r1, r3
     bdc:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     be0:	ebffff1e 	bl	860 <putc>
     be4:	e3a03000 	mov	r3, #0
     be8:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     bec:	e51b3010 	ldr	r3, [fp, #-16]
     bf0:	e2833001 	add	r3, r3, #1
     bf4:	e50b3010 	str	r3, [fp, #-16]
     bf8:	e59b2004 	ldr	r2, [fp, #4]
     bfc:	e51b3010 	ldr	r3, [fp, #-16]
     c00:	e0823003 	add	r3, r2, r3
     c04:	e5d33000 	ldrb	r3, [r3]
     c08:	e3530000 	cmp	r3, #0
     c0c:	1affff84 	bne	a24 <printf+0x3c>
     c10:	e59f3014 	ldr	r3, [pc, #20]	; c2c <printf+0x244>
     c14:	e5933000 	ldr	r3, [r3]
     c18:	e1a00003 	mov	r0, r3
     c1c:	e24bd004 	sub	sp, fp, #4
     c20:	e8bd4800 	pop	{fp, lr}
     c24:	e28dd00c 	add	sp, sp, #12
     c28:	e12fff1e 	bx	lr
     c2c:	00001124 	.word	0x00001124
     c30:	00001108 	.word	0x00001108

00000c34 <free>:
     c34:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     c38:	e28db000 	add	fp, sp, #0
     c3c:	e24dd014 	sub	sp, sp, #20
     c40:	e50b0010 	str	r0, [fp, #-16]
     c44:	e51b3010 	ldr	r3, [fp, #-16]
     c48:	e2433008 	sub	r3, r3, #8
     c4c:	e50b300c 	str	r3, [fp, #-12]
     c50:	e59f3154 	ldr	r3, [pc, #340]	; dac <free+0x178>
     c54:	e5933000 	ldr	r3, [r3]
     c58:	e50b3008 	str	r3, [fp, #-8]
     c5c:	ea000010 	b	ca4 <free+0x70>
     c60:	e51b3008 	ldr	r3, [fp, #-8]
     c64:	e5933000 	ldr	r3, [r3]
     c68:	e51b2008 	ldr	r2, [fp, #-8]
     c6c:	e1520003 	cmp	r2, r3
     c70:	3a000008 	bcc	c98 <free+0x64>
     c74:	e51b200c 	ldr	r2, [fp, #-12]
     c78:	e51b3008 	ldr	r3, [fp, #-8]
     c7c:	e1520003 	cmp	r2, r3
     c80:	8a000010 	bhi	cc8 <free+0x94>
     c84:	e51b3008 	ldr	r3, [fp, #-8]
     c88:	e5933000 	ldr	r3, [r3]
     c8c:	e51b200c 	ldr	r2, [fp, #-12]
     c90:	e1520003 	cmp	r2, r3
     c94:	3a00000b 	bcc	cc8 <free+0x94>
     c98:	e51b3008 	ldr	r3, [fp, #-8]
     c9c:	e5933000 	ldr	r3, [r3]
     ca0:	e50b3008 	str	r3, [fp, #-8]
     ca4:	e51b200c 	ldr	r2, [fp, #-12]
     ca8:	e51b3008 	ldr	r3, [fp, #-8]
     cac:	e1520003 	cmp	r2, r3
     cb0:	9affffea 	bls	c60 <free+0x2c>
     cb4:	e51b3008 	ldr	r3, [fp, #-8]
     cb8:	e5933000 	ldr	r3, [r3]
     cbc:	e51b200c 	ldr	r2, [fp, #-12]
     cc0:	e1520003 	cmp	r2, r3
     cc4:	2affffe5 	bcs	c60 <free+0x2c>
     cc8:	e51b300c 	ldr	r3, [fp, #-12]
     ccc:	e5933004 	ldr	r3, [r3, #4]
     cd0:	e1a03183 	lsl	r3, r3, #3
     cd4:	e51b200c 	ldr	r2, [fp, #-12]
     cd8:	e0822003 	add	r2, r2, r3
     cdc:	e51b3008 	ldr	r3, [fp, #-8]
     ce0:	e5933000 	ldr	r3, [r3]
     ce4:	e1520003 	cmp	r2, r3
     ce8:	1a00000d 	bne	d24 <free+0xf0>
     cec:	e51b300c 	ldr	r3, [fp, #-12]
     cf0:	e5932004 	ldr	r2, [r3, #4]
     cf4:	e51b3008 	ldr	r3, [fp, #-8]
     cf8:	e5933000 	ldr	r3, [r3]
     cfc:	e5933004 	ldr	r3, [r3, #4]
     d00:	e0822003 	add	r2, r2, r3
     d04:	e51b300c 	ldr	r3, [fp, #-12]
     d08:	e5832004 	str	r2, [r3, #4]
     d0c:	e51b3008 	ldr	r3, [fp, #-8]
     d10:	e5933000 	ldr	r3, [r3]
     d14:	e5932000 	ldr	r2, [r3]
     d18:	e51b300c 	ldr	r3, [fp, #-12]
     d1c:	e5832000 	str	r2, [r3]
     d20:	ea000003 	b	d34 <free+0x100>
     d24:	e51b3008 	ldr	r3, [fp, #-8]
     d28:	e5932000 	ldr	r2, [r3]
     d2c:	e51b300c 	ldr	r3, [fp, #-12]
     d30:	e5832000 	str	r2, [r3]
     d34:	e51b3008 	ldr	r3, [fp, #-8]
     d38:	e5933004 	ldr	r3, [r3, #4]
     d3c:	e1a03183 	lsl	r3, r3, #3
     d40:	e51b2008 	ldr	r2, [fp, #-8]
     d44:	e0823003 	add	r3, r2, r3
     d48:	e51b200c 	ldr	r2, [fp, #-12]
     d4c:	e1520003 	cmp	r2, r3
     d50:	1a00000b 	bne	d84 <free+0x150>
     d54:	e51b3008 	ldr	r3, [fp, #-8]
     d58:	e5932004 	ldr	r2, [r3, #4]
     d5c:	e51b300c 	ldr	r3, [fp, #-12]
     d60:	e5933004 	ldr	r3, [r3, #4]
     d64:	e0822003 	add	r2, r2, r3
     d68:	e51b3008 	ldr	r3, [fp, #-8]
     d6c:	e5832004 	str	r2, [r3, #4]
     d70:	e51b300c 	ldr	r3, [fp, #-12]
     d74:	e5932000 	ldr	r2, [r3]
     d78:	e51b3008 	ldr	r3, [fp, #-8]
     d7c:	e5832000 	str	r2, [r3]
     d80:	ea000002 	b	d90 <free+0x15c>
     d84:	e51b3008 	ldr	r3, [fp, #-8]
     d88:	e51b200c 	ldr	r2, [fp, #-12]
     d8c:	e5832000 	str	r2, [r3]
     d90:	e59f2014 	ldr	r2, [pc, #20]	; dac <free+0x178>
     d94:	e51b3008 	ldr	r3, [fp, #-8]
     d98:	e5823000 	str	r3, [r2]
     d9c:	e1a00000 	nop			; (mov r0, r0)
     da0:	e28bd000 	add	sp, fp, #0
     da4:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     da8:	e12fff1e 	bx	lr
     dac:	00001130 	.word	0x00001130

00000db0 <morecore>:
     db0:	e92d4800 	push	{fp, lr}
     db4:	e28db004 	add	fp, sp, #4
     db8:	e24dd010 	sub	sp, sp, #16
     dbc:	e50b0010 	str	r0, [fp, #-16]
     dc0:	e51b3010 	ldr	r3, [fp, #-16]
     dc4:	e3530a01 	cmp	r3, #4096	; 0x1000
     dc8:	2a000001 	bcs	dd4 <morecore+0x24>
     dcc:	e3a03a01 	mov	r3, #4096	; 0x1000
     dd0:	e50b3010 	str	r3, [fp, #-16]
     dd4:	e51b3010 	ldr	r3, [fp, #-16]
     dd8:	e1a03183 	lsl	r3, r3, #3
     ddc:	e1a00003 	mov	r0, r3
     de0:	ebfffe7a 	bl	7d0 <sbrk>
     de4:	e50b0008 	str	r0, [fp, #-8]
     de8:	e51b3008 	ldr	r3, [fp, #-8]
     dec:	e3730001 	cmn	r3, #1
     df0:	1a000001 	bne	dfc <morecore+0x4c>
     df4:	e3a03000 	mov	r3, #0
     df8:	ea00000a 	b	e28 <morecore+0x78>
     dfc:	e51b3008 	ldr	r3, [fp, #-8]
     e00:	e50b300c 	str	r3, [fp, #-12]
     e04:	e51b300c 	ldr	r3, [fp, #-12]
     e08:	e51b2010 	ldr	r2, [fp, #-16]
     e0c:	e5832004 	str	r2, [r3, #4]
     e10:	e51b300c 	ldr	r3, [fp, #-12]
     e14:	e2833008 	add	r3, r3, #8
     e18:	e1a00003 	mov	r0, r3
     e1c:	ebffff84 	bl	c34 <free>
     e20:	e59f300c 	ldr	r3, [pc, #12]	; e34 <morecore+0x84>
     e24:	e5933000 	ldr	r3, [r3]
     e28:	e1a00003 	mov	r0, r3
     e2c:	e24bd004 	sub	sp, fp, #4
     e30:	e8bd8800 	pop	{fp, pc}
     e34:	00001130 	.word	0x00001130

00000e38 <malloc>:
     e38:	e92d4800 	push	{fp, lr}
     e3c:	e28db004 	add	fp, sp, #4
     e40:	e24dd018 	sub	sp, sp, #24
     e44:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
     e48:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     e4c:	e2833007 	add	r3, r3, #7
     e50:	e1a031a3 	lsr	r3, r3, #3
     e54:	e2833001 	add	r3, r3, #1
     e58:	e50b3010 	str	r3, [fp, #-16]
     e5c:	e59f3134 	ldr	r3, [pc, #308]	; f98 <malloc+0x160>
     e60:	e5933000 	ldr	r3, [r3]
     e64:	e50b300c 	str	r3, [fp, #-12]
     e68:	e51b300c 	ldr	r3, [fp, #-12]
     e6c:	e3530000 	cmp	r3, #0
     e70:	1a00000b 	bne	ea4 <malloc+0x6c>
     e74:	e59f3120 	ldr	r3, [pc, #288]	; f9c <malloc+0x164>
     e78:	e50b300c 	str	r3, [fp, #-12]
     e7c:	e59f2114 	ldr	r2, [pc, #276]	; f98 <malloc+0x160>
     e80:	e51b300c 	ldr	r3, [fp, #-12]
     e84:	e5823000 	str	r3, [r2]
     e88:	e59f3108 	ldr	r3, [pc, #264]	; f98 <malloc+0x160>
     e8c:	e5933000 	ldr	r3, [r3]
     e90:	e59f2104 	ldr	r2, [pc, #260]	; f9c <malloc+0x164>
     e94:	e5823000 	str	r3, [r2]
     e98:	e59f30fc 	ldr	r3, [pc, #252]	; f9c <malloc+0x164>
     e9c:	e3a02000 	mov	r2, #0
     ea0:	e5832004 	str	r2, [r3, #4]
     ea4:	e51b300c 	ldr	r3, [fp, #-12]
     ea8:	e5933000 	ldr	r3, [r3]
     eac:	e50b3008 	str	r3, [fp, #-8]
     eb0:	e51b3008 	ldr	r3, [fp, #-8]
     eb4:	e5933004 	ldr	r3, [r3, #4]
     eb8:	e51b2010 	ldr	r2, [fp, #-16]
     ebc:	e1520003 	cmp	r2, r3
     ec0:	8a00001e 	bhi	f40 <malloc+0x108>
     ec4:	e51b3008 	ldr	r3, [fp, #-8]
     ec8:	e5933004 	ldr	r3, [r3, #4]
     ecc:	e51b2010 	ldr	r2, [fp, #-16]
     ed0:	e1520003 	cmp	r2, r3
     ed4:	1a000004 	bne	eec <malloc+0xb4>
     ed8:	e51b3008 	ldr	r3, [fp, #-8]
     edc:	e5932000 	ldr	r2, [r3]
     ee0:	e51b300c 	ldr	r3, [fp, #-12]
     ee4:	e5832000 	str	r2, [r3]
     ee8:	ea00000e 	b	f28 <malloc+0xf0>
     eec:	e51b3008 	ldr	r3, [fp, #-8]
     ef0:	e5932004 	ldr	r2, [r3, #4]
     ef4:	e51b3010 	ldr	r3, [fp, #-16]
     ef8:	e0422003 	sub	r2, r2, r3
     efc:	e51b3008 	ldr	r3, [fp, #-8]
     f00:	e5832004 	str	r2, [r3, #4]
     f04:	e51b3008 	ldr	r3, [fp, #-8]
     f08:	e5933004 	ldr	r3, [r3, #4]
     f0c:	e1a03183 	lsl	r3, r3, #3
     f10:	e51b2008 	ldr	r2, [fp, #-8]
     f14:	e0823003 	add	r3, r2, r3
     f18:	e50b3008 	str	r3, [fp, #-8]
     f1c:	e51b3008 	ldr	r3, [fp, #-8]
     f20:	e51b2010 	ldr	r2, [fp, #-16]
     f24:	e5832004 	str	r2, [r3, #4]
     f28:	e59f2068 	ldr	r2, [pc, #104]	; f98 <malloc+0x160>
     f2c:	e51b300c 	ldr	r3, [fp, #-12]
     f30:	e5823000 	str	r3, [r2]
     f34:	e51b3008 	ldr	r3, [fp, #-8]
     f38:	e2833008 	add	r3, r3, #8
     f3c:	ea000012 	b	f8c <malloc+0x154>
     f40:	e59f3050 	ldr	r3, [pc, #80]	; f98 <malloc+0x160>
     f44:	e5933000 	ldr	r3, [r3]
     f48:	e51b2008 	ldr	r2, [fp, #-8]
     f4c:	e1520003 	cmp	r2, r3
     f50:	1a000007 	bne	f74 <malloc+0x13c>
     f54:	e51b0010 	ldr	r0, [fp, #-16]
     f58:	ebffff94 	bl	db0 <morecore>
     f5c:	e50b0008 	str	r0, [fp, #-8]
     f60:	e51b3008 	ldr	r3, [fp, #-8]
     f64:	e3530000 	cmp	r3, #0
     f68:	1a000001 	bne	f74 <malloc+0x13c>
     f6c:	e3a03000 	mov	r3, #0
     f70:	ea000005 	b	f8c <malloc+0x154>
     f74:	e51b3008 	ldr	r3, [fp, #-8]
     f78:	e50b300c 	str	r3, [fp, #-12]
     f7c:	e51b3008 	ldr	r3, [fp, #-8]
     f80:	e5933000 	ldr	r3, [r3]
     f84:	e50b3008 	str	r3, [fp, #-8]
     f88:	eaffffc8 	b	eb0 <malloc+0x78>
     f8c:	e1a00003 	mov	r0, r3
     f90:	e24bd004 	sub	sp, fp, #4
     f94:	e8bd8800 	pop	{fp, pc}
     f98:	00001130 	.word	0x00001130
     f9c:	00001128 	.word	0x00001128

00000fa0 <__udivsi3>:
     fa0:	e2512001 	subs	r2, r1, #1
     fa4:	012fff1e 	bxeq	lr
     fa8:	3a000036 	bcc	1088 <__udivsi3+0xe8>
     fac:	e1500001 	cmp	r0, r1
     fb0:	9a000022 	bls	1040 <__udivsi3+0xa0>
     fb4:	e1110002 	tst	r1, r2
     fb8:	0a000023 	beq	104c <__udivsi3+0xac>
     fbc:	e311020e 	tst	r1, #-536870912	; 0xe0000000
     fc0:	01a01181 	lsleq	r1, r1, #3
     fc4:	03a03008 	moveq	r3, #8
     fc8:	13a03001 	movne	r3, #1
     fcc:	e3510201 	cmp	r1, #268435456	; 0x10000000
     fd0:	31510000 	cmpcc	r1, r0
     fd4:	31a01201 	lslcc	r1, r1, #4
     fd8:	31a03203 	lslcc	r3, r3, #4
     fdc:	3afffffa 	bcc	fcc <__udivsi3+0x2c>
     fe0:	e3510102 	cmp	r1, #-2147483648	; 0x80000000
     fe4:	31510000 	cmpcc	r1, r0
     fe8:	31a01081 	lslcc	r1, r1, #1
     fec:	31a03083 	lslcc	r3, r3, #1
     ff0:	3afffffa 	bcc	fe0 <__udivsi3+0x40>
     ff4:	e3a02000 	mov	r2, #0
     ff8:	e1500001 	cmp	r0, r1
     ffc:	20400001 	subcs	r0, r0, r1
    1000:	21822003 	orrcs	r2, r2, r3
    1004:	e15000a1 	cmp	r0, r1, lsr #1
    1008:	204000a1 	subcs	r0, r0, r1, lsr #1
    100c:	218220a3 	orrcs	r2, r2, r3, lsr #1
    1010:	e1500121 	cmp	r0, r1, lsr #2
    1014:	20400121 	subcs	r0, r0, r1, lsr #2
    1018:	21822123 	orrcs	r2, r2, r3, lsr #2
    101c:	e15001a1 	cmp	r0, r1, lsr #3
    1020:	204001a1 	subcs	r0, r0, r1, lsr #3
    1024:	218221a3 	orrcs	r2, r2, r3, lsr #3
    1028:	e3500000 	cmp	r0, #0
    102c:	11b03223 	lsrsne	r3, r3, #4
    1030:	11a01221 	lsrne	r1, r1, #4
    1034:	1affffef 	bne	ff8 <__udivsi3+0x58>
    1038:	e1a00002 	mov	r0, r2
    103c:	e12fff1e 	bx	lr
    1040:	03a00001 	moveq	r0, #1
    1044:	13a00000 	movne	r0, #0
    1048:	e12fff1e 	bx	lr
    104c:	e3510801 	cmp	r1, #65536	; 0x10000
    1050:	21a01821 	lsrcs	r1, r1, #16
    1054:	23a02010 	movcs	r2, #16
    1058:	33a02000 	movcc	r2, #0
    105c:	e3510c01 	cmp	r1, #256	; 0x100
    1060:	21a01421 	lsrcs	r1, r1, #8
    1064:	22822008 	addcs	r2, r2, #8
    1068:	e3510010 	cmp	r1, #16
    106c:	21a01221 	lsrcs	r1, r1, #4
    1070:	22822004 	addcs	r2, r2, #4
    1074:	e3510004 	cmp	r1, #4
    1078:	82822003 	addhi	r2, r2, #3
    107c:	908220a1 	addls	r2, r2, r1, lsr #1
    1080:	e1a00230 	lsr	r0, r0, r2
    1084:	e12fff1e 	bx	lr
    1088:	e3500000 	cmp	r0, #0
    108c:	13e00000 	mvnne	r0, #0
    1090:	ea000007 	b	10b4 <__aeabi_idiv0>

00001094 <__aeabi_uidivmod>:
    1094:	e3510000 	cmp	r1, #0
    1098:	0afffffa 	beq	1088 <__udivsi3+0xe8>
    109c:	e92d4003 	push	{r0, r1, lr}
    10a0:	ebffffbe 	bl	fa0 <__udivsi3>
    10a4:	e8bd4006 	pop	{r1, r2, lr}
    10a8:	e0030092 	mul	r3, r2, r0
    10ac:	e0411003 	sub	r1, r1, r3
    10b0:	e12fff1e 	bx	lr

000010b4 <__aeabi_idiv0>:
    10b4:	e12fff1e 	bx	lr
