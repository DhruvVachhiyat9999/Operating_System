
_ls:     file format elf32-littlearm


Disassembly of section .text:

00000000 <fmtname>:
       0:	e92d4810 	push	{r4, fp, lr}
       4:	e28db008 	add	fp, sp, #8
       8:	e24dd014 	sub	sp, sp, #20
       c:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
      10:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
      14:	eb0001a8 	bl	6bc <strlen>
      18:	e1a03000 	mov	r3, r0
      1c:	e1a02003 	mov	r2, r3
      20:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
      24:	e0833002 	add	r3, r3, r2
      28:	e50b3010 	str	r3, [fp, #-16]
      2c:	ea000002 	b	3c <fmtname+0x3c>
      30:	e51b3010 	ldr	r3, [fp, #-16]
      34:	e2433001 	sub	r3, r3, #1
      38:	e50b3010 	str	r3, [fp, #-16]
      3c:	e51b2010 	ldr	r2, [fp, #-16]
      40:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
      44:	e1520003 	cmp	r2, r3
      48:	3a000003 	bcc	5c <fmtname+0x5c>
      4c:	e51b3010 	ldr	r3, [fp, #-16]
      50:	e5d33000 	ldrb	r3, [r3]
      54:	e353002f 	cmp	r3, #47	; 0x2f
      58:	1afffff4 	bne	30 <fmtname+0x30>
      5c:	e51b3010 	ldr	r3, [fp, #-16]
      60:	e2833001 	add	r3, r3, #1
      64:	e50b3010 	str	r3, [fp, #-16]
      68:	e51b0010 	ldr	r0, [fp, #-16]
      6c:	eb000192 	bl	6bc <strlen>
      70:	e1a03000 	mov	r3, r0
      74:	e353000d 	cmp	r3, #13
      78:	da000001 	ble	84 <fmtname+0x84>
      7c:	e51b3010 	ldr	r3, [fp, #-16]
      80:	ea000015 	b	dc <fmtname+0xdc>
      84:	e51b0010 	ldr	r0, [fp, #-16]
      88:	eb00018b 	bl	6bc <strlen>
      8c:	e1a03000 	mov	r3, r0
      90:	e1a02003 	mov	r2, r3
      94:	e51b1010 	ldr	r1, [fp, #-16]
      98:	e59f0048 	ldr	r0, [pc, #72]	; e8 <fmtname+0xe8>
      9c:	eb00019b 	bl	710 <memmove>
      a0:	e51b0010 	ldr	r0, [fp, #-16]
      a4:	eb000184 	bl	6bc <strlen>
      a8:	e1a03000 	mov	r3, r0
      ac:	e1a02003 	mov	r2, r3
      b0:	e59f3030 	ldr	r3, [pc, #48]	; e8 <fmtname+0xe8>
      b4:	e0824003 	add	r4, r2, r3
      b8:	e51b0010 	ldr	r0, [fp, #-16]
      bc:	eb00017e 	bl	6bc <strlen>
      c0:	e1a03000 	mov	r3, r0
      c4:	e263300e 	rsb	r3, r3, #14
      c8:	e1a02003 	mov	r2, r3
      cc:	e3a01020 	mov	r1, #32
      d0:	e1a00004 	mov	r0, r4
      d4:	eb00010a 	bl	504 <memset>
      d8:	e59f3008 	ldr	r3, [pc, #8]	; e8 <fmtname+0xe8>
      dc:	e1a00003 	mov	r0, r3
      e0:	e24bd008 	sub	sp, fp, #8
      e4:	e8bd8810 	pop	{r4, fp, pc}
      e8:	00001430 	.word	0x00001430

000000ec <ls>:
      ec:	e92d4800 	push	{fp, lr}
      f0:	e28db004 	add	fp, sp, #4
      f4:	e24ddd09 	sub	sp, sp, #576	; 0x240
      f8:	e50b0238 	str	r0, [fp, #-568]	; 0xfffffdc8
      fc:	e3a01000 	mov	r1, #0
     100:	e51b0238 	ldr	r0, [fp, #-568]	; 0xfffffdc8
     104:	eb000223 	bl	998 <open>
     108:	e50b0008 	str	r0, [fp, #-8]
     10c:	e51b3008 	ldr	r3, [fp, #-8]
     110:	e3530000 	cmp	r3, #0
     114:	aa000004 	bge	12c <ls+0x40>
     118:	e51b2238 	ldr	r2, [fp, #-568]	; 0xfffffdc8
     11c:	e59f1200 	ldr	r1, [pc, #512]	; 324 <ls+0x238>
     120:	e3a00002 	mov	r0, #2
     124:	eb0002f2 	bl	cf4 <printf>
     128:	ea00007b 	b	31c <ls+0x230>
     12c:	e24b3e23 	sub	r3, fp, #560	; 0x230
     130:	e1a01003 	mov	r1, r3
     134:	e51b0008 	ldr	r0, [fp, #-8]
     138:	eb000231 	bl	a04 <fstat>
     13c:	e1a03000 	mov	r3, r0
     140:	e3530000 	cmp	r3, #0
     144:	aa000006 	bge	164 <ls+0x78>
     148:	e51b2238 	ldr	r2, [fp, #-568]	; 0xfffffdc8
     14c:	e59f11d4 	ldr	r1, [pc, #468]	; 328 <ls+0x23c>
     150:	e3a00002 	mov	r0, #2
     154:	eb0002e6 	bl	cf4 <printf>
     158:	e51b0008 	ldr	r0, [fp, #-8]
     15c:	eb0001f2 	bl	92c <close>
     160:	ea00006d 	b	31c <ls+0x230>
     164:	e24b3004 	sub	r3, fp, #4
     168:	e2433f8b 	sub	r3, r3, #556	; 0x22c
     16c:	e1d330f0 	ldrsh	r3, [r3]
     170:	e3530001 	cmp	r3, #1
     174:	0a000012 	beq	1c4 <ls+0xd8>
     178:	e3530002 	cmp	r3, #2
     17c:	1a000064 	bne	314 <ls+0x228>
     180:	e51b0238 	ldr	r0, [fp, #-568]	; 0xfffffdc8
     184:	ebffff9d 	bl	0 <fmtname>
     188:	e1a01000 	mov	r1, r0
     18c:	e24b3004 	sub	r3, fp, #4
     190:	e2433f8b 	sub	r3, r3, #556	; 0x22c
     194:	e1d330f0 	ldrsh	r3, [r3]
     198:	e1a00003 	mov	r0, r3
     19c:	e51b3228 	ldr	r3, [fp, #-552]	; 0xfffffdd8
     1a0:	e51b2220 	ldr	r2, [fp, #-544]	; 0xfffffde0
     1a4:	e58d2004 	str	r2, [sp, #4]
     1a8:	e58d3000 	str	r3, [sp]
     1ac:	e1a03000 	mov	r3, r0
     1b0:	e1a02001 	mov	r2, r1
     1b4:	e59f1170 	ldr	r1, [pc, #368]	; 32c <ls+0x240>
     1b8:	e3a00001 	mov	r0, #1
     1bc:	eb0002cc 	bl	cf4 <printf>
     1c0:	ea000053 	b	314 <ls+0x228>
     1c4:	e51b0238 	ldr	r0, [fp, #-568]	; 0xfffffdc8
     1c8:	eb00013b 	bl	6bc <strlen>
     1cc:	e1a03000 	mov	r3, r0
     1d0:	e2833010 	add	r3, r3, #16
     1d4:	e3530c02 	cmp	r3, #512	; 0x200
     1d8:	9a000003 	bls	1ec <ls+0x100>
     1dc:	e59f114c 	ldr	r1, [pc, #332]	; 330 <ls+0x244>
     1e0:	e3a00001 	mov	r0, #1
     1e4:	eb0002c2 	bl	cf4 <printf>
     1e8:	ea000049 	b	314 <ls+0x228>
     1ec:	e24b3f83 	sub	r3, fp, #524	; 0x20c
     1f0:	e51b1238 	ldr	r1, [fp, #-568]	; 0xfffffdc8
     1f4:	e1a00003 	mov	r0, r3
     1f8:	eb00006b 	bl	3ac <strcpy>
     1fc:	e24b3f83 	sub	r3, fp, #524	; 0x20c
     200:	e1a00003 	mov	r0, r3
     204:	eb00012c 	bl	6bc <strlen>
     208:	e1a03000 	mov	r3, r0
     20c:	e1a02003 	mov	r2, r3
     210:	e24b3f83 	sub	r3, fp, #524	; 0x20c
     214:	e0833002 	add	r3, r3, r2
     218:	e50b300c 	str	r3, [fp, #-12]
     21c:	e51b300c 	ldr	r3, [fp, #-12]
     220:	e2832001 	add	r2, r3, #1
     224:	e50b200c 	str	r2, [fp, #-12]
     228:	e3a0202f 	mov	r2, #47	; 0x2f
     22c:	e5c32000 	strb	r2, [r3]
     230:	ea00002e 	b	2f0 <ls+0x204>
     234:	e24b3004 	sub	r3, fp, #4
     238:	e2433f86 	sub	r3, r3, #536	; 0x218
     23c:	e1d330b0 	ldrh	r3, [r3]
     240:	e3530000 	cmp	r3, #0
     244:	1a000000 	bne	24c <ls+0x160>
     248:	ea000028 	b	2f0 <ls+0x204>
     24c:	e24b3f87 	sub	r3, fp, #540	; 0x21c
     250:	e2833002 	add	r3, r3, #2
     254:	e3a0200e 	mov	r2, #14
     258:	e1a01003 	mov	r1, r3
     25c:	e51b000c 	ldr	r0, [fp, #-12]
     260:	eb00012a 	bl	710 <memmove>
     264:	e51b300c 	ldr	r3, [fp, #-12]
     268:	e283300e 	add	r3, r3, #14
     26c:	e3a02000 	mov	r2, #0
     270:	e5c32000 	strb	r2, [r3]
     274:	e24b2e23 	sub	r2, fp, #560	; 0x230
     278:	e24b3f83 	sub	r3, fp, #524	; 0x20c
     27c:	e1a01002 	mov	r1, r2
     280:	e1a00003 	mov	r0, r3
     284:	eb00015a 	bl	7f4 <stat>
     288:	e1a03000 	mov	r3, r0
     28c:	e3530000 	cmp	r3, #0
     290:	aa000005 	bge	2ac <ls+0x1c0>
     294:	e24b3f83 	sub	r3, fp, #524	; 0x20c
     298:	e1a02003 	mov	r2, r3
     29c:	e59f1084 	ldr	r1, [pc, #132]	; 328 <ls+0x23c>
     2a0:	e3a00001 	mov	r0, #1
     2a4:	eb000292 	bl	cf4 <printf>
     2a8:	ea000010 	b	2f0 <ls+0x204>
     2ac:	e24b3f83 	sub	r3, fp, #524	; 0x20c
     2b0:	e1a00003 	mov	r0, r3
     2b4:	ebffff51 	bl	0 <fmtname>
     2b8:	e1a01000 	mov	r1, r0
     2bc:	e24b3004 	sub	r3, fp, #4
     2c0:	e2433f8b 	sub	r3, r3, #556	; 0x22c
     2c4:	e1d330f0 	ldrsh	r3, [r3]
     2c8:	e1a00003 	mov	r0, r3
     2cc:	e51b3228 	ldr	r3, [fp, #-552]	; 0xfffffdd8
     2d0:	e51b2220 	ldr	r2, [fp, #-544]	; 0xfffffde0
     2d4:	e58d2004 	str	r2, [sp, #4]
     2d8:	e58d3000 	str	r3, [sp]
     2dc:	e1a03000 	mov	r3, r0
     2e0:	e1a02001 	mov	r2, r1
     2e4:	e59f1040 	ldr	r1, [pc, #64]	; 32c <ls+0x240>
     2e8:	e3a00001 	mov	r0, #1
     2ec:	eb000280 	bl	cf4 <printf>
     2f0:	e24b3f87 	sub	r3, fp, #540	; 0x21c
     2f4:	e3a02010 	mov	r2, #16
     2f8:	e1a01003 	mov	r1, r3
     2fc:	e51b0008 	ldr	r0, [fp, #-8]
     300:	eb000177 	bl	8e4 <read>
     304:	e1a03000 	mov	r3, r0
     308:	e3530010 	cmp	r3, #16
     30c:	0affffc8 	beq	234 <ls+0x148>
     310:	e1a00000 	nop			; (mov r0, r0)
     314:	e51b0008 	ldr	r0, [fp, #-8]
     318:	eb000183 	bl	92c <close>
     31c:	e24bd004 	sub	sp, fp, #4
     320:	e8bd8800 	pop	{fp, pc}
     324:	000013c4 	.word	0x000013c4
     328:	000013d8 	.word	0x000013d8
     32c:	000013ec 	.word	0x000013ec
     330:	000013fc 	.word	0x000013fc

00000334 <main>:
     334:	e92d4800 	push	{fp, lr}
     338:	e28db004 	add	fp, sp, #4
     33c:	e24dd010 	sub	sp, sp, #16
     340:	e50b0010 	str	r0, [fp, #-16]
     344:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     348:	e51b3010 	ldr	r3, [fp, #-16]
     34c:	e3530001 	cmp	r3, #1
     350:	ca000002 	bgt	360 <main+0x2c>
     354:	e59f004c 	ldr	r0, [pc, #76]	; 3a8 <main+0x74>
     358:	ebffff63 	bl	ec <ls>
     35c:	eb000145 	bl	878 <exit>
     360:	e3a03001 	mov	r3, #1
     364:	e50b3008 	str	r3, [fp, #-8]
     368:	ea000009 	b	394 <main+0x60>
     36c:	e51b3008 	ldr	r3, [fp, #-8]
     370:	e1a03103 	lsl	r3, r3, #2
     374:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     378:	e0823003 	add	r3, r2, r3
     37c:	e5933000 	ldr	r3, [r3]
     380:	e1a00003 	mov	r0, r3
     384:	ebffff58 	bl	ec <ls>
     388:	e51b3008 	ldr	r3, [fp, #-8]
     38c:	e2833001 	add	r3, r3, #1
     390:	e50b3008 	str	r3, [fp, #-8]
     394:	e51b2008 	ldr	r2, [fp, #-8]
     398:	e51b3010 	ldr	r3, [fp, #-16]
     39c:	e1520003 	cmp	r2, r3
     3a0:	bafffff1 	blt	36c <main+0x38>
     3a4:	eb000133 	bl	878 <exit>
     3a8:	00001410 	.word	0x00001410

000003ac <strcpy>:
     3ac:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     3b0:	e28db000 	add	fp, sp, #0
     3b4:	e24dd014 	sub	sp, sp, #20
     3b8:	e50b0010 	str	r0, [fp, #-16]
     3bc:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     3c0:	e51b3010 	ldr	r3, [fp, #-16]
     3c4:	e50b3008 	str	r3, [fp, #-8]
     3c8:	e1a00000 	nop			; (mov r0, r0)
     3cc:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     3d0:	e2823001 	add	r3, r2, #1
     3d4:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     3d8:	e51b3010 	ldr	r3, [fp, #-16]
     3dc:	e2831001 	add	r1, r3, #1
     3e0:	e50b1010 	str	r1, [fp, #-16]
     3e4:	e5d22000 	ldrb	r2, [r2]
     3e8:	e5c32000 	strb	r2, [r3]
     3ec:	e5d33000 	ldrb	r3, [r3]
     3f0:	e3530000 	cmp	r3, #0
     3f4:	1afffff4 	bne	3cc <strcpy+0x20>
     3f8:	e51b3008 	ldr	r3, [fp, #-8]
     3fc:	e1a00003 	mov	r0, r3
     400:	e28bd000 	add	sp, fp, #0
     404:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     408:	e12fff1e 	bx	lr

0000040c <strcmp>:
     40c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     410:	e28db000 	add	fp, sp, #0
     414:	e24dd00c 	sub	sp, sp, #12
     418:	e50b0008 	str	r0, [fp, #-8]
     41c:	e50b100c 	str	r1, [fp, #-12]
     420:	ea000005 	b	43c <strcmp+0x30>
     424:	e51b3008 	ldr	r3, [fp, #-8]
     428:	e2833001 	add	r3, r3, #1
     42c:	e50b3008 	str	r3, [fp, #-8]
     430:	e51b300c 	ldr	r3, [fp, #-12]
     434:	e2833001 	add	r3, r3, #1
     438:	e50b300c 	str	r3, [fp, #-12]
     43c:	e51b3008 	ldr	r3, [fp, #-8]
     440:	e5d33000 	ldrb	r3, [r3]
     444:	e3530000 	cmp	r3, #0
     448:	0a000005 	beq	464 <strcmp+0x58>
     44c:	e51b3008 	ldr	r3, [fp, #-8]
     450:	e5d32000 	ldrb	r2, [r3]
     454:	e51b300c 	ldr	r3, [fp, #-12]
     458:	e5d33000 	ldrb	r3, [r3]
     45c:	e1520003 	cmp	r2, r3
     460:	0affffef 	beq	424 <strcmp+0x18>
     464:	e51b3008 	ldr	r3, [fp, #-8]
     468:	e5d33000 	ldrb	r3, [r3]
     46c:	e1a02003 	mov	r2, r3
     470:	e51b300c 	ldr	r3, [fp, #-12]
     474:	e5d33000 	ldrb	r3, [r3]
     478:	e0423003 	sub	r3, r2, r3
     47c:	e1a00003 	mov	r0, r3
     480:	e28bd000 	add	sp, fp, #0
     484:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     488:	e12fff1e 	bx	lr

0000048c <strncpy>:
     48c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     490:	e28db000 	add	fp, sp, #0
     494:	e24dd01c 	sub	sp, sp, #28
     498:	e50b0010 	str	r0, [fp, #-16]
     49c:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     4a0:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     4a4:	e51b3010 	ldr	r3, [fp, #-16]
     4a8:	e50b3008 	str	r3, [fp, #-8]
     4ac:	e1a00000 	nop			; (mov r0, r0)
     4b0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     4b4:	e2432001 	sub	r2, r3, #1
     4b8:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     4bc:	e3530000 	cmp	r3, #0
     4c0:	da00000a 	ble	4f0 <strncpy+0x64>
     4c4:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     4c8:	e2823001 	add	r3, r2, #1
     4cc:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     4d0:	e51b3010 	ldr	r3, [fp, #-16]
     4d4:	e2831001 	add	r1, r3, #1
     4d8:	e50b1010 	str	r1, [fp, #-16]
     4dc:	e5d22000 	ldrb	r2, [r2]
     4e0:	e5c32000 	strb	r2, [r3]
     4e4:	e5d33000 	ldrb	r3, [r3]
     4e8:	e3530000 	cmp	r3, #0
     4ec:	1affffef 	bne	4b0 <strncpy+0x24>
     4f0:	e51b3008 	ldr	r3, [fp, #-8]
     4f4:	e1a00003 	mov	r0, r3
     4f8:	e28bd000 	add	sp, fp, #0
     4fc:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     500:	e12fff1e 	bx	lr

00000504 <memset>:
     504:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     508:	e28db000 	add	fp, sp, #0
     50c:	e24dd01c 	sub	sp, sp, #28
     510:	e50b0010 	str	r0, [fp, #-16]
     514:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     518:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     51c:	e51b3010 	ldr	r3, [fp, #-16]
     520:	e50b3008 	str	r3, [fp, #-8]
     524:	ea000005 	b	540 <memset+0x3c>
     528:	e51b3008 	ldr	r3, [fp, #-8]
     52c:	e2832001 	add	r2, r3, #1
     530:	e50b2008 	str	r2, [fp, #-8]
     534:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     538:	e6ef2072 	uxtb	r2, r2
     53c:	e5c32000 	strb	r2, [r3]
     540:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     544:	e2432001 	sub	r2, r3, #1
     548:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     54c:	e3530000 	cmp	r3, #0
     550:	1afffff4 	bne	528 <memset+0x24>
     554:	e51b3010 	ldr	r3, [fp, #-16]
     558:	e1a00003 	mov	r0, r3
     55c:	e28bd000 	add	sp, fp, #0
     560:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     564:	e12fff1e 	bx	lr

00000568 <strchr>:
     568:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     56c:	e28db000 	add	fp, sp, #0
     570:	e24dd00c 	sub	sp, sp, #12
     574:	e50b0008 	str	r0, [fp, #-8]
     578:	e1a03001 	mov	r3, r1
     57c:	e54b3009 	strb	r3, [fp, #-9]
     580:	ea000009 	b	5ac <strchr+0x44>
     584:	e51b3008 	ldr	r3, [fp, #-8]
     588:	e5d33000 	ldrb	r3, [r3]
     58c:	e55b2009 	ldrb	r2, [fp, #-9]
     590:	e1520003 	cmp	r2, r3
     594:	1a000001 	bne	5a0 <strchr+0x38>
     598:	e51b3008 	ldr	r3, [fp, #-8]
     59c:	ea000007 	b	5c0 <strchr+0x58>
     5a0:	e51b3008 	ldr	r3, [fp, #-8]
     5a4:	e2833001 	add	r3, r3, #1
     5a8:	e50b3008 	str	r3, [fp, #-8]
     5ac:	e51b3008 	ldr	r3, [fp, #-8]
     5b0:	e5d33000 	ldrb	r3, [r3]
     5b4:	e3530000 	cmp	r3, #0
     5b8:	1afffff1 	bne	584 <strchr+0x1c>
     5bc:	e3a03000 	mov	r3, #0
     5c0:	e1a00003 	mov	r0, r3
     5c4:	e28bd000 	add	sp, fp, #0
     5c8:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     5cc:	e12fff1e 	bx	lr

000005d0 <atoi>:
     5d0:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     5d4:	e28db000 	add	fp, sp, #0
     5d8:	e24dd014 	sub	sp, sp, #20
     5dc:	e50b0010 	str	r0, [fp, #-16]
     5e0:	e3a03000 	mov	r3, #0
     5e4:	e50b3008 	str	r3, [fp, #-8]
     5e8:	e3a03001 	mov	r3, #1
     5ec:	e50b300c 	str	r3, [fp, #-12]
     5f0:	ea000002 	b	600 <atoi+0x30>
     5f4:	e51b3010 	ldr	r3, [fp, #-16]
     5f8:	e2833001 	add	r3, r3, #1
     5fc:	e50b3010 	str	r3, [fp, #-16]
     600:	e51b3010 	ldr	r3, [fp, #-16]
     604:	e5d33000 	ldrb	r3, [r3]
     608:	e3530020 	cmp	r3, #32
     60c:	0afffff8 	beq	5f4 <atoi+0x24>
     610:	e51b3010 	ldr	r3, [fp, #-16]
     614:	e5d33000 	ldrb	r3, [r3]
     618:	e3530009 	cmp	r3, #9
     61c:	0afffff4 	beq	5f4 <atoi+0x24>
     620:	e51b3010 	ldr	r3, [fp, #-16]
     624:	e5d33000 	ldrb	r3, [r3]
     628:	e353002d 	cmp	r3, #45	; 0x2d
     62c:	1a000013 	bne	680 <atoi+0xb0>
     630:	e3e03000 	mvn	r3, #0
     634:	e50b300c 	str	r3, [fp, #-12]
     638:	e51b3010 	ldr	r3, [fp, #-16]
     63c:	e2833001 	add	r3, r3, #1
     640:	e50b3010 	str	r3, [fp, #-16]
     644:	ea00000d 	b	680 <atoi+0xb0>
     648:	e51b2008 	ldr	r2, [fp, #-8]
     64c:	e1a03002 	mov	r3, r2
     650:	e1a03103 	lsl	r3, r3, #2
     654:	e0833002 	add	r3, r3, r2
     658:	e1a03083 	lsl	r3, r3, #1
     65c:	e1a02003 	mov	r2, r3
     660:	e51b3010 	ldr	r3, [fp, #-16]
     664:	e5d33000 	ldrb	r3, [r3]
     668:	e2433030 	sub	r3, r3, #48	; 0x30
     66c:	e0823003 	add	r3, r2, r3
     670:	e50b3008 	str	r3, [fp, #-8]
     674:	e51b3010 	ldr	r3, [fp, #-16]
     678:	e2833001 	add	r3, r3, #1
     67c:	e50b3010 	str	r3, [fp, #-16]
     680:	e51b3010 	ldr	r3, [fp, #-16]
     684:	e5d33000 	ldrb	r3, [r3]
     688:	e353002f 	cmp	r3, #47	; 0x2f
     68c:	9a000003 	bls	6a0 <atoi+0xd0>
     690:	e51b3010 	ldr	r3, [fp, #-16]
     694:	e5d33000 	ldrb	r3, [r3]
     698:	e3530039 	cmp	r3, #57	; 0x39
     69c:	9affffe9 	bls	648 <atoi+0x78>
     6a0:	e51b300c 	ldr	r3, [fp, #-12]
     6a4:	e51b2008 	ldr	r2, [fp, #-8]
     6a8:	e0030392 	mul	r3, r2, r3
     6ac:	e1a00003 	mov	r0, r3
     6b0:	e28bd000 	add	sp, fp, #0
     6b4:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     6b8:	e12fff1e 	bx	lr

000006bc <strlen>:
     6bc:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     6c0:	e28db000 	add	fp, sp, #0
     6c4:	e24dd014 	sub	sp, sp, #20
     6c8:	e50b0010 	str	r0, [fp, #-16]
     6cc:	e3a03000 	mov	r3, #0
     6d0:	e50b3008 	str	r3, [fp, #-8]
     6d4:	ea000002 	b	6e4 <strlen+0x28>
     6d8:	e51b3008 	ldr	r3, [fp, #-8]
     6dc:	e2833001 	add	r3, r3, #1
     6e0:	e50b3008 	str	r3, [fp, #-8]
     6e4:	e51b3008 	ldr	r3, [fp, #-8]
     6e8:	e51b2010 	ldr	r2, [fp, #-16]
     6ec:	e0823003 	add	r3, r2, r3
     6f0:	e5d33000 	ldrb	r3, [r3]
     6f4:	e3530000 	cmp	r3, #0
     6f8:	1afffff6 	bne	6d8 <strlen+0x1c>
     6fc:	e51b3008 	ldr	r3, [fp, #-8]
     700:	e1a00003 	mov	r0, r3
     704:	e28bd000 	add	sp, fp, #0
     708:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     70c:	e12fff1e 	bx	lr

00000710 <memmove>:
     710:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     714:	e28db000 	add	fp, sp, #0
     718:	e24dd01c 	sub	sp, sp, #28
     71c:	e50b0010 	str	r0, [fp, #-16]
     720:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     724:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     728:	e51b3010 	ldr	r3, [fp, #-16]
     72c:	e50b3008 	str	r3, [fp, #-8]
     730:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     734:	e50b300c 	str	r3, [fp, #-12]
     738:	e51b200c 	ldr	r2, [fp, #-12]
     73c:	e51b3008 	ldr	r3, [fp, #-8]
     740:	e1520003 	cmp	r2, r3
     744:	2a000020 	bcs	7cc <memmove+0xbc>
     748:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     74c:	e51b200c 	ldr	r2, [fp, #-12]
     750:	e0823003 	add	r3, r2, r3
     754:	e50b300c 	str	r3, [fp, #-12]
     758:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     75c:	e51b2008 	ldr	r2, [fp, #-8]
     760:	e0823003 	add	r3, r2, r3
     764:	e50b3008 	str	r3, [fp, #-8]
     768:	ea000009 	b	794 <memmove+0x84>
     76c:	e51b300c 	ldr	r3, [fp, #-12]
     770:	e2433001 	sub	r3, r3, #1
     774:	e50b300c 	str	r3, [fp, #-12]
     778:	e51b3008 	ldr	r3, [fp, #-8]
     77c:	e2433001 	sub	r3, r3, #1
     780:	e50b3008 	str	r3, [fp, #-8]
     784:	e51b300c 	ldr	r3, [fp, #-12]
     788:	e5d32000 	ldrb	r2, [r3]
     78c:	e51b3008 	ldr	r3, [fp, #-8]
     790:	e5c32000 	strb	r2, [r3]
     794:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     798:	e2432001 	sub	r2, r3, #1
     79c:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     7a0:	e3530000 	cmp	r3, #0
     7a4:	cafffff0 	bgt	76c <memmove+0x5c>
     7a8:	ea00000c 	b	7e0 <memmove+0xd0>
     7ac:	e51b200c 	ldr	r2, [fp, #-12]
     7b0:	e2823001 	add	r3, r2, #1
     7b4:	e50b300c 	str	r3, [fp, #-12]
     7b8:	e51b3008 	ldr	r3, [fp, #-8]
     7bc:	e2831001 	add	r1, r3, #1
     7c0:	e50b1008 	str	r1, [fp, #-8]
     7c4:	e5d22000 	ldrb	r2, [r2]
     7c8:	e5c32000 	strb	r2, [r3]
     7cc:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     7d0:	e2432001 	sub	r2, r3, #1
     7d4:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     7d8:	e3530000 	cmp	r3, #0
     7dc:	cafffff2 	bgt	7ac <memmove+0x9c>
     7e0:	e51b3010 	ldr	r3, [fp, #-16]
     7e4:	e1a00003 	mov	r0, r3
     7e8:	e28bd000 	add	sp, fp, #0
     7ec:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     7f0:	e12fff1e 	bx	lr

000007f4 <stat>:
     7f4:	e92d4800 	push	{fp, lr}
     7f8:	e28db004 	add	fp, sp, #4
     7fc:	e24dd010 	sub	sp, sp, #16
     800:	e50b0010 	str	r0, [fp, #-16]
     804:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     808:	e3a01000 	mov	r1, #0
     80c:	e51b0010 	ldr	r0, [fp, #-16]
     810:	eb000060 	bl	998 <open>
     814:	e50b0008 	str	r0, [fp, #-8]
     818:	e51b3008 	ldr	r3, [fp, #-8]
     81c:	e3530000 	cmp	r3, #0
     820:	aa000001 	bge	82c <stat+0x38>
     824:	e3e03000 	mvn	r3, #0
     828:	ea000006 	b	848 <stat+0x54>
     82c:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
     830:	e51b0008 	ldr	r0, [fp, #-8]
     834:	eb000072 	bl	a04 <fstat>
     838:	e50b000c 	str	r0, [fp, #-12]
     83c:	e51b0008 	ldr	r0, [fp, #-8]
     840:	eb000039 	bl	92c <close>
     844:	e51b300c 	ldr	r3, [fp, #-12]
     848:	e1a00003 	mov	r0, r3
     84c:	e24bd004 	sub	sp, fp, #4
     850:	e8bd8800 	pop	{fp, pc}

00000854 <fork>:
     854:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     858:	e1a04003 	mov	r4, r3
     85c:	e1a03002 	mov	r3, r2
     860:	e1a02001 	mov	r2, r1
     864:	e1a01000 	mov	r1, r0
     868:	e3a00001 	mov	r0, #1
     86c:	ef000000 	svc	0x00000000
     870:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     874:	e12fff1e 	bx	lr

00000878 <exit>:
     878:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     87c:	e1a04003 	mov	r4, r3
     880:	e1a03002 	mov	r3, r2
     884:	e1a02001 	mov	r2, r1
     888:	e1a01000 	mov	r1, r0
     88c:	e3a00002 	mov	r0, #2
     890:	ef000000 	svc	0x00000000
     894:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     898:	e12fff1e 	bx	lr

0000089c <wait>:
     89c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     8a0:	e1a04003 	mov	r4, r3
     8a4:	e1a03002 	mov	r3, r2
     8a8:	e1a02001 	mov	r2, r1
     8ac:	e1a01000 	mov	r1, r0
     8b0:	e3a00003 	mov	r0, #3
     8b4:	ef000000 	svc	0x00000000
     8b8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     8bc:	e12fff1e 	bx	lr

000008c0 <pipe>:
     8c0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     8c4:	e1a04003 	mov	r4, r3
     8c8:	e1a03002 	mov	r3, r2
     8cc:	e1a02001 	mov	r2, r1
     8d0:	e1a01000 	mov	r1, r0
     8d4:	e3a00004 	mov	r0, #4
     8d8:	ef000000 	svc	0x00000000
     8dc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     8e0:	e12fff1e 	bx	lr

000008e4 <read>:
     8e4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     8e8:	e1a04003 	mov	r4, r3
     8ec:	e1a03002 	mov	r3, r2
     8f0:	e1a02001 	mov	r2, r1
     8f4:	e1a01000 	mov	r1, r0
     8f8:	e3a00005 	mov	r0, #5
     8fc:	ef000000 	svc	0x00000000
     900:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     904:	e12fff1e 	bx	lr

00000908 <write>:
     908:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     90c:	e1a04003 	mov	r4, r3
     910:	e1a03002 	mov	r3, r2
     914:	e1a02001 	mov	r2, r1
     918:	e1a01000 	mov	r1, r0
     91c:	e3a00010 	mov	r0, #16
     920:	ef000000 	svc	0x00000000
     924:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     928:	e12fff1e 	bx	lr

0000092c <close>:
     92c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     930:	e1a04003 	mov	r4, r3
     934:	e1a03002 	mov	r3, r2
     938:	e1a02001 	mov	r2, r1
     93c:	e1a01000 	mov	r1, r0
     940:	e3a00015 	mov	r0, #21
     944:	ef000000 	svc	0x00000000
     948:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     94c:	e12fff1e 	bx	lr

00000950 <kill>:
     950:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     954:	e1a04003 	mov	r4, r3
     958:	e1a03002 	mov	r3, r2
     95c:	e1a02001 	mov	r2, r1
     960:	e1a01000 	mov	r1, r0
     964:	e3a00006 	mov	r0, #6
     968:	ef000000 	svc	0x00000000
     96c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     970:	e12fff1e 	bx	lr

00000974 <exec>:
     974:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     978:	e1a04003 	mov	r4, r3
     97c:	e1a03002 	mov	r3, r2
     980:	e1a02001 	mov	r2, r1
     984:	e1a01000 	mov	r1, r0
     988:	e3a00007 	mov	r0, #7
     98c:	ef000000 	svc	0x00000000
     990:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     994:	e12fff1e 	bx	lr

00000998 <open>:
     998:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     99c:	e1a04003 	mov	r4, r3
     9a0:	e1a03002 	mov	r3, r2
     9a4:	e1a02001 	mov	r2, r1
     9a8:	e1a01000 	mov	r1, r0
     9ac:	e3a0000f 	mov	r0, #15
     9b0:	ef000000 	svc	0x00000000
     9b4:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     9b8:	e12fff1e 	bx	lr

000009bc <mknod>:
     9bc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     9c0:	e1a04003 	mov	r4, r3
     9c4:	e1a03002 	mov	r3, r2
     9c8:	e1a02001 	mov	r2, r1
     9cc:	e1a01000 	mov	r1, r0
     9d0:	e3a00011 	mov	r0, #17
     9d4:	ef000000 	svc	0x00000000
     9d8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     9dc:	e12fff1e 	bx	lr

000009e0 <unlink>:
     9e0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     9e4:	e1a04003 	mov	r4, r3
     9e8:	e1a03002 	mov	r3, r2
     9ec:	e1a02001 	mov	r2, r1
     9f0:	e1a01000 	mov	r1, r0
     9f4:	e3a00012 	mov	r0, #18
     9f8:	ef000000 	svc	0x00000000
     9fc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     a00:	e12fff1e 	bx	lr

00000a04 <fstat>:
     a04:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     a08:	e1a04003 	mov	r4, r3
     a0c:	e1a03002 	mov	r3, r2
     a10:	e1a02001 	mov	r2, r1
     a14:	e1a01000 	mov	r1, r0
     a18:	e3a00008 	mov	r0, #8
     a1c:	ef000000 	svc	0x00000000
     a20:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     a24:	e12fff1e 	bx	lr

00000a28 <link>:
     a28:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     a2c:	e1a04003 	mov	r4, r3
     a30:	e1a03002 	mov	r3, r2
     a34:	e1a02001 	mov	r2, r1
     a38:	e1a01000 	mov	r1, r0
     a3c:	e3a00013 	mov	r0, #19
     a40:	ef000000 	svc	0x00000000
     a44:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     a48:	e12fff1e 	bx	lr

00000a4c <mkdir>:
     a4c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     a50:	e1a04003 	mov	r4, r3
     a54:	e1a03002 	mov	r3, r2
     a58:	e1a02001 	mov	r2, r1
     a5c:	e1a01000 	mov	r1, r0
     a60:	e3a00014 	mov	r0, #20
     a64:	ef000000 	svc	0x00000000
     a68:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     a6c:	e12fff1e 	bx	lr

00000a70 <chdir>:
     a70:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     a74:	e1a04003 	mov	r4, r3
     a78:	e1a03002 	mov	r3, r2
     a7c:	e1a02001 	mov	r2, r1
     a80:	e1a01000 	mov	r1, r0
     a84:	e3a00009 	mov	r0, #9
     a88:	ef000000 	svc	0x00000000
     a8c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     a90:	e12fff1e 	bx	lr

00000a94 <dup>:
     a94:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     a98:	e1a04003 	mov	r4, r3
     a9c:	e1a03002 	mov	r3, r2
     aa0:	e1a02001 	mov	r2, r1
     aa4:	e1a01000 	mov	r1, r0
     aa8:	e3a0000a 	mov	r0, #10
     aac:	ef000000 	svc	0x00000000
     ab0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     ab4:	e12fff1e 	bx	lr

00000ab8 <getpid>:
     ab8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     abc:	e1a04003 	mov	r4, r3
     ac0:	e1a03002 	mov	r3, r2
     ac4:	e1a02001 	mov	r2, r1
     ac8:	e1a01000 	mov	r1, r0
     acc:	e3a0000b 	mov	r0, #11
     ad0:	ef000000 	svc	0x00000000
     ad4:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     ad8:	e12fff1e 	bx	lr

00000adc <sbrk>:
     adc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     ae0:	e1a04003 	mov	r4, r3
     ae4:	e1a03002 	mov	r3, r2
     ae8:	e1a02001 	mov	r2, r1
     aec:	e1a01000 	mov	r1, r0
     af0:	e3a0000c 	mov	r0, #12
     af4:	ef000000 	svc	0x00000000
     af8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     afc:	e12fff1e 	bx	lr

00000b00 <sleep>:
     b00:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     b04:	e1a04003 	mov	r4, r3
     b08:	e1a03002 	mov	r3, r2
     b0c:	e1a02001 	mov	r2, r1
     b10:	e1a01000 	mov	r1, r0
     b14:	e3a0000d 	mov	r0, #13
     b18:	ef000000 	svc	0x00000000
     b1c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     b20:	e12fff1e 	bx	lr

00000b24 <uptime>:
     b24:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     b28:	e1a04003 	mov	r4, r3
     b2c:	e1a03002 	mov	r3, r2
     b30:	e1a02001 	mov	r2, r1
     b34:	e1a01000 	mov	r1, r0
     b38:	e3a0000e 	mov	r0, #14
     b3c:	ef000000 	svc	0x00000000
     b40:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     b44:	e12fff1e 	bx	lr

00000b48 <ps>:
     b48:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     b4c:	e1a04003 	mov	r4, r3
     b50:	e1a03002 	mov	r3, r2
     b54:	e1a02001 	mov	r2, r1
     b58:	e1a01000 	mov	r1, r0
     b5c:	e3a00016 	mov	r0, #22
     b60:	ef000000 	svc	0x00000000
     b64:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     b68:	e12fff1e 	bx	lr

00000b6c <putc>:
     b6c:	e92d4800 	push	{fp, lr}
     b70:	e28db004 	add	fp, sp, #4
     b74:	e24dd008 	sub	sp, sp, #8
     b78:	e50b0008 	str	r0, [fp, #-8]
     b7c:	e1a03001 	mov	r3, r1
     b80:	e54b3009 	strb	r3, [fp, #-9]
     b84:	e24b3009 	sub	r3, fp, #9
     b88:	e3a02001 	mov	r2, #1
     b8c:	e1a01003 	mov	r1, r3
     b90:	e51b0008 	ldr	r0, [fp, #-8]
     b94:	ebffff5b 	bl	908 <write>
     b98:	e59f3018 	ldr	r3, [pc, #24]	; bb8 <putc+0x4c>
     b9c:	e5933000 	ldr	r3, [r3]
     ba0:	e2833001 	add	r3, r3, #1
     ba4:	e59f200c 	ldr	r2, [pc, #12]	; bb8 <putc+0x4c>
     ba8:	e5823000 	str	r3, [r2]
     bac:	e1a00000 	nop			; (mov r0, r0)
     bb0:	e24bd004 	sub	sp, fp, #4
     bb4:	e8bd8800 	pop	{fp, pc}
     bb8:	00001440 	.word	0x00001440

00000bbc <printint>:
     bbc:	e92d4800 	push	{fp, lr}
     bc0:	e28db004 	add	fp, sp, #4
     bc4:	e24dd030 	sub	sp, sp, #48	; 0x30
     bc8:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
     bcc:	e50b102c 	str	r1, [fp, #-44]	; 0xffffffd4
     bd0:	e50b2030 	str	r2, [fp, #-48]	; 0xffffffd0
     bd4:	e50b3034 	str	r3, [fp, #-52]	; 0xffffffcc
     bd8:	e3a03000 	mov	r3, #0
     bdc:	e50b300c 	str	r3, [fp, #-12]
     be0:	e51b3034 	ldr	r3, [fp, #-52]	; 0xffffffcc
     be4:	e3530000 	cmp	r3, #0
     be8:	0a000008 	beq	c10 <printint+0x54>
     bec:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     bf0:	e3530000 	cmp	r3, #0
     bf4:	aa000005 	bge	c10 <printint+0x54>
     bf8:	e3a03001 	mov	r3, #1
     bfc:	e50b300c 	str	r3, [fp, #-12]
     c00:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     c04:	e2633000 	rsb	r3, r3, #0
     c08:	e50b3010 	str	r3, [fp, #-16]
     c0c:	ea000001 	b	c18 <printint+0x5c>
     c10:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     c14:	e50b3010 	str	r3, [fp, #-16]
     c18:	e3a03000 	mov	r3, #0
     c1c:	e50b3008 	str	r3, [fp, #-8]
     c20:	e51b2030 	ldr	r2, [fp, #-48]	; 0xffffffd0
     c24:	e51b3010 	ldr	r3, [fp, #-16]
     c28:	e1a01002 	mov	r1, r2
     c2c:	e1a00003 	mov	r0, r3
     c30:	eb0001da 	bl	13a0 <__aeabi_uidivmod>
     c34:	e1a03001 	mov	r3, r1
     c38:	e1a01003 	mov	r1, r3
     c3c:	e51b3008 	ldr	r3, [fp, #-8]
     c40:	e2832001 	add	r2, r3, #1
     c44:	e50b2008 	str	r2, [fp, #-8]
     c48:	e59f20a0 	ldr	r2, [pc, #160]	; cf0 <printint+0x134>
     c4c:	e7d22001 	ldrb	r2, [r2, r1]
     c50:	e2433004 	sub	r3, r3, #4
     c54:	e083300b 	add	r3, r3, fp
     c58:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     c5c:	e51b3030 	ldr	r3, [fp, #-48]	; 0xffffffd0
     c60:	e1a01003 	mov	r1, r3
     c64:	e51b0010 	ldr	r0, [fp, #-16]
     c68:	eb00018f 	bl	12ac <__udivsi3>
     c6c:	e1a03000 	mov	r3, r0
     c70:	e50b3010 	str	r3, [fp, #-16]
     c74:	e51b3010 	ldr	r3, [fp, #-16]
     c78:	e3530000 	cmp	r3, #0
     c7c:	1affffe7 	bne	c20 <printint+0x64>
     c80:	e51b300c 	ldr	r3, [fp, #-12]
     c84:	e3530000 	cmp	r3, #0
     c88:	0a00000e 	beq	cc8 <printint+0x10c>
     c8c:	e51b3008 	ldr	r3, [fp, #-8]
     c90:	e2832001 	add	r2, r3, #1
     c94:	e50b2008 	str	r2, [fp, #-8]
     c98:	e2433004 	sub	r3, r3, #4
     c9c:	e083300b 	add	r3, r3, fp
     ca0:	e3a0202d 	mov	r2, #45	; 0x2d
     ca4:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     ca8:	ea000006 	b	cc8 <printint+0x10c>
     cac:	e24b2020 	sub	r2, fp, #32
     cb0:	e51b3008 	ldr	r3, [fp, #-8]
     cb4:	e0823003 	add	r3, r2, r3
     cb8:	e5d33000 	ldrb	r3, [r3]
     cbc:	e1a01003 	mov	r1, r3
     cc0:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
     cc4:	ebffffa8 	bl	b6c <putc>
     cc8:	e51b3008 	ldr	r3, [fp, #-8]
     ccc:	e2433001 	sub	r3, r3, #1
     cd0:	e50b3008 	str	r3, [fp, #-8]
     cd4:	e51b3008 	ldr	r3, [fp, #-8]
     cd8:	e3530000 	cmp	r3, #0
     cdc:	aafffff2 	bge	cac <printint+0xf0>
     ce0:	e1a00000 	nop			; (mov r0, r0)
     ce4:	e1a00000 	nop			; (mov r0, r0)
     ce8:	e24bd004 	sub	sp, fp, #4
     cec:	e8bd8800 	pop	{fp, pc}
     cf0:	0000141c 	.word	0x0000141c

00000cf4 <printf>:
     cf4:	e92d000e 	push	{r1, r2, r3}
     cf8:	e92d4800 	push	{fp, lr}
     cfc:	e28db004 	add	fp, sp, #4
     d00:	e24dd024 	sub	sp, sp, #36	; 0x24
     d04:	e50b0024 	str	r0, [fp, #-36]	; 0xffffffdc
     d08:	e59f3228 	ldr	r3, [pc, #552]	; f38 <printf+0x244>
     d0c:	e3a02000 	mov	r2, #0
     d10:	e5832000 	str	r2, [r3]
     d14:	e3a03000 	mov	r3, #0
     d18:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     d1c:	e28b3008 	add	r3, fp, #8
     d20:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     d24:	e3a03000 	mov	r3, #0
     d28:	e50b3010 	str	r3, [fp, #-16]
     d2c:	ea000074 	b	f04 <printf+0x210>
     d30:	e59b2004 	ldr	r2, [fp, #4]
     d34:	e51b3010 	ldr	r3, [fp, #-16]
     d38:	e0823003 	add	r3, r2, r3
     d3c:	e5d33000 	ldrb	r3, [r3]
     d40:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
     d44:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     d48:	e3530000 	cmp	r3, #0
     d4c:	1a00000b 	bne	d80 <printf+0x8c>
     d50:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     d54:	e3530025 	cmp	r3, #37	; 0x25
     d58:	1a000002 	bne	d68 <printf+0x74>
     d5c:	e3a03025 	mov	r3, #37	; 0x25
     d60:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     d64:	ea000063 	b	ef8 <printf+0x204>
     d68:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     d6c:	e6ef3073 	uxtb	r3, r3
     d70:	e1a01003 	mov	r1, r3
     d74:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     d78:	ebffff7b 	bl	b6c <putc>
     d7c:	ea00005d 	b	ef8 <printf+0x204>
     d80:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     d84:	e3530025 	cmp	r3, #37	; 0x25
     d88:	1a00005a 	bne	ef8 <printf+0x204>
     d8c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     d90:	e3530064 	cmp	r3, #100	; 0x64
     d94:	1a00000a 	bne	dc4 <printf+0xd0>
     d98:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     d9c:	e5933000 	ldr	r3, [r3]
     da0:	e1a01003 	mov	r1, r3
     da4:	e3a03001 	mov	r3, #1
     da8:	e3a0200a 	mov	r2, #10
     dac:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     db0:	ebffff81 	bl	bbc <printint>
     db4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     db8:	e2833004 	add	r3, r3, #4
     dbc:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     dc0:	ea00004a 	b	ef0 <printf+0x1fc>
     dc4:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     dc8:	e3530078 	cmp	r3, #120	; 0x78
     dcc:	0a000002 	beq	ddc <printf+0xe8>
     dd0:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     dd4:	e3530070 	cmp	r3, #112	; 0x70
     dd8:	1a00000a 	bne	e08 <printf+0x114>
     ddc:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     de0:	e5933000 	ldr	r3, [r3]
     de4:	e1a01003 	mov	r1, r3
     de8:	e3a03000 	mov	r3, #0
     dec:	e3a02010 	mov	r2, #16
     df0:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     df4:	ebffff70 	bl	bbc <printint>
     df8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     dfc:	e2833004 	add	r3, r3, #4
     e00:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     e04:	ea000039 	b	ef0 <printf+0x1fc>
     e08:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     e0c:	e3530073 	cmp	r3, #115	; 0x73
     e10:	1a000018 	bne	e78 <printf+0x184>
     e14:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     e18:	e5933000 	ldr	r3, [r3]
     e1c:	e50b300c 	str	r3, [fp, #-12]
     e20:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     e24:	e2833004 	add	r3, r3, #4
     e28:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     e2c:	e51b300c 	ldr	r3, [fp, #-12]
     e30:	e3530000 	cmp	r3, #0
     e34:	1a00000a 	bne	e64 <printf+0x170>
     e38:	e59f30fc 	ldr	r3, [pc, #252]	; f3c <printf+0x248>
     e3c:	e50b300c 	str	r3, [fp, #-12]
     e40:	ea000007 	b	e64 <printf+0x170>
     e44:	e51b300c 	ldr	r3, [fp, #-12]
     e48:	e5d33000 	ldrb	r3, [r3]
     e4c:	e1a01003 	mov	r1, r3
     e50:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     e54:	ebffff44 	bl	b6c <putc>
     e58:	e51b300c 	ldr	r3, [fp, #-12]
     e5c:	e2833001 	add	r3, r3, #1
     e60:	e50b300c 	str	r3, [fp, #-12]
     e64:	e51b300c 	ldr	r3, [fp, #-12]
     e68:	e5d33000 	ldrb	r3, [r3]
     e6c:	e3530000 	cmp	r3, #0
     e70:	1afffff3 	bne	e44 <printf+0x150>
     e74:	ea00001d 	b	ef0 <printf+0x1fc>
     e78:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     e7c:	e3530063 	cmp	r3, #99	; 0x63
     e80:	1a000009 	bne	eac <printf+0x1b8>
     e84:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     e88:	e5933000 	ldr	r3, [r3]
     e8c:	e6ef3073 	uxtb	r3, r3
     e90:	e1a01003 	mov	r1, r3
     e94:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     e98:	ebffff33 	bl	b6c <putc>
     e9c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     ea0:	e2833004 	add	r3, r3, #4
     ea4:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     ea8:	ea000010 	b	ef0 <printf+0x1fc>
     eac:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     eb0:	e3530025 	cmp	r3, #37	; 0x25
     eb4:	1a000005 	bne	ed0 <printf+0x1dc>
     eb8:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     ebc:	e6ef3073 	uxtb	r3, r3
     ec0:	e1a01003 	mov	r1, r3
     ec4:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     ec8:	ebffff27 	bl	b6c <putc>
     ecc:	ea000007 	b	ef0 <printf+0x1fc>
     ed0:	e3a01025 	mov	r1, #37	; 0x25
     ed4:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     ed8:	ebffff23 	bl	b6c <putc>
     edc:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     ee0:	e6ef3073 	uxtb	r3, r3
     ee4:	e1a01003 	mov	r1, r3
     ee8:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     eec:	ebffff1e 	bl	b6c <putc>
     ef0:	e3a03000 	mov	r3, #0
     ef4:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     ef8:	e51b3010 	ldr	r3, [fp, #-16]
     efc:	e2833001 	add	r3, r3, #1
     f00:	e50b3010 	str	r3, [fp, #-16]
     f04:	e59b2004 	ldr	r2, [fp, #4]
     f08:	e51b3010 	ldr	r3, [fp, #-16]
     f0c:	e0823003 	add	r3, r2, r3
     f10:	e5d33000 	ldrb	r3, [r3]
     f14:	e3530000 	cmp	r3, #0
     f18:	1affff84 	bne	d30 <printf+0x3c>
     f1c:	e59f3014 	ldr	r3, [pc, #20]	; f38 <printf+0x244>
     f20:	e5933000 	ldr	r3, [r3]
     f24:	e1a00003 	mov	r0, r3
     f28:	e24bd004 	sub	sp, fp, #4
     f2c:	e8bd4800 	pop	{fp, lr}
     f30:	e28dd00c 	add	sp, sp, #12
     f34:	e12fff1e 	bx	lr
     f38:	00001440 	.word	0x00001440
     f3c:	00001414 	.word	0x00001414

00000f40 <free>:
     f40:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     f44:	e28db000 	add	fp, sp, #0
     f48:	e24dd014 	sub	sp, sp, #20
     f4c:	e50b0010 	str	r0, [fp, #-16]
     f50:	e51b3010 	ldr	r3, [fp, #-16]
     f54:	e2433008 	sub	r3, r3, #8
     f58:	e50b300c 	str	r3, [fp, #-12]
     f5c:	e59f3154 	ldr	r3, [pc, #340]	; 10b8 <free+0x178>
     f60:	e5933000 	ldr	r3, [r3]
     f64:	e50b3008 	str	r3, [fp, #-8]
     f68:	ea000010 	b	fb0 <free+0x70>
     f6c:	e51b3008 	ldr	r3, [fp, #-8]
     f70:	e5933000 	ldr	r3, [r3]
     f74:	e51b2008 	ldr	r2, [fp, #-8]
     f78:	e1520003 	cmp	r2, r3
     f7c:	3a000008 	bcc	fa4 <free+0x64>
     f80:	e51b200c 	ldr	r2, [fp, #-12]
     f84:	e51b3008 	ldr	r3, [fp, #-8]
     f88:	e1520003 	cmp	r2, r3
     f8c:	8a000010 	bhi	fd4 <free+0x94>
     f90:	e51b3008 	ldr	r3, [fp, #-8]
     f94:	e5933000 	ldr	r3, [r3]
     f98:	e51b200c 	ldr	r2, [fp, #-12]
     f9c:	e1520003 	cmp	r2, r3
     fa0:	3a00000b 	bcc	fd4 <free+0x94>
     fa4:	e51b3008 	ldr	r3, [fp, #-8]
     fa8:	e5933000 	ldr	r3, [r3]
     fac:	e50b3008 	str	r3, [fp, #-8]
     fb0:	e51b200c 	ldr	r2, [fp, #-12]
     fb4:	e51b3008 	ldr	r3, [fp, #-8]
     fb8:	e1520003 	cmp	r2, r3
     fbc:	9affffea 	bls	f6c <free+0x2c>
     fc0:	e51b3008 	ldr	r3, [fp, #-8]
     fc4:	e5933000 	ldr	r3, [r3]
     fc8:	e51b200c 	ldr	r2, [fp, #-12]
     fcc:	e1520003 	cmp	r2, r3
     fd0:	2affffe5 	bcs	f6c <free+0x2c>
     fd4:	e51b300c 	ldr	r3, [fp, #-12]
     fd8:	e5933004 	ldr	r3, [r3, #4]
     fdc:	e1a03183 	lsl	r3, r3, #3
     fe0:	e51b200c 	ldr	r2, [fp, #-12]
     fe4:	e0822003 	add	r2, r2, r3
     fe8:	e51b3008 	ldr	r3, [fp, #-8]
     fec:	e5933000 	ldr	r3, [r3]
     ff0:	e1520003 	cmp	r2, r3
     ff4:	1a00000d 	bne	1030 <free+0xf0>
     ff8:	e51b300c 	ldr	r3, [fp, #-12]
     ffc:	e5932004 	ldr	r2, [r3, #4]
    1000:	e51b3008 	ldr	r3, [fp, #-8]
    1004:	e5933000 	ldr	r3, [r3]
    1008:	e5933004 	ldr	r3, [r3, #4]
    100c:	e0822003 	add	r2, r2, r3
    1010:	e51b300c 	ldr	r3, [fp, #-12]
    1014:	e5832004 	str	r2, [r3, #4]
    1018:	e51b3008 	ldr	r3, [fp, #-8]
    101c:	e5933000 	ldr	r3, [r3]
    1020:	e5932000 	ldr	r2, [r3]
    1024:	e51b300c 	ldr	r3, [fp, #-12]
    1028:	e5832000 	str	r2, [r3]
    102c:	ea000003 	b	1040 <free+0x100>
    1030:	e51b3008 	ldr	r3, [fp, #-8]
    1034:	e5932000 	ldr	r2, [r3]
    1038:	e51b300c 	ldr	r3, [fp, #-12]
    103c:	e5832000 	str	r2, [r3]
    1040:	e51b3008 	ldr	r3, [fp, #-8]
    1044:	e5933004 	ldr	r3, [r3, #4]
    1048:	e1a03183 	lsl	r3, r3, #3
    104c:	e51b2008 	ldr	r2, [fp, #-8]
    1050:	e0823003 	add	r3, r2, r3
    1054:	e51b200c 	ldr	r2, [fp, #-12]
    1058:	e1520003 	cmp	r2, r3
    105c:	1a00000b 	bne	1090 <free+0x150>
    1060:	e51b3008 	ldr	r3, [fp, #-8]
    1064:	e5932004 	ldr	r2, [r3, #4]
    1068:	e51b300c 	ldr	r3, [fp, #-12]
    106c:	e5933004 	ldr	r3, [r3, #4]
    1070:	e0822003 	add	r2, r2, r3
    1074:	e51b3008 	ldr	r3, [fp, #-8]
    1078:	e5832004 	str	r2, [r3, #4]
    107c:	e51b300c 	ldr	r3, [fp, #-12]
    1080:	e5932000 	ldr	r2, [r3]
    1084:	e51b3008 	ldr	r3, [fp, #-8]
    1088:	e5832000 	str	r2, [r3]
    108c:	ea000002 	b	109c <free+0x15c>
    1090:	e51b3008 	ldr	r3, [fp, #-8]
    1094:	e51b200c 	ldr	r2, [fp, #-12]
    1098:	e5832000 	str	r2, [r3]
    109c:	e59f2014 	ldr	r2, [pc, #20]	; 10b8 <free+0x178>
    10a0:	e51b3008 	ldr	r3, [fp, #-8]
    10a4:	e5823000 	str	r3, [r2]
    10a8:	e1a00000 	nop			; (mov r0, r0)
    10ac:	e28bd000 	add	sp, fp, #0
    10b0:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
    10b4:	e12fff1e 	bx	lr
    10b8:	0000144c 	.word	0x0000144c

000010bc <morecore>:
    10bc:	e92d4800 	push	{fp, lr}
    10c0:	e28db004 	add	fp, sp, #4
    10c4:	e24dd010 	sub	sp, sp, #16
    10c8:	e50b0010 	str	r0, [fp, #-16]
    10cc:	e51b3010 	ldr	r3, [fp, #-16]
    10d0:	e3530a01 	cmp	r3, #4096	; 0x1000
    10d4:	2a000001 	bcs	10e0 <morecore+0x24>
    10d8:	e3a03a01 	mov	r3, #4096	; 0x1000
    10dc:	e50b3010 	str	r3, [fp, #-16]
    10e0:	e51b3010 	ldr	r3, [fp, #-16]
    10e4:	e1a03183 	lsl	r3, r3, #3
    10e8:	e1a00003 	mov	r0, r3
    10ec:	ebfffe7a 	bl	adc <sbrk>
    10f0:	e50b0008 	str	r0, [fp, #-8]
    10f4:	e51b3008 	ldr	r3, [fp, #-8]
    10f8:	e3730001 	cmn	r3, #1
    10fc:	1a000001 	bne	1108 <morecore+0x4c>
    1100:	e3a03000 	mov	r3, #0
    1104:	ea00000a 	b	1134 <morecore+0x78>
    1108:	e51b3008 	ldr	r3, [fp, #-8]
    110c:	e50b300c 	str	r3, [fp, #-12]
    1110:	e51b300c 	ldr	r3, [fp, #-12]
    1114:	e51b2010 	ldr	r2, [fp, #-16]
    1118:	e5832004 	str	r2, [r3, #4]
    111c:	e51b300c 	ldr	r3, [fp, #-12]
    1120:	e2833008 	add	r3, r3, #8
    1124:	e1a00003 	mov	r0, r3
    1128:	ebffff84 	bl	f40 <free>
    112c:	e59f300c 	ldr	r3, [pc, #12]	; 1140 <morecore+0x84>
    1130:	e5933000 	ldr	r3, [r3]
    1134:	e1a00003 	mov	r0, r3
    1138:	e24bd004 	sub	sp, fp, #4
    113c:	e8bd8800 	pop	{fp, pc}
    1140:	0000144c 	.word	0x0000144c

00001144 <malloc>:
    1144:	e92d4800 	push	{fp, lr}
    1148:	e28db004 	add	fp, sp, #4
    114c:	e24dd018 	sub	sp, sp, #24
    1150:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
    1154:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    1158:	e2833007 	add	r3, r3, #7
    115c:	e1a031a3 	lsr	r3, r3, #3
    1160:	e2833001 	add	r3, r3, #1
    1164:	e50b3010 	str	r3, [fp, #-16]
    1168:	e59f3134 	ldr	r3, [pc, #308]	; 12a4 <malloc+0x160>
    116c:	e5933000 	ldr	r3, [r3]
    1170:	e50b300c 	str	r3, [fp, #-12]
    1174:	e51b300c 	ldr	r3, [fp, #-12]
    1178:	e3530000 	cmp	r3, #0
    117c:	1a00000b 	bne	11b0 <malloc+0x6c>
    1180:	e59f3120 	ldr	r3, [pc, #288]	; 12a8 <malloc+0x164>
    1184:	e50b300c 	str	r3, [fp, #-12]
    1188:	e59f2114 	ldr	r2, [pc, #276]	; 12a4 <malloc+0x160>
    118c:	e51b300c 	ldr	r3, [fp, #-12]
    1190:	e5823000 	str	r3, [r2]
    1194:	e59f3108 	ldr	r3, [pc, #264]	; 12a4 <malloc+0x160>
    1198:	e5933000 	ldr	r3, [r3]
    119c:	e59f2104 	ldr	r2, [pc, #260]	; 12a8 <malloc+0x164>
    11a0:	e5823000 	str	r3, [r2]
    11a4:	e59f30fc 	ldr	r3, [pc, #252]	; 12a8 <malloc+0x164>
    11a8:	e3a02000 	mov	r2, #0
    11ac:	e5832004 	str	r2, [r3, #4]
    11b0:	e51b300c 	ldr	r3, [fp, #-12]
    11b4:	e5933000 	ldr	r3, [r3]
    11b8:	e50b3008 	str	r3, [fp, #-8]
    11bc:	e51b3008 	ldr	r3, [fp, #-8]
    11c0:	e5933004 	ldr	r3, [r3, #4]
    11c4:	e51b2010 	ldr	r2, [fp, #-16]
    11c8:	e1520003 	cmp	r2, r3
    11cc:	8a00001e 	bhi	124c <malloc+0x108>
    11d0:	e51b3008 	ldr	r3, [fp, #-8]
    11d4:	e5933004 	ldr	r3, [r3, #4]
    11d8:	e51b2010 	ldr	r2, [fp, #-16]
    11dc:	e1520003 	cmp	r2, r3
    11e0:	1a000004 	bne	11f8 <malloc+0xb4>
    11e4:	e51b3008 	ldr	r3, [fp, #-8]
    11e8:	e5932000 	ldr	r2, [r3]
    11ec:	e51b300c 	ldr	r3, [fp, #-12]
    11f0:	e5832000 	str	r2, [r3]
    11f4:	ea00000e 	b	1234 <malloc+0xf0>
    11f8:	e51b3008 	ldr	r3, [fp, #-8]
    11fc:	e5932004 	ldr	r2, [r3, #4]
    1200:	e51b3010 	ldr	r3, [fp, #-16]
    1204:	e0422003 	sub	r2, r2, r3
    1208:	e51b3008 	ldr	r3, [fp, #-8]
    120c:	e5832004 	str	r2, [r3, #4]
    1210:	e51b3008 	ldr	r3, [fp, #-8]
    1214:	e5933004 	ldr	r3, [r3, #4]
    1218:	e1a03183 	lsl	r3, r3, #3
    121c:	e51b2008 	ldr	r2, [fp, #-8]
    1220:	e0823003 	add	r3, r2, r3
    1224:	e50b3008 	str	r3, [fp, #-8]
    1228:	e51b3008 	ldr	r3, [fp, #-8]
    122c:	e51b2010 	ldr	r2, [fp, #-16]
    1230:	e5832004 	str	r2, [r3, #4]
    1234:	e59f2068 	ldr	r2, [pc, #104]	; 12a4 <malloc+0x160>
    1238:	e51b300c 	ldr	r3, [fp, #-12]
    123c:	e5823000 	str	r3, [r2]
    1240:	e51b3008 	ldr	r3, [fp, #-8]
    1244:	e2833008 	add	r3, r3, #8
    1248:	ea000012 	b	1298 <malloc+0x154>
    124c:	e59f3050 	ldr	r3, [pc, #80]	; 12a4 <malloc+0x160>
    1250:	e5933000 	ldr	r3, [r3]
    1254:	e51b2008 	ldr	r2, [fp, #-8]
    1258:	e1520003 	cmp	r2, r3
    125c:	1a000007 	bne	1280 <malloc+0x13c>
    1260:	e51b0010 	ldr	r0, [fp, #-16]
    1264:	ebffff94 	bl	10bc <morecore>
    1268:	e50b0008 	str	r0, [fp, #-8]
    126c:	e51b3008 	ldr	r3, [fp, #-8]
    1270:	e3530000 	cmp	r3, #0
    1274:	1a000001 	bne	1280 <malloc+0x13c>
    1278:	e3a03000 	mov	r3, #0
    127c:	ea000005 	b	1298 <malloc+0x154>
    1280:	e51b3008 	ldr	r3, [fp, #-8]
    1284:	e50b300c 	str	r3, [fp, #-12]
    1288:	e51b3008 	ldr	r3, [fp, #-8]
    128c:	e5933000 	ldr	r3, [r3]
    1290:	e50b3008 	str	r3, [fp, #-8]
    1294:	eaffffc8 	b	11bc <malloc+0x78>
    1298:	e1a00003 	mov	r0, r3
    129c:	e24bd004 	sub	sp, fp, #4
    12a0:	e8bd8800 	pop	{fp, pc}
    12a4:	0000144c 	.word	0x0000144c
    12a8:	00001444 	.word	0x00001444

000012ac <__udivsi3>:
    12ac:	e2512001 	subs	r2, r1, #1
    12b0:	012fff1e 	bxeq	lr
    12b4:	3a000036 	bcc	1394 <__udivsi3+0xe8>
    12b8:	e1500001 	cmp	r0, r1
    12bc:	9a000022 	bls	134c <__udivsi3+0xa0>
    12c0:	e1110002 	tst	r1, r2
    12c4:	0a000023 	beq	1358 <__udivsi3+0xac>
    12c8:	e311020e 	tst	r1, #-536870912	; 0xe0000000
    12cc:	01a01181 	lsleq	r1, r1, #3
    12d0:	03a03008 	moveq	r3, #8
    12d4:	13a03001 	movne	r3, #1
    12d8:	e3510201 	cmp	r1, #268435456	; 0x10000000
    12dc:	31510000 	cmpcc	r1, r0
    12e0:	31a01201 	lslcc	r1, r1, #4
    12e4:	31a03203 	lslcc	r3, r3, #4
    12e8:	3afffffa 	bcc	12d8 <__udivsi3+0x2c>
    12ec:	e3510102 	cmp	r1, #-2147483648	; 0x80000000
    12f0:	31510000 	cmpcc	r1, r0
    12f4:	31a01081 	lslcc	r1, r1, #1
    12f8:	31a03083 	lslcc	r3, r3, #1
    12fc:	3afffffa 	bcc	12ec <__udivsi3+0x40>
    1300:	e3a02000 	mov	r2, #0
    1304:	e1500001 	cmp	r0, r1
    1308:	20400001 	subcs	r0, r0, r1
    130c:	21822003 	orrcs	r2, r2, r3
    1310:	e15000a1 	cmp	r0, r1, lsr #1
    1314:	204000a1 	subcs	r0, r0, r1, lsr #1
    1318:	218220a3 	orrcs	r2, r2, r3, lsr #1
    131c:	e1500121 	cmp	r0, r1, lsr #2
    1320:	20400121 	subcs	r0, r0, r1, lsr #2
    1324:	21822123 	orrcs	r2, r2, r3, lsr #2
    1328:	e15001a1 	cmp	r0, r1, lsr #3
    132c:	204001a1 	subcs	r0, r0, r1, lsr #3
    1330:	218221a3 	orrcs	r2, r2, r3, lsr #3
    1334:	e3500000 	cmp	r0, #0
    1338:	11b03223 	lsrsne	r3, r3, #4
    133c:	11a01221 	lsrne	r1, r1, #4
    1340:	1affffef 	bne	1304 <__udivsi3+0x58>
    1344:	e1a00002 	mov	r0, r2
    1348:	e12fff1e 	bx	lr
    134c:	03a00001 	moveq	r0, #1
    1350:	13a00000 	movne	r0, #0
    1354:	e12fff1e 	bx	lr
    1358:	e3510801 	cmp	r1, #65536	; 0x10000
    135c:	21a01821 	lsrcs	r1, r1, #16
    1360:	23a02010 	movcs	r2, #16
    1364:	33a02000 	movcc	r2, #0
    1368:	e3510c01 	cmp	r1, #256	; 0x100
    136c:	21a01421 	lsrcs	r1, r1, #8
    1370:	22822008 	addcs	r2, r2, #8
    1374:	e3510010 	cmp	r1, #16
    1378:	21a01221 	lsrcs	r1, r1, #4
    137c:	22822004 	addcs	r2, r2, #4
    1380:	e3510004 	cmp	r1, #4
    1384:	82822003 	addhi	r2, r2, #3
    1388:	908220a1 	addls	r2, r2, r1, lsr #1
    138c:	e1a00230 	lsr	r0, r0, r2
    1390:	e12fff1e 	bx	lr
    1394:	e3500000 	cmp	r0, #0
    1398:	13e00000 	mvnne	r0, #0
    139c:	ea000007 	b	13c0 <__aeabi_idiv0>

000013a0 <__aeabi_uidivmod>:
    13a0:	e3510000 	cmp	r1, #0
    13a4:	0afffffa 	beq	1394 <__udivsi3+0xe8>
    13a8:	e92d4003 	push	{r0, r1, lr}
    13ac:	ebffffbe 	bl	12ac <__udivsi3>
    13b0:	e8bd4006 	pop	{r1, r2, lr}
    13b4:	e0030092 	mul	r3, r2, r0
    13b8:	e0411003 	sub	r1, r1, r3
    13bc:	e12fff1e 	bx	lr

000013c0 <__aeabi_idiv0>:
    13c0:	e12fff1e 	bx	lr
