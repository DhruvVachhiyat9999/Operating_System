
_stressfs:     file format elf32-littlearm


Disassembly of section .text:

00000000 <main>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24dde22 	sub	sp, sp, #544	; 0x220
       c:	e50b0220 	str	r0, [fp, #-544]	; 0xfffffde0
      10:	e50b1224 	str	r1, [fp, #-548]	; 0xfffffddc
      14:	e59f214c 	ldr	r2, [pc, #332]	; 168 <main+0x168>
      18:	e24b3018 	sub	r3, fp, #24
      1c:	e8920007 	ldm	r2, {r0, r1, r2}
      20:	e8a30003 	stmia	r3!, {r0, r1}
      24:	e1c320b0 	strh	r2, [r3]
      28:	e59f113c 	ldr	r1, [pc, #316]	; 16c <main+0x16c>
      2c:	e3a00001 	mov	r0, #1
      30:	eb0002a3 	bl	ac4 <printf>
      34:	e24b3f86 	sub	r3, fp, #536	; 0x218
      38:	e3a02c02 	mov	r2, #512	; 0x200
      3c:	e3a01061 	mov	r1, #97	; 0x61
      40:	e1a00003 	mov	r0, r3
      44:	eb0000a2 	bl	2d4 <memset>
      48:	e3a03000 	mov	r3, #0
      4c:	e50b3008 	str	r3, [fp, #-8]
      50:	ea000006 	b	70 <main+0x70>
      54:	eb000172 	bl	624 <fork>
      58:	e1a03000 	mov	r3, r0
      5c:	e3530000 	cmp	r3, #0
      60:	ca000006 	bgt	80 <main+0x80>
      64:	e51b3008 	ldr	r3, [fp, #-8]
      68:	e2833001 	add	r3, r3, #1
      6c:	e50b3008 	str	r3, [fp, #-8]
      70:	e51b3008 	ldr	r3, [fp, #-8]
      74:	e3530003 	cmp	r3, #3
      78:	dafffff5 	ble	54 <main+0x54>
      7c:	ea000000 	b	84 <main+0x84>
      80:	e1a00000 	nop			; (mov r0, r0)
      84:	e51b2008 	ldr	r2, [fp, #-8]
      88:	e59f10e0 	ldr	r1, [pc, #224]	; 170 <main+0x170>
      8c:	e3a00001 	mov	r0, #1
      90:	eb00028b 	bl	ac4 <printf>
      94:	e55b2010 	ldrb	r2, [fp, #-16]
      98:	e51b3008 	ldr	r3, [fp, #-8]
      9c:	e6ef3073 	uxtb	r3, r3
      a0:	e0823003 	add	r3, r2, r3
      a4:	e6ef3073 	uxtb	r3, r3
      a8:	e54b3010 	strb	r3, [fp, #-16]
      ac:	e24b3018 	sub	r3, fp, #24
      b0:	e59f10bc 	ldr	r1, [pc, #188]	; 174 <main+0x174>
      b4:	e1a00003 	mov	r0, r3
      b8:	eb0001aa 	bl	768 <open>
      bc:	e50b000c 	str	r0, [fp, #-12]
      c0:	e3a03000 	mov	r3, #0
      c4:	e50b3008 	str	r3, [fp, #-8]
      c8:	ea000007 	b	ec <main+0xec>
      cc:	e24b3f86 	sub	r3, fp, #536	; 0x218
      d0:	e3a02c02 	mov	r2, #512	; 0x200
      d4:	e1a01003 	mov	r1, r3
      d8:	e51b000c 	ldr	r0, [fp, #-12]
      dc:	eb00017d 	bl	6d8 <write>
      e0:	e51b3008 	ldr	r3, [fp, #-8]
      e4:	e2833001 	add	r3, r3, #1
      e8:	e50b3008 	str	r3, [fp, #-8]
      ec:	e51b3008 	ldr	r3, [fp, #-8]
      f0:	e3530013 	cmp	r3, #19
      f4:	dafffff4 	ble	cc <main+0xcc>
      f8:	e51b000c 	ldr	r0, [fp, #-12]
      fc:	eb00017e 	bl	6fc <close>
     100:	e59f1070 	ldr	r1, [pc, #112]	; 178 <main+0x178>
     104:	e3a00001 	mov	r0, #1
     108:	eb00026d 	bl	ac4 <printf>
     10c:	e24b3018 	sub	r3, fp, #24
     110:	e3a01000 	mov	r1, #0
     114:	e1a00003 	mov	r0, r3
     118:	eb000192 	bl	768 <open>
     11c:	e50b000c 	str	r0, [fp, #-12]
     120:	e3a03000 	mov	r3, #0
     124:	e50b3008 	str	r3, [fp, #-8]
     128:	ea000007 	b	14c <main+0x14c>
     12c:	e24b3f86 	sub	r3, fp, #536	; 0x218
     130:	e3a02c02 	mov	r2, #512	; 0x200
     134:	e1a01003 	mov	r1, r3
     138:	e51b000c 	ldr	r0, [fp, #-12]
     13c:	eb00015c 	bl	6b4 <read>
     140:	e51b3008 	ldr	r3, [fp, #-8]
     144:	e2833001 	add	r3, r3, #1
     148:	e50b3008 	str	r3, [fp, #-8]
     14c:	e51b3008 	ldr	r3, [fp, #-8]
     150:	e3530013 	cmp	r3, #19
     154:	dafffff4 	ble	12c <main+0x12c>
     158:	e51b000c 	ldr	r0, [fp, #-12]
     15c:	eb000166 	bl	6fc <close>
     160:	eb000141 	bl	66c <wait>
     164:	eb000137 	bl	648 <exit>
     168:	000011bc 	.word	0x000011bc
     16c:	00001194 	.word	0x00001194
     170:	000011a8 	.word	0x000011a8
     174:	00000202 	.word	0x00000202
     178:	000011b4 	.word	0x000011b4

0000017c <strcpy>:
     17c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     180:	e28db000 	add	fp, sp, #0
     184:	e24dd014 	sub	sp, sp, #20
     188:	e50b0010 	str	r0, [fp, #-16]
     18c:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     190:	e51b3010 	ldr	r3, [fp, #-16]
     194:	e50b3008 	str	r3, [fp, #-8]
     198:	e1a00000 	nop			; (mov r0, r0)
     19c:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     1a0:	e2823001 	add	r3, r2, #1
     1a4:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     1a8:	e51b3010 	ldr	r3, [fp, #-16]
     1ac:	e2831001 	add	r1, r3, #1
     1b0:	e50b1010 	str	r1, [fp, #-16]
     1b4:	e5d22000 	ldrb	r2, [r2]
     1b8:	e5c32000 	strb	r2, [r3]
     1bc:	e5d33000 	ldrb	r3, [r3]
     1c0:	e3530000 	cmp	r3, #0
     1c4:	1afffff4 	bne	19c <strcpy+0x20>
     1c8:	e51b3008 	ldr	r3, [fp, #-8]
     1cc:	e1a00003 	mov	r0, r3
     1d0:	e28bd000 	add	sp, fp, #0
     1d4:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     1d8:	e12fff1e 	bx	lr

000001dc <strcmp>:
     1dc:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     1e0:	e28db000 	add	fp, sp, #0
     1e4:	e24dd00c 	sub	sp, sp, #12
     1e8:	e50b0008 	str	r0, [fp, #-8]
     1ec:	e50b100c 	str	r1, [fp, #-12]
     1f0:	ea000005 	b	20c <strcmp+0x30>
     1f4:	e51b3008 	ldr	r3, [fp, #-8]
     1f8:	e2833001 	add	r3, r3, #1
     1fc:	e50b3008 	str	r3, [fp, #-8]
     200:	e51b300c 	ldr	r3, [fp, #-12]
     204:	e2833001 	add	r3, r3, #1
     208:	e50b300c 	str	r3, [fp, #-12]
     20c:	e51b3008 	ldr	r3, [fp, #-8]
     210:	e5d33000 	ldrb	r3, [r3]
     214:	e3530000 	cmp	r3, #0
     218:	0a000005 	beq	234 <strcmp+0x58>
     21c:	e51b3008 	ldr	r3, [fp, #-8]
     220:	e5d32000 	ldrb	r2, [r3]
     224:	e51b300c 	ldr	r3, [fp, #-12]
     228:	e5d33000 	ldrb	r3, [r3]
     22c:	e1520003 	cmp	r2, r3
     230:	0affffef 	beq	1f4 <strcmp+0x18>
     234:	e51b3008 	ldr	r3, [fp, #-8]
     238:	e5d33000 	ldrb	r3, [r3]
     23c:	e1a02003 	mov	r2, r3
     240:	e51b300c 	ldr	r3, [fp, #-12]
     244:	e5d33000 	ldrb	r3, [r3]
     248:	e0423003 	sub	r3, r2, r3
     24c:	e1a00003 	mov	r0, r3
     250:	e28bd000 	add	sp, fp, #0
     254:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     258:	e12fff1e 	bx	lr

0000025c <strncpy>:
     25c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     260:	e28db000 	add	fp, sp, #0
     264:	e24dd01c 	sub	sp, sp, #28
     268:	e50b0010 	str	r0, [fp, #-16]
     26c:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     270:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     274:	e51b3010 	ldr	r3, [fp, #-16]
     278:	e50b3008 	str	r3, [fp, #-8]
     27c:	e1a00000 	nop			; (mov r0, r0)
     280:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     284:	e2432001 	sub	r2, r3, #1
     288:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     28c:	e3530000 	cmp	r3, #0
     290:	da00000a 	ble	2c0 <strncpy+0x64>
     294:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     298:	e2823001 	add	r3, r2, #1
     29c:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     2a0:	e51b3010 	ldr	r3, [fp, #-16]
     2a4:	e2831001 	add	r1, r3, #1
     2a8:	e50b1010 	str	r1, [fp, #-16]
     2ac:	e5d22000 	ldrb	r2, [r2]
     2b0:	e5c32000 	strb	r2, [r3]
     2b4:	e5d33000 	ldrb	r3, [r3]
     2b8:	e3530000 	cmp	r3, #0
     2bc:	1affffef 	bne	280 <strncpy+0x24>
     2c0:	e51b3008 	ldr	r3, [fp, #-8]
     2c4:	e1a00003 	mov	r0, r3
     2c8:	e28bd000 	add	sp, fp, #0
     2cc:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     2d0:	e12fff1e 	bx	lr

000002d4 <memset>:
     2d4:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     2d8:	e28db000 	add	fp, sp, #0
     2dc:	e24dd01c 	sub	sp, sp, #28
     2e0:	e50b0010 	str	r0, [fp, #-16]
     2e4:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     2e8:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     2ec:	e51b3010 	ldr	r3, [fp, #-16]
     2f0:	e50b3008 	str	r3, [fp, #-8]
     2f4:	ea000005 	b	310 <memset+0x3c>
     2f8:	e51b3008 	ldr	r3, [fp, #-8]
     2fc:	e2832001 	add	r2, r3, #1
     300:	e50b2008 	str	r2, [fp, #-8]
     304:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     308:	e6ef2072 	uxtb	r2, r2
     30c:	e5c32000 	strb	r2, [r3]
     310:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     314:	e2432001 	sub	r2, r3, #1
     318:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     31c:	e3530000 	cmp	r3, #0
     320:	1afffff4 	bne	2f8 <memset+0x24>
     324:	e51b3010 	ldr	r3, [fp, #-16]
     328:	e1a00003 	mov	r0, r3
     32c:	e28bd000 	add	sp, fp, #0
     330:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     334:	e12fff1e 	bx	lr

00000338 <strchr>:
     338:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     33c:	e28db000 	add	fp, sp, #0
     340:	e24dd00c 	sub	sp, sp, #12
     344:	e50b0008 	str	r0, [fp, #-8]
     348:	e1a03001 	mov	r3, r1
     34c:	e54b3009 	strb	r3, [fp, #-9]
     350:	ea000009 	b	37c <strchr+0x44>
     354:	e51b3008 	ldr	r3, [fp, #-8]
     358:	e5d33000 	ldrb	r3, [r3]
     35c:	e55b2009 	ldrb	r2, [fp, #-9]
     360:	e1520003 	cmp	r2, r3
     364:	1a000001 	bne	370 <strchr+0x38>
     368:	e51b3008 	ldr	r3, [fp, #-8]
     36c:	ea000007 	b	390 <strchr+0x58>
     370:	e51b3008 	ldr	r3, [fp, #-8]
     374:	e2833001 	add	r3, r3, #1
     378:	e50b3008 	str	r3, [fp, #-8]
     37c:	e51b3008 	ldr	r3, [fp, #-8]
     380:	e5d33000 	ldrb	r3, [r3]
     384:	e3530000 	cmp	r3, #0
     388:	1afffff1 	bne	354 <strchr+0x1c>
     38c:	e3a03000 	mov	r3, #0
     390:	e1a00003 	mov	r0, r3
     394:	e28bd000 	add	sp, fp, #0
     398:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     39c:	e12fff1e 	bx	lr

000003a0 <atoi>:
     3a0:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     3a4:	e28db000 	add	fp, sp, #0
     3a8:	e24dd014 	sub	sp, sp, #20
     3ac:	e50b0010 	str	r0, [fp, #-16]
     3b0:	e3a03000 	mov	r3, #0
     3b4:	e50b3008 	str	r3, [fp, #-8]
     3b8:	e3a03001 	mov	r3, #1
     3bc:	e50b300c 	str	r3, [fp, #-12]
     3c0:	ea000002 	b	3d0 <atoi+0x30>
     3c4:	e51b3010 	ldr	r3, [fp, #-16]
     3c8:	e2833001 	add	r3, r3, #1
     3cc:	e50b3010 	str	r3, [fp, #-16]
     3d0:	e51b3010 	ldr	r3, [fp, #-16]
     3d4:	e5d33000 	ldrb	r3, [r3]
     3d8:	e3530020 	cmp	r3, #32
     3dc:	0afffff8 	beq	3c4 <atoi+0x24>
     3e0:	e51b3010 	ldr	r3, [fp, #-16]
     3e4:	e5d33000 	ldrb	r3, [r3]
     3e8:	e3530009 	cmp	r3, #9
     3ec:	0afffff4 	beq	3c4 <atoi+0x24>
     3f0:	e51b3010 	ldr	r3, [fp, #-16]
     3f4:	e5d33000 	ldrb	r3, [r3]
     3f8:	e353002d 	cmp	r3, #45	; 0x2d
     3fc:	1a000013 	bne	450 <atoi+0xb0>
     400:	e3e03000 	mvn	r3, #0
     404:	e50b300c 	str	r3, [fp, #-12]
     408:	e51b3010 	ldr	r3, [fp, #-16]
     40c:	e2833001 	add	r3, r3, #1
     410:	e50b3010 	str	r3, [fp, #-16]
     414:	ea00000d 	b	450 <atoi+0xb0>
     418:	e51b2008 	ldr	r2, [fp, #-8]
     41c:	e1a03002 	mov	r3, r2
     420:	e1a03103 	lsl	r3, r3, #2
     424:	e0833002 	add	r3, r3, r2
     428:	e1a03083 	lsl	r3, r3, #1
     42c:	e1a02003 	mov	r2, r3
     430:	e51b3010 	ldr	r3, [fp, #-16]
     434:	e5d33000 	ldrb	r3, [r3]
     438:	e2433030 	sub	r3, r3, #48	; 0x30
     43c:	e0823003 	add	r3, r2, r3
     440:	e50b3008 	str	r3, [fp, #-8]
     444:	e51b3010 	ldr	r3, [fp, #-16]
     448:	e2833001 	add	r3, r3, #1
     44c:	e50b3010 	str	r3, [fp, #-16]
     450:	e51b3010 	ldr	r3, [fp, #-16]
     454:	e5d33000 	ldrb	r3, [r3]
     458:	e353002f 	cmp	r3, #47	; 0x2f
     45c:	9a000003 	bls	470 <atoi+0xd0>
     460:	e51b3010 	ldr	r3, [fp, #-16]
     464:	e5d33000 	ldrb	r3, [r3]
     468:	e3530039 	cmp	r3, #57	; 0x39
     46c:	9affffe9 	bls	418 <atoi+0x78>
     470:	e51b300c 	ldr	r3, [fp, #-12]
     474:	e51b2008 	ldr	r2, [fp, #-8]
     478:	e0030392 	mul	r3, r2, r3
     47c:	e1a00003 	mov	r0, r3
     480:	e28bd000 	add	sp, fp, #0
     484:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     488:	e12fff1e 	bx	lr

0000048c <strlen>:
     48c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     490:	e28db000 	add	fp, sp, #0
     494:	e24dd014 	sub	sp, sp, #20
     498:	e50b0010 	str	r0, [fp, #-16]
     49c:	e3a03000 	mov	r3, #0
     4a0:	e50b3008 	str	r3, [fp, #-8]
     4a4:	ea000002 	b	4b4 <strlen+0x28>
     4a8:	e51b3008 	ldr	r3, [fp, #-8]
     4ac:	e2833001 	add	r3, r3, #1
     4b0:	e50b3008 	str	r3, [fp, #-8]
     4b4:	e51b3008 	ldr	r3, [fp, #-8]
     4b8:	e51b2010 	ldr	r2, [fp, #-16]
     4bc:	e0823003 	add	r3, r2, r3
     4c0:	e5d33000 	ldrb	r3, [r3]
     4c4:	e3530000 	cmp	r3, #0
     4c8:	1afffff6 	bne	4a8 <strlen+0x1c>
     4cc:	e51b3008 	ldr	r3, [fp, #-8]
     4d0:	e1a00003 	mov	r0, r3
     4d4:	e28bd000 	add	sp, fp, #0
     4d8:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     4dc:	e12fff1e 	bx	lr

000004e0 <memmove>:
     4e0:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     4e4:	e28db000 	add	fp, sp, #0
     4e8:	e24dd01c 	sub	sp, sp, #28
     4ec:	e50b0010 	str	r0, [fp, #-16]
     4f0:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     4f4:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     4f8:	e51b3010 	ldr	r3, [fp, #-16]
     4fc:	e50b3008 	str	r3, [fp, #-8]
     500:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     504:	e50b300c 	str	r3, [fp, #-12]
     508:	e51b200c 	ldr	r2, [fp, #-12]
     50c:	e51b3008 	ldr	r3, [fp, #-8]
     510:	e1520003 	cmp	r2, r3
     514:	2a000020 	bcs	59c <memmove+0xbc>
     518:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     51c:	e51b200c 	ldr	r2, [fp, #-12]
     520:	e0823003 	add	r3, r2, r3
     524:	e50b300c 	str	r3, [fp, #-12]
     528:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     52c:	e51b2008 	ldr	r2, [fp, #-8]
     530:	e0823003 	add	r3, r2, r3
     534:	e50b3008 	str	r3, [fp, #-8]
     538:	ea000009 	b	564 <memmove+0x84>
     53c:	e51b300c 	ldr	r3, [fp, #-12]
     540:	e2433001 	sub	r3, r3, #1
     544:	e50b300c 	str	r3, [fp, #-12]
     548:	e51b3008 	ldr	r3, [fp, #-8]
     54c:	e2433001 	sub	r3, r3, #1
     550:	e50b3008 	str	r3, [fp, #-8]
     554:	e51b300c 	ldr	r3, [fp, #-12]
     558:	e5d32000 	ldrb	r2, [r3]
     55c:	e51b3008 	ldr	r3, [fp, #-8]
     560:	e5c32000 	strb	r2, [r3]
     564:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     568:	e2432001 	sub	r2, r3, #1
     56c:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     570:	e3530000 	cmp	r3, #0
     574:	cafffff0 	bgt	53c <memmove+0x5c>
     578:	ea00000c 	b	5b0 <memmove+0xd0>
     57c:	e51b200c 	ldr	r2, [fp, #-12]
     580:	e2823001 	add	r3, r2, #1
     584:	e50b300c 	str	r3, [fp, #-12]
     588:	e51b3008 	ldr	r3, [fp, #-8]
     58c:	e2831001 	add	r1, r3, #1
     590:	e50b1008 	str	r1, [fp, #-8]
     594:	e5d22000 	ldrb	r2, [r2]
     598:	e5c32000 	strb	r2, [r3]
     59c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     5a0:	e2432001 	sub	r2, r3, #1
     5a4:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     5a8:	e3530000 	cmp	r3, #0
     5ac:	cafffff2 	bgt	57c <memmove+0x9c>
     5b0:	e51b3010 	ldr	r3, [fp, #-16]
     5b4:	e1a00003 	mov	r0, r3
     5b8:	e28bd000 	add	sp, fp, #0
     5bc:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     5c0:	e12fff1e 	bx	lr

000005c4 <stat>:
     5c4:	e92d4800 	push	{fp, lr}
     5c8:	e28db004 	add	fp, sp, #4
     5cc:	e24dd010 	sub	sp, sp, #16
     5d0:	e50b0010 	str	r0, [fp, #-16]
     5d4:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     5d8:	e3a01000 	mov	r1, #0
     5dc:	e51b0010 	ldr	r0, [fp, #-16]
     5e0:	eb000060 	bl	768 <open>
     5e4:	e50b0008 	str	r0, [fp, #-8]
     5e8:	e51b3008 	ldr	r3, [fp, #-8]
     5ec:	e3530000 	cmp	r3, #0
     5f0:	aa000001 	bge	5fc <stat+0x38>
     5f4:	e3e03000 	mvn	r3, #0
     5f8:	ea000006 	b	618 <stat+0x54>
     5fc:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
     600:	e51b0008 	ldr	r0, [fp, #-8]
     604:	eb000072 	bl	7d4 <fstat>
     608:	e50b000c 	str	r0, [fp, #-12]
     60c:	e51b0008 	ldr	r0, [fp, #-8]
     610:	eb000039 	bl	6fc <close>
     614:	e51b300c 	ldr	r3, [fp, #-12]
     618:	e1a00003 	mov	r0, r3
     61c:	e24bd004 	sub	sp, fp, #4
     620:	e8bd8800 	pop	{fp, pc}

00000624 <fork>:
     624:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     628:	e1a04003 	mov	r4, r3
     62c:	e1a03002 	mov	r3, r2
     630:	e1a02001 	mov	r2, r1
     634:	e1a01000 	mov	r1, r0
     638:	e3a00001 	mov	r0, #1
     63c:	ef000000 	svc	0x00000000
     640:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     644:	e12fff1e 	bx	lr

00000648 <exit>:
     648:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     64c:	e1a04003 	mov	r4, r3
     650:	e1a03002 	mov	r3, r2
     654:	e1a02001 	mov	r2, r1
     658:	e1a01000 	mov	r1, r0
     65c:	e3a00002 	mov	r0, #2
     660:	ef000000 	svc	0x00000000
     664:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     668:	e12fff1e 	bx	lr

0000066c <wait>:
     66c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     670:	e1a04003 	mov	r4, r3
     674:	e1a03002 	mov	r3, r2
     678:	e1a02001 	mov	r2, r1
     67c:	e1a01000 	mov	r1, r0
     680:	e3a00003 	mov	r0, #3
     684:	ef000000 	svc	0x00000000
     688:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     68c:	e12fff1e 	bx	lr

00000690 <pipe>:
     690:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     694:	e1a04003 	mov	r4, r3
     698:	e1a03002 	mov	r3, r2
     69c:	e1a02001 	mov	r2, r1
     6a0:	e1a01000 	mov	r1, r0
     6a4:	e3a00004 	mov	r0, #4
     6a8:	ef000000 	svc	0x00000000
     6ac:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     6b0:	e12fff1e 	bx	lr

000006b4 <read>:
     6b4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6b8:	e1a04003 	mov	r4, r3
     6bc:	e1a03002 	mov	r3, r2
     6c0:	e1a02001 	mov	r2, r1
     6c4:	e1a01000 	mov	r1, r0
     6c8:	e3a00005 	mov	r0, #5
     6cc:	ef000000 	svc	0x00000000
     6d0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     6d4:	e12fff1e 	bx	lr

000006d8 <write>:
     6d8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6dc:	e1a04003 	mov	r4, r3
     6e0:	e1a03002 	mov	r3, r2
     6e4:	e1a02001 	mov	r2, r1
     6e8:	e1a01000 	mov	r1, r0
     6ec:	e3a00010 	mov	r0, #16
     6f0:	ef000000 	svc	0x00000000
     6f4:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     6f8:	e12fff1e 	bx	lr

000006fc <close>:
     6fc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     700:	e1a04003 	mov	r4, r3
     704:	e1a03002 	mov	r3, r2
     708:	e1a02001 	mov	r2, r1
     70c:	e1a01000 	mov	r1, r0
     710:	e3a00015 	mov	r0, #21
     714:	ef000000 	svc	0x00000000
     718:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     71c:	e12fff1e 	bx	lr

00000720 <kill>:
     720:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     724:	e1a04003 	mov	r4, r3
     728:	e1a03002 	mov	r3, r2
     72c:	e1a02001 	mov	r2, r1
     730:	e1a01000 	mov	r1, r0
     734:	e3a00006 	mov	r0, #6
     738:	ef000000 	svc	0x00000000
     73c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     740:	e12fff1e 	bx	lr

00000744 <exec>:
     744:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     748:	e1a04003 	mov	r4, r3
     74c:	e1a03002 	mov	r3, r2
     750:	e1a02001 	mov	r2, r1
     754:	e1a01000 	mov	r1, r0
     758:	e3a00007 	mov	r0, #7
     75c:	ef000000 	svc	0x00000000
     760:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     764:	e12fff1e 	bx	lr

00000768 <open>:
     768:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     76c:	e1a04003 	mov	r4, r3
     770:	e1a03002 	mov	r3, r2
     774:	e1a02001 	mov	r2, r1
     778:	e1a01000 	mov	r1, r0
     77c:	e3a0000f 	mov	r0, #15
     780:	ef000000 	svc	0x00000000
     784:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     788:	e12fff1e 	bx	lr

0000078c <mknod>:
     78c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     790:	e1a04003 	mov	r4, r3
     794:	e1a03002 	mov	r3, r2
     798:	e1a02001 	mov	r2, r1
     79c:	e1a01000 	mov	r1, r0
     7a0:	e3a00011 	mov	r0, #17
     7a4:	ef000000 	svc	0x00000000
     7a8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7ac:	e12fff1e 	bx	lr

000007b0 <unlink>:
     7b0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7b4:	e1a04003 	mov	r4, r3
     7b8:	e1a03002 	mov	r3, r2
     7bc:	e1a02001 	mov	r2, r1
     7c0:	e1a01000 	mov	r1, r0
     7c4:	e3a00012 	mov	r0, #18
     7c8:	ef000000 	svc	0x00000000
     7cc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7d0:	e12fff1e 	bx	lr

000007d4 <fstat>:
     7d4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7d8:	e1a04003 	mov	r4, r3
     7dc:	e1a03002 	mov	r3, r2
     7e0:	e1a02001 	mov	r2, r1
     7e4:	e1a01000 	mov	r1, r0
     7e8:	e3a00008 	mov	r0, #8
     7ec:	ef000000 	svc	0x00000000
     7f0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7f4:	e12fff1e 	bx	lr

000007f8 <link>:
     7f8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7fc:	e1a04003 	mov	r4, r3
     800:	e1a03002 	mov	r3, r2
     804:	e1a02001 	mov	r2, r1
     808:	e1a01000 	mov	r1, r0
     80c:	e3a00013 	mov	r0, #19
     810:	ef000000 	svc	0x00000000
     814:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     818:	e12fff1e 	bx	lr

0000081c <mkdir>:
     81c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     820:	e1a04003 	mov	r4, r3
     824:	e1a03002 	mov	r3, r2
     828:	e1a02001 	mov	r2, r1
     82c:	e1a01000 	mov	r1, r0
     830:	e3a00014 	mov	r0, #20
     834:	ef000000 	svc	0x00000000
     838:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     83c:	e12fff1e 	bx	lr

00000840 <chdir>:
     840:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     844:	e1a04003 	mov	r4, r3
     848:	e1a03002 	mov	r3, r2
     84c:	e1a02001 	mov	r2, r1
     850:	e1a01000 	mov	r1, r0
     854:	e3a00009 	mov	r0, #9
     858:	ef000000 	svc	0x00000000
     85c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     860:	e12fff1e 	bx	lr

00000864 <dup>:
     864:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     868:	e1a04003 	mov	r4, r3
     86c:	e1a03002 	mov	r3, r2
     870:	e1a02001 	mov	r2, r1
     874:	e1a01000 	mov	r1, r0
     878:	e3a0000a 	mov	r0, #10
     87c:	ef000000 	svc	0x00000000
     880:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     884:	e12fff1e 	bx	lr

00000888 <getpid>:
     888:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     88c:	e1a04003 	mov	r4, r3
     890:	e1a03002 	mov	r3, r2
     894:	e1a02001 	mov	r2, r1
     898:	e1a01000 	mov	r1, r0
     89c:	e3a0000b 	mov	r0, #11
     8a0:	ef000000 	svc	0x00000000
     8a4:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     8a8:	e12fff1e 	bx	lr

000008ac <sbrk>:
     8ac:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     8b0:	e1a04003 	mov	r4, r3
     8b4:	e1a03002 	mov	r3, r2
     8b8:	e1a02001 	mov	r2, r1
     8bc:	e1a01000 	mov	r1, r0
     8c0:	e3a0000c 	mov	r0, #12
     8c4:	ef000000 	svc	0x00000000
     8c8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     8cc:	e12fff1e 	bx	lr

000008d0 <sleep>:
     8d0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     8d4:	e1a04003 	mov	r4, r3
     8d8:	e1a03002 	mov	r3, r2
     8dc:	e1a02001 	mov	r2, r1
     8e0:	e1a01000 	mov	r1, r0
     8e4:	e3a0000d 	mov	r0, #13
     8e8:	ef000000 	svc	0x00000000
     8ec:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     8f0:	e12fff1e 	bx	lr

000008f4 <uptime>:
     8f4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     8f8:	e1a04003 	mov	r4, r3
     8fc:	e1a03002 	mov	r3, r2
     900:	e1a02001 	mov	r2, r1
     904:	e1a01000 	mov	r1, r0
     908:	e3a0000e 	mov	r0, #14
     90c:	ef000000 	svc	0x00000000
     910:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     914:	e12fff1e 	bx	lr

00000918 <ps>:
     918:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     91c:	e1a04003 	mov	r4, r3
     920:	e1a03002 	mov	r3, r2
     924:	e1a02001 	mov	r2, r1
     928:	e1a01000 	mov	r1, r0
     92c:	e3a00016 	mov	r0, #22
     930:	ef000000 	svc	0x00000000
     934:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     938:	e12fff1e 	bx	lr

0000093c <putc>:
     93c:	e92d4800 	push	{fp, lr}
     940:	e28db004 	add	fp, sp, #4
     944:	e24dd008 	sub	sp, sp, #8
     948:	e50b0008 	str	r0, [fp, #-8]
     94c:	e1a03001 	mov	r3, r1
     950:	e54b3009 	strb	r3, [fp, #-9]
     954:	e24b3009 	sub	r3, fp, #9
     958:	e3a02001 	mov	r2, #1
     95c:	e1a01003 	mov	r1, r3
     960:	e51b0008 	ldr	r0, [fp, #-8]
     964:	ebffff5b 	bl	6d8 <write>
     968:	e59f3018 	ldr	r3, [pc, #24]	; 988 <putc+0x4c>
     96c:	e5933000 	ldr	r3, [r3]
     970:	e2833001 	add	r3, r3, #1
     974:	e59f200c 	ldr	r2, [pc, #12]	; 988 <putc+0x4c>
     978:	e5823000 	str	r3, [r2]
     97c:	e1a00000 	nop			; (mov r0, r0)
     980:	e24bd004 	sub	sp, fp, #4
     984:	e8bd8800 	pop	{fp, pc}
     988:	000011e4 	.word	0x000011e4

0000098c <printint>:
     98c:	e92d4800 	push	{fp, lr}
     990:	e28db004 	add	fp, sp, #4
     994:	e24dd030 	sub	sp, sp, #48	; 0x30
     998:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
     99c:	e50b102c 	str	r1, [fp, #-44]	; 0xffffffd4
     9a0:	e50b2030 	str	r2, [fp, #-48]	; 0xffffffd0
     9a4:	e50b3034 	str	r3, [fp, #-52]	; 0xffffffcc
     9a8:	e3a03000 	mov	r3, #0
     9ac:	e50b300c 	str	r3, [fp, #-12]
     9b0:	e51b3034 	ldr	r3, [fp, #-52]	; 0xffffffcc
     9b4:	e3530000 	cmp	r3, #0
     9b8:	0a000008 	beq	9e0 <printint+0x54>
     9bc:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     9c0:	e3530000 	cmp	r3, #0
     9c4:	aa000005 	bge	9e0 <printint+0x54>
     9c8:	e3a03001 	mov	r3, #1
     9cc:	e50b300c 	str	r3, [fp, #-12]
     9d0:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     9d4:	e2633000 	rsb	r3, r3, #0
     9d8:	e50b3010 	str	r3, [fp, #-16]
     9dc:	ea000001 	b	9e8 <printint+0x5c>
     9e0:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     9e4:	e50b3010 	str	r3, [fp, #-16]
     9e8:	e3a03000 	mov	r3, #0
     9ec:	e50b3008 	str	r3, [fp, #-8]
     9f0:	e51b2030 	ldr	r2, [fp, #-48]	; 0xffffffd0
     9f4:	e51b3010 	ldr	r3, [fp, #-16]
     9f8:	e1a01002 	mov	r1, r2
     9fc:	e1a00003 	mov	r0, r3
     a00:	eb0001da 	bl	1170 <__aeabi_uidivmod>
     a04:	e1a03001 	mov	r3, r1
     a08:	e1a01003 	mov	r1, r3
     a0c:	e51b3008 	ldr	r3, [fp, #-8]
     a10:	e2832001 	add	r2, r3, #1
     a14:	e50b2008 	str	r2, [fp, #-8]
     a18:	e59f20a0 	ldr	r2, [pc, #160]	; ac0 <printint+0x134>
     a1c:	e7d22001 	ldrb	r2, [r2, r1]
     a20:	e2433004 	sub	r3, r3, #4
     a24:	e083300b 	add	r3, r3, fp
     a28:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     a2c:	e51b3030 	ldr	r3, [fp, #-48]	; 0xffffffd0
     a30:	e1a01003 	mov	r1, r3
     a34:	e51b0010 	ldr	r0, [fp, #-16]
     a38:	eb00018f 	bl	107c <__udivsi3>
     a3c:	e1a03000 	mov	r3, r0
     a40:	e50b3010 	str	r3, [fp, #-16]
     a44:	e51b3010 	ldr	r3, [fp, #-16]
     a48:	e3530000 	cmp	r3, #0
     a4c:	1affffe7 	bne	9f0 <printint+0x64>
     a50:	e51b300c 	ldr	r3, [fp, #-12]
     a54:	e3530000 	cmp	r3, #0
     a58:	0a00000e 	beq	a98 <printint+0x10c>
     a5c:	e51b3008 	ldr	r3, [fp, #-8]
     a60:	e2832001 	add	r2, r3, #1
     a64:	e50b2008 	str	r2, [fp, #-8]
     a68:	e2433004 	sub	r3, r3, #4
     a6c:	e083300b 	add	r3, r3, fp
     a70:	e3a0202d 	mov	r2, #45	; 0x2d
     a74:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     a78:	ea000006 	b	a98 <printint+0x10c>
     a7c:	e24b2020 	sub	r2, fp, #32
     a80:	e51b3008 	ldr	r3, [fp, #-8]
     a84:	e0823003 	add	r3, r2, r3
     a88:	e5d33000 	ldrb	r3, [r3]
     a8c:	e1a01003 	mov	r1, r3
     a90:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
     a94:	ebffffa8 	bl	93c <putc>
     a98:	e51b3008 	ldr	r3, [fp, #-8]
     a9c:	e2433001 	sub	r3, r3, #1
     aa0:	e50b3008 	str	r3, [fp, #-8]
     aa4:	e51b3008 	ldr	r3, [fp, #-8]
     aa8:	e3530000 	cmp	r3, #0
     aac:	aafffff2 	bge	a7c <printint+0xf0>
     ab0:	e1a00000 	nop			; (mov r0, r0)
     ab4:	e1a00000 	nop			; (mov r0, r0)
     ab8:	e24bd004 	sub	sp, fp, #4
     abc:	e8bd8800 	pop	{fp, pc}
     ac0:	000011d0 	.word	0x000011d0

00000ac4 <printf>:
     ac4:	e92d000e 	push	{r1, r2, r3}
     ac8:	e92d4800 	push	{fp, lr}
     acc:	e28db004 	add	fp, sp, #4
     ad0:	e24dd024 	sub	sp, sp, #36	; 0x24
     ad4:	e50b0024 	str	r0, [fp, #-36]	; 0xffffffdc
     ad8:	e59f3228 	ldr	r3, [pc, #552]	; d08 <printf+0x244>
     adc:	e3a02000 	mov	r2, #0
     ae0:	e5832000 	str	r2, [r3]
     ae4:	e3a03000 	mov	r3, #0
     ae8:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     aec:	e28b3008 	add	r3, fp, #8
     af0:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     af4:	e3a03000 	mov	r3, #0
     af8:	e50b3010 	str	r3, [fp, #-16]
     afc:	ea000074 	b	cd4 <printf+0x210>
     b00:	e59b2004 	ldr	r2, [fp, #4]
     b04:	e51b3010 	ldr	r3, [fp, #-16]
     b08:	e0823003 	add	r3, r2, r3
     b0c:	e5d33000 	ldrb	r3, [r3]
     b10:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
     b14:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     b18:	e3530000 	cmp	r3, #0
     b1c:	1a00000b 	bne	b50 <printf+0x8c>
     b20:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b24:	e3530025 	cmp	r3, #37	; 0x25
     b28:	1a000002 	bne	b38 <printf+0x74>
     b2c:	e3a03025 	mov	r3, #37	; 0x25
     b30:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     b34:	ea000063 	b	cc8 <printf+0x204>
     b38:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b3c:	e6ef3073 	uxtb	r3, r3
     b40:	e1a01003 	mov	r1, r3
     b44:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b48:	ebffff7b 	bl	93c <putc>
     b4c:	ea00005d 	b	cc8 <printf+0x204>
     b50:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     b54:	e3530025 	cmp	r3, #37	; 0x25
     b58:	1a00005a 	bne	cc8 <printf+0x204>
     b5c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b60:	e3530064 	cmp	r3, #100	; 0x64
     b64:	1a00000a 	bne	b94 <printf+0xd0>
     b68:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b6c:	e5933000 	ldr	r3, [r3]
     b70:	e1a01003 	mov	r1, r3
     b74:	e3a03001 	mov	r3, #1
     b78:	e3a0200a 	mov	r2, #10
     b7c:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b80:	ebffff81 	bl	98c <printint>
     b84:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b88:	e2833004 	add	r3, r3, #4
     b8c:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     b90:	ea00004a 	b	cc0 <printf+0x1fc>
     b94:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b98:	e3530078 	cmp	r3, #120	; 0x78
     b9c:	0a000002 	beq	bac <printf+0xe8>
     ba0:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     ba4:	e3530070 	cmp	r3, #112	; 0x70
     ba8:	1a00000a 	bne	bd8 <printf+0x114>
     bac:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     bb0:	e5933000 	ldr	r3, [r3]
     bb4:	e1a01003 	mov	r1, r3
     bb8:	e3a03000 	mov	r3, #0
     bbc:	e3a02010 	mov	r2, #16
     bc0:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     bc4:	ebffff70 	bl	98c <printint>
     bc8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     bcc:	e2833004 	add	r3, r3, #4
     bd0:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     bd4:	ea000039 	b	cc0 <printf+0x1fc>
     bd8:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     bdc:	e3530073 	cmp	r3, #115	; 0x73
     be0:	1a000018 	bne	c48 <printf+0x184>
     be4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     be8:	e5933000 	ldr	r3, [r3]
     bec:	e50b300c 	str	r3, [fp, #-12]
     bf0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     bf4:	e2833004 	add	r3, r3, #4
     bf8:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     bfc:	e51b300c 	ldr	r3, [fp, #-12]
     c00:	e3530000 	cmp	r3, #0
     c04:	1a00000a 	bne	c34 <printf+0x170>
     c08:	e59f30fc 	ldr	r3, [pc, #252]	; d0c <printf+0x248>
     c0c:	e50b300c 	str	r3, [fp, #-12]
     c10:	ea000007 	b	c34 <printf+0x170>
     c14:	e51b300c 	ldr	r3, [fp, #-12]
     c18:	e5d33000 	ldrb	r3, [r3]
     c1c:	e1a01003 	mov	r1, r3
     c20:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     c24:	ebffff44 	bl	93c <putc>
     c28:	e51b300c 	ldr	r3, [fp, #-12]
     c2c:	e2833001 	add	r3, r3, #1
     c30:	e50b300c 	str	r3, [fp, #-12]
     c34:	e51b300c 	ldr	r3, [fp, #-12]
     c38:	e5d33000 	ldrb	r3, [r3]
     c3c:	e3530000 	cmp	r3, #0
     c40:	1afffff3 	bne	c14 <printf+0x150>
     c44:	ea00001d 	b	cc0 <printf+0x1fc>
     c48:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     c4c:	e3530063 	cmp	r3, #99	; 0x63
     c50:	1a000009 	bne	c7c <printf+0x1b8>
     c54:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     c58:	e5933000 	ldr	r3, [r3]
     c5c:	e6ef3073 	uxtb	r3, r3
     c60:	e1a01003 	mov	r1, r3
     c64:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     c68:	ebffff33 	bl	93c <putc>
     c6c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     c70:	e2833004 	add	r3, r3, #4
     c74:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     c78:	ea000010 	b	cc0 <printf+0x1fc>
     c7c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     c80:	e3530025 	cmp	r3, #37	; 0x25
     c84:	1a000005 	bne	ca0 <printf+0x1dc>
     c88:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     c8c:	e6ef3073 	uxtb	r3, r3
     c90:	e1a01003 	mov	r1, r3
     c94:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     c98:	ebffff27 	bl	93c <putc>
     c9c:	ea000007 	b	cc0 <printf+0x1fc>
     ca0:	e3a01025 	mov	r1, #37	; 0x25
     ca4:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     ca8:	ebffff23 	bl	93c <putc>
     cac:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     cb0:	e6ef3073 	uxtb	r3, r3
     cb4:	e1a01003 	mov	r1, r3
     cb8:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     cbc:	ebffff1e 	bl	93c <putc>
     cc0:	e3a03000 	mov	r3, #0
     cc4:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     cc8:	e51b3010 	ldr	r3, [fp, #-16]
     ccc:	e2833001 	add	r3, r3, #1
     cd0:	e50b3010 	str	r3, [fp, #-16]
     cd4:	e59b2004 	ldr	r2, [fp, #4]
     cd8:	e51b3010 	ldr	r3, [fp, #-16]
     cdc:	e0823003 	add	r3, r2, r3
     ce0:	e5d33000 	ldrb	r3, [r3]
     ce4:	e3530000 	cmp	r3, #0
     ce8:	1affff84 	bne	b00 <printf+0x3c>
     cec:	e59f3014 	ldr	r3, [pc, #20]	; d08 <printf+0x244>
     cf0:	e5933000 	ldr	r3, [r3]
     cf4:	e1a00003 	mov	r0, r3
     cf8:	e24bd004 	sub	sp, fp, #4
     cfc:	e8bd4800 	pop	{fp, lr}
     d00:	e28dd00c 	add	sp, sp, #12
     d04:	e12fff1e 	bx	lr
     d08:	000011e4 	.word	0x000011e4
     d0c:	000011c8 	.word	0x000011c8

00000d10 <free>:
     d10:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     d14:	e28db000 	add	fp, sp, #0
     d18:	e24dd014 	sub	sp, sp, #20
     d1c:	e50b0010 	str	r0, [fp, #-16]
     d20:	e51b3010 	ldr	r3, [fp, #-16]
     d24:	e2433008 	sub	r3, r3, #8
     d28:	e50b300c 	str	r3, [fp, #-12]
     d2c:	e59f3154 	ldr	r3, [pc, #340]	; e88 <free+0x178>
     d30:	e5933000 	ldr	r3, [r3]
     d34:	e50b3008 	str	r3, [fp, #-8]
     d38:	ea000010 	b	d80 <free+0x70>
     d3c:	e51b3008 	ldr	r3, [fp, #-8]
     d40:	e5933000 	ldr	r3, [r3]
     d44:	e51b2008 	ldr	r2, [fp, #-8]
     d48:	e1520003 	cmp	r2, r3
     d4c:	3a000008 	bcc	d74 <free+0x64>
     d50:	e51b200c 	ldr	r2, [fp, #-12]
     d54:	e51b3008 	ldr	r3, [fp, #-8]
     d58:	e1520003 	cmp	r2, r3
     d5c:	8a000010 	bhi	da4 <free+0x94>
     d60:	e51b3008 	ldr	r3, [fp, #-8]
     d64:	e5933000 	ldr	r3, [r3]
     d68:	e51b200c 	ldr	r2, [fp, #-12]
     d6c:	e1520003 	cmp	r2, r3
     d70:	3a00000b 	bcc	da4 <free+0x94>
     d74:	e51b3008 	ldr	r3, [fp, #-8]
     d78:	e5933000 	ldr	r3, [r3]
     d7c:	e50b3008 	str	r3, [fp, #-8]
     d80:	e51b200c 	ldr	r2, [fp, #-12]
     d84:	e51b3008 	ldr	r3, [fp, #-8]
     d88:	e1520003 	cmp	r2, r3
     d8c:	9affffea 	bls	d3c <free+0x2c>
     d90:	e51b3008 	ldr	r3, [fp, #-8]
     d94:	e5933000 	ldr	r3, [r3]
     d98:	e51b200c 	ldr	r2, [fp, #-12]
     d9c:	e1520003 	cmp	r2, r3
     da0:	2affffe5 	bcs	d3c <free+0x2c>
     da4:	e51b300c 	ldr	r3, [fp, #-12]
     da8:	e5933004 	ldr	r3, [r3, #4]
     dac:	e1a03183 	lsl	r3, r3, #3
     db0:	e51b200c 	ldr	r2, [fp, #-12]
     db4:	e0822003 	add	r2, r2, r3
     db8:	e51b3008 	ldr	r3, [fp, #-8]
     dbc:	e5933000 	ldr	r3, [r3]
     dc0:	e1520003 	cmp	r2, r3
     dc4:	1a00000d 	bne	e00 <free+0xf0>
     dc8:	e51b300c 	ldr	r3, [fp, #-12]
     dcc:	e5932004 	ldr	r2, [r3, #4]
     dd0:	e51b3008 	ldr	r3, [fp, #-8]
     dd4:	e5933000 	ldr	r3, [r3]
     dd8:	e5933004 	ldr	r3, [r3, #4]
     ddc:	e0822003 	add	r2, r2, r3
     de0:	e51b300c 	ldr	r3, [fp, #-12]
     de4:	e5832004 	str	r2, [r3, #4]
     de8:	e51b3008 	ldr	r3, [fp, #-8]
     dec:	e5933000 	ldr	r3, [r3]
     df0:	e5932000 	ldr	r2, [r3]
     df4:	e51b300c 	ldr	r3, [fp, #-12]
     df8:	e5832000 	str	r2, [r3]
     dfc:	ea000003 	b	e10 <free+0x100>
     e00:	e51b3008 	ldr	r3, [fp, #-8]
     e04:	e5932000 	ldr	r2, [r3]
     e08:	e51b300c 	ldr	r3, [fp, #-12]
     e0c:	e5832000 	str	r2, [r3]
     e10:	e51b3008 	ldr	r3, [fp, #-8]
     e14:	e5933004 	ldr	r3, [r3, #4]
     e18:	e1a03183 	lsl	r3, r3, #3
     e1c:	e51b2008 	ldr	r2, [fp, #-8]
     e20:	e0823003 	add	r3, r2, r3
     e24:	e51b200c 	ldr	r2, [fp, #-12]
     e28:	e1520003 	cmp	r2, r3
     e2c:	1a00000b 	bne	e60 <free+0x150>
     e30:	e51b3008 	ldr	r3, [fp, #-8]
     e34:	e5932004 	ldr	r2, [r3, #4]
     e38:	e51b300c 	ldr	r3, [fp, #-12]
     e3c:	e5933004 	ldr	r3, [r3, #4]
     e40:	e0822003 	add	r2, r2, r3
     e44:	e51b3008 	ldr	r3, [fp, #-8]
     e48:	e5832004 	str	r2, [r3, #4]
     e4c:	e51b300c 	ldr	r3, [fp, #-12]
     e50:	e5932000 	ldr	r2, [r3]
     e54:	e51b3008 	ldr	r3, [fp, #-8]
     e58:	e5832000 	str	r2, [r3]
     e5c:	ea000002 	b	e6c <free+0x15c>
     e60:	e51b3008 	ldr	r3, [fp, #-8]
     e64:	e51b200c 	ldr	r2, [fp, #-12]
     e68:	e5832000 	str	r2, [r3]
     e6c:	e59f2014 	ldr	r2, [pc, #20]	; e88 <free+0x178>
     e70:	e51b3008 	ldr	r3, [fp, #-8]
     e74:	e5823000 	str	r3, [r2]
     e78:	e1a00000 	nop			; (mov r0, r0)
     e7c:	e28bd000 	add	sp, fp, #0
     e80:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     e84:	e12fff1e 	bx	lr
     e88:	000011f0 	.word	0x000011f0

00000e8c <morecore>:
     e8c:	e92d4800 	push	{fp, lr}
     e90:	e28db004 	add	fp, sp, #4
     e94:	e24dd010 	sub	sp, sp, #16
     e98:	e50b0010 	str	r0, [fp, #-16]
     e9c:	e51b3010 	ldr	r3, [fp, #-16]
     ea0:	e3530a01 	cmp	r3, #4096	; 0x1000
     ea4:	2a000001 	bcs	eb0 <morecore+0x24>
     ea8:	e3a03a01 	mov	r3, #4096	; 0x1000
     eac:	e50b3010 	str	r3, [fp, #-16]
     eb0:	e51b3010 	ldr	r3, [fp, #-16]
     eb4:	e1a03183 	lsl	r3, r3, #3
     eb8:	e1a00003 	mov	r0, r3
     ebc:	ebfffe7a 	bl	8ac <sbrk>
     ec0:	e50b0008 	str	r0, [fp, #-8]
     ec4:	e51b3008 	ldr	r3, [fp, #-8]
     ec8:	e3730001 	cmn	r3, #1
     ecc:	1a000001 	bne	ed8 <morecore+0x4c>
     ed0:	e3a03000 	mov	r3, #0
     ed4:	ea00000a 	b	f04 <morecore+0x78>
     ed8:	e51b3008 	ldr	r3, [fp, #-8]
     edc:	e50b300c 	str	r3, [fp, #-12]
     ee0:	e51b300c 	ldr	r3, [fp, #-12]
     ee4:	e51b2010 	ldr	r2, [fp, #-16]
     ee8:	e5832004 	str	r2, [r3, #4]
     eec:	e51b300c 	ldr	r3, [fp, #-12]
     ef0:	e2833008 	add	r3, r3, #8
     ef4:	e1a00003 	mov	r0, r3
     ef8:	ebffff84 	bl	d10 <free>
     efc:	e59f300c 	ldr	r3, [pc, #12]	; f10 <morecore+0x84>
     f00:	e5933000 	ldr	r3, [r3]
     f04:	e1a00003 	mov	r0, r3
     f08:	e24bd004 	sub	sp, fp, #4
     f0c:	e8bd8800 	pop	{fp, pc}
     f10:	000011f0 	.word	0x000011f0

00000f14 <malloc>:
     f14:	e92d4800 	push	{fp, lr}
     f18:	e28db004 	add	fp, sp, #4
     f1c:	e24dd018 	sub	sp, sp, #24
     f20:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
     f24:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     f28:	e2833007 	add	r3, r3, #7
     f2c:	e1a031a3 	lsr	r3, r3, #3
     f30:	e2833001 	add	r3, r3, #1
     f34:	e50b3010 	str	r3, [fp, #-16]
     f38:	e59f3134 	ldr	r3, [pc, #308]	; 1074 <malloc+0x160>
     f3c:	e5933000 	ldr	r3, [r3]
     f40:	e50b300c 	str	r3, [fp, #-12]
     f44:	e51b300c 	ldr	r3, [fp, #-12]
     f48:	e3530000 	cmp	r3, #0
     f4c:	1a00000b 	bne	f80 <malloc+0x6c>
     f50:	e59f3120 	ldr	r3, [pc, #288]	; 1078 <malloc+0x164>
     f54:	e50b300c 	str	r3, [fp, #-12]
     f58:	e59f2114 	ldr	r2, [pc, #276]	; 1074 <malloc+0x160>
     f5c:	e51b300c 	ldr	r3, [fp, #-12]
     f60:	e5823000 	str	r3, [r2]
     f64:	e59f3108 	ldr	r3, [pc, #264]	; 1074 <malloc+0x160>
     f68:	e5933000 	ldr	r3, [r3]
     f6c:	e59f2104 	ldr	r2, [pc, #260]	; 1078 <malloc+0x164>
     f70:	e5823000 	str	r3, [r2]
     f74:	e59f30fc 	ldr	r3, [pc, #252]	; 1078 <malloc+0x164>
     f78:	e3a02000 	mov	r2, #0
     f7c:	e5832004 	str	r2, [r3, #4]
     f80:	e51b300c 	ldr	r3, [fp, #-12]
     f84:	e5933000 	ldr	r3, [r3]
     f88:	e50b3008 	str	r3, [fp, #-8]
     f8c:	e51b3008 	ldr	r3, [fp, #-8]
     f90:	e5933004 	ldr	r3, [r3, #4]
     f94:	e51b2010 	ldr	r2, [fp, #-16]
     f98:	e1520003 	cmp	r2, r3
     f9c:	8a00001e 	bhi	101c <malloc+0x108>
     fa0:	e51b3008 	ldr	r3, [fp, #-8]
     fa4:	e5933004 	ldr	r3, [r3, #4]
     fa8:	e51b2010 	ldr	r2, [fp, #-16]
     fac:	e1520003 	cmp	r2, r3
     fb0:	1a000004 	bne	fc8 <malloc+0xb4>
     fb4:	e51b3008 	ldr	r3, [fp, #-8]
     fb8:	e5932000 	ldr	r2, [r3]
     fbc:	e51b300c 	ldr	r3, [fp, #-12]
     fc0:	e5832000 	str	r2, [r3]
     fc4:	ea00000e 	b	1004 <malloc+0xf0>
     fc8:	e51b3008 	ldr	r3, [fp, #-8]
     fcc:	e5932004 	ldr	r2, [r3, #4]
     fd0:	e51b3010 	ldr	r3, [fp, #-16]
     fd4:	e0422003 	sub	r2, r2, r3
     fd8:	e51b3008 	ldr	r3, [fp, #-8]
     fdc:	e5832004 	str	r2, [r3, #4]
     fe0:	e51b3008 	ldr	r3, [fp, #-8]
     fe4:	e5933004 	ldr	r3, [r3, #4]
     fe8:	e1a03183 	lsl	r3, r3, #3
     fec:	e51b2008 	ldr	r2, [fp, #-8]
     ff0:	e0823003 	add	r3, r2, r3
     ff4:	e50b3008 	str	r3, [fp, #-8]
     ff8:	e51b3008 	ldr	r3, [fp, #-8]
     ffc:	e51b2010 	ldr	r2, [fp, #-16]
    1000:	e5832004 	str	r2, [r3, #4]
    1004:	e59f2068 	ldr	r2, [pc, #104]	; 1074 <malloc+0x160>
    1008:	e51b300c 	ldr	r3, [fp, #-12]
    100c:	e5823000 	str	r3, [r2]
    1010:	e51b3008 	ldr	r3, [fp, #-8]
    1014:	e2833008 	add	r3, r3, #8
    1018:	ea000012 	b	1068 <malloc+0x154>
    101c:	e59f3050 	ldr	r3, [pc, #80]	; 1074 <malloc+0x160>
    1020:	e5933000 	ldr	r3, [r3]
    1024:	e51b2008 	ldr	r2, [fp, #-8]
    1028:	e1520003 	cmp	r2, r3
    102c:	1a000007 	bne	1050 <malloc+0x13c>
    1030:	e51b0010 	ldr	r0, [fp, #-16]
    1034:	ebffff94 	bl	e8c <morecore>
    1038:	e50b0008 	str	r0, [fp, #-8]
    103c:	e51b3008 	ldr	r3, [fp, #-8]
    1040:	e3530000 	cmp	r3, #0
    1044:	1a000001 	bne	1050 <malloc+0x13c>
    1048:	e3a03000 	mov	r3, #0
    104c:	ea000005 	b	1068 <malloc+0x154>
    1050:	e51b3008 	ldr	r3, [fp, #-8]
    1054:	e50b300c 	str	r3, [fp, #-12]
    1058:	e51b3008 	ldr	r3, [fp, #-8]
    105c:	e5933000 	ldr	r3, [r3]
    1060:	e50b3008 	str	r3, [fp, #-8]
    1064:	eaffffc8 	b	f8c <malloc+0x78>
    1068:	e1a00003 	mov	r0, r3
    106c:	e24bd004 	sub	sp, fp, #4
    1070:	e8bd8800 	pop	{fp, pc}
    1074:	000011f0 	.word	0x000011f0
    1078:	000011e8 	.word	0x000011e8

0000107c <__udivsi3>:
    107c:	e2512001 	subs	r2, r1, #1
    1080:	012fff1e 	bxeq	lr
    1084:	3a000036 	bcc	1164 <__udivsi3+0xe8>
    1088:	e1500001 	cmp	r0, r1
    108c:	9a000022 	bls	111c <__udivsi3+0xa0>
    1090:	e1110002 	tst	r1, r2
    1094:	0a000023 	beq	1128 <__udivsi3+0xac>
    1098:	e311020e 	tst	r1, #-536870912	; 0xe0000000
    109c:	01a01181 	lsleq	r1, r1, #3
    10a0:	03a03008 	moveq	r3, #8
    10a4:	13a03001 	movne	r3, #1
    10a8:	e3510201 	cmp	r1, #268435456	; 0x10000000
    10ac:	31510000 	cmpcc	r1, r0
    10b0:	31a01201 	lslcc	r1, r1, #4
    10b4:	31a03203 	lslcc	r3, r3, #4
    10b8:	3afffffa 	bcc	10a8 <__udivsi3+0x2c>
    10bc:	e3510102 	cmp	r1, #-2147483648	; 0x80000000
    10c0:	31510000 	cmpcc	r1, r0
    10c4:	31a01081 	lslcc	r1, r1, #1
    10c8:	31a03083 	lslcc	r3, r3, #1
    10cc:	3afffffa 	bcc	10bc <__udivsi3+0x40>
    10d0:	e3a02000 	mov	r2, #0
    10d4:	e1500001 	cmp	r0, r1
    10d8:	20400001 	subcs	r0, r0, r1
    10dc:	21822003 	orrcs	r2, r2, r3
    10e0:	e15000a1 	cmp	r0, r1, lsr #1
    10e4:	204000a1 	subcs	r0, r0, r1, lsr #1
    10e8:	218220a3 	orrcs	r2, r2, r3, lsr #1
    10ec:	e1500121 	cmp	r0, r1, lsr #2
    10f0:	20400121 	subcs	r0, r0, r1, lsr #2
    10f4:	21822123 	orrcs	r2, r2, r3, lsr #2
    10f8:	e15001a1 	cmp	r0, r1, lsr #3
    10fc:	204001a1 	subcs	r0, r0, r1, lsr #3
    1100:	218221a3 	orrcs	r2, r2, r3, lsr #3
    1104:	e3500000 	cmp	r0, #0
    1108:	11b03223 	lsrsne	r3, r3, #4
    110c:	11a01221 	lsrne	r1, r1, #4
    1110:	1affffef 	bne	10d4 <__udivsi3+0x58>
    1114:	e1a00002 	mov	r0, r2
    1118:	e12fff1e 	bx	lr
    111c:	03a00001 	moveq	r0, #1
    1120:	13a00000 	movne	r0, #0
    1124:	e12fff1e 	bx	lr
    1128:	e3510801 	cmp	r1, #65536	; 0x10000
    112c:	21a01821 	lsrcs	r1, r1, #16
    1130:	23a02010 	movcs	r2, #16
    1134:	33a02000 	movcc	r2, #0
    1138:	e3510c01 	cmp	r1, #256	; 0x100
    113c:	21a01421 	lsrcs	r1, r1, #8
    1140:	22822008 	addcs	r2, r2, #8
    1144:	e3510010 	cmp	r1, #16
    1148:	21a01221 	lsrcs	r1, r1, #4
    114c:	22822004 	addcs	r2, r2, #4
    1150:	e3510004 	cmp	r1, #4
    1154:	82822003 	addhi	r2, r2, #3
    1158:	908220a1 	addls	r2, r2, r1, lsr #1
    115c:	e1a00230 	lsr	r0, r0, r2
    1160:	e12fff1e 	bx	lr
    1164:	e3500000 	cmp	r0, #0
    1168:	13e00000 	mvnne	r0, #0
    116c:	ea000007 	b	1190 <__aeabi_idiv0>

00001170 <__aeabi_uidivmod>:
    1170:	e3510000 	cmp	r1, #0
    1174:	0afffffa 	beq	1164 <__udivsi3+0xe8>
    1178:	e92d4003 	push	{r0, r1, lr}
    117c:	ebffffbe 	bl	107c <__udivsi3>
    1180:	e8bd4006 	pop	{r1, r2, lr}
    1184:	e0030092 	mul	r3, r2, r0
    1188:	e0411003 	sub	r1, r1, r3
    118c:	e12fff1e 	bx	lr

00001190 <__aeabi_idiv0>:
    1190:	e12fff1e 	bx	lr
