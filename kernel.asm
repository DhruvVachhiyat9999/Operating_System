
kernel.elf:     file format elf32-littlearm


Disassembly of section .start_sec:

00010000 <_start>:
   10000:	e59f1030 	ldr	r1, [pc, #48]	; 10038 <jump_stack+0x10>
   10004:	e59f2030 	ldr	r2, [pc, #48]	; 1003c <jump_stack+0x14>
   10008:	e3a03000 	mov	r3, #0
   1000c:	e1510002 	cmp	r1, r2
   10010:	b8a10008 	stmialt	r1!, {r3}
   10014:	bafffffc 	blt	1000c <_start+0xc>
   10018:	e32ff0d3 	msr	CPSR_fsxc, #211	; 0xd3
   1001c:	e59fd01c 	ldr	sp, [pc, #28]	; 10040 <jump_stack+0x18>
   10020:	eb0000f9 	bl	1040c <start>
   10024:	eafffffe 	b	10024 <_start+0x24>

00010028 <jump_stack>:
   10028:	e1a0000d 	mov	r0, sp
   1002c:	e2800102 	add	r0, r0, #-2147483648	; 0x80000000
   10030:	e1a0d000 	mov	sp, r0
   10034:	e1a0f00e 	mov	pc, lr
   10038:	00010570 	.word	0x00010570
   1003c:	00019000 	.word	0x00019000
   10040:	00012000 	.word	0x00012000

00010044 <_uart_putc>:
   10044:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
   10048:	e28db000 	add	fp, sp, #0
   1004c:	e24dd014 	sub	sp, sp, #20
   10050:	e50b0010 	str	r0, [fp, #-16]
   10054:	e59f3020 	ldr	r3, [pc, #32]	; 1007c <_uart_putc+0x38>
   10058:	e50b3008 	str	r3, [fp, #-8]
   1005c:	e51b3010 	ldr	r3, [fp, #-16]
   10060:	e6ef2073 	uxtb	r2, r3
   10064:	e51b3008 	ldr	r3, [fp, #-8]
   10068:	e5c32000 	strb	r2, [r3]
   1006c:	e1a00000 	nop			; (mov r0, r0)
   10070:	e28bd000 	add	sp, fp, #0
   10074:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
   10078:	e12fff1e 	bx	lr
   1007c:	101f1000 	.word	0x101f1000

00010080 <_puts>:
   10080:	e92d4800 	push	{fp, lr}
   10084:	e28db004 	add	fp, sp, #4
   10088:	e24dd008 	sub	sp, sp, #8
   1008c:	e50b0008 	str	r0, [fp, #-8]
   10090:	ea000006 	b	100b0 <_puts+0x30>
   10094:	e51b3008 	ldr	r3, [fp, #-8]
   10098:	e5d33000 	ldrb	r3, [r3]
   1009c:	e1a00003 	mov	r0, r3
   100a0:	ebffffe7 	bl	10044 <_uart_putc>
   100a4:	e51b3008 	ldr	r3, [fp, #-8]
   100a8:	e2833001 	add	r3, r3, #1
   100ac:	e50b3008 	str	r3, [fp, #-8]
   100b0:	e51b3008 	ldr	r3, [fp, #-8]
   100b4:	e5d33000 	ldrb	r3, [r3]
   100b8:	e3530000 	cmp	r3, #0
   100bc:	1afffff4 	bne	10094 <_puts+0x14>
   100c0:	e1a00000 	nop			; (mov r0, r0)
   100c4:	e1a00000 	nop			; (mov r0, r0)
   100c8:	e24bd004 	sub	sp, fp, #4
   100cc:	e8bd8800 	pop	{fp, pc}

000100d0 <_putint>:
   100d0:	e92d4800 	push	{fp, lr}
   100d4:	e28db004 	add	fp, sp, #4
   100d8:	e24dd018 	sub	sp, sp, #24
   100dc:	e50b0010 	str	r0, [fp, #-16]
   100e0:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
   100e4:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
   100e8:	e59f307c 	ldr	r3, [pc, #124]	; 1016c <_putint+0x9c>
   100ec:	e50b300c 	str	r3, [fp, #-12]
   100f0:	e51b3010 	ldr	r3, [fp, #-16]
   100f4:	e3530000 	cmp	r3, #0
   100f8:	0a000001 	beq	10104 <_putint+0x34>
   100fc:	e51b0010 	ldr	r0, [fp, #-16]
   10100:	ebffffde 	bl	10080 <_puts>
   10104:	e3a0301c 	mov	r3, #28
   10108:	e50b3008 	str	r3, [fp, #-8]
   1010c:	ea00000b 	b	10140 <_putint+0x70>
   10110:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
   10114:	e51b3008 	ldr	r3, [fp, #-8]
   10118:	e1a03332 	lsr	r3, r2, r3
   1011c:	e203300f 	and	r3, r3, #15
   10120:	e51b200c 	ldr	r2, [fp, #-12]
   10124:	e0823003 	add	r3, r2, r3
   10128:	e5d33000 	ldrb	r3, [r3]
   1012c:	e1a00003 	mov	r0, r3
   10130:	ebffffc3 	bl	10044 <_uart_putc>
   10134:	e51b3008 	ldr	r3, [fp, #-8]
   10138:	e2433004 	sub	r3, r3, #4
   1013c:	e50b3008 	str	r3, [fp, #-8]
   10140:	e51b3008 	ldr	r3, [fp, #-8]
   10144:	e3530000 	cmp	r3, #0
   10148:	aafffff0 	bge	10110 <_putint+0x40>
   1014c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
   10150:	e3530000 	cmp	r3, #0
   10154:	0a000001 	beq	10160 <_putint+0x90>
   10158:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
   1015c:	ebffffc7 	bl	10080 <_puts>
   10160:	e1a00000 	nop			; (mov r0, r0)
   10164:	e24bd004 	sub	sp, fp, #4
   10168:	e8bd8800 	pop	{fp, pc}
   1016c:	000104f8 	.word	0x000104f8

00010170 <get_pde>:
   10170:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
   10174:	e28db000 	add	fp, sp, #0
   10178:	e24dd00c 	sub	sp, sp, #12
   1017c:	e50b0008 	str	r0, [fp, #-8]
   10180:	e51b3008 	ldr	r3, [fp, #-8]
   10184:	e1a03a23 	lsr	r3, r3, #20
   10188:	e50b3008 	str	r3, [fp, #-8]
   1018c:	e59f3020 	ldr	r3, [pc, #32]	; 101b4 <get_pde+0x44>
   10190:	e5932000 	ldr	r2, [r3]
   10194:	e51b3008 	ldr	r3, [fp, #-8]
   10198:	e1a03103 	lsl	r3, r3, #2
   1019c:	e0823003 	add	r3, r2, r3
   101a0:	e5933000 	ldr	r3, [r3]
   101a4:	e1a00003 	mov	r0, r3
   101a8:	e28bd000 	add	sp, fp, #0
   101ac:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
   101b0:	e12fff1e 	bx	lr
   101b4:	00010568 	.word	0x00010568

000101b8 <set_bootpgtbl>:
   101b8:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
   101bc:	e28db000 	add	fp, sp, #0
   101c0:	e24dd01c 	sub	sp, sp, #28
   101c4:	e50b0010 	str	r0, [fp, #-16]
   101c8:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
   101cc:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
   101d0:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
   101d4:	e51b3010 	ldr	r3, [fp, #-16]
   101d8:	e1a03a23 	lsr	r3, r3, #20
   101dc:	e50b3010 	str	r3, [fp, #-16]
   101e0:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
   101e4:	e1a03a23 	lsr	r3, r3, #20
   101e8:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
   101ec:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
   101f0:	e1a03a23 	lsr	r3, r3, #20
   101f4:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
   101f8:	e3a03000 	mov	r3, #0
   101fc:	e50b300c 	str	r3, [fp, #-12]
   10200:	ea000029 	b	102ac <set_bootpgtbl+0xf4>
   10204:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
   10208:	e1a03a03 	lsl	r3, r3, #20
   1020c:	e50b3008 	str	r3, [fp, #-8]
   10210:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
   10214:	e3530000 	cmp	r3, #0
   10218:	1a000004 	bne	10230 <set_bootpgtbl+0x78>
   1021c:	e51b3008 	ldr	r3, [fp, #-8]
   10220:	e3833b01 	orr	r3, r3, #1024	; 0x400
   10224:	e383300e 	orr	r3, r3, #14
   10228:	e50b3008 	str	r3, [fp, #-8]
   1022c:	ea000003 	b	10240 <set_bootpgtbl+0x88>
   10230:	e51b3008 	ldr	r3, [fp, #-8]
   10234:	e3833b01 	orr	r3, r3, #1024	; 0x400
   10238:	e3833002 	orr	r3, r3, #2
   1023c:	e50b3008 	str	r3, [fp, #-8]
   10240:	e51b3010 	ldr	r3, [fp, #-16]
   10244:	e35300ff 	cmp	r3, #255	; 0xff
   10248:	8a000007 	bhi	1026c <set_bootpgtbl+0xb4>
   1024c:	e59f307c 	ldr	r3, [pc, #124]	; 102d0 <set_bootpgtbl+0x118>
   10250:	e5932000 	ldr	r2, [r3]
   10254:	e51b3010 	ldr	r3, [fp, #-16]
   10258:	e1a03103 	lsl	r3, r3, #2
   1025c:	e0823003 	add	r3, r2, r3
   10260:	e51b2008 	ldr	r2, [fp, #-8]
   10264:	e5832000 	str	r2, [r3]
   10268:	ea000006 	b	10288 <set_bootpgtbl+0xd0>
   1026c:	e59f3060 	ldr	r3, [pc, #96]	; 102d4 <set_bootpgtbl+0x11c>
   10270:	e5932000 	ldr	r2, [r3]
   10274:	e51b3010 	ldr	r3, [fp, #-16]
   10278:	e1a03103 	lsl	r3, r3, #2
   1027c:	e0823003 	add	r3, r2, r3
   10280:	e51b2008 	ldr	r2, [fp, #-8]
   10284:	e5832000 	str	r2, [r3]
   10288:	e51b3010 	ldr	r3, [fp, #-16]
   1028c:	e2833001 	add	r3, r3, #1
   10290:	e50b3010 	str	r3, [fp, #-16]
   10294:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
   10298:	e2833001 	add	r3, r3, #1
   1029c:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
   102a0:	e51b300c 	ldr	r3, [fp, #-12]
   102a4:	e2833001 	add	r3, r3, #1
   102a8:	e50b300c 	str	r3, [fp, #-12]
   102ac:	e51b300c 	ldr	r3, [fp, #-12]
   102b0:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
   102b4:	e1520003 	cmp	r2, r3
   102b8:	8affffd1 	bhi	10204 <set_bootpgtbl+0x4c>
   102bc:	e1a00000 	nop			; (mov r0, r0)
   102c0:	e1a00000 	nop			; (mov r0, r0)
   102c4:	e28bd000 	add	sp, fp, #0
   102c8:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
   102cc:	e12fff1e 	bx	lr
   102d0:	0001056c 	.word	0x0001056c
   102d4:	00010568 	.word	0x00010568

000102d8 <_flush_all>:
   102d8:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
   102dc:	e28db000 	add	fp, sp, #0
   102e0:	e24dd00c 	sub	sp, sp, #12
   102e4:	e3a03000 	mov	r3, #0
   102e8:	e50b3008 	str	r3, [fp, #-8]
   102ec:	e51b3008 	ldr	r3, [fp, #-8]
   102f0:	ee083f17 	mcr	15, 0, r3, cr8, cr7, {0}
   102f4:	e1a00000 	nop			; (mov r0, r0)
   102f8:	e28bd000 	add	sp, fp, #0
   102fc:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
   10300:	e12fff1e 	bx	lr

00010304 <load_pgtlb>:
   10304:	e92d4800 	push	{fp, lr}
   10308:	e28db004 	add	fp, sp, #4
   1030c:	e24dd018 	sub	sp, sp, #24
   10310:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
   10314:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
   10318:	ee103f10 	mrc	15, 0, r3, cr0, cr0, {0}
   1031c:	e50b3008 	str	r3, [fp, #-8]
   10320:	e51b3008 	ldr	r3, [fp, #-8]
   10324:	e1a03823 	lsr	r3, r3, #16
   10328:	e6ef3073 	uxtb	r3, r3
   1032c:	e203300f 	and	r3, r3, #15
   10330:	e54b3009 	strb	r3, [fp, #-9]
   10334:	e55b3009 	ldrb	r3, [fp, #-9]
   10338:	e3530007 	cmp	r3, #7
   1033c:	0a000004 	beq	10354 <load_pgtlb+0x50>
   10340:	e55b3009 	ldrb	r3, [fp, #-9]
   10344:	e353000f 	cmp	r3, #15
   10348:	0a000001 	beq	10354 <load_pgtlb+0x50>
   1034c:	e59f0074 	ldr	r0, [pc, #116]	; 103c8 <load_pgtlb+0xc4>
   10350:	ebffff4a 	bl	10080 <_puts>
   10354:	e59f3070 	ldr	r3, [pc, #112]	; 103cc <load_pgtlb+0xc8>
   10358:	e50b3010 	str	r3, [fp, #-16]
   1035c:	e51b3010 	ldr	r3, [fp, #-16]
   10360:	ee033f10 	mcr	15, 0, r3, cr3, cr0, {0}
   10364:	e3a03004 	mov	r3, #4
   10368:	e50b3010 	str	r3, [fp, #-16]
   1036c:	e51b3010 	ldr	r3, [fp, #-16]
   10370:	ee023f50 	mcr	15, 0, r3, cr2, cr0, {2}
   10374:	e59f3054 	ldr	r3, [pc, #84]	; 103d0 <load_pgtlb+0xcc>
   10378:	e5933000 	ldr	r3, [r3]
   1037c:	e50b3010 	str	r3, [fp, #-16]
   10380:	e51b3010 	ldr	r3, [fp, #-16]
   10384:	ee023f30 	mcr	15, 0, r3, cr2, cr0, {1}
   10388:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
   1038c:	e50b3010 	str	r3, [fp, #-16]
   10390:	e51b3010 	ldr	r3, [fp, #-16]
   10394:	ee023f10 	mcr	15, 0, r3, cr2, cr0, {0}
   10398:	ee113f10 	mrc	15, 0, r3, cr1, cr0, {0}
   1039c:	e50b3010 	str	r3, [fp, #-16]
   103a0:	e51b2010 	ldr	r2, [fp, #-16]
   103a4:	e59f3028 	ldr	r3, [pc, #40]	; 103d4 <load_pgtlb+0xd0>
   103a8:	e1823003 	orr	r3, r2, r3
   103ac:	e50b3010 	str	r3, [fp, #-16]
   103b0:	e51b3010 	ldr	r3, [fp, #-16]
   103b4:	ee013f10 	mcr	15, 0, r3, cr1, cr0, {0}
   103b8:	ebffffc6 	bl	102d8 <_flush_all>
   103bc:	e1a00000 	nop			; (mov r0, r0)
   103c0:	e24bd004 	sub	sp, fp, #4
   103c4:	e8bd8800 	pop	{fp, pc}
   103c8:	0001050c 	.word	0x0001050c
   103cc:	55555555 	.word	0x55555555
   103d0:	00010568 	.word	0x00010568
   103d4:	0080300d 	.word	0x0080300d

000103d8 <clear_bss>:
   103d8:	e92d4800 	push	{fp, lr}
   103dc:	e28db004 	add	fp, sp, #4
   103e0:	e59f201c 	ldr	r2, [pc, #28]	; 10404 <clear_bss+0x2c>
   103e4:	e59f301c 	ldr	r3, [pc, #28]	; 10408 <clear_bss+0x30>
   103e8:	e0423003 	sub	r3, r2, r3
   103ec:	e1a02003 	mov	r2, r3
   103f0:	e3a01000 	mov	r1, #0
   103f4:	e59f000c 	ldr	r0, [pc, #12]	; 10408 <clear_bss+0x30>
   103f8:	eb000038 	bl	104e0 <__memset_veneer>
   103fc:	e1a00000 	nop			; (mov r0, r0)
   10400:	e8bd8800 	pop	{fp, pc}
   10404:	800b0000 	.word	0x800b0000
   10408:	800aa0dc 	.word	0x800aa0dc

0001040c <start>:
   1040c:	e92d4800 	push	{fp, lr}
   10410:	e28db004 	add	fp, sp, #4
   10414:	e24dd008 	sub	sp, sp, #8
   10418:	e59f00a4 	ldr	r0, [pc, #164]	; 104c4 <start+0xb8>
   1041c:	ebffff17 	bl	10080 <_puts>
   10420:	e3a03000 	mov	r3, #0
   10424:	e3a02601 	mov	r2, #1048576	; 0x100000
   10428:	e3a01000 	mov	r1, #0
   1042c:	e3a00000 	mov	r0, #0
   10430:	ebffff60 	bl	101b8 <set_bootpgtbl>
   10434:	e3a03000 	mov	r3, #0
   10438:	e3a02601 	mov	r2, #1048576	; 0x100000
   1043c:	e3a01000 	mov	r1, #0
   10440:	e3a00102 	mov	r0, #-2147483648	; 0x80000000
   10444:	ebffff5b 	bl	101b8 <set_bootpgtbl>
   10448:	e59f3078 	ldr	r3, [pc, #120]	; 104c8 <start+0xbc>
   1044c:	e50b3008 	str	r3, [fp, #-8]
   10450:	e59f2074 	ldr	r2, [pc, #116]	; 104cc <start+0xc0>
   10454:	e51b3008 	ldr	r3, [fp, #-8]
   10458:	e1530002 	cmp	r3, r2
   1045c:	8a000001 	bhi	10468 <start+0x5c>
   10460:	e59f0068 	ldr	r0, [pc, #104]	; 104d0 <start+0xc4>
   10464:	eb00001f 	bl	104e8 <__cprintf_veneer>
   10468:	e3a03000 	mov	r3, #0
   1046c:	e3a02601 	mov	r2, #1048576	; 0x100000
   10470:	e3a01000 	mov	r1, #0
   10474:	e59f0058 	ldr	r0, [pc, #88]	; 104d4 <start+0xc8>
   10478:	ebffff4e 	bl	101b8 <set_bootpgtbl>
   1047c:	e3a03001 	mov	r3, #1
   10480:	e3a02302 	mov	r2, #134217728	; 0x8000000
   10484:	e3a01201 	mov	r1, #268435456	; 0x10000000
   10488:	e3a00209 	mov	r0, #-1879048192	; 0x90000000
   1048c:	ebffff49 	bl	101b8 <set_bootpgtbl>
   10490:	e59f3040 	ldr	r3, [pc, #64]	; 104d8 <start+0xcc>
   10494:	e5933000 	ldr	r3, [r3]
   10498:	e59f203c 	ldr	r2, [pc, #60]	; 104dc <start+0xd0>
   1049c:	e5922000 	ldr	r2, [r2]
   104a0:	e1a01002 	mov	r1, r2
   104a4:	e1a00003 	mov	r0, r3
   104a8:	ebffff95 	bl	10304 <load_pgtlb>
   104ac:	ebfffedd 	bl	10028 <jump_stack>
   104b0:	ebffffc8 	bl	103d8 <clear_bss>
   104b4:	eb00000d 	bl	104f0 <__kmain_veneer>
   104b8:	e1a00000 	nop			; (mov r0, r0)
   104bc:	e24bd004 	sub	sp, fp, #4
   104c0:	e8bd8800 	pop	{fp, pc}
   104c4:	00010524 	.word	0x00010524
   104c8:	800f0000 	.word	0x800f0000
   104cc:	800b0000 	.word	0x800b0000
   104d0:	00010540 	.word	0x00010540
   104d4:	ffff0000 	.word	0xffff0000
   104d8:	00010568 	.word	0x00010568
   104dc:	0001056c 	.word	0x0001056c

000104e0 <__memset_veneer>:
   104e0:	e51ff004 	ldr	pc, [pc, #-4]	; 104e4 <__memset_veneer+0x4>
   104e4:	80020000 	.word	0x80020000

000104e8 <__cprintf_veneer>:
   104e8:	e51ff004 	ldr	pc, [pc, #-4]	; 104ec <__cprintf_veneer+0x4>
   104ec:	80021894 	.word	0x80021894

000104f0 <__kmain_veneer>:
   104f0:	e51ff004 	ldr	pc, [pc, #-4]	; 104f4 <__kmain_veneer+0x4>
   104f4:	800246c4 	.word	0x800246c4
   104f8:	33323130 	.word	0x33323130
   104fc:	37363534 	.word	0x37363534
   10500:	42413938 	.word	0x42413938
   10504:	46454443 	.word	0x46454443
   10508:	00000000 	.word	0x00000000
   1050c:	6465656e 	.word	0x6465656e
   10510:	52414120 	.word	0x52414120
   10514:	3676204d 	.word	0x3676204d
   10518:	20726f20 	.word	0x20726f20
   1051c:	68676968 	.word	0x68676968
   10520:	000a7265 	.word	0x000a7265
   10524:	72617473 	.word	0x72617473
   10528:	676e6974 	.word	0x676e6974
   1052c:	36767820 	.word	0x36767820
   10530:	726f6620 	.word	0x726f6620
   10534:	4d524120 	.word	0x4d524120
   10538:	0a2e2e2e 	.word	0x0a2e2e2e
   1053c:	00000000 	.word	0x00000000
   10540:	6f727265 	.word	0x6f727265
   10544:	76203a72 	.word	0x76203a72
   10548:	6f746365 	.word	0x6f746365
   1054c:	61742072 	.word	0x61742072
   10550:	20656c62 	.word	0x20656c62
   10554:	7265766f 	.word	0x7265766f
   10558:	7370616c 	.word	0x7370616c
   1055c:	72656b20 	.word	0x72656b20
   10560:	0a6c656e 	.word	0x0a6c656e
   10564:	00000000 	.word	0x00000000

00010568 <kernel_pgtbl>:
   10568:	00014000                                .@..

0001056c <user_pgtbl>:
   1056c:	00018000                                ....

00010570 <edata_entry>:
	...

00012000 <svc_stktop>:
	...

00014000 <_kernel_pgtbl>:
	...

00018000 <_user_pgtbl>:
	...

Disassembly of section .text:

80020000 <memset>:
80020000:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80020004:	e28db000 	add	fp, sp, #0
80020008:	e24dd024 	sub	sp, sp, #36	; 0x24
8002000c:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
80020010:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
80020014:	e50b2020 	str	r2, [fp, #-32]	; 0xffffffe0
80020018:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
8002001c:	e50b3008 	str	r3, [fp, #-8]
80020020:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
80020024:	e54b300d 	strb	r3, [fp, #-13]
80020028:	e55b300d 	ldrb	r3, [fp, #-13]
8002002c:	e1a02c03 	lsl	r2, r3, #24
80020030:	e55b300d 	ldrb	r3, [fp, #-13]
80020034:	e1a03803 	lsl	r3, r3, #16
80020038:	e1822003 	orr	r2, r2, r3
8002003c:	e55b300d 	ldrb	r3, [fp, #-13]
80020040:	e1a03403 	lsl	r3, r3, #8
80020044:	e1822003 	orr	r2, r2, r3
80020048:	e55b300d 	ldrb	r3, [fp, #-13]
8002004c:	e1823003 	orr	r3, r2, r3
80020050:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
80020054:	ea000008 	b	8002007c <memset+0x7c>
80020058:	e51b3008 	ldr	r3, [fp, #-8]
8002005c:	e55b200d 	ldrb	r2, [fp, #-13]
80020060:	e5c32000 	strb	r2, [r3]
80020064:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80020068:	e2433001 	sub	r3, r3, #1
8002006c:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
80020070:	e51b3008 	ldr	r3, [fp, #-8]
80020074:	e2833001 	add	r3, r3, #1
80020078:	e50b3008 	str	r3, [fp, #-8]
8002007c:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80020080:	e3530000 	cmp	r3, #0
80020084:	da000003 	ble	80020098 <memset+0x98>
80020088:	e51b3008 	ldr	r3, [fp, #-8]
8002008c:	e2033003 	and	r3, r3, #3
80020090:	e3530000 	cmp	r3, #0
80020094:	1affffef 	bne	80020058 <memset+0x58>
80020098:	e51b3008 	ldr	r3, [fp, #-8]
8002009c:	e50b300c 	str	r3, [fp, #-12]
800200a0:	ea000008 	b	800200c8 <memset+0xc8>
800200a4:	e51b300c 	ldr	r3, [fp, #-12]
800200a8:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
800200ac:	e5832000 	str	r2, [r3]
800200b0:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
800200b4:	e2433004 	sub	r3, r3, #4
800200b8:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
800200bc:	e51b300c 	ldr	r3, [fp, #-12]
800200c0:	e2833004 	add	r3, r3, #4
800200c4:	e50b300c 	str	r3, [fp, #-12]
800200c8:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
800200cc:	e3530003 	cmp	r3, #3
800200d0:	cafffff3 	bgt	800200a4 <memset+0xa4>
800200d4:	e51b300c 	ldr	r3, [fp, #-12]
800200d8:	e50b3008 	str	r3, [fp, #-8]
800200dc:	ea000008 	b	80020104 <memset+0x104>
800200e0:	e51b3008 	ldr	r3, [fp, #-8]
800200e4:	e55b200d 	ldrb	r2, [fp, #-13]
800200e8:	e5c32000 	strb	r2, [r3]
800200ec:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
800200f0:	e2433001 	sub	r3, r3, #1
800200f4:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
800200f8:	e51b3008 	ldr	r3, [fp, #-8]
800200fc:	e2833001 	add	r3, r3, #1
80020100:	e50b3008 	str	r3, [fp, #-8]
80020104:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80020108:	e3530000 	cmp	r3, #0
8002010c:	cafffff3 	bgt	800200e0 <memset+0xe0>
80020110:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80020114:	e1a00003 	mov	r0, r3
80020118:	e28bd000 	add	sp, fp, #0
8002011c:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80020120:	e12fff1e 	bx	lr

80020124 <memcmp>:
80020124:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80020128:	e28db000 	add	fp, sp, #0
8002012c:	e24dd01c 	sub	sp, sp, #28
80020130:	e50b0010 	str	r0, [fp, #-16]
80020134:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
80020138:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
8002013c:	e51b3010 	ldr	r3, [fp, #-16]
80020140:	e50b3008 	str	r3, [fp, #-8]
80020144:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80020148:	e50b300c 	str	r3, [fp, #-12]
8002014c:	ea000012 	b	8002019c <memcmp+0x78>
80020150:	e51b3008 	ldr	r3, [fp, #-8]
80020154:	e5d32000 	ldrb	r2, [r3]
80020158:	e51b300c 	ldr	r3, [fp, #-12]
8002015c:	e5d33000 	ldrb	r3, [r3]
80020160:	e1520003 	cmp	r2, r3
80020164:	0a000006 	beq	80020184 <memcmp+0x60>
80020168:	e51b3008 	ldr	r3, [fp, #-8]
8002016c:	e5d33000 	ldrb	r3, [r3]
80020170:	e1a02003 	mov	r2, r3
80020174:	e51b300c 	ldr	r3, [fp, #-12]
80020178:	e5d33000 	ldrb	r3, [r3]
8002017c:	e0423003 	sub	r3, r2, r3
80020180:	ea00000b 	b	800201b4 <memcmp+0x90>
80020184:	e51b3008 	ldr	r3, [fp, #-8]
80020188:	e2833001 	add	r3, r3, #1
8002018c:	e50b3008 	str	r3, [fp, #-8]
80020190:	e51b300c 	ldr	r3, [fp, #-12]
80020194:	e2833001 	add	r3, r3, #1
80020198:	e50b300c 	str	r3, [fp, #-12]
8002019c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800201a0:	e2432001 	sub	r2, r3, #1
800201a4:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
800201a8:	e3530000 	cmp	r3, #0
800201ac:	1affffe7 	bne	80020150 <memcmp+0x2c>
800201b0:	e3a03000 	mov	r3, #0
800201b4:	e1a00003 	mov	r0, r3
800201b8:	e28bd000 	add	sp, fp, #0
800201bc:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
800201c0:	e12fff1e 	bx	lr

800201c4 <memmove>:
800201c4:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
800201c8:	e28db000 	add	fp, sp, #0
800201cc:	e24dd01c 	sub	sp, sp, #28
800201d0:	e50b0010 	str	r0, [fp, #-16]
800201d4:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
800201d8:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
800201dc:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
800201e0:	e50b3008 	str	r3, [fp, #-8]
800201e4:	e51b3010 	ldr	r3, [fp, #-16]
800201e8:	e50b300c 	str	r3, [fp, #-12]
800201ec:	e51b2008 	ldr	r2, [fp, #-8]
800201f0:	e51b300c 	ldr	r3, [fp, #-12]
800201f4:	e1520003 	cmp	r2, r3
800201f8:	2a000026 	bcs	80020298 <memmove+0xd4>
800201fc:	e51b2008 	ldr	r2, [fp, #-8]
80020200:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80020204:	e0823003 	add	r3, r2, r3
80020208:	e51b200c 	ldr	r2, [fp, #-12]
8002020c:	e1520003 	cmp	r2, r3
80020210:	2a000020 	bcs	80020298 <memmove+0xd4>
80020214:	e51b2008 	ldr	r2, [fp, #-8]
80020218:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
8002021c:	e0823003 	add	r3, r2, r3
80020220:	e50b3008 	str	r3, [fp, #-8]
80020224:	e51b200c 	ldr	r2, [fp, #-12]
80020228:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
8002022c:	e0823003 	add	r3, r2, r3
80020230:	e50b300c 	str	r3, [fp, #-12]
80020234:	ea000009 	b	80020260 <memmove+0x9c>
80020238:	e51b3008 	ldr	r3, [fp, #-8]
8002023c:	e2433001 	sub	r3, r3, #1
80020240:	e50b3008 	str	r3, [fp, #-8]
80020244:	e51b300c 	ldr	r3, [fp, #-12]
80020248:	e2433001 	sub	r3, r3, #1
8002024c:	e50b300c 	str	r3, [fp, #-12]
80020250:	e51b3008 	ldr	r3, [fp, #-8]
80020254:	e5d32000 	ldrb	r2, [r3]
80020258:	e51b300c 	ldr	r3, [fp, #-12]
8002025c:	e5c32000 	strb	r2, [r3]
80020260:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80020264:	e2432001 	sub	r2, r3, #1
80020268:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
8002026c:	e3530000 	cmp	r3, #0
80020270:	1afffff0 	bne	80020238 <memmove+0x74>
80020274:	ea00000c 	b	800202ac <memmove+0xe8>
80020278:	e51b2008 	ldr	r2, [fp, #-8]
8002027c:	e2823001 	add	r3, r2, #1
80020280:	e50b3008 	str	r3, [fp, #-8]
80020284:	e51b300c 	ldr	r3, [fp, #-12]
80020288:	e2831001 	add	r1, r3, #1
8002028c:	e50b100c 	str	r1, [fp, #-12]
80020290:	e5d22000 	ldrb	r2, [r2]
80020294:	e5c32000 	strb	r2, [r3]
80020298:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
8002029c:	e2432001 	sub	r2, r3, #1
800202a0:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
800202a4:	e3530000 	cmp	r3, #0
800202a8:	1afffff2 	bne	80020278 <memmove+0xb4>
800202ac:	e51b3010 	ldr	r3, [fp, #-16]
800202b0:	e1a00003 	mov	r0, r3
800202b4:	e28bd000 	add	sp, fp, #0
800202b8:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
800202bc:	e12fff1e 	bx	lr

800202c0 <memcpy>:
800202c0:	e92d4800 	push	{fp, lr}
800202c4:	e28db004 	add	fp, sp, #4
800202c8:	e24dd010 	sub	sp, sp, #16
800202cc:	e50b0008 	str	r0, [fp, #-8]
800202d0:	e50b100c 	str	r1, [fp, #-12]
800202d4:	e50b2010 	str	r2, [fp, #-16]
800202d8:	e51b2010 	ldr	r2, [fp, #-16]
800202dc:	e51b100c 	ldr	r1, [fp, #-12]
800202e0:	e51b0008 	ldr	r0, [fp, #-8]
800202e4:	ebffffb6 	bl	800201c4 <memmove>
800202e8:	e1a03000 	mov	r3, r0
800202ec:	e1a00003 	mov	r0, r3
800202f0:	e24bd004 	sub	sp, fp, #4
800202f4:	e8bd8800 	pop	{fp, pc}

800202f8 <strncmp>:
800202f8:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
800202fc:	e28db000 	add	fp, sp, #0
80020300:	e24dd014 	sub	sp, sp, #20
80020304:	e50b0008 	str	r0, [fp, #-8]
80020308:	e50b100c 	str	r1, [fp, #-12]
8002030c:	e50b2010 	str	r2, [fp, #-16]
80020310:	ea000008 	b	80020338 <strncmp+0x40>
80020314:	e51b3010 	ldr	r3, [fp, #-16]
80020318:	e2433001 	sub	r3, r3, #1
8002031c:	e50b3010 	str	r3, [fp, #-16]
80020320:	e51b3008 	ldr	r3, [fp, #-8]
80020324:	e2833001 	add	r3, r3, #1
80020328:	e50b3008 	str	r3, [fp, #-8]
8002032c:	e51b300c 	ldr	r3, [fp, #-12]
80020330:	e2833001 	add	r3, r3, #1
80020334:	e50b300c 	str	r3, [fp, #-12]
80020338:	e51b3010 	ldr	r3, [fp, #-16]
8002033c:	e3530000 	cmp	r3, #0
80020340:	0a000009 	beq	8002036c <strncmp+0x74>
80020344:	e51b3008 	ldr	r3, [fp, #-8]
80020348:	e5d33000 	ldrb	r3, [r3]
8002034c:	e3530000 	cmp	r3, #0
80020350:	0a000005 	beq	8002036c <strncmp+0x74>
80020354:	e51b3008 	ldr	r3, [fp, #-8]
80020358:	e5d32000 	ldrb	r2, [r3]
8002035c:	e51b300c 	ldr	r3, [fp, #-12]
80020360:	e5d33000 	ldrb	r3, [r3]
80020364:	e1520003 	cmp	r2, r3
80020368:	0affffe9 	beq	80020314 <strncmp+0x1c>
8002036c:	e51b3010 	ldr	r3, [fp, #-16]
80020370:	e3530000 	cmp	r3, #0
80020374:	1a000001 	bne	80020380 <strncmp+0x88>
80020378:	e3a03000 	mov	r3, #0
8002037c:	ea000005 	b	80020398 <strncmp+0xa0>
80020380:	e51b3008 	ldr	r3, [fp, #-8]
80020384:	e5d33000 	ldrb	r3, [r3]
80020388:	e1a02003 	mov	r2, r3
8002038c:	e51b300c 	ldr	r3, [fp, #-12]
80020390:	e5d33000 	ldrb	r3, [r3]
80020394:	e0423003 	sub	r3, r2, r3
80020398:	e1a00003 	mov	r0, r3
8002039c:	e28bd000 	add	sp, fp, #0
800203a0:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
800203a4:	e12fff1e 	bx	lr

800203a8 <strncpy>:
800203a8:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
800203ac:	e28db000 	add	fp, sp, #0
800203b0:	e24dd01c 	sub	sp, sp, #28
800203b4:	e50b0010 	str	r0, [fp, #-16]
800203b8:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
800203bc:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
800203c0:	e51b3010 	ldr	r3, [fp, #-16]
800203c4:	e50b3008 	str	r3, [fp, #-8]
800203c8:	e1a00000 	nop			; (mov r0, r0)
800203cc:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800203d0:	e2432001 	sub	r2, r3, #1
800203d4:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
800203d8:	e3530000 	cmp	r3, #0
800203dc:	da000010 	ble	80020424 <strncpy+0x7c>
800203e0:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
800203e4:	e2823001 	add	r3, r2, #1
800203e8:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
800203ec:	e51b3010 	ldr	r3, [fp, #-16]
800203f0:	e2831001 	add	r1, r3, #1
800203f4:	e50b1010 	str	r1, [fp, #-16]
800203f8:	e5d22000 	ldrb	r2, [r2]
800203fc:	e5c32000 	strb	r2, [r3]
80020400:	e5d33000 	ldrb	r3, [r3]
80020404:	e3530000 	cmp	r3, #0
80020408:	1affffef 	bne	800203cc <strncpy+0x24>
8002040c:	ea000004 	b	80020424 <strncpy+0x7c>
80020410:	e51b3010 	ldr	r3, [fp, #-16]
80020414:	e2832001 	add	r2, r3, #1
80020418:	e50b2010 	str	r2, [fp, #-16]
8002041c:	e3a02000 	mov	r2, #0
80020420:	e5c32000 	strb	r2, [r3]
80020424:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80020428:	e2432001 	sub	r2, r3, #1
8002042c:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
80020430:	e3530000 	cmp	r3, #0
80020434:	cafffff5 	bgt	80020410 <strncpy+0x68>
80020438:	e51b3008 	ldr	r3, [fp, #-8]
8002043c:	e1a00003 	mov	r0, r3
80020440:	e28bd000 	add	sp, fp, #0
80020444:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80020448:	e12fff1e 	bx	lr

8002044c <safestrcpy>:
8002044c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80020450:	e28db000 	add	fp, sp, #0
80020454:	e24dd01c 	sub	sp, sp, #28
80020458:	e50b0010 	str	r0, [fp, #-16]
8002045c:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
80020460:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
80020464:	e51b3010 	ldr	r3, [fp, #-16]
80020468:	e50b3008 	str	r3, [fp, #-8]
8002046c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80020470:	e3530000 	cmp	r3, #0
80020474:	ca000001 	bgt	80020480 <safestrcpy+0x34>
80020478:	e51b3008 	ldr	r3, [fp, #-8]
8002047c:	ea000014 	b	800204d4 <safestrcpy+0x88>
80020480:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80020484:	e2433001 	sub	r3, r3, #1
80020488:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
8002048c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80020490:	e3530000 	cmp	r3, #0
80020494:	da00000a 	ble	800204c4 <safestrcpy+0x78>
80020498:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
8002049c:	e2823001 	add	r3, r2, #1
800204a0:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
800204a4:	e51b3010 	ldr	r3, [fp, #-16]
800204a8:	e2831001 	add	r1, r3, #1
800204ac:	e50b1010 	str	r1, [fp, #-16]
800204b0:	e5d22000 	ldrb	r2, [r2]
800204b4:	e5c32000 	strb	r2, [r3]
800204b8:	e5d33000 	ldrb	r3, [r3]
800204bc:	e3530000 	cmp	r3, #0
800204c0:	1affffee 	bne	80020480 <safestrcpy+0x34>
800204c4:	e51b3010 	ldr	r3, [fp, #-16]
800204c8:	e3a02000 	mov	r2, #0
800204cc:	e5c32000 	strb	r2, [r3]
800204d0:	e51b3008 	ldr	r3, [fp, #-8]
800204d4:	e1a00003 	mov	r0, r3
800204d8:	e28bd000 	add	sp, fp, #0
800204dc:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
800204e0:	e12fff1e 	bx	lr

800204e4 <strlen>:
800204e4:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
800204e8:	e28db000 	add	fp, sp, #0
800204ec:	e24dd014 	sub	sp, sp, #20
800204f0:	e50b0010 	str	r0, [fp, #-16]
800204f4:	e3a03000 	mov	r3, #0
800204f8:	e50b3008 	str	r3, [fp, #-8]
800204fc:	ea000002 	b	8002050c <strlen+0x28>
80020500:	e51b3008 	ldr	r3, [fp, #-8]
80020504:	e2833001 	add	r3, r3, #1
80020508:	e50b3008 	str	r3, [fp, #-8]
8002050c:	e51b3008 	ldr	r3, [fp, #-8]
80020510:	e51b2010 	ldr	r2, [fp, #-16]
80020514:	e0823003 	add	r3, r2, r3
80020518:	e5d33000 	ldrb	r3, [r3]
8002051c:	e3530000 	cmp	r3, #0
80020520:	1afffff6 	bne	80020500 <strlen+0x1c>
80020524:	e51b3008 	ldr	r3, [fp, #-8]
80020528:	e1a00003 	mov	r0, r3
8002052c:	e28bd000 	add	sp, fp, #0
80020530:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80020534:	e12fff1e 	bx	lr

80020538 <cli>:
80020538:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
8002053c:	e28db000 	add	fp, sp, #0
80020540:	e24dd00c 	sub	sp, sp, #12
80020544:	e10f3000 	mrs	r3, CPSR
80020548:	e50b3008 	str	r3, [fp, #-8]
8002054c:	e51b3008 	ldr	r3, [fp, #-8]
80020550:	e3833080 	orr	r3, r3, #128	; 0x80
80020554:	e50b3008 	str	r3, [fp, #-8]
80020558:	e51b3008 	ldr	r3, [fp, #-8]
8002055c:	e12ff003 	msr	CPSR_fsxc, r3
80020560:	e1a00000 	nop			; (mov r0, r0)
80020564:	e28bd000 	add	sp, fp, #0
80020568:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
8002056c:	e12fff1e 	bx	lr

80020570 <sti>:
80020570:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80020574:	e28db000 	add	fp, sp, #0
80020578:	e24dd00c 	sub	sp, sp, #12
8002057c:	e10f3000 	mrs	r3, CPSR
80020580:	e50b3008 	str	r3, [fp, #-8]
80020584:	e51b3008 	ldr	r3, [fp, #-8]
80020588:	e3c33080 	bic	r3, r3, #128	; 0x80
8002058c:	e50b3008 	str	r3, [fp, #-8]
80020590:	e51b3008 	ldr	r3, [fp, #-8]
80020594:	e12ff003 	msr	CPSR_fsxc, r3
80020598:	e1a00000 	nop			; (mov r0, r0)
8002059c:	e28bd000 	add	sp, fp, #0
800205a0:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
800205a4:	e12fff1e 	bx	lr

800205a8 <spsr_usr>:
800205a8:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
800205ac:	e28db000 	add	fp, sp, #0
800205b0:	e24dd00c 	sub	sp, sp, #12
800205b4:	e10f3000 	mrs	r3, CPSR
800205b8:	e50b3008 	str	r3, [fp, #-8]
800205bc:	e51b3008 	ldr	r3, [fp, #-8]
800205c0:	e3c3301f 	bic	r3, r3, #31
800205c4:	e50b3008 	str	r3, [fp, #-8]
800205c8:	e51b3008 	ldr	r3, [fp, #-8]
800205cc:	e3833010 	orr	r3, r3, #16
800205d0:	e50b3008 	str	r3, [fp, #-8]
800205d4:	e51b3008 	ldr	r3, [fp, #-8]
800205d8:	e1a00003 	mov	r0, r3
800205dc:	e28bd000 	add	sp, fp, #0
800205e0:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
800205e4:	e12fff1e 	bx	lr

800205e8 <int_enabled>:
800205e8:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
800205ec:	e28db000 	add	fp, sp, #0
800205f0:	e24dd00c 	sub	sp, sp, #12
800205f4:	e10f3000 	mrs	r3, CPSR
800205f8:	e50b3008 	str	r3, [fp, #-8]
800205fc:	e51b3008 	ldr	r3, [fp, #-8]
80020600:	e2033080 	and	r3, r3, #128	; 0x80
80020604:	e3530000 	cmp	r3, #0
80020608:	03a03001 	moveq	r3, #1
8002060c:	13a03000 	movne	r3, #0
80020610:	e6ef3073 	uxtb	r3, r3
80020614:	e1a00003 	mov	r0, r3
80020618:	e28bd000 	add	sp, fp, #0
8002061c:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80020620:	e12fff1e 	bx	lr

80020624 <pushcli>:
80020624:	e92d4800 	push	{fp, lr}
80020628:	e28db004 	add	fp, sp, #4
8002062c:	e24dd008 	sub	sp, sp, #8
80020630:	ebffffec 	bl	800205e8 <int_enabled>
80020634:	e50b0008 	str	r0, [fp, #-8]
80020638:	ebffffbe 	bl	80020538 <cli>
8002063c:	e59f3030 	ldr	r3, [pc, #48]	; 80020674 <pushcli+0x50>
80020640:	e5932000 	ldr	r2, [r3]
80020644:	e592300c 	ldr	r3, [r2, #12]
80020648:	e2831001 	add	r1, r3, #1
8002064c:	e582100c 	str	r1, [r2, #12]
80020650:	e3530000 	cmp	r3, #0
80020654:	1a000003 	bne	80020668 <pushcli+0x44>
80020658:	e59f3014 	ldr	r3, [pc, #20]	; 80020674 <pushcli+0x50>
8002065c:	e5933000 	ldr	r3, [r3]
80020660:	e51b2008 	ldr	r2, [fp, #-8]
80020664:	e5832010 	str	r2, [r3, #16]
80020668:	e1a00000 	nop			; (mov r0, r0)
8002066c:	e24bd004 	sub	sp, fp, #4
80020670:	e8bd8800 	pop	{fp, pc}
80020674:	800ad614 	.word	0x800ad614

80020678 <popcli>:
80020678:	e92d4800 	push	{fp, lr}
8002067c:	e28db004 	add	fp, sp, #4
80020680:	ebffffd8 	bl	800205e8 <int_enabled>
80020684:	e1a03000 	mov	r3, r0
80020688:	e3530000 	cmp	r3, #0
8002068c:	0a000001 	beq	80020698 <popcli+0x20>
80020690:	e59f007c 	ldr	r0, [pc, #124]	; 80020714 <popcli+0x9c>
80020694:	eb000516 	bl	80021af4 <panic>
80020698:	e59f3078 	ldr	r3, [pc, #120]	; 80020718 <popcli+0xa0>
8002069c:	e5933000 	ldr	r3, [r3]
800206a0:	e593200c 	ldr	r2, [r3, #12]
800206a4:	e2422001 	sub	r2, r2, #1
800206a8:	e583200c 	str	r2, [r3, #12]
800206ac:	e593300c 	ldr	r3, [r3, #12]
800206b0:	e3530000 	cmp	r3, #0
800206b4:	aa000009 	bge	800206e0 <popcli+0x68>
800206b8:	e59f3058 	ldr	r3, [pc, #88]	; 80020718 <popcli+0xa0>
800206bc:	e5931000 	ldr	r1, [r3]
800206c0:	e59f3050 	ldr	r3, [pc, #80]	; 80020718 <popcli+0xa0>
800206c4:	e5933000 	ldr	r3, [r3]
800206c8:	e593300c 	ldr	r3, [r3, #12]
800206cc:	e1a02003 	mov	r2, r3
800206d0:	e59f0044 	ldr	r0, [pc, #68]	; 8002071c <popcli+0xa4>
800206d4:	eb00046e 	bl	80021894 <cprintf>
800206d8:	e59f0040 	ldr	r0, [pc, #64]	; 80020720 <popcli+0xa8>
800206dc:	eb000504 	bl	80021af4 <panic>
800206e0:	e59f3030 	ldr	r3, [pc, #48]	; 80020718 <popcli+0xa0>
800206e4:	e5933000 	ldr	r3, [r3]
800206e8:	e593300c 	ldr	r3, [r3, #12]
800206ec:	e3530000 	cmp	r3, #0
800206f0:	1a000005 	bne	8002070c <popcli+0x94>
800206f4:	e59f301c 	ldr	r3, [pc, #28]	; 80020718 <popcli+0xa0>
800206f8:	e5933000 	ldr	r3, [r3]
800206fc:	e5933010 	ldr	r3, [r3, #16]
80020700:	e3530000 	cmp	r3, #0
80020704:	0a000000 	beq	8002070c <popcli+0x94>
80020708:	ebffff98 	bl	80020570 <sti>
8002070c:	e1a00000 	nop			; (mov r0, r0)
80020710:	e8bd8800 	pop	{fp, pc}
80020714:	80028fe8 	.word	0x80028fe8
80020718:	800ad614 	.word	0x800ad614
8002071c:	80029000 	.word	0x80029000
80020720:	80029014 	.word	0x80029014

80020724 <getcallerpcs>:
80020724:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80020728:	e28db000 	add	fp, sp, #0
8002072c:	e24dd014 	sub	sp, sp, #20
80020730:	e50b0010 	str	r0, [fp, #-16]
80020734:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
80020738:	e51b3010 	ldr	r3, [fp, #-16]
8002073c:	e50b3008 	str	r3, [fp, #-8]
80020740:	e3a03000 	mov	r3, #0
80020744:	e50b300c 	str	r3, [fp, #-12]
80020748:	ea000018 	b	800207b0 <getcallerpcs+0x8c>
8002074c:	e51b3008 	ldr	r3, [fp, #-8]
80020750:	e3530000 	cmp	r3, #0
80020754:	0a000022 	beq	800207e4 <getcallerpcs+0xc0>
80020758:	e51b3008 	ldr	r3, [fp, #-8]
8002075c:	e3730106 	cmn	r3, #-2147483647	; 0x80000001
80020760:	9a00001f 	bls	800207e4 <getcallerpcs+0xc0>
80020764:	e51b3008 	ldr	r3, [fp, #-8]
80020768:	e3730001 	cmn	r3, #1
8002076c:	0a00001c 	beq	800207e4 <getcallerpcs+0xc0>
80020770:	e51b3008 	ldr	r3, [fp, #-8]
80020774:	e2433004 	sub	r3, r3, #4
80020778:	e50b3008 	str	r3, [fp, #-8]
8002077c:	e51b300c 	ldr	r3, [fp, #-12]
80020780:	e1a03103 	lsl	r3, r3, #2
80020784:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
80020788:	e0823003 	add	r3, r2, r3
8002078c:	e51b2008 	ldr	r2, [fp, #-8]
80020790:	e5922004 	ldr	r2, [r2, #4]
80020794:	e5832000 	str	r2, [r3]
80020798:	e51b3008 	ldr	r3, [fp, #-8]
8002079c:	e5933000 	ldr	r3, [r3]
800207a0:	e50b3008 	str	r3, [fp, #-8]
800207a4:	e51b300c 	ldr	r3, [fp, #-12]
800207a8:	e2833001 	add	r3, r3, #1
800207ac:	e50b300c 	str	r3, [fp, #-12]
800207b0:	e51b300c 	ldr	r3, [fp, #-12]
800207b4:	e353000e 	cmp	r3, #14
800207b8:	daffffe3 	ble	8002074c <getcallerpcs+0x28>
800207bc:	ea000008 	b	800207e4 <getcallerpcs+0xc0>
800207c0:	e51b300c 	ldr	r3, [fp, #-12]
800207c4:	e1a03103 	lsl	r3, r3, #2
800207c8:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
800207cc:	e0823003 	add	r3, r2, r3
800207d0:	e3a02000 	mov	r2, #0
800207d4:	e5832000 	str	r2, [r3]
800207d8:	e51b300c 	ldr	r3, [fp, #-12]
800207dc:	e2833001 	add	r3, r3, #1
800207e0:	e50b300c 	str	r3, [fp, #-12]
800207e4:	e51b300c 	ldr	r3, [fp, #-12]
800207e8:	e353000e 	cmp	r3, #14
800207ec:	dafffff3 	ble	800207c0 <getcallerpcs+0x9c>
800207f0:	e1a00000 	nop			; (mov r0, r0)
800207f4:	e1a00000 	nop			; (mov r0, r0)
800207f8:	e28bd000 	add	sp, fp, #0
800207fc:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80020800:	e12fff1e 	bx	lr

80020804 <show_callstk>:
80020804:	e92d4800 	push	{fp, lr}
80020808:	e28db004 	add	fp, sp, #4
8002080c:	e24dd048 	sub	sp, sp, #72	; 0x48
80020810:	e50b0048 	str	r0, [fp, #-72]	; 0xffffffb8
80020814:	e51b1048 	ldr	r1, [fp, #-72]	; 0xffffffb8
80020818:	e59f0074 	ldr	r0, [pc, #116]	; 80020894 <show_callstk+0x90>
8002081c:	eb00041c 	bl	80021894 <cprintf>
80020820:	eb000026 	bl	800208c0 <get_fp>
80020824:	e1a02000 	mov	r2, r0
80020828:	e24b3044 	sub	r3, fp, #68	; 0x44
8002082c:	e1a01003 	mov	r1, r3
80020830:	e1a00002 	mov	r0, r2
80020834:	ebffffba 	bl	80020724 <getcallerpcs>
80020838:	e3a0300e 	mov	r3, #14
8002083c:	e50b3008 	str	r3, [fp, #-8]
80020840:	ea00000c 	b	80020878 <show_callstk+0x74>
80020844:	e51b3008 	ldr	r3, [fp, #-8]
80020848:	e2831001 	add	r1, r3, #1
8002084c:	e51b3008 	ldr	r3, [fp, #-8]
80020850:	e1a03103 	lsl	r3, r3, #2
80020854:	e2433004 	sub	r3, r3, #4
80020858:	e083300b 	add	r3, r3, fp
8002085c:	e5133040 	ldr	r3, [r3, #-64]	; 0xffffffc0
80020860:	e1a02003 	mov	r2, r3
80020864:	e59f002c 	ldr	r0, [pc, #44]	; 80020898 <show_callstk+0x94>
80020868:	eb000409 	bl	80021894 <cprintf>
8002086c:	e51b3008 	ldr	r3, [fp, #-8]
80020870:	e2433001 	sub	r3, r3, #1
80020874:	e50b3008 	str	r3, [fp, #-8]
80020878:	e51b3008 	ldr	r3, [fp, #-8]
8002087c:	e3530000 	cmp	r3, #0
80020880:	aaffffef 	bge	80020844 <show_callstk+0x40>
80020884:	e1a00000 	nop			; (mov r0, r0)
80020888:	e1a00000 	nop			; (mov r0, r0)
8002088c:	e24bd004 	sub	sp, fp, #4
80020890:	e8bd8800 	pop	{fp, pc}
80020894:	80029028 	.word	0x80029028
80020898:	8002902c 	.word	0x8002902c

8002089c <set_stk>:
8002089c:	e10f2000 	mrs	r2, CPSR
800208a0:	e3c2201f 	bic	r2, r2, #31
800208a4:	e1822000 	orr	r2, r2, r0
800208a8:	e12ff002 	msr	CPSR_fsxc, r2
800208ac:	e1a0d001 	mov	sp, r1
800208b0:	e3c2201f 	bic	r2, r2, #31
800208b4:	e3822013 	orr	r2, r2, #19
800208b8:	e12ff002 	msr	CPSR_fsxc, r2
800208bc:	e12fff1e 	bx	lr

800208c0 <get_fp>:
800208c0:	e1a0000b 	mov	r0, fp
800208c4:	e12fff1e 	bx	lr

800208c8 <binit>:
800208c8:	e92d4800 	push	{fp, lr}
800208cc:	e28db004 	add	fp, sp, #4
800208d0:	e24dd008 	sub	sp, sp, #8
800208d4:	e59f10b8 	ldr	r1, [pc, #184]	; 80020994 <binit+0xcc>
800208d8:	e59f00b8 	ldr	r0, [pc, #184]	; 80020998 <binit+0xd0>
800208dc:	eb00151e 	bl	80025d5c <initlock>
800208e0:	e59f30b0 	ldr	r3, [pc, #176]	; 80020998 <binit+0xd0>
800208e4:	e2833a01 	add	r3, r3, #4096	; 0x1000
800208e8:	e1a02003 	mov	r2, r3
800208ec:	e59f30a8 	ldr	r3, [pc, #168]	; 8002099c <binit+0xd4>
800208f0:	e5823530 	str	r3, [r2, #1328]	; 0x530
800208f4:	e59f309c 	ldr	r3, [pc, #156]	; 80020998 <binit+0xd0>
800208f8:	e2833a01 	add	r3, r3, #4096	; 0x1000
800208fc:	e1a02003 	mov	r2, r3
80020900:	e59f3094 	ldr	r3, [pc, #148]	; 8002099c <binit+0xd4>
80020904:	e5823534 	str	r3, [r2, #1332]	; 0x534
80020908:	e59f3090 	ldr	r3, [pc, #144]	; 800209a0 <binit+0xd8>
8002090c:	e50b3008 	str	r3, [fp, #-8]
80020910:	ea000017 	b	80020974 <binit+0xac>
80020914:	e59f307c 	ldr	r3, [pc, #124]	; 80020998 <binit+0xd0>
80020918:	e2833a01 	add	r3, r3, #4096	; 0x1000
8002091c:	e5932534 	ldr	r2, [r3, #1332]	; 0x534
80020920:	e51b3008 	ldr	r3, [fp, #-8]
80020924:	e5832010 	str	r2, [r3, #16]
80020928:	e51b3008 	ldr	r3, [fp, #-8]
8002092c:	e59f2068 	ldr	r2, [pc, #104]	; 8002099c <binit+0xd4>
80020930:	e583200c 	str	r2, [r3, #12]
80020934:	e51b3008 	ldr	r3, [fp, #-8]
80020938:	e3e02000 	mvn	r2, #0
8002093c:	e5832004 	str	r2, [r3, #4]
80020940:	e59f3050 	ldr	r3, [pc, #80]	; 80020998 <binit+0xd0>
80020944:	e2833a01 	add	r3, r3, #4096	; 0x1000
80020948:	e5933534 	ldr	r3, [r3, #1332]	; 0x534
8002094c:	e51b2008 	ldr	r2, [fp, #-8]
80020950:	e583200c 	str	r2, [r3, #12]
80020954:	e59f303c 	ldr	r3, [pc, #60]	; 80020998 <binit+0xd0>
80020958:	e2833a01 	add	r3, r3, #4096	; 0x1000
8002095c:	e1a02003 	mov	r2, r3
80020960:	e51b3008 	ldr	r3, [fp, #-8]
80020964:	e5823534 	str	r3, [r2, #1332]	; 0x534
80020968:	e51b3008 	ldr	r3, [fp, #-8]
8002096c:	e2833f86 	add	r3, r3, #536	; 0x218
80020970:	e50b3008 	str	r3, [fp, #-8]
80020974:	e59f2020 	ldr	r2, [pc, #32]	; 8002099c <binit+0xd4>
80020978:	e51b3008 	ldr	r3, [fp, #-8]
8002097c:	e1530002 	cmp	r3, r2
80020980:	3affffe3 	bcc	80020914 <binit+0x4c>
80020984:	e1a00000 	nop			; (mov r0, r0)
80020988:	e1a00000 	nop			; (mov r0, r0)
8002098c:	e24bd004 	sub	sp, fp, #4
80020990:	e8bd8800 	pop	{fp, pc}
80020994:	80029038 	.word	0x80029038
80020998:	800aa0dc 	.word	0x800aa0dc
8002099c:	800ab600 	.word	0x800ab600
800209a0:	800aa110 	.word	0x800aa110

800209a4 <bget>:
800209a4:	e92d4800 	push	{fp, lr}
800209a8:	e28db004 	add	fp, sp, #4
800209ac:	e24dd010 	sub	sp, sp, #16
800209b0:	e50b0010 	str	r0, [fp, #-16]
800209b4:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
800209b8:	e59f0140 	ldr	r0, [pc, #320]	; 80020b00 <bget+0x15c>
800209bc:	eb0014f8 	bl	80025da4 <acquire>
800209c0:	e59f3138 	ldr	r3, [pc, #312]	; 80020b00 <bget+0x15c>
800209c4:	e2833a01 	add	r3, r3, #4096	; 0x1000
800209c8:	e5933534 	ldr	r3, [r3, #1332]	; 0x534
800209cc:	e50b3008 	str	r3, [fp, #-8]
800209d0:	ea00001e 	b	80020a50 <bget+0xac>
800209d4:	e51b3008 	ldr	r3, [fp, #-8]
800209d8:	e5933004 	ldr	r3, [r3, #4]
800209dc:	e51b2010 	ldr	r2, [fp, #-16]
800209e0:	e1520003 	cmp	r2, r3
800209e4:	1a000016 	bne	80020a44 <bget+0xa0>
800209e8:	e51b3008 	ldr	r3, [fp, #-8]
800209ec:	e5933008 	ldr	r3, [r3, #8]
800209f0:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
800209f4:	e1520003 	cmp	r2, r3
800209f8:	1a000011 	bne	80020a44 <bget+0xa0>
800209fc:	e51b3008 	ldr	r3, [fp, #-8]
80020a00:	e5933000 	ldr	r3, [r3]
80020a04:	e2033001 	and	r3, r3, #1
80020a08:	e3530000 	cmp	r3, #0
80020a0c:	1a000008 	bne	80020a34 <bget+0x90>
80020a10:	e51b3008 	ldr	r3, [fp, #-8]
80020a14:	e5933000 	ldr	r3, [r3]
80020a18:	e3832001 	orr	r2, r3, #1
80020a1c:	e51b3008 	ldr	r3, [fp, #-8]
80020a20:	e5832000 	str	r2, [r3]
80020a24:	e59f00d4 	ldr	r0, [pc, #212]	; 80020b00 <bget+0x15c>
80020a28:	eb0014e8 	bl	80025dd0 <release>
80020a2c:	e51b3008 	ldr	r3, [fp, #-8]
80020a30:	ea00002f 	b	80020af4 <bget+0x150>
80020a34:	e59f10c4 	ldr	r1, [pc, #196]	; 80020b00 <bget+0x15c>
80020a38:	e51b0008 	ldr	r0, [fp, #-8]
80020a3c:	eb0013b6 	bl	8002591c <sleep>
80020a40:	eaffffde 	b	800209c0 <bget+0x1c>
80020a44:	e51b3008 	ldr	r3, [fp, #-8]
80020a48:	e5933010 	ldr	r3, [r3, #16]
80020a4c:	e50b3008 	str	r3, [fp, #-8]
80020a50:	e51b3008 	ldr	r3, [fp, #-8]
80020a54:	e59f20a8 	ldr	r2, [pc, #168]	; 80020b04 <bget+0x160>
80020a58:	e1530002 	cmp	r3, r2
80020a5c:	1affffdc 	bne	800209d4 <bget+0x30>
80020a60:	e59f3098 	ldr	r3, [pc, #152]	; 80020b00 <bget+0x15c>
80020a64:	e2833a01 	add	r3, r3, #4096	; 0x1000
80020a68:	e5933530 	ldr	r3, [r3, #1328]	; 0x530
80020a6c:	e50b3008 	str	r3, [fp, #-8]
80020a70:	ea000019 	b	80020adc <bget+0x138>
80020a74:	e51b3008 	ldr	r3, [fp, #-8]
80020a78:	e5933000 	ldr	r3, [r3]
80020a7c:	e2033001 	and	r3, r3, #1
80020a80:	e3530000 	cmp	r3, #0
80020a84:	1a000011 	bne	80020ad0 <bget+0x12c>
80020a88:	e51b3008 	ldr	r3, [fp, #-8]
80020a8c:	e5933000 	ldr	r3, [r3]
80020a90:	e2033004 	and	r3, r3, #4
80020a94:	e3530000 	cmp	r3, #0
80020a98:	1a00000c 	bne	80020ad0 <bget+0x12c>
80020a9c:	e51b3008 	ldr	r3, [fp, #-8]
80020aa0:	e51b2010 	ldr	r2, [fp, #-16]
80020aa4:	e5832004 	str	r2, [r3, #4]
80020aa8:	e51b3008 	ldr	r3, [fp, #-8]
80020aac:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
80020ab0:	e5832008 	str	r2, [r3, #8]
80020ab4:	e51b3008 	ldr	r3, [fp, #-8]
80020ab8:	e3a02001 	mov	r2, #1
80020abc:	e5832000 	str	r2, [r3]
80020ac0:	e59f0038 	ldr	r0, [pc, #56]	; 80020b00 <bget+0x15c>
80020ac4:	eb0014c1 	bl	80025dd0 <release>
80020ac8:	e51b3008 	ldr	r3, [fp, #-8]
80020acc:	ea000008 	b	80020af4 <bget+0x150>
80020ad0:	e51b3008 	ldr	r3, [fp, #-8]
80020ad4:	e593300c 	ldr	r3, [r3, #12]
80020ad8:	e50b3008 	str	r3, [fp, #-8]
80020adc:	e51b3008 	ldr	r3, [fp, #-8]
80020ae0:	e59f201c 	ldr	r2, [pc, #28]	; 80020b04 <bget+0x160>
80020ae4:	e1530002 	cmp	r3, r2
80020ae8:	1affffe1 	bne	80020a74 <bget+0xd0>
80020aec:	e59f0014 	ldr	r0, [pc, #20]	; 80020b08 <bget+0x164>
80020af0:	eb0003ff 	bl	80021af4 <panic>
80020af4:	e1a00003 	mov	r0, r3
80020af8:	e24bd004 	sub	sp, fp, #4
80020afc:	e8bd8800 	pop	{fp, pc}
80020b00:	800aa0dc 	.word	0x800aa0dc
80020b04:	800ab600 	.word	0x800ab600
80020b08:	80029040 	.word	0x80029040

80020b0c <bread>:
80020b0c:	e92d4800 	push	{fp, lr}
80020b10:	e28db004 	add	fp, sp, #4
80020b14:	e24dd010 	sub	sp, sp, #16
80020b18:	e50b0010 	str	r0, [fp, #-16]
80020b1c:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
80020b20:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
80020b24:	e51b0010 	ldr	r0, [fp, #-16]
80020b28:	ebffff9d 	bl	800209a4 <bget>
80020b2c:	e50b0008 	str	r0, [fp, #-8]
80020b30:	e51b3008 	ldr	r3, [fp, #-8]
80020b34:	e5933000 	ldr	r3, [r3]
80020b38:	e2033002 	and	r3, r3, #2
80020b3c:	e3530000 	cmp	r3, #0
80020b40:	1a000001 	bne	80020b4c <bread+0x40>
80020b44:	e51b0008 	ldr	r0, [fp, #-8]
80020b48:	eb000f2a 	bl	800247f8 <iderw>
80020b4c:	e51b3008 	ldr	r3, [fp, #-8]
80020b50:	e1a00003 	mov	r0, r3
80020b54:	e24bd004 	sub	sp, fp, #4
80020b58:	e8bd8800 	pop	{fp, pc}

80020b5c <bwrite>:
80020b5c:	e92d4800 	push	{fp, lr}
80020b60:	e28db004 	add	fp, sp, #4
80020b64:	e24dd008 	sub	sp, sp, #8
80020b68:	e50b0008 	str	r0, [fp, #-8]
80020b6c:	e51b3008 	ldr	r3, [fp, #-8]
80020b70:	e5933000 	ldr	r3, [r3]
80020b74:	e2033001 	and	r3, r3, #1
80020b78:	e3530000 	cmp	r3, #0
80020b7c:	1a000001 	bne	80020b88 <bwrite+0x2c>
80020b80:	e59f0028 	ldr	r0, [pc, #40]	; 80020bb0 <bwrite+0x54>
80020b84:	eb0003da 	bl	80021af4 <panic>
80020b88:	e51b3008 	ldr	r3, [fp, #-8]
80020b8c:	e5933000 	ldr	r3, [r3]
80020b90:	e3832004 	orr	r2, r3, #4
80020b94:	e51b3008 	ldr	r3, [fp, #-8]
80020b98:	e5832000 	str	r2, [r3]
80020b9c:	e51b0008 	ldr	r0, [fp, #-8]
80020ba0:	eb000f14 	bl	800247f8 <iderw>
80020ba4:	e1a00000 	nop			; (mov r0, r0)
80020ba8:	e24bd004 	sub	sp, fp, #4
80020bac:	e8bd8800 	pop	{fp, pc}
80020bb0:	80029054 	.word	0x80029054

80020bb4 <brelse>:
80020bb4:	e92d4800 	push	{fp, lr}
80020bb8:	e28db004 	add	fp, sp, #4
80020bbc:	e24dd008 	sub	sp, sp, #8
80020bc0:	e50b0008 	str	r0, [fp, #-8]
80020bc4:	e51b3008 	ldr	r3, [fp, #-8]
80020bc8:	e5933000 	ldr	r3, [r3]
80020bcc:	e2033001 	and	r3, r3, #1
80020bd0:	e3530000 	cmp	r3, #0
80020bd4:	1a000001 	bne	80020be0 <brelse+0x2c>
80020bd8:	e59f00a8 	ldr	r0, [pc, #168]	; 80020c88 <brelse+0xd4>
80020bdc:	eb0003c4 	bl	80021af4 <panic>
80020be0:	e59f00a4 	ldr	r0, [pc, #164]	; 80020c8c <brelse+0xd8>
80020be4:	eb00146e 	bl	80025da4 <acquire>
80020be8:	e51b3008 	ldr	r3, [fp, #-8]
80020bec:	e5933010 	ldr	r3, [r3, #16]
80020bf0:	e51b2008 	ldr	r2, [fp, #-8]
80020bf4:	e592200c 	ldr	r2, [r2, #12]
80020bf8:	e583200c 	str	r2, [r3, #12]
80020bfc:	e51b3008 	ldr	r3, [fp, #-8]
80020c00:	e593300c 	ldr	r3, [r3, #12]
80020c04:	e51b2008 	ldr	r2, [fp, #-8]
80020c08:	e5922010 	ldr	r2, [r2, #16]
80020c0c:	e5832010 	str	r2, [r3, #16]
80020c10:	e59f3074 	ldr	r3, [pc, #116]	; 80020c8c <brelse+0xd8>
80020c14:	e2833a01 	add	r3, r3, #4096	; 0x1000
80020c18:	e5932534 	ldr	r2, [r3, #1332]	; 0x534
80020c1c:	e51b3008 	ldr	r3, [fp, #-8]
80020c20:	e5832010 	str	r2, [r3, #16]
80020c24:	e51b3008 	ldr	r3, [fp, #-8]
80020c28:	e59f2060 	ldr	r2, [pc, #96]	; 80020c90 <brelse+0xdc>
80020c2c:	e583200c 	str	r2, [r3, #12]
80020c30:	e59f3054 	ldr	r3, [pc, #84]	; 80020c8c <brelse+0xd8>
80020c34:	e2833a01 	add	r3, r3, #4096	; 0x1000
80020c38:	e5933534 	ldr	r3, [r3, #1332]	; 0x534
80020c3c:	e51b2008 	ldr	r2, [fp, #-8]
80020c40:	e583200c 	str	r2, [r3, #12]
80020c44:	e59f3040 	ldr	r3, [pc, #64]	; 80020c8c <brelse+0xd8>
80020c48:	e2833a01 	add	r3, r3, #4096	; 0x1000
80020c4c:	e1a02003 	mov	r2, r3
80020c50:	e51b3008 	ldr	r3, [fp, #-8]
80020c54:	e5823534 	str	r3, [r2, #1332]	; 0x534
80020c58:	e51b3008 	ldr	r3, [fp, #-8]
80020c5c:	e5933000 	ldr	r3, [r3]
80020c60:	e3c32001 	bic	r2, r3, #1
80020c64:	e51b3008 	ldr	r3, [fp, #-8]
80020c68:	e5832000 	str	r2, [r3]
80020c6c:	e51b0008 	ldr	r0, [fp, #-8]
80020c70:	eb00137e 	bl	80025a70 <wakeup>
80020c74:	e59f0010 	ldr	r0, [pc, #16]	; 80020c8c <brelse+0xd8>
80020c78:	eb001454 	bl	80025dd0 <release>
80020c7c:	e1a00000 	nop			; (mov r0, r0)
80020c80:	e24bd004 	sub	sp, fp, #4
80020c84:	e8bd8800 	pop	{fp, pc}
80020c88:	8002905c 	.word	0x8002905c
80020c8c:	800aa0dc 	.word	0x800aa0dc
80020c90:	800ab600 	.word	0x800ab600

80020c94 <get_mark>:
80020c94:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80020c98:	e28db000 	add	fp, sp, #0
80020c9c:	e24dd00c 	sub	sp, sp, #12
80020ca0:	e50b0008 	str	r0, [fp, #-8]
80020ca4:	e50b100c 	str	r1, [fp, #-12]
80020ca8:	e51b3008 	ldr	r3, [fp, #-8]
80020cac:	e2433006 	sub	r3, r3, #6
80020cb0:	e59f2034 	ldr	r2, [pc, #52]	; 80020cec <get_mark+0x58>
80020cb4:	e2833008 	add	r3, r3, #8
80020cb8:	e1a03183 	lsl	r3, r3, #3
80020cbc:	e0823003 	add	r3, r2, r3
80020cc0:	e5932004 	ldr	r2, [r3, #4]
80020cc4:	e51b300c 	ldr	r3, [fp, #-12]
80020cc8:	e0823003 	add	r3, r2, r3
80020ccc:	e1a02183 	lsl	r2, r3, #3
80020cd0:	e59f3014 	ldr	r3, [pc, #20]	; 80020cec <get_mark+0x58>
80020cd4:	e5933034 	ldr	r3, [r3, #52]	; 0x34
80020cd8:	e0823003 	add	r3, r2, r3
80020cdc:	e1a00003 	mov	r0, r3
80020ce0:	e28bd000 	add	sp, fp, #0
80020ce4:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80020ce8:	e12fff1e 	bx	lr
80020cec:	800ab818 	.word	0x800ab818

80020cf0 <blkid2mem>:
80020cf0:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80020cf4:	e28db000 	add	fp, sp, #0
80020cf8:	e24dd00c 	sub	sp, sp, #12
80020cfc:	e50b0008 	str	r0, [fp, #-8]
80020d00:	e50b100c 	str	r1, [fp, #-12]
80020d04:	e59f3020 	ldr	r3, [pc, #32]	; 80020d2c <blkid2mem+0x3c>
80020d08:	e5933038 	ldr	r3, [r3, #56]	; 0x38
80020d0c:	e51b100c 	ldr	r1, [fp, #-12]
80020d10:	e51b2008 	ldr	r2, [fp, #-8]
80020d14:	e1a02211 	lsl	r2, r1, r2
80020d18:	e0833002 	add	r3, r3, r2
80020d1c:	e1a00003 	mov	r0, r3
80020d20:	e28bd000 	add	sp, fp, #0
80020d24:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80020d28:	e12fff1e 	bx	lr
80020d2c:	800ab818 	.word	0x800ab818

80020d30 <mem2blkid>:
80020d30:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80020d34:	e28db000 	add	fp, sp, #0
80020d38:	e24dd00c 	sub	sp, sp, #12
80020d3c:	e50b0008 	str	r0, [fp, #-8]
80020d40:	e50b100c 	str	r1, [fp, #-12]
80020d44:	e51b200c 	ldr	r2, [fp, #-12]
80020d48:	e59f301c 	ldr	r3, [pc, #28]	; 80020d6c <mem2blkid+0x3c>
80020d4c:	e5933038 	ldr	r3, [r3, #56]	; 0x38
80020d50:	e0422003 	sub	r2, r2, r3
80020d54:	e51b3008 	ldr	r3, [fp, #-8]
80020d58:	e1a03332 	lsr	r3, r2, r3
80020d5c:	e1a00003 	mov	r0, r3
80020d60:	e28bd000 	add	sp, fp, #0
80020d64:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80020d68:	e12fff1e 	bx	lr
80020d6c:	800ab818 	.word	0x800ab818

80020d70 <available>:
80020d70:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80020d74:	e28db000 	add	fp, sp, #0
80020d78:	e24dd00c 	sub	sp, sp, #12
80020d7c:	e50b0008 	str	r0, [fp, #-8]
80020d80:	e50b100c 	str	r1, [fp, #-12]
80020d84:	e51b300c 	ldr	r3, [fp, #-12]
80020d88:	e203301f 	and	r3, r3, #31
80020d8c:	e3a02001 	mov	r2, #1
80020d90:	e1a03312 	lsl	r3, r2, r3
80020d94:	e1a02003 	mov	r2, r3
80020d98:	e51b3008 	ldr	r3, [fp, #-8]
80020d9c:	e0033002 	and	r3, r3, r2
80020da0:	e1a00003 	mov	r0, r3
80020da4:	e28bd000 	add	sp, fp, #0
80020da8:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80020dac:	e12fff1e 	bx	lr

80020db0 <kmem_init>:
80020db0:	e92d4800 	push	{fp, lr}
80020db4:	e28db004 	add	fp, sp, #4
80020db8:	e59f100c 	ldr	r1, [pc, #12]	; 80020dcc <kmem_init+0x1c>
80020dbc:	e59f000c 	ldr	r0, [pc, #12]	; 80020dd0 <kmem_init+0x20>
80020dc0:	eb0013e5 	bl	80025d5c <initlock>
80020dc4:	e1a00000 	nop			; (mov r0, r0)
80020dc8:	e8bd8800 	pop	{fp, pc}
80020dcc:	80029064 	.word	0x80029064
80020dd0:	800ab818 	.word	0x800ab818

80020dd4 <kmem_init2>:
80020dd4:	e92d4800 	push	{fp, lr}
80020dd8:	e28db004 	add	fp, sp, #4
80020ddc:	e24dd028 	sub	sp, sp, #40	; 0x28
80020de0:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
80020de4:	e50b102c 	str	r1, [fp, #-44]	; 0xffffffd4
80020de8:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80020dec:	e59f217c 	ldr	r2, [pc, #380]	; 80020f70 <kmem_init2+0x19c>
80020df0:	e5823034 	str	r3, [r2, #52]	; 0x34
80020df4:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
80020df8:	e59f2170 	ldr	r2, [pc, #368]	; 80020f70 <kmem_init2+0x19c>
80020dfc:	e582303c 	str	r3, [r2, #60]	; 0x3c
80020e00:	e59f3168 	ldr	r3, [pc, #360]	; 80020f70 <kmem_init2+0x19c>
80020e04:	e593203c 	ldr	r2, [r3, #60]	; 0x3c
80020e08:	e59f3160 	ldr	r3, [pc, #352]	; 80020f70 <kmem_init2+0x19c>
80020e0c:	e5933034 	ldr	r3, [r3, #52]	; 0x34
80020e10:	e0423003 	sub	r3, r2, r3
80020e14:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
80020e18:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80020e1c:	e1a038a3 	lsr	r3, r3, #17
80020e20:	e2833001 	add	r3, r3, #1
80020e24:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
80020e28:	e3a03000 	mov	r3, #0
80020e2c:	e50b3010 	str	r3, [fp, #-16]
80020e30:	e3a03006 	mov	r3, #6
80020e34:	e50b3008 	str	r3, [fp, #-8]
80020e38:	ea00002a 	b	80020ee8 <kmem_init2+0x114>
80020e3c:	e51b3008 	ldr	r3, [fp, #-8]
80020e40:	e1a03183 	lsl	r3, r3, #3
80020e44:	e59f2128 	ldr	r2, [pc, #296]	; 80020f74 <kmem_init2+0x1a0>
80020e48:	e0833002 	add	r3, r3, r2
80020e4c:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
80020e50:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
80020e54:	e51b2010 	ldr	r2, [fp, #-16]
80020e58:	e5832004 	str	r2, [r3, #4]
80020e5c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
80020e60:	e59f2110 	ldr	r2, [pc, #272]	; 80020f78 <kmem_init2+0x1a4>
80020e64:	e5832000 	str	r2, [r3]
80020e68:	e3a03000 	mov	r3, #0
80020e6c:	e50b300c 	str	r3, [fp, #-12]
80020e70:	ea00000e 	b	80020eb0 <kmem_init2+0xdc>
80020e74:	e51b3008 	ldr	r3, [fp, #-8]
80020e78:	e2833006 	add	r3, r3, #6
80020e7c:	e51b100c 	ldr	r1, [fp, #-12]
80020e80:	e1a00003 	mov	r0, r3
80020e84:	ebffff82 	bl	80020c94 <get_mark>
80020e88:	e50b0020 	str	r0, [fp, #-32]	; 0xffffffe0
80020e8c:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80020e90:	e3e02000 	mvn	r2, #0
80020e94:	e5832000 	str	r2, [r3]
80020e98:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80020e9c:	e3a02000 	mov	r2, #0
80020ea0:	e5832004 	str	r2, [r3, #4]
80020ea4:	e51b300c 	ldr	r3, [fp, #-12]
80020ea8:	e2833001 	add	r3, r3, #1
80020eac:	e50b300c 	str	r3, [fp, #-12]
80020eb0:	e51b300c 	ldr	r3, [fp, #-12]
80020eb4:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
80020eb8:	e1520003 	cmp	r2, r3
80020ebc:	8affffec 	bhi	80020e74 <kmem_init2+0xa0>
80020ec0:	e51b2010 	ldr	r2, [fp, #-16]
80020ec4:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80020ec8:	e0823003 	add	r3, r2, r3
80020ecc:	e50b3010 	str	r3, [fp, #-16]
80020ed0:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80020ed4:	e1a03083 	lsl	r3, r3, #1
80020ed8:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
80020edc:	e51b3008 	ldr	r3, [fp, #-8]
80020ee0:	e2433001 	sub	r3, r3, #1
80020ee4:	e50b3008 	str	r3, [fp, #-8]
80020ee8:	e51b3008 	ldr	r3, [fp, #-8]
80020eec:	e3530000 	cmp	r3, #0
80020ef0:	aaffffd1 	bge	80020e3c <kmem_init2+0x68>
80020ef4:	e59f3074 	ldr	r3, [pc, #116]	; 80020f70 <kmem_init2+0x19c>
80020ef8:	e5932034 	ldr	r2, [r3, #52]	; 0x34
80020efc:	e51b3010 	ldr	r3, [fp, #-16]
80020f00:	e1a03183 	lsl	r3, r3, #3
80020f04:	e0823003 	add	r3, r2, r3
80020f08:	e2833eff 	add	r3, r3, #4080	; 0xff0
80020f0c:	e283300f 	add	r3, r3, #15
80020f10:	e3c33eff 	bic	r3, r3, #4080	; 0xff0
80020f14:	e3c3300f 	bic	r3, r3, #15
80020f18:	e59f2050 	ldr	r2, [pc, #80]	; 80020f70 <kmem_init2+0x19c>
80020f1c:	e5823038 	str	r3, [r2, #56]	; 0x38
80020f20:	e59f3048 	ldr	r3, [pc, #72]	; 80020f70 <kmem_init2+0x19c>
80020f24:	e5933038 	ldr	r3, [r3, #56]	; 0x38
80020f28:	e50b3008 	str	r3, [fp, #-8]
80020f2c:	ea000006 	b	80020f4c <kmem_init2+0x178>
80020f30:	e51b3008 	ldr	r3, [fp, #-8]
80020f34:	e3a0100c 	mov	r1, #12
80020f38:	e1a00003 	mov	r0, r3
80020f3c:	eb00018f 	bl	80021580 <kfree>
80020f40:	e51b3008 	ldr	r3, [fp, #-8]
80020f44:	e2833a01 	add	r3, r3, #4096	; 0x1000
80020f48:	e50b3008 	str	r3, [fp, #-8]
80020f4c:	e59f301c 	ldr	r3, [pc, #28]	; 80020f70 <kmem_init2+0x19c>
80020f50:	e593203c 	ldr	r2, [r3, #60]	; 0x3c
80020f54:	e51b3008 	ldr	r3, [fp, #-8]
80020f58:	e1520003 	cmp	r2, r3
80020f5c:	8afffff3 	bhi	80020f30 <kmem_init2+0x15c>
80020f60:	e1a00000 	nop			; (mov r0, r0)
80020f64:	e1a00000 	nop			; (mov r0, r0)
80020f68:	e24bd004 	sub	sp, fp, #4
80020f6c:	e8bd8800 	pop	{fp, pc}
80020f70:	800ab818 	.word	0x800ab818
80020f74:	800ab858 	.word	0x800ab858
80020f78:	0000ffff 	.word	0x0000ffff

80020f7c <unmark_blk>:
80020f7c:	e92d4800 	push	{fp, lr}
80020f80:	e28db004 	add	fp, sp, #4
80020f84:	e24dd020 	sub	sp, sp, #32
80020f88:	e50b0020 	str	r0, [fp, #-32]	; 0xffffffe0
80020f8c:	e50b1024 	str	r1, [fp, #-36]	; 0xffffffdc
80020f90:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80020f94:	e2433006 	sub	r3, r3, #6
80020f98:	e2833008 	add	r3, r3, #8
80020f9c:	e1a03183 	lsl	r3, r3, #3
80020fa0:	e59f216c 	ldr	r2, [pc, #364]	; 80021114 <unmark_blk+0x198>
80020fa4:	e0833002 	add	r3, r3, r2
80020fa8:	e50b3008 	str	r3, [fp, #-8]
80020fac:	e51b3024 	ldr	r3, [fp, #-36]	; 0xffffffdc
80020fb0:	e1a032c3 	asr	r3, r3, #5
80020fb4:	e1a01003 	mov	r1, r3
80020fb8:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
80020fbc:	ebffff34 	bl	80020c94 <get_mark>
80020fc0:	e50b000c 	str	r0, [fp, #-12]
80020fc4:	e51b300c 	ldr	r3, [fp, #-12]
80020fc8:	e5933004 	ldr	r3, [r3, #4]
80020fcc:	e51b1024 	ldr	r1, [fp, #-36]	; 0xffffffdc
80020fd0:	e1a00003 	mov	r0, r3
80020fd4:	ebffff65 	bl	80020d70 <available>
80020fd8:	e1a03000 	mov	r3, r0
80020fdc:	e3530000 	cmp	r3, #0
80020fe0:	1a000001 	bne	80020fec <unmark_blk+0x70>
80020fe4:	e59f012c 	ldr	r0, [pc, #300]	; 80021118 <unmark_blk+0x19c>
80020fe8:	eb0002c1 	bl	80021af4 <panic>
80020fec:	e51b300c 	ldr	r3, [fp, #-12]
80020ff0:	e5933004 	ldr	r3, [r3, #4]
80020ff4:	e51b2024 	ldr	r2, [fp, #-36]	; 0xffffffdc
80020ff8:	e202201f 	and	r2, r2, #31
80020ffc:	e3a01001 	mov	r1, #1
80021000:	e1a02211 	lsl	r2, r1, r2
80021004:	e1e02002 	mvn	r2, r2
80021008:	e0022003 	and	r2, r2, r3
8002100c:	e51b300c 	ldr	r3, [fp, #-12]
80021010:	e5832004 	str	r2, [r3, #4]
80021014:	e51b300c 	ldr	r3, [fp, #-12]
80021018:	e5933004 	ldr	r3, [r3, #4]
8002101c:	e3530000 	cmp	r3, #0
80021020:	1a000038 	bne	80021108 <unmark_blk+0x18c>
80021024:	e51b3024 	ldr	r3, [fp, #-36]	; 0xffffffdc
80021028:	e1a032c3 	asr	r3, r3, #5
8002102c:	e50b3024 	str	r3, [fp, #-36]	; 0xffffffdc
80021030:	e51b300c 	ldr	r3, [fp, #-12]
80021034:	e5933000 	ldr	r3, [r3]
80021038:	e1a03823 	lsr	r3, r3, #16
8002103c:	e50b3010 	str	r3, [fp, #-16]
80021040:	e51b300c 	ldr	r3, [fp, #-12]
80021044:	e5933000 	ldr	r3, [r3]
80021048:	e6ff3073 	uxth	r3, r3
8002104c:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
80021050:	e51b3010 	ldr	r3, [fp, #-16]
80021054:	e59f20c0 	ldr	r2, [pc, #192]	; 8002111c <unmark_blk+0x1a0>
80021058:	e1530002 	cmp	r3, r2
8002105c:	0a00000d 	beq	80021098 <unmark_blk+0x11c>
80021060:	e51b1010 	ldr	r1, [fp, #-16]
80021064:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
80021068:	ebffff09 	bl	80020c94 <get_mark>
8002106c:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
80021070:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80021074:	e5933000 	ldr	r3, [r3]
80021078:	e1a03823 	lsr	r3, r3, #16
8002107c:	e1a03803 	lsl	r3, r3, #16
80021080:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
80021084:	e6ff2072 	uxth	r2, r2
80021088:	e1832002 	orr	r2, r3, r2
8002108c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80021090:	e5832000 	str	r2, [r3]
80021094:	ea000007 	b	800210b8 <unmark_blk+0x13c>
80021098:	e51b3008 	ldr	r3, [fp, #-8]
8002109c:	e5932000 	ldr	r2, [r3]
800210a0:	e51b3024 	ldr	r3, [fp, #-36]	; 0xffffffdc
800210a4:	e1520003 	cmp	r2, r3
800210a8:	1a000002 	bne	800210b8 <unmark_blk+0x13c>
800210ac:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
800210b0:	e51b3008 	ldr	r3, [fp, #-8]
800210b4:	e5832000 	str	r2, [r3]
800210b8:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
800210bc:	e59f2058 	ldr	r2, [pc, #88]	; 8002111c <unmark_blk+0x1a0>
800210c0:	e1530002 	cmp	r3, r2
800210c4:	0a00000c 	beq	800210fc <unmark_blk+0x180>
800210c8:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
800210cc:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
800210d0:	ebfffeef 	bl	80020c94 <get_mark>
800210d4:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
800210d8:	e51b3010 	ldr	r3, [fp, #-16]
800210dc:	e1a03803 	lsl	r3, r3, #16
800210e0:	e1a02003 	mov	r2, r3
800210e4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800210e8:	e5933000 	ldr	r3, [r3]
800210ec:	e6ff3073 	uxth	r3, r3
800210f0:	e1822003 	orr	r2, r2, r3
800210f4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800210f8:	e5832000 	str	r2, [r3]
800210fc:	e51b300c 	ldr	r3, [fp, #-12]
80021100:	e3e02000 	mvn	r2, #0
80021104:	e5832000 	str	r2, [r3]
80021108:	e1a00000 	nop			; (mov r0, r0)
8002110c:	e24bd004 	sub	sp, fp, #4
80021110:	e8bd8800 	pop	{fp, pc}
80021114:	800ab818 	.word	0x800ab818
80021118:	8002906c 	.word	0x8002906c
8002111c:	0000ffff 	.word	0x0000ffff

80021120 <mark_blk>:
80021120:	e92d4800 	push	{fp, lr}
80021124:	e28db004 	add	fp, sp, #4
80021128:	e24dd018 	sub	sp, sp, #24
8002112c:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
80021130:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
80021134:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80021138:	e2433006 	sub	r3, r3, #6
8002113c:	e2833008 	add	r3, r3, #8
80021140:	e1a03183 	lsl	r3, r3, #3
80021144:	e59f211c 	ldr	r2, [pc, #284]	; 80021268 <mark_blk+0x148>
80021148:	e0833002 	add	r3, r3, r2
8002114c:	e50b3008 	str	r3, [fp, #-8]
80021150:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
80021154:	e1a032c3 	asr	r3, r3, #5
80021158:	e1a01003 	mov	r1, r3
8002115c:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
80021160:	ebfffecb 	bl	80020c94 <get_mark>
80021164:	e50b000c 	str	r0, [fp, #-12]
80021168:	e51b300c 	ldr	r3, [fp, #-12]
8002116c:	e5933004 	ldr	r3, [r3, #4]
80021170:	e3530000 	cmp	r3, #0
80021174:	03a03001 	moveq	r3, #1
80021178:	13a03000 	movne	r3, #0
8002117c:	e6ef3073 	uxtb	r3, r3
80021180:	e50b3010 	str	r3, [fp, #-16]
80021184:	e51b300c 	ldr	r3, [fp, #-12]
80021188:	e5933004 	ldr	r3, [r3, #4]
8002118c:	e51b101c 	ldr	r1, [fp, #-28]	; 0xffffffe4
80021190:	e1a00003 	mov	r0, r3
80021194:	ebfffef5 	bl	80020d70 <available>
80021198:	e1a03000 	mov	r3, r0
8002119c:	e3530000 	cmp	r3, #0
800211a0:	0a000001 	beq	800211ac <mark_blk+0x8c>
800211a4:	e59f00c0 	ldr	r0, [pc, #192]	; 8002126c <mark_blk+0x14c>
800211a8:	eb000251 	bl	80021af4 <panic>
800211ac:	e51b300c 	ldr	r3, [fp, #-12]
800211b0:	e5933004 	ldr	r3, [r3, #4]
800211b4:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
800211b8:	e202201f 	and	r2, r2, #31
800211bc:	e3a01001 	mov	r1, #1
800211c0:	e1a02211 	lsl	r2, r1, r2
800211c4:	e1832002 	orr	r2, r3, r2
800211c8:	e51b300c 	ldr	r3, [fp, #-12]
800211cc:	e5832004 	str	r2, [r3, #4]
800211d0:	e51b3010 	ldr	r3, [fp, #-16]
800211d4:	e3530000 	cmp	r3, #0
800211d8:	0a00001f 	beq	8002125c <mark_blk+0x13c>
800211dc:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
800211e0:	e1a032c3 	asr	r3, r3, #5
800211e4:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
800211e8:	e51b3008 	ldr	r3, [fp, #-8]
800211ec:	e5933000 	ldr	r3, [r3]
800211f0:	e1e03803 	mvn	r3, r3, lsl #16
800211f4:	e1e03823 	mvn	r3, r3, lsr #16
800211f8:	e51b200c 	ldr	r2, [fp, #-12]
800211fc:	e5823000 	str	r3, [r2]
80021200:	e51b3008 	ldr	r3, [fp, #-8]
80021204:	e5933000 	ldr	r3, [r3]
80021208:	e59f2060 	ldr	r2, [pc, #96]	; 80021270 <mark_blk+0x150>
8002120c:	e1530002 	cmp	r3, r2
80021210:	0a00000e 	beq	80021250 <mark_blk+0x130>
80021214:	e51b3008 	ldr	r3, [fp, #-8]
80021218:	e5933000 	ldr	r3, [r3]
8002121c:	e1a01003 	mov	r1, r3
80021220:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
80021224:	ebfffe9a 	bl	80020c94 <get_mark>
80021228:	e50b0014 	str	r0, [fp, #-20]	; 0xffffffec
8002122c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
80021230:	e1a03803 	lsl	r3, r3, #16
80021234:	e1a02003 	mov	r2, r3
80021238:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
8002123c:	e5933000 	ldr	r3, [r3]
80021240:	e6ff3073 	uxth	r3, r3
80021244:	e1822003 	orr	r2, r2, r3
80021248:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
8002124c:	e5832000 	str	r2, [r3]
80021250:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
80021254:	e51b3008 	ldr	r3, [fp, #-8]
80021258:	e5832000 	str	r2, [r3]
8002125c:	e1a00000 	nop			; (mov r0, r0)
80021260:	e24bd004 	sub	sp, fp, #4
80021264:	e8bd8800 	pop	{fp, pc}
80021268:	800ab818 	.word	0x800ab818
8002126c:	8002907c 	.word	0x8002907c
80021270:	0000ffff 	.word	0x0000ffff

80021274 <get_blk>:
80021274:	e92d4800 	push	{fp, lr}
80021278:	e28db004 	add	fp, sp, #4
8002127c:	e24dd018 	sub	sp, sp, #24
80021280:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
80021284:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80021288:	e2433006 	sub	r3, r3, #6
8002128c:	e2833008 	add	r3, r3, #8
80021290:	e1a03183 	lsl	r3, r3, #3
80021294:	e59f20c0 	ldr	r2, [pc, #192]	; 8002135c <get_blk+0xe8>
80021298:	e0833002 	add	r3, r3, r2
8002129c:	e50b300c 	str	r3, [fp, #-12]
800212a0:	e51b300c 	ldr	r3, [fp, #-12]
800212a4:	e5933000 	ldr	r3, [r3]
800212a8:	e1a01003 	mov	r1, r3
800212ac:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
800212b0:	ebfffe77 	bl	80020c94 <get_mark>
800212b4:	e50b0010 	str	r0, [fp, #-16]
800212b8:	e51b3010 	ldr	r3, [fp, #-16]
800212bc:	e5933004 	ldr	r3, [r3, #4]
800212c0:	e3530000 	cmp	r3, #0
800212c4:	1a000001 	bne	800212d0 <get_blk+0x5c>
800212c8:	e59f0090 	ldr	r0, [pc, #144]	; 80021360 <get_blk+0xec>
800212cc:	eb000208 	bl	80021af4 <panic>
800212d0:	e3a03000 	mov	r3, #0
800212d4:	e50b3008 	str	r3, [fp, #-8]
800212d8:	ea000018 	b	80021340 <get_blk+0xcc>
800212dc:	e51b3010 	ldr	r3, [fp, #-16]
800212e0:	e5933004 	ldr	r3, [r3, #4]
800212e4:	e3a01001 	mov	r1, #1
800212e8:	e51b2008 	ldr	r2, [fp, #-8]
800212ec:	e1a02211 	lsl	r2, r1, r2
800212f0:	e0033002 	and	r3, r3, r2
800212f4:	e3530000 	cmp	r3, #0
800212f8:	0a00000d 	beq	80021334 <get_blk+0xc0>
800212fc:	e51b300c 	ldr	r3, [fp, #-12]
80021300:	e5933000 	ldr	r3, [r3]
80021304:	e1a02283 	lsl	r2, r3, #5
80021308:	e51b3008 	ldr	r3, [fp, #-8]
8002130c:	e0823003 	add	r3, r2, r3
80021310:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
80021314:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
80021318:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
8002131c:	ebffff16 	bl	80020f7c <unmark_blk>
80021320:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
80021324:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
80021328:	ebfffe70 	bl	80020cf0 <blkid2mem>
8002132c:	e1a03000 	mov	r3, r0
80021330:	ea000006 	b	80021350 <get_blk+0xdc>
80021334:	e51b3008 	ldr	r3, [fp, #-8]
80021338:	e2833001 	add	r3, r3, #1
8002133c:	e50b3008 	str	r3, [fp, #-8]
80021340:	e51b3008 	ldr	r3, [fp, #-8]
80021344:	e353001f 	cmp	r3, #31
80021348:	daffffe3 	ble	800212dc <get_blk+0x68>
8002134c:	e3a03000 	mov	r3, #0
80021350:	e1a00003 	mov	r0, r3
80021354:	e24bd004 	sub	sp, fp, #4
80021358:	e8bd8800 	pop	{fp, pc}
8002135c:	800ab818 	.word	0x800ab818
80021360:	8002908c 	.word	0x8002908c

80021364 <_kmalloc>:
80021364:	e92d4800 	push	{fp, lr}
80021368:	e28db004 	add	fp, sp, #4
8002136c:	e24dd010 	sub	sp, sp, #16
80021370:	e50b0010 	str	r0, [fp, #-16]
80021374:	e51b3010 	ldr	r3, [fp, #-16]
80021378:	e2433006 	sub	r3, r3, #6
8002137c:	e2833008 	add	r3, r3, #8
80021380:	e1a03183 	lsl	r3, r3, #3
80021384:	e59f2090 	ldr	r2, [pc, #144]	; 8002141c <_kmalloc+0xb8>
80021388:	e0833002 	add	r3, r3, r2
8002138c:	e50b300c 	str	r3, [fp, #-12]
80021390:	e3a03000 	mov	r3, #0
80021394:	e50b3008 	str	r3, [fp, #-8]
80021398:	e51b300c 	ldr	r3, [fp, #-12]
8002139c:	e5933000 	ldr	r3, [r3]
800213a0:	e59f2078 	ldr	r2, [pc, #120]	; 80021420 <_kmalloc+0xbc>
800213a4:	e1530002 	cmp	r3, r2
800213a8:	0a000003 	beq	800213bc <_kmalloc+0x58>
800213ac:	e51b0010 	ldr	r0, [fp, #-16]
800213b0:	ebffffaf 	bl	80021274 <get_blk>
800213b4:	e50b0008 	str	r0, [fp, #-8]
800213b8:	ea000013 	b	8002140c <_kmalloc+0xa8>
800213bc:	e51b3010 	ldr	r3, [fp, #-16]
800213c0:	e353000b 	cmp	r3, #11
800213c4:	ca000010 	bgt	8002140c <_kmalloc+0xa8>
800213c8:	e51b3010 	ldr	r3, [fp, #-16]
800213cc:	e2833001 	add	r3, r3, #1
800213d0:	e1a00003 	mov	r0, r3
800213d4:	ebffffe2 	bl	80021364 <_kmalloc>
800213d8:	e50b0008 	str	r0, [fp, #-8]
800213dc:	e51b3008 	ldr	r3, [fp, #-8]
800213e0:	e3530000 	cmp	r3, #0
800213e4:	0a000008 	beq	8002140c <_kmalloc+0xa8>
800213e8:	e3a02001 	mov	r2, #1
800213ec:	e51b3010 	ldr	r3, [fp, #-16]
800213f0:	e1a03312 	lsl	r3, r2, r3
800213f4:	e1a02003 	mov	r2, r3
800213f8:	e51b3008 	ldr	r3, [fp, #-8]
800213fc:	e0833002 	add	r3, r3, r2
80021400:	e51b1010 	ldr	r1, [fp, #-16]
80021404:	e1a00003 	mov	r0, r3
80021408:	eb00001e 	bl	80021488 <_kfree>
8002140c:	e51b3008 	ldr	r3, [fp, #-8]
80021410:	e1a00003 	mov	r0, r3
80021414:	e24bd004 	sub	sp, fp, #4
80021418:	e8bd8800 	pop	{fp, pc}
8002141c:	800ab818 	.word	0x800ab818
80021420:	0000ffff 	.word	0x0000ffff

80021424 <kmalloc>:
80021424:	e92d4800 	push	{fp, lr}
80021428:	e28db004 	add	fp, sp, #4
8002142c:	e24dd010 	sub	sp, sp, #16
80021430:	e50b0010 	str	r0, [fp, #-16]
80021434:	e51b3010 	ldr	r3, [fp, #-16]
80021438:	e353000c 	cmp	r3, #12
8002143c:	ca000002 	bgt	8002144c <kmalloc+0x28>
80021440:	e51b3010 	ldr	r3, [fp, #-16]
80021444:	e3530005 	cmp	r3, #5
80021448:	ca000001 	bgt	80021454 <kmalloc+0x30>
8002144c:	e59f002c 	ldr	r0, [pc, #44]	; 80021480 <kmalloc+0x5c>
80021450:	eb0001a7 	bl	80021af4 <panic>
80021454:	e59f0028 	ldr	r0, [pc, #40]	; 80021484 <kmalloc+0x60>
80021458:	eb001251 	bl	80025da4 <acquire>
8002145c:	e51b0010 	ldr	r0, [fp, #-16]
80021460:	ebffffbf 	bl	80021364 <_kmalloc>
80021464:	e50b0008 	str	r0, [fp, #-8]
80021468:	e59f0014 	ldr	r0, [pc, #20]	; 80021484 <kmalloc+0x60>
8002146c:	eb001257 	bl	80025dd0 <release>
80021470:	e51b3008 	ldr	r3, [fp, #-8]
80021474:	e1a00003 	mov	r0, r3
80021478:	e24bd004 	sub	sp, fp, #4
8002147c:	e8bd8800 	pop	{fp, pc}
80021480:	800290a4 	.word	0x800290a4
80021484:	800ab818 	.word	0x800ab818

80021488 <_kfree>:
80021488:	e92d4800 	push	{fp, lr}
8002148c:	e28db004 	add	fp, sp, #4
80021490:	e24dd018 	sub	sp, sp, #24
80021494:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
80021498:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
8002149c:	e51b1018 	ldr	r1, [fp, #-24]	; 0xffffffe8
800214a0:	e51b001c 	ldr	r0, [fp, #-28]	; 0xffffffe4
800214a4:	ebfffe21 	bl	80020d30 <mem2blkid>
800214a8:	e50b0008 	str	r0, [fp, #-8]
800214ac:	e51b3008 	ldr	r3, [fp, #-8]
800214b0:	e1a032c3 	asr	r3, r3, #5
800214b4:	e1a01003 	mov	r1, r3
800214b8:	e51b001c 	ldr	r0, [fp, #-28]	; 0xffffffe4
800214bc:	ebfffdf4 	bl	80020c94 <get_mark>
800214c0:	e50b000c 	str	r0, [fp, #-12]
800214c4:	e51b300c 	ldr	r3, [fp, #-12]
800214c8:	e5933004 	ldr	r3, [r3, #4]
800214cc:	e51b1008 	ldr	r1, [fp, #-8]
800214d0:	e1a00003 	mov	r0, r3
800214d4:	ebfffe25 	bl	80020d70 <available>
800214d8:	e1a03000 	mov	r3, r0
800214dc:	e3530000 	cmp	r3, #0
800214e0:	0a000001 	beq	800214ec <_kfree+0x64>
800214e4:	e59f0090 	ldr	r0, [pc, #144]	; 8002157c <_kfree+0xf4>
800214e8:	eb000181 	bl	80021af4 <panic>
800214ec:	e51b3008 	ldr	r3, [fp, #-8]
800214f0:	e2233001 	eor	r3, r3, #1
800214f4:	e50b3010 	str	r3, [fp, #-16]
800214f8:	e51b300c 	ldr	r3, [fp, #-12]
800214fc:	e5933004 	ldr	r3, [r3, #4]
80021500:	e51b1010 	ldr	r1, [fp, #-16]
80021504:	e1a00003 	mov	r0, r3
80021508:	ebfffe18 	bl	80020d70 <available>
8002150c:	e1a03000 	mov	r3, r0
80021510:	e3530000 	cmp	r3, #0
80021514:	0a000002 	beq	80021524 <_kfree+0x9c>
80021518:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
8002151c:	e353000c 	cmp	r3, #12
80021520:	1a000003 	bne	80021534 <_kfree+0xac>
80021524:	e51b1008 	ldr	r1, [fp, #-8]
80021528:	e51b001c 	ldr	r0, [fp, #-28]	; 0xffffffe4
8002152c:	ebfffefb 	bl	80021120 <mark_blk>
80021530:	ea00000e 	b	80021570 <_kfree+0xe8>
80021534:	e51b1010 	ldr	r1, [fp, #-16]
80021538:	e51b001c 	ldr	r0, [fp, #-28]	; 0xffffffe4
8002153c:	ebfffe8e 	bl	80020f7c <unmark_blk>
80021540:	e51b3008 	ldr	r3, [fp, #-8]
80021544:	e3c33001 	bic	r3, r3, #1
80021548:	e1a01003 	mov	r1, r3
8002154c:	e51b001c 	ldr	r0, [fp, #-28]	; 0xffffffe4
80021550:	ebfffde6 	bl	80020cf0 <blkid2mem>
80021554:	e1a02000 	mov	r2, r0
80021558:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
8002155c:	e2833001 	add	r3, r3, #1
80021560:	e1a01003 	mov	r1, r3
80021564:	e1a00002 	mov	r0, r2
80021568:	ebffffc6 	bl	80021488 <_kfree>
8002156c:	e1a00000 	nop			; (mov r0, r0)
80021570:	e1a00000 	nop			; (mov r0, r0)
80021574:	e24bd004 	sub	sp, fp, #4
80021578:	e8bd8800 	pop	{fp, pc}
8002157c:	800290c4 	.word	0x800290c4

80021580 <kfree>:
80021580:	e92d4800 	push	{fp, lr}
80021584:	e28db004 	add	fp, sp, #4
80021588:	e24dd008 	sub	sp, sp, #8
8002158c:	e50b0008 	str	r0, [fp, #-8]
80021590:	e50b100c 	str	r1, [fp, #-12]
80021594:	e51b300c 	ldr	r3, [fp, #-12]
80021598:	e353000c 	cmp	r3, #12
8002159c:	ca00000b 	bgt	800215d0 <kfree+0x50>
800215a0:	e51b300c 	ldr	r3, [fp, #-12]
800215a4:	e3530005 	cmp	r3, #5
800215a8:	da000008 	ble	800215d0 <kfree+0x50>
800215ac:	e3a02001 	mov	r2, #1
800215b0:	e51b300c 	ldr	r3, [fp, #-12]
800215b4:	e1a03312 	lsl	r3, r2, r3
800215b8:	e2433001 	sub	r3, r3, #1
800215bc:	e1a02003 	mov	r2, r3
800215c0:	e51b3008 	ldr	r3, [fp, #-8]
800215c4:	e0033002 	and	r3, r3, r2
800215c8:	e3530000 	cmp	r3, #0
800215cc:	0a000001 	beq	800215d8 <kfree+0x58>
800215d0:	e59f0028 	ldr	r0, [pc, #40]	; 80021600 <kfree+0x80>
800215d4:	eb000146 	bl	80021af4 <panic>
800215d8:	e59f0024 	ldr	r0, [pc, #36]	; 80021604 <kfree+0x84>
800215dc:	eb0011f0 	bl	80025da4 <acquire>
800215e0:	e51b100c 	ldr	r1, [fp, #-12]
800215e4:	e51b0008 	ldr	r0, [fp, #-8]
800215e8:	ebffffa6 	bl	80021488 <_kfree>
800215ec:	e59f0010 	ldr	r0, [pc, #16]	; 80021604 <kfree+0x84>
800215f0:	eb0011f6 	bl	80025dd0 <release>
800215f4:	e1a00000 	nop			; (mov r0, r0)
800215f8:	e24bd004 	sub	sp, fp, #4
800215fc:	e8bd8800 	pop	{fp, pc}
80021600:	800290d8 	.word	0x800290d8
80021604:	800ab818 	.word	0x800ab818

80021608 <free_page>:
80021608:	e92d4800 	push	{fp, lr}
8002160c:	e28db004 	add	fp, sp, #4
80021610:	e24dd008 	sub	sp, sp, #8
80021614:	e50b0008 	str	r0, [fp, #-8]
80021618:	e3a0100c 	mov	r1, #12
8002161c:	e51b0008 	ldr	r0, [fp, #-8]
80021620:	ebffffd6 	bl	80021580 <kfree>
80021624:	e1a00000 	nop			; (mov r0, r0)
80021628:	e24bd004 	sub	sp, fp, #4
8002162c:	e8bd8800 	pop	{fp, pc}

80021630 <alloc_page>:
80021630:	e92d4800 	push	{fp, lr}
80021634:	e28db004 	add	fp, sp, #4
80021638:	e3a0000c 	mov	r0, #12
8002163c:	ebffff78 	bl	80021424 <kmalloc>
80021640:	e1a03000 	mov	r3, r0
80021644:	e1a00003 	mov	r0, r3
80021648:	e8bd8800 	pop	{fp, pc}

8002164c <get_order>:
8002164c:	e92d4800 	push	{fp, lr}
80021650:	e28db004 	add	fp, sp, #4
80021654:	e24dd010 	sub	sp, sp, #16
80021658:	e50b0010 	str	r0, [fp, #-16]
8002165c:	e51b3010 	ldr	r3, [fp, #-16]
80021660:	e2433001 	sub	r3, r3, #1
80021664:	e50b3010 	str	r3, [fp, #-16]
80021668:	e51b3010 	ldr	r3, [fp, #-16]
8002166c:	e1a030a3 	lsr	r3, r3, #1
80021670:	e51b2010 	ldr	r2, [fp, #-16]
80021674:	e1823003 	orr	r3, r2, r3
80021678:	e50b3010 	str	r3, [fp, #-16]
8002167c:	e51b3010 	ldr	r3, [fp, #-16]
80021680:	e1a03123 	lsr	r3, r3, #2
80021684:	e51b2010 	ldr	r2, [fp, #-16]
80021688:	e1823003 	orr	r3, r2, r3
8002168c:	e50b3010 	str	r3, [fp, #-16]
80021690:	e51b3010 	ldr	r3, [fp, #-16]
80021694:	e1a03223 	lsr	r3, r3, #4
80021698:	e51b2010 	ldr	r2, [fp, #-16]
8002169c:	e1823003 	orr	r3, r2, r3
800216a0:	e50b3010 	str	r3, [fp, #-16]
800216a4:	e51b3010 	ldr	r3, [fp, #-16]
800216a8:	e1a03423 	lsr	r3, r3, #8
800216ac:	e51b2010 	ldr	r2, [fp, #-16]
800216b0:	e1823003 	orr	r3, r2, r3
800216b4:	e50b3010 	str	r3, [fp, #-16]
800216b8:	e51b3010 	ldr	r3, [fp, #-16]
800216bc:	e1a03823 	lsr	r3, r3, #16
800216c0:	e51b2010 	ldr	r2, [fp, #-16]
800216c4:	e1823003 	orr	r3, r2, r3
800216c8:	e50b3010 	str	r3, [fp, #-16]
800216cc:	e51b3010 	ldr	r3, [fp, #-16]
800216d0:	e2833001 	add	r3, r3, #1
800216d4:	e50b3010 	str	r3, [fp, #-16]
800216d8:	e3a03000 	mov	r3, #0
800216dc:	e50b3008 	str	r3, [fp, #-8]
800216e0:	ea00000a 	b	80021710 <get_order+0xc4>
800216e4:	e3a02001 	mov	r2, #1
800216e8:	e51b3008 	ldr	r3, [fp, #-8]
800216ec:	e1a03312 	lsl	r3, r2, r3
800216f0:	e1a02003 	mov	r2, r3
800216f4:	e51b3010 	ldr	r3, [fp, #-16]
800216f8:	e0033002 	and	r3, r3, r2
800216fc:	e3530000 	cmp	r3, #0
80021700:	1a000006 	bne	80021720 <get_order+0xd4>
80021704:	e51b3008 	ldr	r3, [fp, #-8]
80021708:	e2833001 	add	r3, r3, #1
8002170c:	e50b3008 	str	r3, [fp, #-8]
80021710:	e51b3008 	ldr	r3, [fp, #-8]
80021714:	e353001f 	cmp	r3, #31
80021718:	9afffff1 	bls	800216e4 <get_order+0x98>
8002171c:	ea000000 	b	80021724 <get_order+0xd8>
80021720:	e1a00000 	nop			; (mov r0, r0)
80021724:	e51b3008 	ldr	r3, [fp, #-8]
80021728:	e3530005 	cmp	r3, #5
8002172c:	8a000002 	bhi	8002173c <get_order+0xf0>
80021730:	e3a03006 	mov	r3, #6
80021734:	e50b3008 	str	r3, [fp, #-8]
80021738:	ea000004 	b	80021750 <get_order+0x104>
8002173c:	e51b3008 	ldr	r3, [fp, #-8]
80021740:	e353000c 	cmp	r3, #12
80021744:	9a000001 	bls	80021750 <get_order+0x104>
80021748:	e59f0010 	ldr	r0, [pc, #16]	; 80021760 <get_order+0x114>
8002174c:	eb0000e8 	bl	80021af4 <panic>
80021750:	e51b3008 	ldr	r3, [fp, #-8]
80021754:	e1a00003 	mov	r0, r3
80021758:	e24bd004 	sub	sp, fp, #4
8002175c:	e8bd8800 	pop	{fp, pc}
80021760:	80029108 	.word	0x80029108

80021764 <printint>:
80021764:	e92d4800 	push	{fp, lr}
80021768:	e28db004 	add	fp, sp, #4
8002176c:	e24dd028 	sub	sp, sp, #40	; 0x28
80021770:	e50b0020 	str	r0, [fp, #-32]	; 0xffffffe0
80021774:	e50b1024 	str	r1, [fp, #-36]	; 0xffffffdc
80021778:	e50b2028 	str	r2, [fp, #-40]	; 0xffffffd8
8002177c:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80021780:	e3530000 	cmp	r3, #0
80021784:	0a00000a 	beq	800217b4 <printint+0x50>
80021788:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
8002178c:	e1a03fa3 	lsr	r3, r3, #31
80021790:	e6ef3073 	uxtb	r3, r3
80021794:	e50b3028 	str	r3, [fp, #-40]	; 0xffffffd8
80021798:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
8002179c:	e3530000 	cmp	r3, #0
800217a0:	0a000003 	beq	800217b4 <printint+0x50>
800217a4:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
800217a8:	e2633000 	rsb	r3, r3, #0
800217ac:	e50b300c 	str	r3, [fp, #-12]
800217b0:	ea000001 	b	800217bc <printint+0x58>
800217b4:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
800217b8:	e50b300c 	str	r3, [fp, #-12]
800217bc:	e3a03000 	mov	r3, #0
800217c0:	e50b3008 	str	r3, [fp, #-8]
800217c4:	e51b2024 	ldr	r2, [fp, #-36]	; 0xffffffdc
800217c8:	e51b300c 	ldr	r3, [fp, #-12]
800217cc:	e1a01002 	mov	r1, r2
800217d0:	e1a00003 	mov	r0, r3
800217d4:	eb001da8 	bl	80028e7c <__aeabi_uidivmod>
800217d8:	e1a03001 	mov	r3, r1
800217dc:	e1a01003 	mov	r1, r3
800217e0:	e51b3008 	ldr	r3, [fp, #-8]
800217e4:	e2832001 	add	r2, r3, #1
800217e8:	e50b2008 	str	r2, [fp, #-8]
800217ec:	e59f209c 	ldr	r2, [pc, #156]	; 80021890 <printint+0x12c>
800217f0:	e7d22001 	ldrb	r2, [r2, r1]
800217f4:	e2433004 	sub	r3, r3, #4
800217f8:	e083300b 	add	r3, r3, fp
800217fc:	e5432018 	strb	r2, [r3, #-24]	; 0xffffffe8
80021800:	e51b3024 	ldr	r3, [fp, #-36]	; 0xffffffdc
80021804:	e1a01003 	mov	r1, r3
80021808:	e51b000c 	ldr	r0, [fp, #-12]
8002180c:	eb001d5d 	bl	80028d88 <__udivsi3>
80021810:	e1a03000 	mov	r3, r0
80021814:	e50b300c 	str	r3, [fp, #-12]
80021818:	e51b300c 	ldr	r3, [fp, #-12]
8002181c:	e3530000 	cmp	r3, #0
80021820:	1affffe7 	bne	800217c4 <printint+0x60>
80021824:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80021828:	e3530000 	cmp	r3, #0
8002182c:	0a00000d 	beq	80021868 <printint+0x104>
80021830:	e51b3008 	ldr	r3, [fp, #-8]
80021834:	e2832001 	add	r2, r3, #1
80021838:	e50b2008 	str	r2, [fp, #-8]
8002183c:	e2433004 	sub	r3, r3, #4
80021840:	e083300b 	add	r3, r3, fp
80021844:	e3a0202d 	mov	r2, #45	; 0x2d
80021848:	e5432018 	strb	r2, [r3, #-24]	; 0xffffffe8
8002184c:	ea000005 	b	80021868 <printint+0x104>
80021850:	e24b201c 	sub	r2, fp, #28
80021854:	e51b3008 	ldr	r3, [fp, #-8]
80021858:	e0823003 	add	r3, r2, r3
8002185c:	e5d33000 	ldrb	r3, [r3]
80021860:	e1a00003 	mov	r0, r3
80021864:	eb0000ba 	bl	80021b54 <consputc>
80021868:	e51b3008 	ldr	r3, [fp, #-8]
8002186c:	e2433001 	sub	r3, r3, #1
80021870:	e50b3008 	str	r3, [fp, #-8]
80021874:	e51b3008 	ldr	r3, [fp, #-8]
80021878:	e3530000 	cmp	r3, #0
8002187c:	aafffff3 	bge	80021850 <printint+0xec>
80021880:	e1a00000 	nop			; (mov r0, r0)
80021884:	e1a00000 	nop			; (mov r0, r0)
80021888:	e24bd004 	sub	sp, fp, #4
8002188c:	e8bd8800 	pop	{fp, pc}
80021890:	8002a000 	.word	0x8002a000

80021894 <cprintf>:
80021894:	e92d000f 	push	{r0, r1, r2, r3}
80021898:	e92d4800 	push	{fp, lr}
8002189c:	e28db004 	add	fp, sp, #4
800218a0:	e24dd018 	sub	sp, sp, #24
800218a4:	e59f323c 	ldr	r3, [pc, #572]	; 80021ae8 <cprintf+0x254>
800218a8:	e5933034 	ldr	r3, [r3, #52]	; 0x34
800218ac:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
800218b0:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
800218b4:	e3530000 	cmp	r3, #0
800218b8:	0a000001 	beq	800218c4 <cprintf+0x30>
800218bc:	e59f0224 	ldr	r0, [pc, #548]	; 80021ae8 <cprintf+0x254>
800218c0:	eb001137 	bl	80025da4 <acquire>
800218c4:	e59b3004 	ldr	r3, [fp, #4]
800218c8:	e3530000 	cmp	r3, #0
800218cc:	1a000001 	bne	800218d8 <cprintf+0x44>
800218d0:	e59f0214 	ldr	r0, [pc, #532]	; 80021aec <cprintf+0x258>
800218d4:	eb000086 	bl	80021af4 <panic>
800218d8:	e28b3008 	add	r3, fp, #8
800218dc:	e50b300c 	str	r3, [fp, #-12]
800218e0:	e3a03000 	mov	r3, #0
800218e4:	e50b3008 	str	r3, [fp, #-8]
800218e8:	ea00006a 	b	80021a98 <cprintf+0x204>
800218ec:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800218f0:	e3530025 	cmp	r3, #37	; 0x25
800218f4:	0a000002 	beq	80021904 <cprintf+0x70>
800218f8:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
800218fc:	eb000094 	bl	80021b54 <consputc>
80021900:	ea000061 	b	80021a8c <cprintf+0x1f8>
80021904:	e59b2004 	ldr	r2, [fp, #4]
80021908:	e51b3008 	ldr	r3, [fp, #-8]
8002190c:	e2833001 	add	r3, r3, #1
80021910:	e50b3008 	str	r3, [fp, #-8]
80021914:	e51b3008 	ldr	r3, [fp, #-8]
80021918:	e0823003 	add	r3, r2, r3
8002191c:	e5d33000 	ldrb	r3, [r3]
80021920:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
80021924:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80021928:	e3530000 	cmp	r3, #0
8002192c:	0a000062 	beq	80021abc <cprintf+0x228>
80021930:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80021934:	e3530025 	cmp	r3, #37	; 0x25
80021938:	0a00004b 	beq	80021a6c <cprintf+0x1d8>
8002193c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80021940:	e3530025 	cmp	r3, #37	; 0x25
80021944:	ba00004b 	blt	80021a78 <cprintf+0x1e4>
80021948:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
8002194c:	e3530078 	cmp	r3, #120	; 0x78
80021950:	ca000048 	bgt	80021a78 <cprintf+0x1e4>
80021954:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80021958:	e3530064 	cmp	r3, #100	; 0x64
8002195c:	ba000045 	blt	80021a78 <cprintf+0x1e4>
80021960:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80021964:	e2433064 	sub	r3, r3, #100	; 0x64
80021968:	e3530014 	cmp	r3, #20
8002196c:	979ff103 	ldrls	pc, [pc, r3, lsl #2]
80021970:	ea000040 	b	80021a78 <cprintf+0x1e4>
80021974:	800219c8 	.word	0x800219c8
80021978:	80021a78 	.word	0x80021a78
8002197c:	80021a78 	.word	0x80021a78
80021980:	80021a78 	.word	0x80021a78
80021984:	80021a78 	.word	0x80021a78
80021988:	80021a78 	.word	0x80021a78
8002198c:	80021a78 	.word	0x80021a78
80021990:	80021a78 	.word	0x80021a78
80021994:	80021a78 	.word	0x80021a78
80021998:	80021a78 	.word	0x80021a78
8002199c:	80021a78 	.word	0x80021a78
800219a0:	80021a78 	.word	0x80021a78
800219a4:	800219ec 	.word	0x800219ec
800219a8:	80021a78 	.word	0x80021a78
800219ac:	80021a78 	.word	0x80021a78
800219b0:	80021a10 	.word	0x80021a10
800219b4:	80021a78 	.word	0x80021a78
800219b8:	80021a78 	.word	0x80021a78
800219bc:	80021a78 	.word	0x80021a78
800219c0:	80021a78 	.word	0x80021a78
800219c4:	800219ec 	.word	0x800219ec
800219c8:	e51b300c 	ldr	r3, [fp, #-12]
800219cc:	e2832004 	add	r2, r3, #4
800219d0:	e50b200c 	str	r2, [fp, #-12]
800219d4:	e5933000 	ldr	r3, [r3]
800219d8:	e3a02001 	mov	r2, #1
800219dc:	e3a0100a 	mov	r1, #10
800219e0:	e1a00003 	mov	r0, r3
800219e4:	ebffff5e 	bl	80021764 <printint>
800219e8:	ea000027 	b	80021a8c <cprintf+0x1f8>
800219ec:	e51b300c 	ldr	r3, [fp, #-12]
800219f0:	e2832004 	add	r2, r3, #4
800219f4:	e50b200c 	str	r2, [fp, #-12]
800219f8:	e5933000 	ldr	r3, [r3]
800219fc:	e3a02000 	mov	r2, #0
80021a00:	e3a01010 	mov	r1, #16
80021a04:	e1a00003 	mov	r0, r3
80021a08:	ebffff55 	bl	80021764 <printint>
80021a0c:	ea00001e 	b	80021a8c <cprintf+0x1f8>
80021a10:	e51b300c 	ldr	r3, [fp, #-12]
80021a14:	e2832004 	add	r2, r3, #4
80021a18:	e50b200c 	str	r2, [fp, #-12]
80021a1c:	e5933000 	ldr	r3, [r3]
80021a20:	e50b3010 	str	r3, [fp, #-16]
80021a24:	e51b3010 	ldr	r3, [fp, #-16]
80021a28:	e3530000 	cmp	r3, #0
80021a2c:	1a000009 	bne	80021a58 <cprintf+0x1c4>
80021a30:	e59f30b8 	ldr	r3, [pc, #184]	; 80021af0 <cprintf+0x25c>
80021a34:	e50b3010 	str	r3, [fp, #-16]
80021a38:	ea000006 	b	80021a58 <cprintf+0x1c4>
80021a3c:	e51b3010 	ldr	r3, [fp, #-16]
80021a40:	e5d33000 	ldrb	r3, [r3]
80021a44:	e1a00003 	mov	r0, r3
80021a48:	eb000041 	bl	80021b54 <consputc>
80021a4c:	e51b3010 	ldr	r3, [fp, #-16]
80021a50:	e2833001 	add	r3, r3, #1
80021a54:	e50b3010 	str	r3, [fp, #-16]
80021a58:	e51b3010 	ldr	r3, [fp, #-16]
80021a5c:	e5d33000 	ldrb	r3, [r3]
80021a60:	e3530000 	cmp	r3, #0
80021a64:	1afffff4 	bne	80021a3c <cprintf+0x1a8>
80021a68:	ea000007 	b	80021a8c <cprintf+0x1f8>
80021a6c:	e3a00025 	mov	r0, #37	; 0x25
80021a70:	eb000037 	bl	80021b54 <consputc>
80021a74:	ea000004 	b	80021a8c <cprintf+0x1f8>
80021a78:	e3a00025 	mov	r0, #37	; 0x25
80021a7c:	eb000034 	bl	80021b54 <consputc>
80021a80:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
80021a84:	eb000032 	bl	80021b54 <consputc>
80021a88:	e1a00000 	nop			; (mov r0, r0)
80021a8c:	e51b3008 	ldr	r3, [fp, #-8]
80021a90:	e2833001 	add	r3, r3, #1
80021a94:	e50b3008 	str	r3, [fp, #-8]
80021a98:	e59b2004 	ldr	r2, [fp, #4]
80021a9c:	e51b3008 	ldr	r3, [fp, #-8]
80021aa0:	e0823003 	add	r3, r2, r3
80021aa4:	e5d33000 	ldrb	r3, [r3]
80021aa8:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
80021aac:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80021ab0:	e3530000 	cmp	r3, #0
80021ab4:	1affff8c 	bne	800218ec <cprintf+0x58>
80021ab8:	ea000000 	b	80021ac0 <cprintf+0x22c>
80021abc:	e1a00000 	nop			; (mov r0, r0)
80021ac0:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80021ac4:	e3530000 	cmp	r3, #0
80021ac8:	0a000001 	beq	80021ad4 <cprintf+0x240>
80021acc:	e59f0014 	ldr	r0, [pc, #20]	; 80021ae8 <cprintf+0x254>
80021ad0:	eb0010be 	bl	80025dd0 <release>
80021ad4:	e1a00000 	nop			; (mov r0, r0)
80021ad8:	e24bd004 	sub	sp, fp, #4
80021adc:	e8bd4800 	pop	{fp, lr}
80021ae0:	e28dd010 	add	sp, sp, #16
80021ae4:	e12fff1e 	bx	lr
80021ae8:	800ab894 	.word	0x800ab894
80021aec:	80029118 	.word	0x80029118
80021af0:	80029124 	.word	0x80029124

80021af4 <panic>:
80021af4:	e92d4800 	push	{fp, lr}
80021af8:	e28db004 	add	fp, sp, #4
80021afc:	e24dd008 	sub	sp, sp, #8
80021b00:	e50b0008 	str	r0, [fp, #-8]
80021b04:	ebfffa8b 	bl	80020538 <cli>
80021b08:	e59f3034 	ldr	r3, [pc, #52]	; 80021b44 <panic+0x50>
80021b0c:	e3a02000 	mov	r2, #0
80021b10:	e5832034 	str	r2, [r3, #52]	; 0x34
80021b14:	e59f302c 	ldr	r3, [pc, #44]	; 80021b48 <panic+0x54>
80021b18:	e5933000 	ldr	r3, [r3]
80021b1c:	e5d33000 	ldrb	r3, [r3]
80021b20:	e1a01003 	mov	r1, r3
80021b24:	e59f0020 	ldr	r0, [pc, #32]	; 80021b4c <panic+0x58>
80021b28:	ebffff59 	bl	80021894 <cprintf>
80021b2c:	e51b0008 	ldr	r0, [fp, #-8]
80021b30:	ebfffb33 	bl	80020804 <show_callstk>
80021b34:	e59f3014 	ldr	r3, [pc, #20]	; 80021b50 <panic+0x5c>
80021b38:	e3a02001 	mov	r2, #1
80021b3c:	e5832000 	str	r2, [r3]
80021b40:	eafffffe 	b	80021b40 <panic+0x4c>
80021b44:	800ab894 	.word	0x800ab894
80021b48:	800ad614 	.word	0x800ad614
80021b4c:	8002912c 	.word	0x8002912c
80021b50:	800ab890 	.word	0x800ab890

80021b54 <consputc>:
80021b54:	e92d4800 	push	{fp, lr}
80021b58:	e28db004 	add	fp, sp, #4
80021b5c:	e24dd008 	sub	sp, sp, #8
80021b60:	e50b0008 	str	r0, [fp, #-8]
80021b64:	e59f304c 	ldr	r3, [pc, #76]	; 80021bb8 <consputc+0x64>
80021b68:	e5933000 	ldr	r3, [r3]
80021b6c:	e3530000 	cmp	r3, #0
80021b70:	0a000001 	beq	80021b7c <consputc+0x28>
80021b74:	ebfffa6f 	bl	80020538 <cli>
80021b78:	eafffffe 	b	80021b78 <consputc+0x24>
80021b7c:	e51b3008 	ldr	r3, [fp, #-8]
80021b80:	e3530c01 	cmp	r3, #256	; 0x100
80021b84:	1a000006 	bne	80021ba4 <consputc+0x50>
80021b88:	e3a00008 	mov	r0, #8
80021b8c:	eb001c3c 	bl	80028c84 <uartputc>
80021b90:	e3a00020 	mov	r0, #32
80021b94:	eb001c3a 	bl	80028c84 <uartputc>
80021b98:	e3a00008 	mov	r0, #8
80021b9c:	eb001c38 	bl	80028c84 <uartputc>
80021ba0:	ea000001 	b	80021bac <consputc+0x58>
80021ba4:	e51b0008 	ldr	r0, [fp, #-8]
80021ba8:	eb001c35 	bl	80028c84 <uartputc>
80021bac:	e1a00000 	nop			; (mov r0, r0)
80021bb0:	e24bd004 	sub	sp, fp, #4
80021bb4:	e8bd8800 	pop	{fp, pc}
80021bb8:	800ab890 	.word	0x800ab890

80021bbc <consoleintr>:
80021bbc:	e92d4800 	push	{fp, lr}
80021bc0:	e28db004 	add	fp, sp, #4
80021bc4:	e24dd010 	sub	sp, sp, #16
80021bc8:	e50b0010 	str	r0, [fp, #-16]
80021bcc:	e59f0284 	ldr	r0, [pc, #644]	; 80021e58 <consoleintr+0x29c>
80021bd0:	eb001073 	bl	80025da4 <acquire>
80021bd4:	ea000094 	b	80021e2c <consoleintr+0x270>
80021bd8:	e51b3008 	ldr	r3, [fp, #-8]
80021bdc:	e3530015 	cmp	r3, #21
80021be0:	ca000015 	bgt	80021c3c <consoleintr+0x80>
80021be4:	e51b3008 	ldr	r3, [fp, #-8]
80021be8:	e3530008 	cmp	r3, #8
80021bec:	ba00005a 	blt	80021d5c <consoleintr+0x1a0>
80021bf0:	e51b3008 	ldr	r3, [fp, #-8]
80021bf4:	e2433008 	sub	r3, r3, #8
80021bf8:	e353000d 	cmp	r3, #13
80021bfc:	979ff103 	ldrls	pc, [pc, r3, lsl #2]
80021c00:	ea000055 	b	80021d5c <consoleintr+0x1a0>
80021c04:	80021cb4 	.word	0x80021cb4
80021c08:	80021cec 	.word	0x80021cec
80021c0c:	80021d5c 	.word	0x80021d5c
80021c10:	80021d5c 	.word	0x80021d5c
80021c14:	80021d5c 	.word	0x80021d5c
80021c18:	80021d5c 	.word	0x80021d5c
80021c1c:	80021d5c 	.word	0x80021d5c
80021c20:	80021d5c 	.word	0x80021d5c
80021c24:	80021c4c 	.word	0x80021c4c
80021c28:	80021d5c 	.word	0x80021d5c
80021c2c:	80021d5c 	.word	0x80021d5c
80021c30:	80021d5c 	.word	0x80021d5c
80021c34:	80021d5c 	.word	0x80021d5c
80021c38:	80021c70 	.word	0x80021c70
80021c3c:	e51b3008 	ldr	r3, [fp, #-8]
80021c40:	e353007f 	cmp	r3, #127	; 0x7f
80021c44:	0a00001a 	beq	80021cb4 <consoleintr+0xf8>
80021c48:	ea000043 	b	80021d5c <consoleintr+0x1a0>
80021c4c:	eb000fc1 	bl	80025b58 <procdump>
80021c50:	ea000075 	b	80021e2c <consoleintr+0x270>
80021c54:	e59f31fc 	ldr	r3, [pc, #508]	; 80021e58 <consoleintr+0x29c>
80021c58:	e593323c 	ldr	r3, [r3, #572]	; 0x23c
80021c5c:	e2433001 	sub	r3, r3, #1
80021c60:	e59f21f0 	ldr	r2, [pc, #496]	; 80021e58 <consoleintr+0x29c>
80021c64:	e582323c 	str	r3, [r2, #572]	; 0x23c
80021c68:	e3a00c01 	mov	r0, #256	; 0x100
80021c6c:	ebffffb8 	bl	80021b54 <consputc>
80021c70:	e59f31e0 	ldr	r3, [pc, #480]	; 80021e58 <consoleintr+0x29c>
80021c74:	e593223c 	ldr	r2, [r3, #572]	; 0x23c
80021c78:	e59f31d8 	ldr	r3, [pc, #472]	; 80021e58 <consoleintr+0x29c>
80021c7c:	e5933238 	ldr	r3, [r3, #568]	; 0x238
80021c80:	e1520003 	cmp	r2, r3
80021c84:	0a000068 	beq	80021e2c <consoleintr+0x270>
80021c88:	e59f31c8 	ldr	r3, [pc, #456]	; 80021e58 <consoleintr+0x29c>
80021c8c:	e593323c 	ldr	r3, [r3, #572]	; 0x23c
80021c90:	e2433001 	sub	r3, r3, #1
80021c94:	e1a03b83 	lsl	r3, r3, #23
80021c98:	e1a03ba3 	lsr	r3, r3, #23
80021c9c:	e59f21b4 	ldr	r2, [pc, #436]	; 80021e58 <consoleintr+0x29c>
80021ca0:	e0823003 	add	r3, r2, r3
80021ca4:	e5d33034 	ldrb	r3, [r3, #52]	; 0x34
80021ca8:	e353000a 	cmp	r3, #10
80021cac:	1affffe8 	bne	80021c54 <consoleintr+0x98>
80021cb0:	ea00005d 	b	80021e2c <consoleintr+0x270>
80021cb4:	e59f319c 	ldr	r3, [pc, #412]	; 80021e58 <consoleintr+0x29c>
80021cb8:	e593223c 	ldr	r2, [r3, #572]	; 0x23c
80021cbc:	e59f3194 	ldr	r3, [pc, #404]	; 80021e58 <consoleintr+0x29c>
80021cc0:	e5933238 	ldr	r3, [r3, #568]	; 0x238
80021cc4:	e1520003 	cmp	r2, r3
80021cc8:	0a000057 	beq	80021e2c <consoleintr+0x270>
80021ccc:	e59f3184 	ldr	r3, [pc, #388]	; 80021e58 <consoleintr+0x29c>
80021cd0:	e593323c 	ldr	r3, [r3, #572]	; 0x23c
80021cd4:	e2433001 	sub	r3, r3, #1
80021cd8:	e59f2178 	ldr	r2, [pc, #376]	; 80021e58 <consoleintr+0x29c>
80021cdc:	e582323c 	str	r3, [r2, #572]	; 0x23c
80021ce0:	e3a00c01 	mov	r0, #256	; 0x100
80021ce4:	ebffff9a 	bl	80021b54 <consputc>
80021ce8:	ea00004f 	b	80021e2c <consoleintr+0x270>
80021cec:	e51b3008 	ldr	r3, [fp, #-8]
80021cf0:	e3530000 	cmp	r3, #0
80021cf4:	0a00004c 	beq	80021e2c <consoleintr+0x270>
80021cf8:	e59f3158 	ldr	r3, [pc, #344]	; 80021e58 <consoleintr+0x29c>
80021cfc:	e593223c 	ldr	r2, [r3, #572]	; 0x23c
80021d00:	e59f3150 	ldr	r3, [pc, #336]	; 80021e58 <consoleintr+0x29c>
80021d04:	e5933234 	ldr	r3, [r3, #564]	; 0x234
80021d08:	e0423003 	sub	r3, r2, r3
80021d0c:	e3530c02 	cmp	r3, #512	; 0x200
80021d10:	2a000045 	bcs	80021e2c <consoleintr+0x270>
80021d14:	e59f313c 	ldr	r3, [pc, #316]	; 80021e58 <consoleintr+0x29c>
80021d18:	e593323c 	ldr	r3, [r3, #572]	; 0x23c
80021d1c:	e2832001 	add	r2, r3, #1
80021d20:	e59f1130 	ldr	r1, [pc, #304]	; 80021e58 <consoleintr+0x29c>
80021d24:	e581223c 	str	r2, [r1, #572]	; 0x23c
80021d28:	e1a03b83 	lsl	r3, r3, #23
80021d2c:	e1a03ba3 	lsr	r3, r3, #23
80021d30:	e59f2120 	ldr	r2, [pc, #288]	; 80021e58 <consoleintr+0x29c>
80021d34:	e0823003 	add	r3, r2, r3
80021d38:	e3a02009 	mov	r2, #9
80021d3c:	e5c32034 	strb	r2, [r3, #52]	; 0x34
80021d40:	e59f3110 	ldr	r3, [pc, #272]	; 80021e58 <consoleintr+0x29c>
80021d44:	e593323c 	ldr	r3, [r3, #572]	; 0x23c
80021d48:	e59f2108 	ldr	r2, [pc, #264]	; 80021e58 <consoleintr+0x29c>
80021d4c:	e5823238 	str	r3, [r2, #568]	; 0x238
80021d50:	e59f0104 	ldr	r0, [pc, #260]	; 80021e5c <consoleintr+0x2a0>
80021d54:	eb000f45 	bl	80025a70 <wakeup>
80021d58:	ea000033 	b	80021e2c <consoleintr+0x270>
80021d5c:	e51b3008 	ldr	r3, [fp, #-8]
80021d60:	e3530000 	cmp	r3, #0
80021d64:	0a00002f 	beq	80021e28 <consoleintr+0x26c>
80021d68:	e59f30e8 	ldr	r3, [pc, #232]	; 80021e58 <consoleintr+0x29c>
80021d6c:	e593223c 	ldr	r2, [r3, #572]	; 0x23c
80021d70:	e59f30e0 	ldr	r3, [pc, #224]	; 80021e58 <consoleintr+0x29c>
80021d74:	e5933234 	ldr	r3, [r3, #564]	; 0x234
80021d78:	e0423003 	sub	r3, r2, r3
80021d7c:	e3530c02 	cmp	r3, #512	; 0x200
80021d80:	2a000028 	bcs	80021e28 <consoleintr+0x26c>
80021d84:	e51b3008 	ldr	r3, [fp, #-8]
80021d88:	e353000d 	cmp	r3, #13
80021d8c:	0a000001 	beq	80021d98 <consoleintr+0x1dc>
80021d90:	e51b3008 	ldr	r3, [fp, #-8]
80021d94:	ea000000 	b	80021d9c <consoleintr+0x1e0>
80021d98:	e3a0300a 	mov	r3, #10
80021d9c:	e50b3008 	str	r3, [fp, #-8]
80021da0:	e59f30b0 	ldr	r3, [pc, #176]	; 80021e58 <consoleintr+0x29c>
80021da4:	e593323c 	ldr	r3, [r3, #572]	; 0x23c
80021da8:	e2832001 	add	r2, r3, #1
80021dac:	e59f10a4 	ldr	r1, [pc, #164]	; 80021e58 <consoleintr+0x29c>
80021db0:	e581223c 	str	r2, [r1, #572]	; 0x23c
80021db4:	e1a03b83 	lsl	r3, r3, #23
80021db8:	e1a03ba3 	lsr	r3, r3, #23
80021dbc:	e51b2008 	ldr	r2, [fp, #-8]
80021dc0:	e6ef1072 	uxtb	r1, r2
80021dc4:	e59f208c 	ldr	r2, [pc, #140]	; 80021e58 <consoleintr+0x29c>
80021dc8:	e0823003 	add	r3, r2, r3
80021dcc:	e1a02001 	mov	r2, r1
80021dd0:	e5c32034 	strb	r2, [r3, #52]	; 0x34
80021dd4:	e51b0008 	ldr	r0, [fp, #-8]
80021dd8:	ebffff5d 	bl	80021b54 <consputc>
80021ddc:	e51b3008 	ldr	r3, [fp, #-8]
80021de0:	e353000a 	cmp	r3, #10
80021de4:	0a000009 	beq	80021e10 <consoleintr+0x254>
80021de8:	e51b3008 	ldr	r3, [fp, #-8]
80021dec:	e3530004 	cmp	r3, #4
80021df0:	0a000006 	beq	80021e10 <consoleintr+0x254>
80021df4:	e59f305c 	ldr	r3, [pc, #92]	; 80021e58 <consoleintr+0x29c>
80021df8:	e593223c 	ldr	r2, [r3, #572]	; 0x23c
80021dfc:	e59f3054 	ldr	r3, [pc, #84]	; 80021e58 <consoleintr+0x29c>
80021e00:	e5933234 	ldr	r3, [r3, #564]	; 0x234
80021e04:	e2833c02 	add	r3, r3, #512	; 0x200
80021e08:	e1520003 	cmp	r2, r3
80021e0c:	1a000005 	bne	80021e28 <consoleintr+0x26c>
80021e10:	e59f3040 	ldr	r3, [pc, #64]	; 80021e58 <consoleintr+0x29c>
80021e14:	e593323c 	ldr	r3, [r3, #572]	; 0x23c
80021e18:	e59f2038 	ldr	r2, [pc, #56]	; 80021e58 <consoleintr+0x29c>
80021e1c:	e5823238 	str	r3, [r2, #568]	; 0x238
80021e20:	e59f0034 	ldr	r0, [pc, #52]	; 80021e5c <consoleintr+0x2a0>
80021e24:	eb000f11 	bl	80025a70 <wakeup>
80021e28:	e1a00000 	nop			; (mov r0, r0)
80021e2c:	e51b3010 	ldr	r3, [fp, #-16]
80021e30:	e12fff33 	blx	r3
80021e34:	e50b0008 	str	r0, [fp, #-8]
80021e38:	e51b3008 	ldr	r3, [fp, #-8]
80021e3c:	e3530000 	cmp	r3, #0
80021e40:	aaffff64 	bge	80021bd8 <consoleintr+0x1c>
80021e44:	e59f000c 	ldr	r0, [pc, #12]	; 80021e58 <consoleintr+0x29c>
80021e48:	eb000fe0 	bl	80025dd0 <release>
80021e4c:	e1a00000 	nop			; (mov r0, r0)
80021e50:	e24bd004 	sub	sp, fp, #4
80021e54:	e8bd8800 	pop	{fp, pc}
80021e58:	800ab8cc 	.word	0x800ab8cc
80021e5c:	800abb00 	.word	0x800abb00

80021e60 <consoleread>:
80021e60:	e92d4800 	push	{fp, lr}
80021e64:	e28db004 	add	fp, sp, #4
80021e68:	e24dd018 	sub	sp, sp, #24
80021e6c:	e50b0010 	str	r0, [fp, #-16]
80021e70:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
80021e74:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
80021e78:	e51b0010 	ldr	r0, [fp, #-16]
80021e7c:	eb00053a 	bl	8002336c <iunlock>
80021e80:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80021e84:	e50b3008 	str	r3, [fp, #-8]
80021e88:	e59f0128 	ldr	r0, [pc, #296]	; 80021fb8 <consoleread+0x158>
80021e8c:	eb000fc4 	bl	80025da4 <acquire>
80021e90:	ea000037 	b	80021f74 <consoleread+0x114>
80021e94:	e59f3120 	ldr	r3, [pc, #288]	; 80021fbc <consoleread+0x15c>
80021e98:	e5933000 	ldr	r3, [r3]
80021e9c:	e5933024 	ldr	r3, [r3, #36]	; 0x24
80021ea0:	e3530000 	cmp	r3, #0
80021ea4:	0a000005 	beq	80021ec0 <consoleread+0x60>
80021ea8:	e59f0108 	ldr	r0, [pc, #264]	; 80021fb8 <consoleread+0x158>
80021eac:	eb000fc7 	bl	80025dd0 <release>
80021eb0:	e51b0010 	ldr	r0, [fp, #-16]
80021eb4:	eb0004c8 	bl	800231dc <ilock>
80021eb8:	e3e03000 	mvn	r3, #0
80021ebc:	ea00003a 	b	80021fac <consoleread+0x14c>
80021ec0:	e59f10f0 	ldr	r1, [pc, #240]	; 80021fb8 <consoleread+0x158>
80021ec4:	e59f00f4 	ldr	r0, [pc, #244]	; 80021fc0 <consoleread+0x160>
80021ec8:	eb000e93 	bl	8002591c <sleep>
80021ecc:	e59f30e4 	ldr	r3, [pc, #228]	; 80021fb8 <consoleread+0x158>
80021ed0:	e5932234 	ldr	r2, [r3, #564]	; 0x234
80021ed4:	e59f30dc 	ldr	r3, [pc, #220]	; 80021fb8 <consoleread+0x158>
80021ed8:	e5933238 	ldr	r3, [r3, #568]	; 0x238
80021edc:	e1520003 	cmp	r2, r3
80021ee0:	0affffeb 	beq	80021e94 <consoleread+0x34>
80021ee4:	e59f30cc 	ldr	r3, [pc, #204]	; 80021fb8 <consoleread+0x158>
80021ee8:	e5933234 	ldr	r3, [r3, #564]	; 0x234
80021eec:	e2832001 	add	r2, r3, #1
80021ef0:	e59f10c0 	ldr	r1, [pc, #192]	; 80021fb8 <consoleread+0x158>
80021ef4:	e5812234 	str	r2, [r1, #564]	; 0x234
80021ef8:	e1a03b83 	lsl	r3, r3, #23
80021efc:	e1a03ba3 	lsr	r3, r3, #23
80021f00:	e59f20b0 	ldr	r2, [pc, #176]	; 80021fb8 <consoleread+0x158>
80021f04:	e0823003 	add	r3, r2, r3
80021f08:	e5d33034 	ldrb	r3, [r3, #52]	; 0x34
80021f0c:	e50b300c 	str	r3, [fp, #-12]
80021f10:	e51b300c 	ldr	r3, [fp, #-12]
80021f14:	e3530004 	cmp	r3, #4
80021f18:	1a000009 	bne	80021f44 <consoleread+0xe4>
80021f1c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80021f20:	e51b2008 	ldr	r2, [fp, #-8]
80021f24:	e1520003 	cmp	r2, r3
80021f28:	9a000015 	bls	80021f84 <consoleread+0x124>
80021f2c:	e59f3084 	ldr	r3, [pc, #132]	; 80021fb8 <consoleread+0x158>
80021f30:	e5933234 	ldr	r3, [r3, #564]	; 0x234
80021f34:	e2433001 	sub	r3, r3, #1
80021f38:	e59f2078 	ldr	r2, [pc, #120]	; 80021fb8 <consoleread+0x158>
80021f3c:	e5823234 	str	r3, [r2, #564]	; 0x234
80021f40:	ea00000f 	b	80021f84 <consoleread+0x124>
80021f44:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80021f48:	e2832001 	add	r2, r3, #1
80021f4c:	e50b2014 	str	r2, [fp, #-20]	; 0xffffffec
80021f50:	e51b200c 	ldr	r2, [fp, #-12]
80021f54:	e6ef2072 	uxtb	r2, r2
80021f58:	e5c32000 	strb	r2, [r3]
80021f5c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80021f60:	e2433001 	sub	r3, r3, #1
80021f64:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
80021f68:	e51b300c 	ldr	r3, [fp, #-12]
80021f6c:	e353000a 	cmp	r3, #10
80021f70:	0a000005 	beq	80021f8c <consoleread+0x12c>
80021f74:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80021f78:	e3530000 	cmp	r3, #0
80021f7c:	caffffd2 	bgt	80021ecc <consoleread+0x6c>
80021f80:	ea000002 	b	80021f90 <consoleread+0x130>
80021f84:	e1a00000 	nop			; (mov r0, r0)
80021f88:	ea000000 	b	80021f90 <consoleread+0x130>
80021f8c:	e1a00000 	nop			; (mov r0, r0)
80021f90:	e59f0020 	ldr	r0, [pc, #32]	; 80021fb8 <consoleread+0x158>
80021f94:	eb000f8d 	bl	80025dd0 <release>
80021f98:	e51b0010 	ldr	r0, [fp, #-16]
80021f9c:	eb00048e 	bl	800231dc <ilock>
80021fa0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80021fa4:	e51b2008 	ldr	r2, [fp, #-8]
80021fa8:	e0423003 	sub	r3, r2, r3
80021fac:	e1a00003 	mov	r0, r3
80021fb0:	e24bd004 	sub	sp, fp, #4
80021fb4:	e8bd8800 	pop	{fp, pc}
80021fb8:	800ab8cc 	.word	0x800ab8cc
80021fbc:	800af658 	.word	0x800af658
80021fc0:	800abb00 	.word	0x800abb00

80021fc4 <consolewrite>:
80021fc4:	e92d4800 	push	{fp, lr}
80021fc8:	e28db004 	add	fp, sp, #4
80021fcc:	e24dd018 	sub	sp, sp, #24
80021fd0:	e50b0010 	str	r0, [fp, #-16]
80021fd4:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
80021fd8:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
80021fdc:	e51b0010 	ldr	r0, [fp, #-16]
80021fe0:	eb0004e1 	bl	8002336c <iunlock>
80021fe4:	e59f0060 	ldr	r0, [pc, #96]	; 8002204c <consolewrite+0x88>
80021fe8:	eb000f6d 	bl	80025da4 <acquire>
80021fec:	e3a03000 	mov	r3, #0
80021ff0:	e50b3008 	str	r3, [fp, #-8]
80021ff4:	ea000008 	b	8002201c <consolewrite+0x58>
80021ff8:	e51b3008 	ldr	r3, [fp, #-8]
80021ffc:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
80022000:	e0823003 	add	r3, r2, r3
80022004:	e5d33000 	ldrb	r3, [r3]
80022008:	e1a00003 	mov	r0, r3
8002200c:	ebfffed0 	bl	80021b54 <consputc>
80022010:	e51b3008 	ldr	r3, [fp, #-8]
80022014:	e2833001 	add	r3, r3, #1
80022018:	e50b3008 	str	r3, [fp, #-8]
8002201c:	e51b2008 	ldr	r2, [fp, #-8]
80022020:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80022024:	e1520003 	cmp	r2, r3
80022028:	bafffff2 	blt	80021ff8 <consolewrite+0x34>
8002202c:	e59f0018 	ldr	r0, [pc, #24]	; 8002204c <consolewrite+0x88>
80022030:	eb000f66 	bl	80025dd0 <release>
80022034:	e51b0010 	ldr	r0, [fp, #-16]
80022038:	eb000467 	bl	800231dc <ilock>
8002203c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80022040:	e1a00003 	mov	r0, r3
80022044:	e24bd004 	sub	sp, fp, #4
80022048:	e8bd8800 	pop	{fp, pc}
8002204c:	800ab894 	.word	0x800ab894

80022050 <consoleinit>:
80022050:	e92d4800 	push	{fp, lr}
80022054:	e28db004 	add	fp, sp, #4
80022058:	e59f103c 	ldr	r1, [pc, #60]	; 8002209c <consoleinit+0x4c>
8002205c:	e59f003c 	ldr	r0, [pc, #60]	; 800220a0 <consoleinit+0x50>
80022060:	eb000f3d 	bl	80025d5c <initlock>
80022064:	e59f1038 	ldr	r1, [pc, #56]	; 800220a4 <consoleinit+0x54>
80022068:	e59f0038 	ldr	r0, [pc, #56]	; 800220a8 <consoleinit+0x58>
8002206c:	eb000f3a 	bl	80025d5c <initlock>
80022070:	e59f3034 	ldr	r3, [pc, #52]	; 800220ac <consoleinit+0x5c>
80022074:	e59f2034 	ldr	r2, [pc, #52]	; 800220b0 <consoleinit+0x60>
80022078:	e583200c 	str	r2, [r3, #12]
8002207c:	e59f3028 	ldr	r3, [pc, #40]	; 800220ac <consoleinit+0x5c>
80022080:	e59f202c 	ldr	r2, [pc, #44]	; 800220b4 <consoleinit+0x64>
80022084:	e5832008 	str	r2, [r3, #8]
80022088:	e59f3010 	ldr	r3, [pc, #16]	; 800220a0 <consoleinit+0x50>
8002208c:	e3a02001 	mov	r2, #1
80022090:	e5832034 	str	r2, [r3, #52]	; 0x34
80022094:	e1a00000 	nop			; (mov r0, r0)
80022098:	e8bd8800 	pop	{fp, pc}
8002209c:	8002913c 	.word	0x8002913c
800220a0:	800ab894 	.word	0x800ab894
800220a4:	80029144 	.word	0x80029144
800220a8:	800ab8cc 	.word	0x800ab8cc
800220ac:	800abb0c 	.word	0x800abb0c
800220b0:	80021fc4 	.word	0x80021fc4
800220b4:	80021e60 	.word	0x80021e60

800220b8 <exec>:
800220b8:	e92d4810 	push	{r4, fp, lr}
800220bc:	e28db008 	add	fp, sp, #8
800220c0:	e24ddf49 	sub	sp, sp, #292	; 0x124
800220c4:	e50b0120 	str	r0, [fp, #-288]	; 0xfffffee0
800220c8:	e50b1124 	str	r1, [fp, #-292]	; 0xfffffedc
800220cc:	e51b0120 	ldr	r0, [fp, #-288]	; 0xfffffee0
800220d0:	eb000814 	bl	80024128 <namei>
800220d4:	e50b0010 	str	r0, [fp, #-16]
800220d8:	e51b3010 	ldr	r3, [fp, #-16]
800220dc:	e3530000 	cmp	r3, #0
800220e0:	1a000001 	bne	800220ec <exec+0x34>
800220e4:	e3e03000 	mvn	r3, #0
800220e8:	ea000120 	b	80022570 <exec+0x4b8>
800220ec:	e51b0010 	ldr	r0, [fp, #-16]
800220f0:	eb000439 	bl	800231dc <ilock>
800220f4:	e24b1068 	sub	r1, fp, #104	; 0x68
800220f8:	e3a03034 	mov	r3, #52	; 0x34
800220fc:	e3a02000 	mov	r2, #0
80022100:	e51b0010 	ldr	r0, [fp, #-16]
80022104:	eb0005e0 	bl	8002388c <readi>
80022108:	e1a03000 	mov	r3, r0
8002210c:	e3530033 	cmp	r3, #51	; 0x33
80022110:	9a0000f6 	bls	800224f0 <exec+0x438>
80022114:	e51b3068 	ldr	r3, [fp, #-104]	; 0xffffff98
80022118:	e59f245c 	ldr	r2, [pc, #1116]	; 8002257c <exec+0x4c4>
8002211c:	e1530002 	cmp	r3, r2
80022120:	1a0000f4 	bne	800224f8 <exec+0x440>
80022124:	e3a03000 	mov	r3, #0
80022128:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
8002212c:	eb0016db 	bl	80027ca0 <kpt_alloc>
80022130:	e50b0014 	str	r0, [fp, #-20]	; 0xffffffec
80022134:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80022138:	e3530000 	cmp	r3, #0
8002213c:	0a0000ef 	beq	80022500 <exec+0x448>
80022140:	e3a03000 	mov	r3, #0
80022144:	e50b302c 	str	r3, [fp, #-44]	; 0xffffffd4
80022148:	e3a03000 	mov	r3, #0
8002214c:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
80022150:	e51b304c 	ldr	r3, [fp, #-76]	; 0xffffffb4
80022154:	e50b3024 	str	r3, [fp, #-36]	; 0xffffffdc
80022158:	ea00002e 	b	80022218 <exec+0x160>
8002215c:	e51b2024 	ldr	r2, [fp, #-36]	; 0xffffffdc
80022160:	e24b1088 	sub	r1, fp, #136	; 0x88
80022164:	e3a03020 	mov	r3, #32
80022168:	e51b0010 	ldr	r0, [fp, #-16]
8002216c:	eb0005c6 	bl	8002388c <readi>
80022170:	e1a03000 	mov	r3, r0
80022174:	e3530020 	cmp	r3, #32
80022178:	1a0000e2 	bne	80022508 <exec+0x450>
8002217c:	e51b3088 	ldr	r3, [fp, #-136]	; 0xffffff78
80022180:	e3530001 	cmp	r3, #1
80022184:	1a00001c 	bne	800221fc <exec+0x144>
80022188:	e51b2074 	ldr	r2, [fp, #-116]	; 0xffffff8c
8002218c:	e51b3078 	ldr	r3, [fp, #-120]	; 0xffffff88
80022190:	e1520003 	cmp	r2, r3
80022194:	3a0000dd 	bcc	80022510 <exec+0x458>
80022198:	e51b2080 	ldr	r2, [fp, #-128]	; 0xffffff80
8002219c:	e51b3074 	ldr	r3, [fp, #-116]	; 0xffffff8c
800221a0:	e0823003 	add	r3, r2, r3
800221a4:	e1a02003 	mov	r2, r3
800221a8:	e51b102c 	ldr	r1, [fp, #-44]	; 0xffffffd4
800221ac:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
800221b0:	eb0017e6 	bl	80028150 <allocuvm>
800221b4:	e1a03000 	mov	r3, r0
800221b8:	e50b302c 	str	r3, [fp, #-44]	; 0xffffffd4
800221bc:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
800221c0:	e3530000 	cmp	r3, #0
800221c4:	0a0000d3 	beq	80022518 <exec+0x460>
800221c8:	e51b3080 	ldr	r3, [fp, #-128]	; 0xffffff80
800221cc:	e1a01003 	mov	r1, r3
800221d0:	e51b2084 	ldr	r2, [fp, #-132]	; 0xffffff7c
800221d4:	e51b3078 	ldr	r3, [fp, #-120]	; 0xffffff88
800221d8:	e58d3000 	str	r3, [sp]
800221dc:	e1a03002 	mov	r3, r2
800221e0:	e51b2010 	ldr	r2, [fp, #-16]
800221e4:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
800221e8:	eb00178c 	bl	80028020 <loaduvm>
800221ec:	e1a03000 	mov	r3, r0
800221f0:	e3530000 	cmp	r3, #0
800221f4:	ba0000c9 	blt	80022520 <exec+0x468>
800221f8:	ea000000 	b	80022200 <exec+0x148>
800221fc:	e1a00000 	nop			; (mov r0, r0)
80022200:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80022204:	e2833001 	add	r3, r3, #1
80022208:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
8002220c:	e51b3024 	ldr	r3, [fp, #-36]	; 0xffffffdc
80022210:	e2833020 	add	r3, r3, #32
80022214:	e50b3024 	str	r3, [fp, #-36]	; 0xffffffdc
80022218:	e15b33bc 	ldrh	r3, [fp, #-60]	; 0xffffffc4
8002221c:	e1a02003 	mov	r2, r3
80022220:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80022224:	e1530002 	cmp	r3, r2
80022228:	baffffcb 	blt	8002215c <exec+0xa4>
8002222c:	e51b0010 	ldr	r0, [fp, #-16]
80022230:	eb0004aa 	bl	800234e0 <iunlockput>
80022234:	e3a03000 	mov	r3, #0
80022238:	e50b3010 	str	r3, [fp, #-16]
8002223c:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
80022240:	e2833eff 	add	r3, r3, #4080	; 0xff0
80022244:	e283300f 	add	r3, r3, #15
80022248:	e3c33eff 	bic	r3, r3, #4080	; 0xff0
8002224c:	e3c3300f 	bic	r3, r3, #15
80022250:	e50b302c 	str	r3, [fp, #-44]	; 0xffffffd4
80022254:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
80022258:	e2833a02 	add	r3, r3, #8192	; 0x2000
8002225c:	e1a02003 	mov	r2, r3
80022260:	e51b102c 	ldr	r1, [fp, #-44]	; 0xffffffd4
80022264:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
80022268:	eb0017b8 	bl	80028150 <allocuvm>
8002226c:	e1a03000 	mov	r3, r0
80022270:	e50b302c 	str	r3, [fp, #-44]	; 0xffffffd4
80022274:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
80022278:	e3530000 	cmp	r3, #0
8002227c:	0a0000a9 	beq	80022528 <exec+0x470>
80022280:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
80022284:	e2433a02 	sub	r3, r3, #8192	; 0x2000
80022288:	e1a01003 	mov	r1, r3
8002228c:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
80022290:	eb001863 	bl	80028424 <clearpteu>
80022294:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
80022298:	e50b3030 	str	r3, [fp, #-48]	; 0xffffffd0
8002229c:	e3a03000 	mov	r3, #0
800222a0:	e50b3028 	str	r3, [fp, #-40]	; 0xffffffd8
800222a4:	ea00002e 	b	80022364 <exec+0x2ac>
800222a8:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
800222ac:	e353001f 	cmp	r3, #31
800222b0:	8a00009e 	bhi	80022530 <exec+0x478>
800222b4:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
800222b8:	e1a03103 	lsl	r3, r3, #2
800222bc:	e51b2124 	ldr	r2, [fp, #-292]	; 0xfffffedc
800222c0:	e0823003 	add	r3, r2, r3
800222c4:	e5933000 	ldr	r3, [r3]
800222c8:	e1a00003 	mov	r0, r3
800222cc:	ebfff884 	bl	800204e4 <strlen>
800222d0:	e1a03000 	mov	r3, r0
800222d4:	e1a02003 	mov	r2, r3
800222d8:	e51b3030 	ldr	r3, [fp, #-48]	; 0xffffffd0
800222dc:	e0433002 	sub	r3, r3, r2
800222e0:	e2433001 	sub	r3, r3, #1
800222e4:	e3c33003 	bic	r3, r3, #3
800222e8:	e50b3030 	str	r3, [fp, #-48]	; 0xffffffd0
800222ec:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
800222f0:	e1a03103 	lsl	r3, r3, #2
800222f4:	e51b2124 	ldr	r2, [fp, #-292]	; 0xfffffedc
800222f8:	e0823003 	add	r3, r2, r3
800222fc:	e5934000 	ldr	r4, [r3]
80022300:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80022304:	e1a03103 	lsl	r3, r3, #2
80022308:	e51b2124 	ldr	r2, [fp, #-292]	; 0xfffffedc
8002230c:	e0823003 	add	r3, r2, r3
80022310:	e5933000 	ldr	r3, [r3]
80022314:	e1a00003 	mov	r0, r3
80022318:	ebfff871 	bl	800204e4 <strlen>
8002231c:	e1a03000 	mov	r3, r0
80022320:	e2833001 	add	r3, r3, #1
80022324:	e1a02004 	mov	r2, r4
80022328:	e51b1030 	ldr	r1, [fp, #-48]	; 0xffffffd0
8002232c:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
80022330:	eb0018d1 	bl	8002867c <copyout>
80022334:	e1a03000 	mov	r3, r0
80022338:	e3530000 	cmp	r3, #0
8002233c:	ba00007d 	blt	80022538 <exec+0x480>
80022340:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80022344:	e1a03103 	lsl	r3, r3, #2
80022348:	e243300c 	sub	r3, r3, #12
8002234c:	e083300b 	add	r3, r3, fp
80022350:	e51b2030 	ldr	r2, [fp, #-48]	; 0xffffffd0
80022354:	e503210c 	str	r2, [r3, #-268]	; 0xfffffef4
80022358:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
8002235c:	e2833001 	add	r3, r3, #1
80022360:	e50b3028 	str	r3, [fp, #-40]	; 0xffffffd8
80022364:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80022368:	e1a03103 	lsl	r3, r3, #2
8002236c:	e51b2124 	ldr	r2, [fp, #-292]	; 0xfffffedc
80022370:	e0823003 	add	r3, r2, r3
80022374:	e5933000 	ldr	r3, [r3]
80022378:	e3530000 	cmp	r3, #0
8002237c:	1affffc9 	bne	800222a8 <exec+0x1f0>
80022380:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80022384:	e1a03103 	lsl	r3, r3, #2
80022388:	e243300c 	sub	r3, r3, #12
8002238c:	e083300b 	add	r3, r3, fp
80022390:	e3a02000 	mov	r2, #0
80022394:	e503210c 	str	r2, [r3, #-268]	; 0xfffffef4
80022398:	e59f31e0 	ldr	r3, [pc, #480]	; 80022580 <exec+0x4c8>
8002239c:	e5933000 	ldr	r3, [r3]
800223a0:	e5933018 	ldr	r3, [r3, #24]
800223a4:	e51b2028 	ldr	r2, [fp, #-40]	; 0xffffffd8
800223a8:	e5832010 	str	r2, [r3, #16]
800223ac:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
800223b0:	e2833001 	add	r3, r3, #1
800223b4:	e1a02103 	lsl	r2, r3, #2
800223b8:	e59f31c0 	ldr	r3, [pc, #448]	; 80022580 <exec+0x4c8>
800223bc:	e5933000 	ldr	r3, [r3]
800223c0:	e5933018 	ldr	r3, [r3, #24]
800223c4:	e51b1030 	ldr	r1, [fp, #-48]	; 0xffffffd0
800223c8:	e0412002 	sub	r2, r1, r2
800223cc:	e5832014 	str	r2, [r3, #20]
800223d0:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
800223d4:	e2833001 	add	r3, r3, #1
800223d8:	e1a03103 	lsl	r3, r3, #2
800223dc:	e51b2030 	ldr	r2, [fp, #-48]	; 0xffffffd0
800223e0:	e0423003 	sub	r3, r2, r3
800223e4:	e50b3030 	str	r3, [fp, #-48]	; 0xffffffd0
800223e8:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
800223ec:	e2833001 	add	r3, r3, #1
800223f0:	e1a03103 	lsl	r3, r3, #2
800223f4:	e24b2f46 	sub	r2, fp, #280	; 0x118
800223f8:	e51b1030 	ldr	r1, [fp, #-48]	; 0xffffffd0
800223fc:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
80022400:	eb00189d 	bl	8002867c <copyout>
80022404:	e1a03000 	mov	r3, r0
80022408:	e3530000 	cmp	r3, #0
8002240c:	ba00004b 	blt	80022540 <exec+0x488>
80022410:	e51b3120 	ldr	r3, [fp, #-288]	; 0xfffffee0
80022414:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
80022418:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
8002241c:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
80022420:	ea000009 	b	8002244c <exec+0x394>
80022424:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80022428:	e5d33000 	ldrb	r3, [r3]
8002242c:	e353002f 	cmp	r3, #47	; 0x2f
80022430:	1a000002 	bne	80022440 <exec+0x388>
80022434:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80022438:	e2833001 	add	r3, r3, #1
8002243c:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
80022440:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80022444:	e2833001 	add	r3, r3, #1
80022448:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
8002244c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80022450:	e5d33000 	ldrb	r3, [r3]
80022454:	e3530000 	cmp	r3, #0
80022458:	1afffff1 	bne	80022424 <exec+0x36c>
8002245c:	e59f311c 	ldr	r3, [pc, #284]	; 80022580 <exec+0x4c8>
80022460:	e5933000 	ldr	r3, [r3]
80022464:	e283306c 	add	r3, r3, #108	; 0x6c
80022468:	e3a02010 	mov	r2, #16
8002246c:	e51b101c 	ldr	r1, [fp, #-28]	; 0xffffffe4
80022470:	e1a00003 	mov	r0, r3
80022474:	ebfff7f4 	bl	8002044c <safestrcpy>
80022478:	e59f3100 	ldr	r3, [pc, #256]	; 80022580 <exec+0x4c8>
8002247c:	e5933000 	ldr	r3, [r3]
80022480:	e5933004 	ldr	r3, [r3, #4]
80022484:	e50b3034 	str	r3, [fp, #-52]	; 0xffffffcc
80022488:	e59f30f0 	ldr	r3, [pc, #240]	; 80022580 <exec+0x4c8>
8002248c:	e5933000 	ldr	r3, [r3]
80022490:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
80022494:	e5832004 	str	r2, [r3, #4]
80022498:	e59f30e0 	ldr	r3, [pc, #224]	; 80022580 <exec+0x4c8>
8002249c:	e5933000 	ldr	r3, [r3]
800224a0:	e51b202c 	ldr	r2, [fp, #-44]	; 0xffffffd4
800224a4:	e5832000 	str	r2, [r3]
800224a8:	e59f30d0 	ldr	r3, [pc, #208]	; 80022580 <exec+0x4c8>
800224ac:	e5933000 	ldr	r3, [r3]
800224b0:	e5933018 	ldr	r3, [r3, #24]
800224b4:	e51b2050 	ldr	r2, [fp, #-80]	; 0xffffffb0
800224b8:	e5832044 	str	r2, [r3, #68]	; 0x44
800224bc:	e59f30bc 	ldr	r3, [pc, #188]	; 80022580 <exec+0x4c8>
800224c0:	e5933000 	ldr	r3, [r3]
800224c4:	e5933018 	ldr	r3, [r3, #24]
800224c8:	e51b2030 	ldr	r2, [fp, #-48]	; 0xffffffd0
800224cc:	e5832000 	str	r2, [r3]
800224d0:	e59f30a8 	ldr	r3, [pc, #168]	; 80022580 <exec+0x4c8>
800224d4:	e5933000 	ldr	r3, [r3]
800224d8:	e1a00003 	mov	r0, r3
800224dc:	eb001696 	bl	80027f3c <switchuvm>
800224e0:	e51b0034 	ldr	r0, [fp, #-52]	; 0xffffffcc
800224e4:	eb00179e 	bl	80028364 <freevm>
800224e8:	e3a03000 	mov	r3, #0
800224ec:	ea00001f 	b	80022570 <exec+0x4b8>
800224f0:	e1a00000 	nop			; (mov r0, r0)
800224f4:	ea000012 	b	80022544 <exec+0x48c>
800224f8:	e1a00000 	nop			; (mov r0, r0)
800224fc:	ea000010 	b	80022544 <exec+0x48c>
80022500:	e1a00000 	nop			; (mov r0, r0)
80022504:	ea00000e 	b	80022544 <exec+0x48c>
80022508:	e1a00000 	nop			; (mov r0, r0)
8002250c:	ea00000c 	b	80022544 <exec+0x48c>
80022510:	e1a00000 	nop			; (mov r0, r0)
80022514:	ea00000a 	b	80022544 <exec+0x48c>
80022518:	e1a00000 	nop			; (mov r0, r0)
8002251c:	ea000008 	b	80022544 <exec+0x48c>
80022520:	e1a00000 	nop			; (mov r0, r0)
80022524:	ea000006 	b	80022544 <exec+0x48c>
80022528:	e1a00000 	nop			; (mov r0, r0)
8002252c:	ea000004 	b	80022544 <exec+0x48c>
80022530:	e1a00000 	nop			; (mov r0, r0)
80022534:	ea000002 	b	80022544 <exec+0x48c>
80022538:	e1a00000 	nop			; (mov r0, r0)
8002253c:	ea000000 	b	80022544 <exec+0x48c>
80022540:	e1a00000 	nop			; (mov r0, r0)
80022544:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80022548:	e3530000 	cmp	r3, #0
8002254c:	0a000001 	beq	80022558 <exec+0x4a0>
80022550:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
80022554:	eb001782 	bl	80028364 <freevm>
80022558:	e51b3010 	ldr	r3, [fp, #-16]
8002255c:	e3530000 	cmp	r3, #0
80022560:	0a000001 	beq	8002256c <exec+0x4b4>
80022564:	e51b0010 	ldr	r0, [fp, #-16]
80022568:	eb0003dc 	bl	800234e0 <iunlockput>
8002256c:	e3e03000 	mvn	r3, #0
80022570:	e1a00003 	mov	r0, r3
80022574:	e24bd008 	sub	sp, fp, #8
80022578:	e8bd8810 	pop	{r4, fp, pc}
8002257c:	464c457f 	.word	0x464c457f
80022580:	800af658 	.word	0x800af658

80022584 <fileinit>:
80022584:	e92d4800 	push	{fp, lr}
80022588:	e28db004 	add	fp, sp, #4
8002258c:	e59f100c 	ldr	r1, [pc, #12]	; 800225a0 <fileinit+0x1c>
80022590:	e59f000c 	ldr	r0, [pc, #12]	; 800225a4 <fileinit+0x20>
80022594:	eb000df0 	bl	80025d5c <initlock>
80022598:	e1a00000 	nop			; (mov r0, r0)
8002259c:	e8bd8800 	pop	{fp, pc}
800225a0:	8002914c 	.word	0x8002914c
800225a4:	800abb5c 	.word	0x800abb5c

800225a8 <filealloc>:
800225a8:	e92d4800 	push	{fp, lr}
800225ac:	e28db004 	add	fp, sp, #4
800225b0:	e24dd008 	sub	sp, sp, #8
800225b4:	e59f006c 	ldr	r0, [pc, #108]	; 80022628 <filealloc+0x80>
800225b8:	eb000df9 	bl	80025da4 <acquire>
800225bc:	e59f3068 	ldr	r3, [pc, #104]	; 8002262c <filealloc+0x84>
800225c0:	e50b3008 	str	r3, [fp, #-8]
800225c4:	ea00000d 	b	80022600 <filealloc+0x58>
800225c8:	e51b3008 	ldr	r3, [fp, #-8]
800225cc:	e5933004 	ldr	r3, [r3, #4]
800225d0:	e3530000 	cmp	r3, #0
800225d4:	1a000006 	bne	800225f4 <filealloc+0x4c>
800225d8:	e51b3008 	ldr	r3, [fp, #-8]
800225dc:	e3a02001 	mov	r2, #1
800225e0:	e5832004 	str	r2, [r3, #4]
800225e4:	e59f003c 	ldr	r0, [pc, #60]	; 80022628 <filealloc+0x80>
800225e8:	eb000df8 	bl	80025dd0 <release>
800225ec:	e51b3008 	ldr	r3, [fp, #-8]
800225f0:	ea000009 	b	8002261c <filealloc+0x74>
800225f4:	e51b3008 	ldr	r3, [fp, #-8]
800225f8:	e2833018 	add	r3, r3, #24
800225fc:	e50b3008 	str	r3, [fp, #-8]
80022600:	e59f2028 	ldr	r2, [pc, #40]	; 80022630 <filealloc+0x88>
80022604:	e51b3008 	ldr	r3, [fp, #-8]
80022608:	e1530002 	cmp	r3, r2
8002260c:	3affffed 	bcc	800225c8 <filealloc+0x20>
80022610:	e59f0010 	ldr	r0, [pc, #16]	; 80022628 <filealloc+0x80>
80022614:	eb000ded 	bl	80025dd0 <release>
80022618:	e3a03000 	mov	r3, #0
8002261c:	e1a00003 	mov	r0, r3
80022620:	e24bd004 	sub	sp, fp, #4
80022624:	e8bd8800 	pop	{fp, pc}
80022628:	800abb5c 	.word	0x800abb5c
8002262c:	800abb90 	.word	0x800abb90
80022630:	800ac4f0 	.word	0x800ac4f0

80022634 <filedup>:
80022634:	e92d4800 	push	{fp, lr}
80022638:	e28db004 	add	fp, sp, #4
8002263c:	e24dd008 	sub	sp, sp, #8
80022640:	e50b0008 	str	r0, [fp, #-8]
80022644:	e59f0044 	ldr	r0, [pc, #68]	; 80022690 <filedup+0x5c>
80022648:	eb000dd5 	bl	80025da4 <acquire>
8002264c:	e51b3008 	ldr	r3, [fp, #-8]
80022650:	e5933004 	ldr	r3, [r3, #4]
80022654:	e3530000 	cmp	r3, #0
80022658:	ca000001 	bgt	80022664 <filedup+0x30>
8002265c:	e59f0030 	ldr	r0, [pc, #48]	; 80022694 <filedup+0x60>
80022660:	ebfffd23 	bl	80021af4 <panic>
80022664:	e51b3008 	ldr	r3, [fp, #-8]
80022668:	e5933004 	ldr	r3, [r3, #4]
8002266c:	e2832001 	add	r2, r3, #1
80022670:	e51b3008 	ldr	r3, [fp, #-8]
80022674:	e5832004 	str	r2, [r3, #4]
80022678:	e59f0010 	ldr	r0, [pc, #16]	; 80022690 <filedup+0x5c>
8002267c:	eb000dd3 	bl	80025dd0 <release>
80022680:	e51b3008 	ldr	r3, [fp, #-8]
80022684:	e1a00003 	mov	r0, r3
80022688:	e24bd004 	sub	sp, fp, #4
8002268c:	e8bd8800 	pop	{fp, pc}
80022690:	800abb5c 	.word	0x800abb5c
80022694:	80029154 	.word	0x80029154

80022698 <fileclose>:
80022698:	e92d4800 	push	{fp, lr}
8002269c:	e28db004 	add	fp, sp, #4
800226a0:	e24dd020 	sub	sp, sp, #32
800226a4:	e50b0020 	str	r0, [fp, #-32]	; 0xffffffe0
800226a8:	e59f00d0 	ldr	r0, [pc, #208]	; 80022780 <fileclose+0xe8>
800226ac:	eb000dbc 	bl	80025da4 <acquire>
800226b0:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
800226b4:	e5933004 	ldr	r3, [r3, #4]
800226b8:	e3530000 	cmp	r3, #0
800226bc:	ca000001 	bgt	800226c8 <fileclose+0x30>
800226c0:	e59f00bc 	ldr	r0, [pc, #188]	; 80022784 <fileclose+0xec>
800226c4:	ebfffd0a 	bl	80021af4 <panic>
800226c8:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
800226cc:	e5933004 	ldr	r3, [r3, #4]
800226d0:	e2432001 	sub	r2, r3, #1
800226d4:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
800226d8:	e5832004 	str	r2, [r3, #4]
800226dc:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
800226e0:	e5933004 	ldr	r3, [r3, #4]
800226e4:	e3530000 	cmp	r3, #0
800226e8:	da000002 	ble	800226f8 <fileclose+0x60>
800226ec:	e59f008c 	ldr	r0, [pc, #140]	; 80022780 <fileclose+0xe8>
800226f0:	eb000db6 	bl	80025dd0 <release>
800226f4:	ea00001f 	b	80022778 <fileclose+0xe0>
800226f8:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
800226fc:	e24bc01c 	sub	ip, fp, #28
80022700:	e1a0e003 	mov	lr, r3
80022704:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
80022708:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
8002270c:	e89e0003 	ldm	lr, {r0, r1}
80022710:	e88c0003 	stm	ip, {r0, r1}
80022714:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80022718:	e3a02000 	mov	r2, #0
8002271c:	e5832004 	str	r2, [r3, #4]
80022720:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80022724:	e3a02000 	mov	r2, #0
80022728:	e5c32000 	strb	r2, [r3]
8002272c:	e59f004c 	ldr	r0, [pc, #76]	; 80022780 <fileclose+0xe8>
80022730:	eb000da6 	bl	80025dd0 <release>
80022734:	e55b301c 	ldrb	r3, [fp, #-28]	; 0xffffffe4
80022738:	e3530001 	cmp	r3, #1
8002273c:	1a000005 	bne	80022758 <fileclose+0xc0>
80022740:	e51b3010 	ldr	r3, [fp, #-16]
80022744:	e55b2013 	ldrb	r2, [fp, #-19]	; 0xffffffed
80022748:	e1a01002 	mov	r1, r2
8002274c:	e1a00003 	mov	r0, r3
80022750:	eb0008ee 	bl	80024b10 <pipeclose>
80022754:	ea000007 	b	80022778 <fileclose+0xe0>
80022758:	e55b301c 	ldrb	r3, [fp, #-28]	; 0xffffffe4
8002275c:	e3530002 	cmp	r3, #2
80022760:	1a000004 	bne	80022778 <fileclose+0xe0>
80022764:	eb000748 	bl	8002448c <begin_trans>
80022768:	e51b300c 	ldr	r3, [fp, #-12]
8002276c:	e1a00003 	mov	r0, r3
80022770:	eb00031f 	bl	800233f4 <iput>
80022774:	eb000758 	bl	800244dc <commit_trans>
80022778:	e24bd004 	sub	sp, fp, #4
8002277c:	e8bd8800 	pop	{fp, pc}
80022780:	800abb5c 	.word	0x800abb5c
80022784:	8002915c 	.word	0x8002915c

80022788 <filestat>:
80022788:	e92d4800 	push	{fp, lr}
8002278c:	e28db004 	add	fp, sp, #4
80022790:	e24dd008 	sub	sp, sp, #8
80022794:	e50b0008 	str	r0, [fp, #-8]
80022798:	e50b100c 	str	r1, [fp, #-12]
8002279c:	e51b3008 	ldr	r3, [fp, #-8]
800227a0:	e5d33000 	ldrb	r3, [r3]
800227a4:	e3530002 	cmp	r3, #2
800227a8:	1a00000e 	bne	800227e8 <filestat+0x60>
800227ac:	e51b3008 	ldr	r3, [fp, #-8]
800227b0:	e5933010 	ldr	r3, [r3, #16]
800227b4:	e1a00003 	mov	r0, r3
800227b8:	eb000287 	bl	800231dc <ilock>
800227bc:	e51b3008 	ldr	r3, [fp, #-8]
800227c0:	e5933010 	ldr	r3, [r3, #16]
800227c4:	e51b100c 	ldr	r1, [fp, #-12]
800227c8:	e1a00003 	mov	r0, r3
800227cc:	eb000410 	bl	80023814 <stati>
800227d0:	e51b3008 	ldr	r3, [fp, #-8]
800227d4:	e5933010 	ldr	r3, [r3, #16]
800227d8:	e1a00003 	mov	r0, r3
800227dc:	eb0002e2 	bl	8002336c <iunlock>
800227e0:	e3a03000 	mov	r3, #0
800227e4:	ea000000 	b	800227ec <filestat+0x64>
800227e8:	e3e03000 	mvn	r3, #0
800227ec:	e1a00003 	mov	r0, r3
800227f0:	e24bd004 	sub	sp, fp, #4
800227f4:	e8bd8800 	pop	{fp, pc}

800227f8 <fileread>:
800227f8:	e92d4800 	push	{fp, lr}
800227fc:	e28db004 	add	fp, sp, #4
80022800:	e24dd018 	sub	sp, sp, #24
80022804:	e50b0010 	str	r0, [fp, #-16]
80022808:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
8002280c:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
80022810:	e51b3010 	ldr	r3, [fp, #-16]
80022814:	e5d33008 	ldrb	r3, [r3, #8]
80022818:	e3530000 	cmp	r3, #0
8002281c:	1a000001 	bne	80022828 <fileread+0x30>
80022820:	e3e03000 	mvn	r3, #0
80022824:	ea00002c 	b	800228dc <fileread+0xe4>
80022828:	e51b3010 	ldr	r3, [fp, #-16]
8002282c:	e5d33000 	ldrb	r3, [r3]
80022830:	e3530001 	cmp	r3, #1
80022834:	1a000007 	bne	80022858 <fileread+0x60>
80022838:	e51b3010 	ldr	r3, [fp, #-16]
8002283c:	e593300c 	ldr	r3, [r3, #12]
80022840:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
80022844:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
80022848:	e1a00003 	mov	r0, r3
8002284c:	eb000929 	bl	80024cf8 <piperead>
80022850:	e1a03000 	mov	r3, r0
80022854:	ea000020 	b	800228dc <fileread+0xe4>
80022858:	e51b3010 	ldr	r3, [fp, #-16]
8002285c:	e5d33000 	ldrb	r3, [r3]
80022860:	e3530002 	cmp	r3, #2
80022864:	1a00001a 	bne	800228d4 <fileread+0xdc>
80022868:	e51b3010 	ldr	r3, [fp, #-16]
8002286c:	e5933010 	ldr	r3, [r3, #16]
80022870:	e1a00003 	mov	r0, r3
80022874:	eb000258 	bl	800231dc <ilock>
80022878:	e51b3010 	ldr	r3, [fp, #-16]
8002287c:	e5930010 	ldr	r0, [r3, #16]
80022880:	e51b3010 	ldr	r3, [fp, #-16]
80022884:	e5932014 	ldr	r2, [r3, #20]
80022888:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
8002288c:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
80022890:	eb0003fd 	bl	8002388c <readi>
80022894:	e50b0008 	str	r0, [fp, #-8]
80022898:	e51b3008 	ldr	r3, [fp, #-8]
8002289c:	e3530000 	cmp	r3, #0
800228a0:	da000005 	ble	800228bc <fileread+0xc4>
800228a4:	e51b3010 	ldr	r3, [fp, #-16]
800228a8:	e5932014 	ldr	r2, [r3, #20]
800228ac:	e51b3008 	ldr	r3, [fp, #-8]
800228b0:	e0822003 	add	r2, r2, r3
800228b4:	e51b3010 	ldr	r3, [fp, #-16]
800228b8:	e5832014 	str	r2, [r3, #20]
800228bc:	e51b3010 	ldr	r3, [fp, #-16]
800228c0:	e5933010 	ldr	r3, [r3, #16]
800228c4:	e1a00003 	mov	r0, r3
800228c8:	eb0002a7 	bl	8002336c <iunlock>
800228cc:	e51b3008 	ldr	r3, [fp, #-8]
800228d0:	ea000001 	b	800228dc <fileread+0xe4>
800228d4:	e59f000c 	ldr	r0, [pc, #12]	; 800228e8 <fileread+0xf0>
800228d8:	ebfffc85 	bl	80021af4 <panic>
800228dc:	e1a00003 	mov	r0, r3
800228e0:	e24bd004 	sub	sp, fp, #4
800228e4:	e8bd8800 	pop	{fp, pc}
800228e8:	80029168 	.word	0x80029168

800228ec <filewrite>:
800228ec:	e92d4800 	push	{fp, lr}
800228f0:	e28db004 	add	fp, sp, #4
800228f4:	e24dd020 	sub	sp, sp, #32
800228f8:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
800228fc:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
80022900:	e50b2020 	str	r2, [fp, #-32]	; 0xffffffe0
80022904:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80022908:	e5d33009 	ldrb	r3, [r3, #9]
8002290c:	e3530000 	cmp	r3, #0
80022910:	1a000001 	bne	8002291c <filewrite+0x30>
80022914:	e3e03000 	mvn	r3, #0
80022918:	ea000058 	b	80022a80 <filewrite+0x194>
8002291c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80022920:	e5d33000 	ldrb	r3, [r3]
80022924:	e3530001 	cmp	r3, #1
80022928:	1a000007 	bne	8002294c <filewrite+0x60>
8002292c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80022930:	e593300c 	ldr	r3, [r3, #12]
80022934:	e51b2020 	ldr	r2, [fp, #-32]	; 0xffffffe0
80022938:	e51b101c 	ldr	r1, [fp, #-28]	; 0xffffffe4
8002293c:	e1a00003 	mov	r0, r3
80022940:	eb0008a5 	bl	80024bdc <pipewrite>
80022944:	e1a03000 	mov	r3, r0
80022948:	ea00004c 	b	80022a80 <filewrite+0x194>
8002294c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80022950:	e5d33000 	ldrb	r3, [r3]
80022954:	e3530002 	cmp	r3, #2
80022958:	1a000046 	bne	80022a78 <filewrite+0x18c>
8002295c:	e3a03c06 	mov	r3, #1536	; 0x600
80022960:	e50b3010 	str	r3, [fp, #-16]
80022964:	e3a03000 	mov	r3, #0
80022968:	e50b3008 	str	r3, [fp, #-8]
8002296c:	ea000033 	b	80022a40 <filewrite+0x154>
80022970:	e51b2020 	ldr	r2, [fp, #-32]	; 0xffffffe0
80022974:	e51b3008 	ldr	r3, [fp, #-8]
80022978:	e0423003 	sub	r3, r2, r3
8002297c:	e50b300c 	str	r3, [fp, #-12]
80022980:	e51b200c 	ldr	r2, [fp, #-12]
80022984:	e51b3010 	ldr	r3, [fp, #-16]
80022988:	e1520003 	cmp	r2, r3
8002298c:	da000001 	ble	80022998 <filewrite+0xac>
80022990:	e51b3010 	ldr	r3, [fp, #-16]
80022994:	e50b300c 	str	r3, [fp, #-12]
80022998:	eb0006bb 	bl	8002448c <begin_trans>
8002299c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800229a0:	e5933010 	ldr	r3, [r3, #16]
800229a4:	e1a00003 	mov	r0, r3
800229a8:	eb00020b 	bl	800231dc <ilock>
800229ac:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800229b0:	e5930010 	ldr	r0, [r3, #16]
800229b4:	e51b3008 	ldr	r3, [fp, #-8]
800229b8:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
800229bc:	e0821003 	add	r1, r2, r3
800229c0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800229c4:	e5932014 	ldr	r2, [r3, #20]
800229c8:	e51b300c 	ldr	r3, [fp, #-12]
800229cc:	eb000429 	bl	80023a78 <writei>
800229d0:	e50b0014 	str	r0, [fp, #-20]	; 0xffffffec
800229d4:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
800229d8:	e3530000 	cmp	r3, #0
800229dc:	da000005 	ble	800229f8 <filewrite+0x10c>
800229e0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800229e4:	e5932014 	ldr	r2, [r3, #20]
800229e8:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
800229ec:	e0822003 	add	r2, r2, r3
800229f0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800229f4:	e5832014 	str	r2, [r3, #20]
800229f8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800229fc:	e5933010 	ldr	r3, [r3, #16]
80022a00:	e1a00003 	mov	r0, r3
80022a04:	eb000258 	bl	8002336c <iunlock>
80022a08:	eb0006b3 	bl	800244dc <commit_trans>
80022a0c:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80022a10:	e3530000 	cmp	r3, #0
80022a14:	ba00000e 	blt	80022a54 <filewrite+0x168>
80022a18:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
80022a1c:	e51b300c 	ldr	r3, [fp, #-12]
80022a20:	e1520003 	cmp	r2, r3
80022a24:	0a000001 	beq	80022a30 <filewrite+0x144>
80022a28:	e59f005c 	ldr	r0, [pc, #92]	; 80022a8c <filewrite+0x1a0>
80022a2c:	ebfffc30 	bl	80021af4 <panic>
80022a30:	e51b2008 	ldr	r2, [fp, #-8]
80022a34:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80022a38:	e0823003 	add	r3, r2, r3
80022a3c:	e50b3008 	str	r3, [fp, #-8]
80022a40:	e51b2008 	ldr	r2, [fp, #-8]
80022a44:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80022a48:	e1520003 	cmp	r2, r3
80022a4c:	baffffc7 	blt	80022970 <filewrite+0x84>
80022a50:	ea000000 	b	80022a58 <filewrite+0x16c>
80022a54:	e1a00000 	nop			; (mov r0, r0)
80022a58:	e51b2008 	ldr	r2, [fp, #-8]
80022a5c:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80022a60:	e1520003 	cmp	r2, r3
80022a64:	1a000001 	bne	80022a70 <filewrite+0x184>
80022a68:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80022a6c:	ea000003 	b	80022a80 <filewrite+0x194>
80022a70:	e3e03000 	mvn	r3, #0
80022a74:	ea000001 	b	80022a80 <filewrite+0x194>
80022a78:	e59f0010 	ldr	r0, [pc, #16]	; 80022a90 <filewrite+0x1a4>
80022a7c:	ebfffc1c 	bl	80021af4 <panic>
80022a80:	e1a00003 	mov	r0, r3
80022a84:	e24bd004 	sub	sp, fp, #4
80022a88:	e8bd8800 	pop	{fp, pc}
80022a8c:	80029174 	.word	0x80029174
80022a90:	80029184 	.word	0x80029184

80022a94 <readsb>:
80022a94:	e92d4800 	push	{fp, lr}
80022a98:	e28db004 	add	fp, sp, #4
80022a9c:	e24dd010 	sub	sp, sp, #16
80022aa0:	e50b0010 	str	r0, [fp, #-16]
80022aa4:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
80022aa8:	e51b3010 	ldr	r3, [fp, #-16]
80022aac:	e3a01001 	mov	r1, #1
80022ab0:	e1a00003 	mov	r0, r3
80022ab4:	ebfff814 	bl	80020b0c <bread>
80022ab8:	e50b0008 	str	r0, [fp, #-8]
80022abc:	e51b3008 	ldr	r3, [fp, #-8]
80022ac0:	e2833018 	add	r3, r3, #24
80022ac4:	e3a02010 	mov	r2, #16
80022ac8:	e1a01003 	mov	r1, r3
80022acc:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
80022ad0:	ebfff5bb 	bl	800201c4 <memmove>
80022ad4:	e51b0008 	ldr	r0, [fp, #-8]
80022ad8:	ebfff835 	bl	80020bb4 <brelse>
80022adc:	e1a00000 	nop			; (mov r0, r0)
80022ae0:	e24bd004 	sub	sp, fp, #4
80022ae4:	e8bd8800 	pop	{fp, pc}

80022ae8 <bzero>:
80022ae8:	e92d4800 	push	{fp, lr}
80022aec:	e28db004 	add	fp, sp, #4
80022af0:	e24dd010 	sub	sp, sp, #16
80022af4:	e50b0010 	str	r0, [fp, #-16]
80022af8:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
80022afc:	e51b3010 	ldr	r3, [fp, #-16]
80022b00:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
80022b04:	e1a01002 	mov	r1, r2
80022b08:	e1a00003 	mov	r0, r3
80022b0c:	ebfff7fe 	bl	80020b0c <bread>
80022b10:	e50b0008 	str	r0, [fp, #-8]
80022b14:	e51b3008 	ldr	r3, [fp, #-8]
80022b18:	e2833018 	add	r3, r3, #24
80022b1c:	e3a02c02 	mov	r2, #512	; 0x200
80022b20:	e3a01000 	mov	r1, #0
80022b24:	e1a00003 	mov	r0, r3
80022b28:	ebfff534 	bl	80020000 <memset>
80022b2c:	e51b0008 	ldr	r0, [fp, #-8]
80022b30:	eb000681 	bl	8002453c <log_write>
80022b34:	e51b0008 	ldr	r0, [fp, #-8]
80022b38:	ebfff81d 	bl	80020bb4 <brelse>
80022b3c:	e1a00000 	nop			; (mov r0, r0)
80022b40:	e24bd004 	sub	sp, fp, #4
80022b44:	e8bd8800 	pop	{fp, pc}

80022b48 <balloc>:
80022b48:	e92d4800 	push	{fp, lr}
80022b4c:	e28db004 	add	fp, sp, #4
80022b50:	e24dd028 	sub	sp, sp, #40	; 0x28
80022b54:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
80022b58:	e3a03000 	mov	r3, #0
80022b5c:	e50b3010 	str	r3, [fp, #-16]
80022b60:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80022b64:	e24b2024 	sub	r2, fp, #36	; 0x24
80022b68:	e1a01002 	mov	r1, r2
80022b6c:	e1a00003 	mov	r0, r3
80022b70:	ebffffc7 	bl	80022a94 <readsb>
80022b74:	e3a03000 	mov	r3, #0
80022b78:	e50b3008 	str	r3, [fp, #-8]
80022b7c:	ea00005c 	b	80022cf4 <balloc+0x1ac>
80022b80:	e51b3008 	ldr	r3, [fp, #-8]
80022b84:	e2832eff 	add	r2, r3, #4080	; 0xff0
80022b88:	e282200f 	add	r2, r2, #15
80022b8c:	e3530000 	cmp	r3, #0
80022b90:	b1a03002 	movlt	r3, r2
80022b94:	a1a03003 	movge	r3, r3
80022b98:	e1a03643 	asr	r3, r3, #12
80022b9c:	e1a02003 	mov	r2, r3
80022ba0:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
80022ba4:	e1a031a3 	lsr	r3, r3, #3
80022ba8:	e0823003 	add	r3, r2, r3
80022bac:	e2833003 	add	r3, r3, #3
80022bb0:	e1a01003 	mov	r1, r3
80022bb4:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
80022bb8:	ebfff7d3 	bl	80020b0c <bread>
80022bbc:	e50b0010 	str	r0, [fp, #-16]
80022bc0:	e3a03000 	mov	r3, #0
80022bc4:	e50b300c 	str	r3, [fp, #-12]
80022bc8:	ea00003a 	b	80022cb8 <balloc+0x170>
80022bcc:	e51b300c 	ldr	r3, [fp, #-12]
80022bd0:	e2732000 	rsbs	r2, r3, #0
80022bd4:	e2033007 	and	r3, r3, #7
80022bd8:	e2022007 	and	r2, r2, #7
80022bdc:	52623000 	rsbpl	r3, r2, #0
80022be0:	e3a02001 	mov	r2, #1
80022be4:	e1a03312 	lsl	r3, r2, r3
80022be8:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
80022bec:	e51b300c 	ldr	r3, [fp, #-12]
80022bf0:	e2832007 	add	r2, r3, #7
80022bf4:	e3530000 	cmp	r3, #0
80022bf8:	b1a03002 	movlt	r3, r2
80022bfc:	a1a03003 	movge	r3, r3
80022c00:	e1a031c3 	asr	r3, r3, #3
80022c04:	e1a02003 	mov	r2, r3
80022c08:	e51b3010 	ldr	r3, [fp, #-16]
80022c0c:	e0833002 	add	r3, r3, r2
80022c10:	e5d33018 	ldrb	r3, [r3, #24]
80022c14:	e1a02003 	mov	r2, r3
80022c18:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80022c1c:	e0033002 	and	r3, r3, r2
80022c20:	e3530000 	cmp	r3, #0
80022c24:	1a000020 	bne	80022cac <balloc+0x164>
80022c28:	e51b300c 	ldr	r3, [fp, #-12]
80022c2c:	e2832007 	add	r2, r3, #7
80022c30:	e3530000 	cmp	r3, #0
80022c34:	b1a03002 	movlt	r3, r2
80022c38:	a1a03003 	movge	r3, r3
80022c3c:	e1a031c3 	asr	r3, r3, #3
80022c40:	e51b2010 	ldr	r2, [fp, #-16]
80022c44:	e0822003 	add	r2, r2, r3
80022c48:	e5d22018 	ldrb	r2, [r2, #24]
80022c4c:	e6af1072 	sxtb	r1, r2
80022c50:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
80022c54:	e6af2072 	sxtb	r2, r2
80022c58:	e1812002 	orr	r2, r1, r2
80022c5c:	e6af2072 	sxtb	r2, r2
80022c60:	e6ef1072 	uxtb	r1, r2
80022c64:	e51b2010 	ldr	r2, [fp, #-16]
80022c68:	e0823003 	add	r3, r2, r3
80022c6c:	e1a02001 	mov	r2, r1
80022c70:	e5c32018 	strb	r2, [r3, #24]
80022c74:	e51b0010 	ldr	r0, [fp, #-16]
80022c78:	eb00062f 	bl	8002453c <log_write>
80022c7c:	e51b0010 	ldr	r0, [fp, #-16]
80022c80:	ebfff7cb 	bl	80020bb4 <brelse>
80022c84:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
80022c88:	e51b2008 	ldr	r2, [fp, #-8]
80022c8c:	e51b300c 	ldr	r3, [fp, #-12]
80022c90:	e0823003 	add	r3, r2, r3
80022c94:	e1a01003 	mov	r1, r3
80022c98:	ebffff92 	bl	80022ae8 <bzero>
80022c9c:	e51b2008 	ldr	r2, [fp, #-8]
80022ca0:	e51b300c 	ldr	r3, [fp, #-12]
80022ca4:	e0823003 	add	r3, r2, r3
80022ca8:	ea000017 	b	80022d0c <balloc+0x1c4>
80022cac:	e51b300c 	ldr	r3, [fp, #-12]
80022cb0:	e2833001 	add	r3, r3, #1
80022cb4:	e50b300c 	str	r3, [fp, #-12]
80022cb8:	e51b300c 	ldr	r3, [fp, #-12]
80022cbc:	e3530a01 	cmp	r3, #4096	; 0x1000
80022cc0:	aa000006 	bge	80022ce0 <balloc+0x198>
80022cc4:	e51b2008 	ldr	r2, [fp, #-8]
80022cc8:	e51b300c 	ldr	r3, [fp, #-12]
80022ccc:	e0823003 	add	r3, r2, r3
80022cd0:	e1a02003 	mov	r2, r3
80022cd4:	e51b3024 	ldr	r3, [fp, #-36]	; 0xffffffdc
80022cd8:	e1520003 	cmp	r2, r3
80022cdc:	3affffba 	bcc	80022bcc <balloc+0x84>
80022ce0:	e51b0010 	ldr	r0, [fp, #-16]
80022ce4:	ebfff7b2 	bl	80020bb4 <brelse>
80022ce8:	e51b3008 	ldr	r3, [fp, #-8]
80022cec:	e2833a01 	add	r3, r3, #4096	; 0x1000
80022cf0:	e50b3008 	str	r3, [fp, #-8]
80022cf4:	e51b2024 	ldr	r2, [fp, #-36]	; 0xffffffdc
80022cf8:	e51b3008 	ldr	r3, [fp, #-8]
80022cfc:	e1520003 	cmp	r2, r3
80022d00:	8affff9e 	bhi	80022b80 <balloc+0x38>
80022d04:	e59f000c 	ldr	r0, [pc, #12]	; 80022d18 <balloc+0x1d0>
80022d08:	ebfffb79 	bl	80021af4 <panic>
80022d0c:	e1a00003 	mov	r0, r3
80022d10:	e24bd004 	sub	sp, fp, #4
80022d14:	e8bd8800 	pop	{fp, pc}
80022d18:	80029190 	.word	0x80029190

80022d1c <bfree>:
80022d1c:	e92d4800 	push	{fp, lr}
80022d20:	e28db004 	add	fp, sp, #4
80022d24:	e24dd028 	sub	sp, sp, #40	; 0x28
80022d28:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
80022d2c:	e50b102c 	str	r1, [fp, #-44]	; 0xffffffd4
80022d30:	e24b3020 	sub	r3, fp, #32
80022d34:	e1a01003 	mov	r1, r3
80022d38:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
80022d3c:	ebffff54 	bl	80022a94 <readsb>
80022d40:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
80022d44:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
80022d48:	e1a02623 	lsr	r2, r3, #12
80022d4c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80022d50:	e1a031a3 	lsr	r3, r3, #3
80022d54:	e0823003 	add	r3, r2, r3
80022d58:	e2833003 	add	r3, r3, #3
80022d5c:	e1a01003 	mov	r1, r3
80022d60:	ebfff769 	bl	80020b0c <bread>
80022d64:	e50b0008 	str	r0, [fp, #-8]
80022d68:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
80022d6c:	e1a03a03 	lsl	r3, r3, #20
80022d70:	e1a03a23 	lsr	r3, r3, #20
80022d74:	e50b300c 	str	r3, [fp, #-12]
80022d78:	e51b300c 	ldr	r3, [fp, #-12]
80022d7c:	e2732000 	rsbs	r2, r3, #0
80022d80:	e2033007 	and	r3, r3, #7
80022d84:	e2022007 	and	r2, r2, #7
80022d88:	52623000 	rsbpl	r3, r2, #0
80022d8c:	e3a02001 	mov	r2, #1
80022d90:	e1a03312 	lsl	r3, r2, r3
80022d94:	e50b3010 	str	r3, [fp, #-16]
80022d98:	e51b300c 	ldr	r3, [fp, #-12]
80022d9c:	e2832007 	add	r2, r3, #7
80022da0:	e3530000 	cmp	r3, #0
80022da4:	b1a03002 	movlt	r3, r2
80022da8:	a1a03003 	movge	r3, r3
80022dac:	e1a031c3 	asr	r3, r3, #3
80022db0:	e1a02003 	mov	r2, r3
80022db4:	e51b3008 	ldr	r3, [fp, #-8]
80022db8:	e0833002 	add	r3, r3, r2
80022dbc:	e5d33018 	ldrb	r3, [r3, #24]
80022dc0:	e1a02003 	mov	r2, r3
80022dc4:	e51b3010 	ldr	r3, [fp, #-16]
80022dc8:	e0033002 	and	r3, r3, r2
80022dcc:	e3530000 	cmp	r3, #0
80022dd0:	1a000001 	bne	80022ddc <bfree+0xc0>
80022dd4:	e59f0070 	ldr	r0, [pc, #112]	; 80022e4c <bfree+0x130>
80022dd8:	ebfffb45 	bl	80021af4 <panic>
80022ddc:	e51b300c 	ldr	r3, [fp, #-12]
80022de0:	e2832007 	add	r2, r3, #7
80022de4:	e3530000 	cmp	r3, #0
80022de8:	b1a03002 	movlt	r3, r2
80022dec:	a1a03003 	movge	r3, r3
80022df0:	e1a031c3 	asr	r3, r3, #3
80022df4:	e51b2008 	ldr	r2, [fp, #-8]
80022df8:	e0822003 	add	r2, r2, r3
80022dfc:	e5d22018 	ldrb	r2, [r2, #24]
80022e00:	e6af1072 	sxtb	r1, r2
80022e04:	e51b2010 	ldr	r2, [fp, #-16]
80022e08:	e6af2072 	sxtb	r2, r2
80022e0c:	e1e02002 	mvn	r2, r2
80022e10:	e6af2072 	sxtb	r2, r2
80022e14:	e0022001 	and	r2, r2, r1
80022e18:	e6af2072 	sxtb	r2, r2
80022e1c:	e6ef1072 	uxtb	r1, r2
80022e20:	e51b2008 	ldr	r2, [fp, #-8]
80022e24:	e0823003 	add	r3, r2, r3
80022e28:	e1a02001 	mov	r2, r1
80022e2c:	e5c32018 	strb	r2, [r3, #24]
80022e30:	e51b0008 	ldr	r0, [fp, #-8]
80022e34:	eb0005c0 	bl	8002453c <log_write>
80022e38:	e51b0008 	ldr	r0, [fp, #-8]
80022e3c:	ebfff75c 	bl	80020bb4 <brelse>
80022e40:	e1a00000 	nop			; (mov r0, r0)
80022e44:	e24bd004 	sub	sp, fp, #4
80022e48:	e8bd8800 	pop	{fp, pc}
80022e4c:	800291a8 	.word	0x800291a8

80022e50 <iinit>:
80022e50:	e92d4800 	push	{fp, lr}
80022e54:	e28db004 	add	fp, sp, #4
80022e58:	e59f100c 	ldr	r1, [pc, #12]	; 80022e6c <iinit+0x1c>
80022e5c:	e59f000c 	ldr	r0, [pc, #12]	; 80022e70 <iinit+0x20>
80022e60:	eb000bbd 	bl	80025d5c <initlock>
80022e64:	e1a00000 	nop			; (mov r0, r0)
80022e68:	e8bd8800 	pop	{fp, pc}
80022e6c:	800291bc 	.word	0x800291bc
80022e70:	800ac4f0 	.word	0x800ac4f0

80022e74 <ialloc>:
80022e74:	e92d4800 	push	{fp, lr}
80022e78:	e28db004 	add	fp, sp, #4
80022e7c:	e24dd028 	sub	sp, sp, #40	; 0x28
80022e80:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
80022e84:	e1a03001 	mov	r3, r1
80022e88:	e14b32ba 	strh	r3, [fp, #-42]	; 0xffffffd6
80022e8c:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80022e90:	e24b2020 	sub	r2, fp, #32
80022e94:	e1a01002 	mov	r1, r2
80022e98:	e1a00003 	mov	r0, r3
80022e9c:	ebfffefc 	bl	80022a94 <readsb>
80022ea0:	e3a03001 	mov	r3, #1
80022ea4:	e50b3008 	str	r3, [fp, #-8]
80022ea8:	ea000027 	b	80022f4c <ialloc+0xd8>
80022eac:	e51b3008 	ldr	r3, [fp, #-8]
80022eb0:	e1a031a3 	lsr	r3, r3, #3
80022eb4:	e2833002 	add	r3, r3, #2
80022eb8:	e1a01003 	mov	r1, r3
80022ebc:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
80022ec0:	ebfff711 	bl	80020b0c <bread>
80022ec4:	e50b000c 	str	r0, [fp, #-12]
80022ec8:	e51b300c 	ldr	r3, [fp, #-12]
80022ecc:	e2832018 	add	r2, r3, #24
80022ed0:	e51b3008 	ldr	r3, [fp, #-8]
80022ed4:	e2033007 	and	r3, r3, #7
80022ed8:	e1a03303 	lsl	r3, r3, #6
80022edc:	e0823003 	add	r3, r2, r3
80022ee0:	e50b3010 	str	r3, [fp, #-16]
80022ee4:	e51b3010 	ldr	r3, [fp, #-16]
80022ee8:	e1d330f0 	ldrsh	r3, [r3]
80022eec:	e3530000 	cmp	r3, #0
80022ef0:	1a000010 	bne	80022f38 <ialloc+0xc4>
80022ef4:	e3a02040 	mov	r2, #64	; 0x40
80022ef8:	e3a01000 	mov	r1, #0
80022efc:	e51b0010 	ldr	r0, [fp, #-16]
80022f00:	ebfff43e 	bl	80020000 <memset>
80022f04:	e51b3010 	ldr	r3, [fp, #-16]
80022f08:	e15b22ba 	ldrh	r2, [fp, #-42]	; 0xffffffd6
80022f0c:	e1c320b0 	strh	r2, [r3]
80022f10:	e51b000c 	ldr	r0, [fp, #-12]
80022f14:	eb000588 	bl	8002453c <log_write>
80022f18:	e51b000c 	ldr	r0, [fp, #-12]
80022f1c:	ebfff724 	bl	80020bb4 <brelse>
80022f20:	e51b3008 	ldr	r3, [fp, #-8]
80022f24:	e1a01003 	mov	r1, r3
80022f28:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
80022f2c:	eb000048 	bl	80023054 <iget>
80022f30:	e1a03000 	mov	r3, r0
80022f34:	ea00000a 	b	80022f64 <ialloc+0xf0>
80022f38:	e51b000c 	ldr	r0, [fp, #-12]
80022f3c:	ebfff71c 	bl	80020bb4 <brelse>
80022f40:	e51b3008 	ldr	r3, [fp, #-8]
80022f44:	e2833001 	add	r3, r3, #1
80022f48:	e50b3008 	str	r3, [fp, #-8]
80022f4c:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
80022f50:	e51b3008 	ldr	r3, [fp, #-8]
80022f54:	e1520003 	cmp	r2, r3
80022f58:	8affffd3 	bhi	80022eac <ialloc+0x38>
80022f5c:	e59f000c 	ldr	r0, [pc, #12]	; 80022f70 <ialloc+0xfc>
80022f60:	ebfffae3 	bl	80021af4 <panic>
80022f64:	e1a00003 	mov	r0, r3
80022f68:	e24bd004 	sub	sp, fp, #4
80022f6c:	e8bd8800 	pop	{fp, pc}
80022f70:	800291c4 	.word	0x800291c4

80022f74 <iupdate>:
80022f74:	e92d4800 	push	{fp, lr}
80022f78:	e28db004 	add	fp, sp, #4
80022f7c:	e24dd010 	sub	sp, sp, #16
80022f80:	e50b0010 	str	r0, [fp, #-16]
80022f84:	e51b3010 	ldr	r3, [fp, #-16]
80022f88:	e5932000 	ldr	r2, [r3]
80022f8c:	e51b3010 	ldr	r3, [fp, #-16]
80022f90:	e5933004 	ldr	r3, [r3, #4]
80022f94:	e1a031a3 	lsr	r3, r3, #3
80022f98:	e2833002 	add	r3, r3, #2
80022f9c:	e1a01003 	mov	r1, r3
80022fa0:	e1a00002 	mov	r0, r2
80022fa4:	ebfff6d8 	bl	80020b0c <bread>
80022fa8:	e50b0008 	str	r0, [fp, #-8]
80022fac:	e51b3008 	ldr	r3, [fp, #-8]
80022fb0:	e2832018 	add	r2, r3, #24
80022fb4:	e51b3010 	ldr	r3, [fp, #-16]
80022fb8:	e5933004 	ldr	r3, [r3, #4]
80022fbc:	e2033007 	and	r3, r3, #7
80022fc0:	e1a03303 	lsl	r3, r3, #6
80022fc4:	e0823003 	add	r3, r2, r3
80022fc8:	e50b300c 	str	r3, [fp, #-12]
80022fcc:	e51b3010 	ldr	r3, [fp, #-16]
80022fd0:	e1d321f0 	ldrsh	r2, [r3, #16]
80022fd4:	e51b300c 	ldr	r3, [fp, #-12]
80022fd8:	e1c320b0 	strh	r2, [r3]
80022fdc:	e51b3010 	ldr	r3, [fp, #-16]
80022fe0:	e1d321f2 	ldrsh	r2, [r3, #18]
80022fe4:	e51b300c 	ldr	r3, [fp, #-12]
80022fe8:	e1c320b2 	strh	r2, [r3, #2]
80022fec:	e51b3010 	ldr	r3, [fp, #-16]
80022ff0:	e1d321f4 	ldrsh	r2, [r3, #20]
80022ff4:	e51b300c 	ldr	r3, [fp, #-12]
80022ff8:	e1c320b4 	strh	r2, [r3, #4]
80022ffc:	e51b3010 	ldr	r3, [fp, #-16]
80023000:	e1d321f6 	ldrsh	r2, [r3, #22]
80023004:	e51b300c 	ldr	r3, [fp, #-12]
80023008:	e1c320b6 	strh	r2, [r3, #6]
8002300c:	e51b3010 	ldr	r3, [fp, #-16]
80023010:	e5932018 	ldr	r2, [r3, #24]
80023014:	e51b300c 	ldr	r3, [fp, #-12]
80023018:	e5832008 	str	r2, [r3, #8]
8002301c:	e51b300c 	ldr	r3, [fp, #-12]
80023020:	e283000c 	add	r0, r3, #12
80023024:	e51b3010 	ldr	r3, [fp, #-16]
80023028:	e283301c 	add	r3, r3, #28
8002302c:	e3a02034 	mov	r2, #52	; 0x34
80023030:	e1a01003 	mov	r1, r3
80023034:	ebfff462 	bl	800201c4 <memmove>
80023038:	e51b0008 	ldr	r0, [fp, #-8]
8002303c:	eb00053e 	bl	8002453c <log_write>
80023040:	e51b0008 	ldr	r0, [fp, #-8]
80023044:	ebfff6da 	bl	80020bb4 <brelse>
80023048:	e1a00000 	nop			; (mov r0, r0)
8002304c:	e24bd004 	sub	sp, fp, #4
80023050:	e8bd8800 	pop	{fp, pc}

80023054 <iget>:
80023054:	e92d4800 	push	{fp, lr}
80023058:	e28db004 	add	fp, sp, #4
8002305c:	e24dd010 	sub	sp, sp, #16
80023060:	e50b0010 	str	r0, [fp, #-16]
80023064:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
80023068:	e59f0114 	ldr	r0, [pc, #276]	; 80023184 <iget+0x130>
8002306c:	eb000b4c 	bl	80025da4 <acquire>
80023070:	e3a03000 	mov	r3, #0
80023074:	e50b300c 	str	r3, [fp, #-12]
80023078:	e59f3108 	ldr	r3, [pc, #264]	; 80023188 <iget+0x134>
8002307c:	e50b3008 	str	r3, [fp, #-8]
80023080:	ea000022 	b	80023110 <iget+0xbc>
80023084:	e51b3008 	ldr	r3, [fp, #-8]
80023088:	e5933008 	ldr	r3, [r3, #8]
8002308c:	e3530000 	cmp	r3, #0
80023090:	da000012 	ble	800230e0 <iget+0x8c>
80023094:	e51b3008 	ldr	r3, [fp, #-8]
80023098:	e5933000 	ldr	r3, [r3]
8002309c:	e51b2010 	ldr	r2, [fp, #-16]
800230a0:	e1520003 	cmp	r2, r3
800230a4:	1a00000d 	bne	800230e0 <iget+0x8c>
800230a8:	e51b3008 	ldr	r3, [fp, #-8]
800230ac:	e5933004 	ldr	r3, [r3, #4]
800230b0:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
800230b4:	e1520003 	cmp	r2, r3
800230b8:	1a000008 	bne	800230e0 <iget+0x8c>
800230bc:	e51b3008 	ldr	r3, [fp, #-8]
800230c0:	e5933008 	ldr	r3, [r3, #8]
800230c4:	e2832001 	add	r2, r3, #1
800230c8:	e51b3008 	ldr	r3, [fp, #-8]
800230cc:	e5832008 	str	r2, [r3, #8]
800230d0:	e59f00ac 	ldr	r0, [pc, #172]	; 80023184 <iget+0x130>
800230d4:	eb000b3d 	bl	80025dd0 <release>
800230d8:	e51b3008 	ldr	r3, [fp, #-8]
800230dc:	ea000025 	b	80023178 <iget+0x124>
800230e0:	e51b300c 	ldr	r3, [fp, #-12]
800230e4:	e3530000 	cmp	r3, #0
800230e8:	1a000005 	bne	80023104 <iget+0xb0>
800230ec:	e51b3008 	ldr	r3, [fp, #-8]
800230f0:	e5933008 	ldr	r3, [r3, #8]
800230f4:	e3530000 	cmp	r3, #0
800230f8:	1a000001 	bne	80023104 <iget+0xb0>
800230fc:	e51b3008 	ldr	r3, [fp, #-8]
80023100:	e50b300c 	str	r3, [fp, #-12]
80023104:	e51b3008 	ldr	r3, [fp, #-8]
80023108:	e2833050 	add	r3, r3, #80	; 0x50
8002310c:	e50b3008 	str	r3, [fp, #-8]
80023110:	e51b3008 	ldr	r3, [fp, #-8]
80023114:	e59f2070 	ldr	r2, [pc, #112]	; 8002318c <iget+0x138>
80023118:	e1530002 	cmp	r3, r2
8002311c:	3affffd8 	bcc	80023084 <iget+0x30>
80023120:	e51b300c 	ldr	r3, [fp, #-12]
80023124:	e3530000 	cmp	r3, #0
80023128:	1a000001 	bne	80023134 <iget+0xe0>
8002312c:	e59f005c 	ldr	r0, [pc, #92]	; 80023190 <iget+0x13c>
80023130:	ebfffa6f 	bl	80021af4 <panic>
80023134:	e51b300c 	ldr	r3, [fp, #-12]
80023138:	e50b3008 	str	r3, [fp, #-8]
8002313c:	e51b3008 	ldr	r3, [fp, #-8]
80023140:	e51b2010 	ldr	r2, [fp, #-16]
80023144:	e5832000 	str	r2, [r3]
80023148:	e51b3008 	ldr	r3, [fp, #-8]
8002314c:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
80023150:	e5832004 	str	r2, [r3, #4]
80023154:	e51b3008 	ldr	r3, [fp, #-8]
80023158:	e3a02001 	mov	r2, #1
8002315c:	e5832008 	str	r2, [r3, #8]
80023160:	e51b3008 	ldr	r3, [fp, #-8]
80023164:	e3a02000 	mov	r2, #0
80023168:	e583200c 	str	r2, [r3, #12]
8002316c:	e59f0010 	ldr	r0, [pc, #16]	; 80023184 <iget+0x130>
80023170:	eb000b16 	bl	80025dd0 <release>
80023174:	e51b3008 	ldr	r3, [fp, #-8]
80023178:	e1a00003 	mov	r0, r3
8002317c:	e24bd004 	sub	sp, fp, #4
80023180:	e8bd8800 	pop	{fp, pc}
80023184:	800ac4f0 	.word	0x800ac4f0
80023188:	800ac524 	.word	0x800ac524
8002318c:	800ad4c4 	.word	0x800ad4c4
80023190:	800291d8 	.word	0x800291d8

80023194 <idup>:
80023194:	e92d4800 	push	{fp, lr}
80023198:	e28db004 	add	fp, sp, #4
8002319c:	e24dd008 	sub	sp, sp, #8
800231a0:	e50b0008 	str	r0, [fp, #-8]
800231a4:	e59f002c 	ldr	r0, [pc, #44]	; 800231d8 <idup+0x44>
800231a8:	eb000afd 	bl	80025da4 <acquire>
800231ac:	e51b3008 	ldr	r3, [fp, #-8]
800231b0:	e5933008 	ldr	r3, [r3, #8]
800231b4:	e2832001 	add	r2, r3, #1
800231b8:	e51b3008 	ldr	r3, [fp, #-8]
800231bc:	e5832008 	str	r2, [r3, #8]
800231c0:	e59f0010 	ldr	r0, [pc, #16]	; 800231d8 <idup+0x44>
800231c4:	eb000b01 	bl	80025dd0 <release>
800231c8:	e51b3008 	ldr	r3, [fp, #-8]
800231cc:	e1a00003 	mov	r0, r3
800231d0:	e24bd004 	sub	sp, fp, #4
800231d4:	e8bd8800 	pop	{fp, pc}
800231d8:	800ac4f0 	.word	0x800ac4f0

800231dc <ilock>:
800231dc:	e92d4800 	push	{fp, lr}
800231e0:	e28db004 	add	fp, sp, #4
800231e4:	e24dd010 	sub	sp, sp, #16
800231e8:	e50b0010 	str	r0, [fp, #-16]
800231ec:	e51b3010 	ldr	r3, [fp, #-16]
800231f0:	e3530000 	cmp	r3, #0
800231f4:	0a000003 	beq	80023208 <ilock+0x2c>
800231f8:	e51b3010 	ldr	r3, [fp, #-16]
800231fc:	e5933008 	ldr	r3, [r3, #8]
80023200:	e3530000 	cmp	r3, #0
80023204:	ca000001 	bgt	80023210 <ilock+0x34>
80023208:	e59f0150 	ldr	r0, [pc, #336]	; 80023360 <ilock+0x184>
8002320c:	ebfffa38 	bl	80021af4 <panic>
80023210:	e59f014c 	ldr	r0, [pc, #332]	; 80023364 <ilock+0x188>
80023214:	eb000ae2 	bl	80025da4 <acquire>
80023218:	ea000002 	b	80023228 <ilock+0x4c>
8002321c:	e59f1140 	ldr	r1, [pc, #320]	; 80023364 <ilock+0x188>
80023220:	e51b0010 	ldr	r0, [fp, #-16]
80023224:	eb0009bc 	bl	8002591c <sleep>
80023228:	e51b3010 	ldr	r3, [fp, #-16]
8002322c:	e593300c 	ldr	r3, [r3, #12]
80023230:	e2033001 	and	r3, r3, #1
80023234:	e3530000 	cmp	r3, #0
80023238:	1afffff7 	bne	8002321c <ilock+0x40>
8002323c:	e51b3010 	ldr	r3, [fp, #-16]
80023240:	e593300c 	ldr	r3, [r3, #12]
80023244:	e3832001 	orr	r2, r3, #1
80023248:	e51b3010 	ldr	r3, [fp, #-16]
8002324c:	e583200c 	str	r2, [r3, #12]
80023250:	e59f010c 	ldr	r0, [pc, #268]	; 80023364 <ilock+0x188>
80023254:	eb000add 	bl	80025dd0 <release>
80023258:	e51b3010 	ldr	r3, [fp, #-16]
8002325c:	e593300c 	ldr	r3, [r3, #12]
80023260:	e2033002 	and	r3, r3, #2
80023264:	e3530000 	cmp	r3, #0
80023268:	1a000039 	bne	80023354 <ilock+0x178>
8002326c:	e51b3010 	ldr	r3, [fp, #-16]
80023270:	e5932000 	ldr	r2, [r3]
80023274:	e51b3010 	ldr	r3, [fp, #-16]
80023278:	e5933004 	ldr	r3, [r3, #4]
8002327c:	e1a031a3 	lsr	r3, r3, #3
80023280:	e2833002 	add	r3, r3, #2
80023284:	e1a01003 	mov	r1, r3
80023288:	e1a00002 	mov	r0, r2
8002328c:	ebfff61e 	bl	80020b0c <bread>
80023290:	e50b0008 	str	r0, [fp, #-8]
80023294:	e51b3008 	ldr	r3, [fp, #-8]
80023298:	e2832018 	add	r2, r3, #24
8002329c:	e51b3010 	ldr	r3, [fp, #-16]
800232a0:	e5933004 	ldr	r3, [r3, #4]
800232a4:	e2033007 	and	r3, r3, #7
800232a8:	e1a03303 	lsl	r3, r3, #6
800232ac:	e0823003 	add	r3, r2, r3
800232b0:	e50b300c 	str	r3, [fp, #-12]
800232b4:	e51b300c 	ldr	r3, [fp, #-12]
800232b8:	e1d320f0 	ldrsh	r2, [r3]
800232bc:	e51b3010 	ldr	r3, [fp, #-16]
800232c0:	e1c321b0 	strh	r2, [r3, #16]
800232c4:	e51b300c 	ldr	r3, [fp, #-12]
800232c8:	e1d320f2 	ldrsh	r2, [r3, #2]
800232cc:	e51b3010 	ldr	r3, [fp, #-16]
800232d0:	e1c321b2 	strh	r2, [r3, #18]
800232d4:	e51b300c 	ldr	r3, [fp, #-12]
800232d8:	e1d320f4 	ldrsh	r2, [r3, #4]
800232dc:	e51b3010 	ldr	r3, [fp, #-16]
800232e0:	e1c321b4 	strh	r2, [r3, #20]
800232e4:	e51b300c 	ldr	r3, [fp, #-12]
800232e8:	e1d320f6 	ldrsh	r2, [r3, #6]
800232ec:	e51b3010 	ldr	r3, [fp, #-16]
800232f0:	e1c321b6 	strh	r2, [r3, #22]
800232f4:	e51b300c 	ldr	r3, [fp, #-12]
800232f8:	e5932008 	ldr	r2, [r3, #8]
800232fc:	e51b3010 	ldr	r3, [fp, #-16]
80023300:	e5832018 	str	r2, [r3, #24]
80023304:	e51b3010 	ldr	r3, [fp, #-16]
80023308:	e283001c 	add	r0, r3, #28
8002330c:	e51b300c 	ldr	r3, [fp, #-12]
80023310:	e283300c 	add	r3, r3, #12
80023314:	e3a02034 	mov	r2, #52	; 0x34
80023318:	e1a01003 	mov	r1, r3
8002331c:	ebfff3a8 	bl	800201c4 <memmove>
80023320:	e51b0008 	ldr	r0, [fp, #-8]
80023324:	ebfff622 	bl	80020bb4 <brelse>
80023328:	e51b3010 	ldr	r3, [fp, #-16]
8002332c:	e593300c 	ldr	r3, [r3, #12]
80023330:	e3832002 	orr	r2, r3, #2
80023334:	e51b3010 	ldr	r3, [fp, #-16]
80023338:	e583200c 	str	r2, [r3, #12]
8002333c:	e51b3010 	ldr	r3, [fp, #-16]
80023340:	e1d331f0 	ldrsh	r3, [r3, #16]
80023344:	e3530000 	cmp	r3, #0
80023348:	1a000001 	bne	80023354 <ilock+0x178>
8002334c:	e59f0014 	ldr	r0, [pc, #20]	; 80023368 <ilock+0x18c>
80023350:	ebfff9e7 	bl	80021af4 <panic>
80023354:	e1a00000 	nop			; (mov r0, r0)
80023358:	e24bd004 	sub	sp, fp, #4
8002335c:	e8bd8800 	pop	{fp, pc}
80023360:	800291e8 	.word	0x800291e8
80023364:	800ac4f0 	.word	0x800ac4f0
80023368:	800291f0 	.word	0x800291f0

8002336c <iunlock>:
8002336c:	e92d4800 	push	{fp, lr}
80023370:	e28db004 	add	fp, sp, #4
80023374:	e24dd008 	sub	sp, sp, #8
80023378:	e50b0008 	str	r0, [fp, #-8]
8002337c:	e51b3008 	ldr	r3, [fp, #-8]
80023380:	e3530000 	cmp	r3, #0
80023384:	0a000008 	beq	800233ac <iunlock+0x40>
80023388:	e51b3008 	ldr	r3, [fp, #-8]
8002338c:	e593300c 	ldr	r3, [r3, #12]
80023390:	e2033001 	and	r3, r3, #1
80023394:	e3530000 	cmp	r3, #0
80023398:	0a000003 	beq	800233ac <iunlock+0x40>
8002339c:	e51b3008 	ldr	r3, [fp, #-8]
800233a0:	e5933008 	ldr	r3, [r3, #8]
800233a4:	e3530000 	cmp	r3, #0
800233a8:	ca000001 	bgt	800233b4 <iunlock+0x48>
800233ac:	e59f0038 	ldr	r0, [pc, #56]	; 800233ec <iunlock+0x80>
800233b0:	ebfff9cf 	bl	80021af4 <panic>
800233b4:	e59f0034 	ldr	r0, [pc, #52]	; 800233f0 <iunlock+0x84>
800233b8:	eb000a79 	bl	80025da4 <acquire>
800233bc:	e51b3008 	ldr	r3, [fp, #-8]
800233c0:	e593300c 	ldr	r3, [r3, #12]
800233c4:	e3c32001 	bic	r2, r3, #1
800233c8:	e51b3008 	ldr	r3, [fp, #-8]
800233cc:	e583200c 	str	r2, [r3, #12]
800233d0:	e51b0008 	ldr	r0, [fp, #-8]
800233d4:	eb0009a5 	bl	80025a70 <wakeup>
800233d8:	e59f0010 	ldr	r0, [pc, #16]	; 800233f0 <iunlock+0x84>
800233dc:	eb000a7b 	bl	80025dd0 <release>
800233e0:	e1a00000 	nop			; (mov r0, r0)
800233e4:	e24bd004 	sub	sp, fp, #4
800233e8:	e8bd8800 	pop	{fp, pc}
800233ec:	80029200 	.word	0x80029200
800233f0:	800ac4f0 	.word	0x800ac4f0

800233f4 <iput>:
800233f4:	e92d4800 	push	{fp, lr}
800233f8:	e28db004 	add	fp, sp, #4
800233fc:	e24dd008 	sub	sp, sp, #8
80023400:	e50b0008 	str	r0, [fp, #-8]
80023404:	e59f00cc 	ldr	r0, [pc, #204]	; 800234d8 <iput+0xe4>
80023408:	eb000a65 	bl	80025da4 <acquire>
8002340c:	e51b3008 	ldr	r3, [fp, #-8]
80023410:	e5933008 	ldr	r3, [r3, #8]
80023414:	e3530001 	cmp	r3, #1
80023418:	1a000024 	bne	800234b0 <iput+0xbc>
8002341c:	e51b3008 	ldr	r3, [fp, #-8]
80023420:	e593300c 	ldr	r3, [r3, #12]
80023424:	e2033002 	and	r3, r3, #2
80023428:	e3530000 	cmp	r3, #0
8002342c:	0a00001f 	beq	800234b0 <iput+0xbc>
80023430:	e51b3008 	ldr	r3, [fp, #-8]
80023434:	e1d331f6 	ldrsh	r3, [r3, #22]
80023438:	e3530000 	cmp	r3, #0
8002343c:	1a00001b 	bne	800234b0 <iput+0xbc>
80023440:	e51b3008 	ldr	r3, [fp, #-8]
80023444:	e593300c 	ldr	r3, [r3, #12]
80023448:	e2033001 	and	r3, r3, #1
8002344c:	e3530000 	cmp	r3, #0
80023450:	0a000001 	beq	8002345c <iput+0x68>
80023454:	e59f0080 	ldr	r0, [pc, #128]	; 800234dc <iput+0xe8>
80023458:	ebfff9a5 	bl	80021af4 <panic>
8002345c:	e51b3008 	ldr	r3, [fp, #-8]
80023460:	e593300c 	ldr	r3, [r3, #12]
80023464:	e3832001 	orr	r2, r3, #1
80023468:	e51b3008 	ldr	r3, [fp, #-8]
8002346c:	e583200c 	str	r2, [r3, #12]
80023470:	e59f0060 	ldr	r0, [pc, #96]	; 800234d8 <iput+0xe4>
80023474:	eb000a55 	bl	80025dd0 <release>
80023478:	e51b0008 	ldr	r0, [fp, #-8]
8002347c:	eb00007f 	bl	80023680 <itrunc>
80023480:	e51b3008 	ldr	r3, [fp, #-8]
80023484:	e3a02000 	mov	r2, #0
80023488:	e1c321b0 	strh	r2, [r3, #16]
8002348c:	e51b0008 	ldr	r0, [fp, #-8]
80023490:	ebfffeb7 	bl	80022f74 <iupdate>
80023494:	e59f003c 	ldr	r0, [pc, #60]	; 800234d8 <iput+0xe4>
80023498:	eb000a41 	bl	80025da4 <acquire>
8002349c:	e51b3008 	ldr	r3, [fp, #-8]
800234a0:	e3a02000 	mov	r2, #0
800234a4:	e583200c 	str	r2, [r3, #12]
800234a8:	e51b0008 	ldr	r0, [fp, #-8]
800234ac:	eb00096f 	bl	80025a70 <wakeup>
800234b0:	e51b3008 	ldr	r3, [fp, #-8]
800234b4:	e5933008 	ldr	r3, [r3, #8]
800234b8:	e2432001 	sub	r2, r3, #1
800234bc:	e51b3008 	ldr	r3, [fp, #-8]
800234c0:	e5832008 	str	r2, [r3, #8]
800234c4:	e59f000c 	ldr	r0, [pc, #12]	; 800234d8 <iput+0xe4>
800234c8:	eb000a40 	bl	80025dd0 <release>
800234cc:	e1a00000 	nop			; (mov r0, r0)
800234d0:	e24bd004 	sub	sp, fp, #4
800234d4:	e8bd8800 	pop	{fp, pc}
800234d8:	800ac4f0 	.word	0x800ac4f0
800234dc:	80029208 	.word	0x80029208

800234e0 <iunlockput>:
800234e0:	e92d4800 	push	{fp, lr}
800234e4:	e28db004 	add	fp, sp, #4
800234e8:	e24dd008 	sub	sp, sp, #8
800234ec:	e50b0008 	str	r0, [fp, #-8]
800234f0:	e51b0008 	ldr	r0, [fp, #-8]
800234f4:	ebffff9c 	bl	8002336c <iunlock>
800234f8:	e51b0008 	ldr	r0, [fp, #-8]
800234fc:	ebffffbc 	bl	800233f4 <iput>
80023500:	e1a00000 	nop			; (mov r0, r0)
80023504:	e24bd004 	sub	sp, fp, #4
80023508:	e8bd8800 	pop	{fp, pc}

8002350c <bmap>:
8002350c:	e92d4800 	push	{fp, lr}
80023510:	e28db004 	add	fp, sp, #4
80023514:	e24dd018 	sub	sp, sp, #24
80023518:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
8002351c:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
80023520:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
80023524:	e353000b 	cmp	r3, #11
80023528:	8a000017 	bhi	8002358c <bmap+0x80>
8002352c:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
80023530:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
80023534:	e2833006 	add	r3, r3, #6
80023538:	e1a03103 	lsl	r3, r3, #2
8002353c:	e0823003 	add	r3, r2, r3
80023540:	e5933004 	ldr	r3, [r3, #4]
80023544:	e50b3008 	str	r3, [fp, #-8]
80023548:	e51b3008 	ldr	r3, [fp, #-8]
8002354c:	e3530000 	cmp	r3, #0
80023550:	1a00000b 	bne	80023584 <bmap+0x78>
80023554:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80023558:	e5933000 	ldr	r3, [r3]
8002355c:	e1a00003 	mov	r0, r3
80023560:	ebfffd78 	bl	80022b48 <balloc>
80023564:	e50b0008 	str	r0, [fp, #-8]
80023568:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
8002356c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
80023570:	e2833006 	add	r3, r3, #6
80023574:	e1a03103 	lsl	r3, r3, #2
80023578:	e0823003 	add	r3, r2, r3
8002357c:	e51b2008 	ldr	r2, [fp, #-8]
80023580:	e5832004 	str	r2, [r3, #4]
80023584:	e51b3008 	ldr	r3, [fp, #-8]
80023588:	ea000038 	b	80023670 <bmap+0x164>
8002358c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
80023590:	e243300c 	sub	r3, r3, #12
80023594:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
80023598:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
8002359c:	e353007f 	cmp	r3, #127	; 0x7f
800235a0:	8a000030 	bhi	80023668 <bmap+0x15c>
800235a4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800235a8:	e593304c 	ldr	r3, [r3, #76]	; 0x4c
800235ac:	e50b3008 	str	r3, [fp, #-8]
800235b0:	e51b3008 	ldr	r3, [fp, #-8]
800235b4:	e3530000 	cmp	r3, #0
800235b8:	1a000007 	bne	800235dc <bmap+0xd0>
800235bc:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800235c0:	e5933000 	ldr	r3, [r3]
800235c4:	e1a00003 	mov	r0, r3
800235c8:	ebfffd5e 	bl	80022b48 <balloc>
800235cc:	e50b0008 	str	r0, [fp, #-8]
800235d0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800235d4:	e51b2008 	ldr	r2, [fp, #-8]
800235d8:	e583204c 	str	r2, [r3, #76]	; 0x4c
800235dc:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800235e0:	e5933000 	ldr	r3, [r3]
800235e4:	e51b1008 	ldr	r1, [fp, #-8]
800235e8:	e1a00003 	mov	r0, r3
800235ec:	ebfff546 	bl	80020b0c <bread>
800235f0:	e50b000c 	str	r0, [fp, #-12]
800235f4:	e51b300c 	ldr	r3, [fp, #-12]
800235f8:	e2833018 	add	r3, r3, #24
800235fc:	e50b3010 	str	r3, [fp, #-16]
80023600:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
80023604:	e1a03103 	lsl	r3, r3, #2
80023608:	e51b2010 	ldr	r2, [fp, #-16]
8002360c:	e0823003 	add	r3, r2, r3
80023610:	e5933000 	ldr	r3, [r3]
80023614:	e50b3008 	str	r3, [fp, #-8]
80023618:	e51b3008 	ldr	r3, [fp, #-8]
8002361c:	e3530000 	cmp	r3, #0
80023620:	1a00000c 	bne	80023658 <bmap+0x14c>
80023624:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80023628:	e5933000 	ldr	r3, [r3]
8002362c:	e1a00003 	mov	r0, r3
80023630:	ebfffd44 	bl	80022b48 <balloc>
80023634:	e50b0008 	str	r0, [fp, #-8]
80023638:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
8002363c:	e1a03103 	lsl	r3, r3, #2
80023640:	e51b2010 	ldr	r2, [fp, #-16]
80023644:	e0823003 	add	r3, r2, r3
80023648:	e51b2008 	ldr	r2, [fp, #-8]
8002364c:	e5832000 	str	r2, [r3]
80023650:	e51b000c 	ldr	r0, [fp, #-12]
80023654:	eb0003b8 	bl	8002453c <log_write>
80023658:	e51b000c 	ldr	r0, [fp, #-12]
8002365c:	ebfff554 	bl	80020bb4 <brelse>
80023660:	e51b3008 	ldr	r3, [fp, #-8]
80023664:	ea000001 	b	80023670 <bmap+0x164>
80023668:	e59f000c 	ldr	r0, [pc, #12]	; 8002367c <bmap+0x170>
8002366c:	ebfff920 	bl	80021af4 <panic>
80023670:	e1a00003 	mov	r0, r3
80023674:	e24bd004 	sub	sp, fp, #4
80023678:	e8bd8800 	pop	{fp, pc}
8002367c:	80029214 	.word	0x80029214

80023680 <itrunc>:
80023680:	e92d4800 	push	{fp, lr}
80023684:	e28db004 	add	fp, sp, #4
80023688:	e24dd018 	sub	sp, sp, #24
8002368c:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
80023690:	e3a03000 	mov	r3, #0
80023694:	e50b3008 	str	r3, [fp, #-8]
80023698:	ea00001c 	b	80023710 <itrunc+0x90>
8002369c:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
800236a0:	e51b3008 	ldr	r3, [fp, #-8]
800236a4:	e2833006 	add	r3, r3, #6
800236a8:	e1a03103 	lsl	r3, r3, #2
800236ac:	e0823003 	add	r3, r2, r3
800236b0:	e5933004 	ldr	r3, [r3, #4]
800236b4:	e3530000 	cmp	r3, #0
800236b8:	0a000011 	beq	80023704 <itrunc+0x84>
800236bc:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800236c0:	e5933000 	ldr	r3, [r3]
800236c4:	e1a00003 	mov	r0, r3
800236c8:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
800236cc:	e51b3008 	ldr	r3, [fp, #-8]
800236d0:	e2833006 	add	r3, r3, #6
800236d4:	e1a03103 	lsl	r3, r3, #2
800236d8:	e0823003 	add	r3, r2, r3
800236dc:	e5933004 	ldr	r3, [r3, #4]
800236e0:	e1a01003 	mov	r1, r3
800236e4:	ebfffd8c 	bl	80022d1c <bfree>
800236e8:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
800236ec:	e51b3008 	ldr	r3, [fp, #-8]
800236f0:	e2833006 	add	r3, r3, #6
800236f4:	e1a03103 	lsl	r3, r3, #2
800236f8:	e0823003 	add	r3, r2, r3
800236fc:	e3a02000 	mov	r2, #0
80023700:	e5832004 	str	r2, [r3, #4]
80023704:	e51b3008 	ldr	r3, [fp, #-8]
80023708:	e2833001 	add	r3, r3, #1
8002370c:	e50b3008 	str	r3, [fp, #-8]
80023710:	e51b3008 	ldr	r3, [fp, #-8]
80023714:	e353000b 	cmp	r3, #11
80023718:	daffffdf 	ble	8002369c <itrunc+0x1c>
8002371c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80023720:	e593304c 	ldr	r3, [r3, #76]	; 0x4c
80023724:	e3530000 	cmp	r3, #0
80023728:	0a000031 	beq	800237f4 <itrunc+0x174>
8002372c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80023730:	e5932000 	ldr	r2, [r3]
80023734:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80023738:	e593304c 	ldr	r3, [r3, #76]	; 0x4c
8002373c:	e1a01003 	mov	r1, r3
80023740:	e1a00002 	mov	r0, r2
80023744:	ebfff4f0 	bl	80020b0c <bread>
80023748:	e50b0010 	str	r0, [fp, #-16]
8002374c:	e51b3010 	ldr	r3, [fp, #-16]
80023750:	e2833018 	add	r3, r3, #24
80023754:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
80023758:	e3a03000 	mov	r3, #0
8002375c:	e50b300c 	str	r3, [fp, #-12]
80023760:	ea000013 	b	800237b4 <itrunc+0x134>
80023764:	e51b300c 	ldr	r3, [fp, #-12]
80023768:	e1a03103 	lsl	r3, r3, #2
8002376c:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
80023770:	e0823003 	add	r3, r2, r3
80023774:	e5933000 	ldr	r3, [r3]
80023778:	e3530000 	cmp	r3, #0
8002377c:	0a000009 	beq	800237a8 <itrunc+0x128>
80023780:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80023784:	e5933000 	ldr	r3, [r3]
80023788:	e1a00003 	mov	r0, r3
8002378c:	e51b300c 	ldr	r3, [fp, #-12]
80023790:	e1a03103 	lsl	r3, r3, #2
80023794:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
80023798:	e0823003 	add	r3, r2, r3
8002379c:	e5933000 	ldr	r3, [r3]
800237a0:	e1a01003 	mov	r1, r3
800237a4:	ebfffd5c 	bl	80022d1c <bfree>
800237a8:	e51b300c 	ldr	r3, [fp, #-12]
800237ac:	e2833001 	add	r3, r3, #1
800237b0:	e50b300c 	str	r3, [fp, #-12]
800237b4:	e51b300c 	ldr	r3, [fp, #-12]
800237b8:	e353007f 	cmp	r3, #127	; 0x7f
800237bc:	9affffe8 	bls	80023764 <itrunc+0xe4>
800237c0:	e51b0010 	ldr	r0, [fp, #-16]
800237c4:	ebfff4fa 	bl	80020bb4 <brelse>
800237c8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800237cc:	e5933000 	ldr	r3, [r3]
800237d0:	e1a02003 	mov	r2, r3
800237d4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800237d8:	e593304c 	ldr	r3, [r3, #76]	; 0x4c
800237dc:	e1a01003 	mov	r1, r3
800237e0:	e1a00002 	mov	r0, r2
800237e4:	ebfffd4c 	bl	80022d1c <bfree>
800237e8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800237ec:	e3a02000 	mov	r2, #0
800237f0:	e583204c 	str	r2, [r3, #76]	; 0x4c
800237f4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800237f8:	e3a02000 	mov	r2, #0
800237fc:	e5832018 	str	r2, [r3, #24]
80023800:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
80023804:	ebfffdda 	bl	80022f74 <iupdate>
80023808:	e1a00000 	nop			; (mov r0, r0)
8002380c:	e24bd004 	sub	sp, fp, #4
80023810:	e8bd8800 	pop	{fp, pc}

80023814 <stati>:
80023814:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80023818:	e28db000 	add	fp, sp, #0
8002381c:	e24dd00c 	sub	sp, sp, #12
80023820:	e50b0008 	str	r0, [fp, #-8]
80023824:	e50b100c 	str	r1, [fp, #-12]
80023828:	e51b3008 	ldr	r3, [fp, #-8]
8002382c:	e5933000 	ldr	r3, [r3]
80023830:	e1a02003 	mov	r2, r3
80023834:	e51b300c 	ldr	r3, [fp, #-12]
80023838:	e5832004 	str	r2, [r3, #4]
8002383c:	e51b3008 	ldr	r3, [fp, #-8]
80023840:	e5932004 	ldr	r2, [r3, #4]
80023844:	e51b300c 	ldr	r3, [fp, #-12]
80023848:	e5832008 	str	r2, [r3, #8]
8002384c:	e51b3008 	ldr	r3, [fp, #-8]
80023850:	e1d321f0 	ldrsh	r2, [r3, #16]
80023854:	e51b300c 	ldr	r3, [fp, #-12]
80023858:	e1c320b0 	strh	r2, [r3]
8002385c:	e51b3008 	ldr	r3, [fp, #-8]
80023860:	e1d321f6 	ldrsh	r2, [r3, #22]
80023864:	e51b300c 	ldr	r3, [fp, #-12]
80023868:	e1c320bc 	strh	r2, [r3, #12]
8002386c:	e51b3008 	ldr	r3, [fp, #-8]
80023870:	e5932018 	ldr	r2, [r3, #24]
80023874:	e51b300c 	ldr	r3, [fp, #-12]
80023878:	e5832010 	str	r2, [r3, #16]
8002387c:	e1a00000 	nop			; (mov r0, r0)
80023880:	e28bd000 	add	sp, fp, #0
80023884:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80023888:	e12fff1e 	bx	lr

8002388c <readi>:
8002388c:	e92d4810 	push	{r4, fp, lr}
80023890:	e28db008 	add	fp, sp, #8
80023894:	e24dd024 	sub	sp, sp, #36	; 0x24
80023898:	e50b0020 	str	r0, [fp, #-32]	; 0xffffffe0
8002389c:	e50b1024 	str	r1, [fp, #-36]	; 0xffffffdc
800238a0:	e50b2028 	str	r2, [fp, #-40]	; 0xffffffd8
800238a4:	e50b302c 	str	r3, [fp, #-44]	; 0xffffffd4
800238a8:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
800238ac:	e1d331f0 	ldrsh	r3, [r3, #16]
800238b0:	e3530003 	cmp	r3, #3
800238b4:	1a00001b 	bne	80023928 <readi+0x9c>
800238b8:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
800238bc:	e1d331f2 	ldrsh	r3, [r3, #18]
800238c0:	e3530000 	cmp	r3, #0
800238c4:	ba00000a 	blt	800238f4 <readi+0x68>
800238c8:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
800238cc:	e1d331f2 	ldrsh	r3, [r3, #18]
800238d0:	e3530009 	cmp	r3, #9
800238d4:	ca000006 	bgt	800238f4 <readi+0x68>
800238d8:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
800238dc:	e1d331f2 	ldrsh	r3, [r3, #18]
800238e0:	e1a02003 	mov	r2, r3
800238e4:	e59f3188 	ldr	r3, [pc, #392]	; 80023a74 <readi+0x1e8>
800238e8:	e7933182 	ldr	r3, [r3, r2, lsl #3]
800238ec:	e3530000 	cmp	r3, #0
800238f0:	1a000001 	bne	800238fc <readi+0x70>
800238f4:	e3e03000 	mvn	r3, #0
800238f8:	ea00005a 	b	80023a68 <readi+0x1dc>
800238fc:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80023900:	e1d331f2 	ldrsh	r3, [r3, #18]
80023904:	e1a02003 	mov	r2, r3
80023908:	e59f3164 	ldr	r3, [pc, #356]	; 80023a74 <readi+0x1e8>
8002390c:	e7933182 	ldr	r3, [r3, r2, lsl #3]
80023910:	e51b202c 	ldr	r2, [fp, #-44]	; 0xffffffd4
80023914:	e51b1024 	ldr	r1, [fp, #-36]	; 0xffffffdc
80023918:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
8002391c:	e12fff33 	blx	r3
80023920:	e1a03000 	mov	r3, r0
80023924:	ea00004f 	b	80023a68 <readi+0x1dc>
80023928:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
8002392c:	e5933018 	ldr	r3, [r3, #24]
80023930:	e51b2028 	ldr	r2, [fp, #-40]	; 0xffffffd8
80023934:	e1520003 	cmp	r2, r3
80023938:	8a000005 	bhi	80023954 <readi+0xc8>
8002393c:	e51b2028 	ldr	r2, [fp, #-40]	; 0xffffffd8
80023940:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
80023944:	e0823003 	add	r3, r2, r3
80023948:	e51b2028 	ldr	r2, [fp, #-40]	; 0xffffffd8
8002394c:	e1520003 	cmp	r2, r3
80023950:	9a000001 	bls	8002395c <readi+0xd0>
80023954:	e3e03000 	mvn	r3, #0
80023958:	ea000042 	b	80023a68 <readi+0x1dc>
8002395c:	e51b2028 	ldr	r2, [fp, #-40]	; 0xffffffd8
80023960:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
80023964:	e0822003 	add	r2, r2, r3
80023968:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
8002396c:	e5933018 	ldr	r3, [r3, #24]
80023970:	e1520003 	cmp	r2, r3
80023974:	9a000004 	bls	8002398c <readi+0x100>
80023978:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
8002397c:	e5932018 	ldr	r2, [r3, #24]
80023980:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80023984:	e0423003 	sub	r3, r2, r3
80023988:	e50b302c 	str	r3, [fp, #-44]	; 0xffffffd4
8002398c:	e3a03000 	mov	r3, #0
80023990:	e50b3010 	str	r3, [fp, #-16]
80023994:	ea00002e 	b	80023a54 <readi+0x1c8>
80023998:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
8002399c:	e5934000 	ldr	r4, [r3]
800239a0:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
800239a4:	e1a034a3 	lsr	r3, r3, #9
800239a8:	e1a01003 	mov	r1, r3
800239ac:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
800239b0:	ebfffed5 	bl	8002350c <bmap>
800239b4:	e1a03000 	mov	r3, r0
800239b8:	e1a01003 	mov	r1, r3
800239bc:	e1a00004 	mov	r0, r4
800239c0:	ebfff451 	bl	80020b0c <bread>
800239c4:	e50b0014 	str	r0, [fp, #-20]	; 0xffffffec
800239c8:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
800239cc:	e1a03b83 	lsl	r3, r3, #23
800239d0:	e1a03ba3 	lsr	r3, r3, #23
800239d4:	e2632c02 	rsb	r2, r3, #512	; 0x200
800239d8:	e51b102c 	ldr	r1, [fp, #-44]	; 0xffffffd4
800239dc:	e51b3010 	ldr	r3, [fp, #-16]
800239e0:	e0413003 	sub	r3, r1, r3
800239e4:	e1520003 	cmp	r2, r3
800239e8:	31a03002 	movcc	r3, r2
800239ec:	21a03003 	movcs	r3, r3
800239f0:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
800239f4:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
800239f8:	e2832018 	add	r2, r3, #24
800239fc:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80023a00:	e1a03b83 	lsl	r3, r3, #23
80023a04:	e1a03ba3 	lsr	r3, r3, #23
80023a08:	e0823003 	add	r3, r2, r3
80023a0c:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
80023a10:	e1a01003 	mov	r1, r3
80023a14:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
80023a18:	ebfff1e9 	bl	800201c4 <memmove>
80023a1c:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
80023a20:	ebfff463 	bl	80020bb4 <brelse>
80023a24:	e51b2010 	ldr	r2, [fp, #-16]
80023a28:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80023a2c:	e0823003 	add	r3, r2, r3
80023a30:	e50b3010 	str	r3, [fp, #-16]
80023a34:	e51b2028 	ldr	r2, [fp, #-40]	; 0xffffffd8
80023a38:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80023a3c:	e0823003 	add	r3, r2, r3
80023a40:	e50b3028 	str	r3, [fp, #-40]	; 0xffffffd8
80023a44:	e51b2024 	ldr	r2, [fp, #-36]	; 0xffffffdc
80023a48:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80023a4c:	e0823003 	add	r3, r2, r3
80023a50:	e50b3024 	str	r3, [fp, #-36]	; 0xffffffdc
80023a54:	e51b2010 	ldr	r2, [fp, #-16]
80023a58:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
80023a5c:	e1520003 	cmp	r2, r3
80023a60:	3affffcc 	bcc	80023998 <readi+0x10c>
80023a64:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
80023a68:	e1a00003 	mov	r0, r3
80023a6c:	e24bd008 	sub	sp, fp, #8
80023a70:	e8bd8810 	pop	{r4, fp, pc}
80023a74:	800abb0c 	.word	0x800abb0c

80023a78 <writei>:
80023a78:	e92d4810 	push	{r4, fp, lr}
80023a7c:	e28db008 	add	fp, sp, #8
80023a80:	e24dd024 	sub	sp, sp, #36	; 0x24
80023a84:	e50b0020 	str	r0, [fp, #-32]	; 0xffffffe0
80023a88:	e50b1024 	str	r1, [fp, #-36]	; 0xffffffdc
80023a8c:	e50b2028 	str	r2, [fp, #-40]	; 0xffffffd8
80023a90:	e50b302c 	str	r3, [fp, #-44]	; 0xffffffd4
80023a94:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80023a98:	e1d331f0 	ldrsh	r3, [r3, #16]
80023a9c:	e3530003 	cmp	r3, #3
80023aa0:	1a00001d 	bne	80023b1c <writei+0xa4>
80023aa4:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80023aa8:	e1d331f2 	ldrsh	r3, [r3, #18]
80023aac:	e3530000 	cmp	r3, #0
80023ab0:	ba00000b 	blt	80023ae4 <writei+0x6c>
80023ab4:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80023ab8:	e1d331f2 	ldrsh	r3, [r3, #18]
80023abc:	e3530009 	cmp	r3, #9
80023ac0:	ca000007 	bgt	80023ae4 <writei+0x6c>
80023ac4:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80023ac8:	e1d331f2 	ldrsh	r3, [r3, #18]
80023acc:	e59f21bc 	ldr	r2, [pc, #444]	; 80023c90 <writei+0x218>
80023ad0:	e1a03183 	lsl	r3, r3, #3
80023ad4:	e0823003 	add	r3, r2, r3
80023ad8:	e5933004 	ldr	r3, [r3, #4]
80023adc:	e3530000 	cmp	r3, #0
80023ae0:	1a000001 	bne	80023aec <writei+0x74>
80023ae4:	e3e03000 	mvn	r3, #0
80023ae8:	ea000065 	b	80023c84 <writei+0x20c>
80023aec:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80023af0:	e1d331f2 	ldrsh	r3, [r3, #18]
80023af4:	e59f2194 	ldr	r2, [pc, #404]	; 80023c90 <writei+0x218>
80023af8:	e1a03183 	lsl	r3, r3, #3
80023afc:	e0823003 	add	r3, r2, r3
80023b00:	e5933004 	ldr	r3, [r3, #4]
80023b04:	e51b202c 	ldr	r2, [fp, #-44]	; 0xffffffd4
80023b08:	e51b1024 	ldr	r1, [fp, #-36]	; 0xffffffdc
80023b0c:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
80023b10:	e12fff33 	blx	r3
80023b14:	e1a03000 	mov	r3, r0
80023b18:	ea000059 	b	80023c84 <writei+0x20c>
80023b1c:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80023b20:	e5933018 	ldr	r3, [r3, #24]
80023b24:	e51b2028 	ldr	r2, [fp, #-40]	; 0xffffffd8
80023b28:	e1520003 	cmp	r2, r3
80023b2c:	8a000005 	bhi	80023b48 <writei+0xd0>
80023b30:	e51b2028 	ldr	r2, [fp, #-40]	; 0xffffffd8
80023b34:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
80023b38:	e0823003 	add	r3, r2, r3
80023b3c:	e51b2028 	ldr	r2, [fp, #-40]	; 0xffffffd8
80023b40:	e1520003 	cmp	r2, r3
80023b44:	9a000001 	bls	80023b50 <writei+0xd8>
80023b48:	e3e03000 	mvn	r3, #0
80023b4c:	ea00004c 	b	80023c84 <writei+0x20c>
80023b50:	e51b2028 	ldr	r2, [fp, #-40]	; 0xffffffd8
80023b54:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
80023b58:	e0823003 	add	r3, r2, r3
80023b5c:	e3530b46 	cmp	r3, #71680	; 0x11800
80023b60:	9a000001 	bls	80023b6c <writei+0xf4>
80023b64:	e3e03000 	mvn	r3, #0
80023b68:	ea000045 	b	80023c84 <writei+0x20c>
80023b6c:	e3a03000 	mov	r3, #0
80023b70:	e50b3010 	str	r3, [fp, #-16]
80023b74:	ea000030 	b	80023c3c <writei+0x1c4>
80023b78:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80023b7c:	e5934000 	ldr	r4, [r3]
80023b80:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80023b84:	e1a034a3 	lsr	r3, r3, #9
80023b88:	e1a01003 	mov	r1, r3
80023b8c:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
80023b90:	ebfffe5d 	bl	8002350c <bmap>
80023b94:	e1a03000 	mov	r3, r0
80023b98:	e1a01003 	mov	r1, r3
80023b9c:	e1a00004 	mov	r0, r4
80023ba0:	ebfff3d9 	bl	80020b0c <bread>
80023ba4:	e50b0014 	str	r0, [fp, #-20]	; 0xffffffec
80023ba8:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80023bac:	e1a03b83 	lsl	r3, r3, #23
80023bb0:	e1a03ba3 	lsr	r3, r3, #23
80023bb4:	e2632c02 	rsb	r2, r3, #512	; 0x200
80023bb8:	e51b102c 	ldr	r1, [fp, #-44]	; 0xffffffd4
80023bbc:	e51b3010 	ldr	r3, [fp, #-16]
80023bc0:	e0413003 	sub	r3, r1, r3
80023bc4:	e1520003 	cmp	r2, r3
80023bc8:	31a03002 	movcc	r3, r2
80023bcc:	21a03003 	movcs	r3, r3
80023bd0:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
80023bd4:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80023bd8:	e2832018 	add	r2, r3, #24
80023bdc:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80023be0:	e1a03b83 	lsl	r3, r3, #23
80023be4:	e1a03ba3 	lsr	r3, r3, #23
80023be8:	e0823003 	add	r3, r2, r3
80023bec:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
80023bf0:	e51b1024 	ldr	r1, [fp, #-36]	; 0xffffffdc
80023bf4:	e1a00003 	mov	r0, r3
80023bf8:	ebfff171 	bl	800201c4 <memmove>
80023bfc:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
80023c00:	eb00024d 	bl	8002453c <log_write>
80023c04:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
80023c08:	ebfff3e9 	bl	80020bb4 <brelse>
80023c0c:	e51b2010 	ldr	r2, [fp, #-16]
80023c10:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80023c14:	e0823003 	add	r3, r2, r3
80023c18:	e50b3010 	str	r3, [fp, #-16]
80023c1c:	e51b2028 	ldr	r2, [fp, #-40]	; 0xffffffd8
80023c20:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80023c24:	e0823003 	add	r3, r2, r3
80023c28:	e50b3028 	str	r3, [fp, #-40]	; 0xffffffd8
80023c2c:	e51b2024 	ldr	r2, [fp, #-36]	; 0xffffffdc
80023c30:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80023c34:	e0823003 	add	r3, r2, r3
80023c38:	e50b3024 	str	r3, [fp, #-36]	; 0xffffffdc
80023c3c:	e51b2010 	ldr	r2, [fp, #-16]
80023c40:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
80023c44:	e1520003 	cmp	r2, r3
80023c48:	3affffca 	bcc	80023b78 <writei+0x100>
80023c4c:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
80023c50:	e3530000 	cmp	r3, #0
80023c54:	0a000009 	beq	80023c80 <writei+0x208>
80023c58:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80023c5c:	e5933018 	ldr	r3, [r3, #24]
80023c60:	e51b2028 	ldr	r2, [fp, #-40]	; 0xffffffd8
80023c64:	e1520003 	cmp	r2, r3
80023c68:	9a000004 	bls	80023c80 <writei+0x208>
80023c6c:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80023c70:	e51b2028 	ldr	r2, [fp, #-40]	; 0xffffffd8
80023c74:	e5832018 	str	r2, [r3, #24]
80023c78:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
80023c7c:	ebfffcbc 	bl	80022f74 <iupdate>
80023c80:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
80023c84:	e1a00003 	mov	r0, r3
80023c88:	e24bd008 	sub	sp, fp, #8
80023c8c:	e8bd8810 	pop	{r4, fp, pc}
80023c90:	800abb0c 	.word	0x800abb0c

80023c94 <namecmp>:
80023c94:	e92d4800 	push	{fp, lr}
80023c98:	e28db004 	add	fp, sp, #4
80023c9c:	e24dd008 	sub	sp, sp, #8
80023ca0:	e50b0008 	str	r0, [fp, #-8]
80023ca4:	e50b100c 	str	r1, [fp, #-12]
80023ca8:	e3a0200e 	mov	r2, #14
80023cac:	e51b100c 	ldr	r1, [fp, #-12]
80023cb0:	e51b0008 	ldr	r0, [fp, #-8]
80023cb4:	ebfff18f 	bl	800202f8 <strncmp>
80023cb8:	e1a03000 	mov	r3, r0
80023cbc:	e1a00003 	mov	r0, r3
80023cc0:	e24bd004 	sub	sp, fp, #4
80023cc4:	e8bd8800 	pop	{fp, pc}

80023cc8 <dirlookup>:
80023cc8:	e92d4800 	push	{fp, lr}
80023ccc:	e28db004 	add	fp, sp, #4
80023cd0:	e24dd028 	sub	sp, sp, #40	; 0x28
80023cd4:	e50b0020 	str	r0, [fp, #-32]	; 0xffffffe0
80023cd8:	e50b1024 	str	r1, [fp, #-36]	; 0xffffffdc
80023cdc:	e50b2028 	str	r2, [fp, #-40]	; 0xffffffd8
80023ce0:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80023ce4:	e1d331f0 	ldrsh	r3, [r3, #16]
80023ce8:	e3530001 	cmp	r3, #1
80023cec:	0a000001 	beq	80023cf8 <dirlookup+0x30>
80023cf0:	e59f00d0 	ldr	r0, [pc, #208]	; 80023dc8 <dirlookup+0x100>
80023cf4:	ebfff77e 	bl	80021af4 <panic>
80023cf8:	e3a03000 	mov	r3, #0
80023cfc:	e50b3008 	str	r3, [fp, #-8]
80023d00:	ea000027 	b	80023da4 <dirlookup+0xdc>
80023d04:	e24b101c 	sub	r1, fp, #28
80023d08:	e3a03010 	mov	r3, #16
80023d0c:	e51b2008 	ldr	r2, [fp, #-8]
80023d10:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
80023d14:	ebfffedc 	bl	8002388c <readi>
80023d18:	e1a03000 	mov	r3, r0
80023d1c:	e3530010 	cmp	r3, #16
80023d20:	0a000001 	beq	80023d2c <dirlookup+0x64>
80023d24:	e59f00a0 	ldr	r0, [pc, #160]	; 80023dcc <dirlookup+0x104>
80023d28:	ebfff771 	bl	80021af4 <panic>
80023d2c:	e15b31bc 	ldrh	r3, [fp, #-28]	; 0xffffffe4
80023d30:	e3530000 	cmp	r3, #0
80023d34:	0a000016 	beq	80023d94 <dirlookup+0xcc>
80023d38:	e24b301c 	sub	r3, fp, #28
80023d3c:	e2833002 	add	r3, r3, #2
80023d40:	e1a01003 	mov	r1, r3
80023d44:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
80023d48:	ebffffd1 	bl	80023c94 <namecmp>
80023d4c:	e1a03000 	mov	r3, r0
80023d50:	e3530000 	cmp	r3, #0
80023d54:	1a00000f 	bne	80023d98 <dirlookup+0xd0>
80023d58:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80023d5c:	e3530000 	cmp	r3, #0
80023d60:	0a000002 	beq	80023d70 <dirlookup+0xa8>
80023d64:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80023d68:	e51b2008 	ldr	r2, [fp, #-8]
80023d6c:	e5832000 	str	r2, [r3]
80023d70:	e15b31bc 	ldrh	r3, [fp, #-28]	; 0xffffffe4
80023d74:	e50b300c 	str	r3, [fp, #-12]
80023d78:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80023d7c:	e5933000 	ldr	r3, [r3]
80023d80:	e51b100c 	ldr	r1, [fp, #-12]
80023d84:	e1a00003 	mov	r0, r3
80023d88:	ebfffcb1 	bl	80023054 <iget>
80023d8c:	e1a03000 	mov	r3, r0
80023d90:	ea000009 	b	80023dbc <dirlookup+0xf4>
80023d94:	e1a00000 	nop			; (mov r0, r0)
80023d98:	e51b3008 	ldr	r3, [fp, #-8]
80023d9c:	e2833010 	add	r3, r3, #16
80023da0:	e50b3008 	str	r3, [fp, #-8]
80023da4:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80023da8:	e5933018 	ldr	r3, [r3, #24]
80023dac:	e51b2008 	ldr	r2, [fp, #-8]
80023db0:	e1520003 	cmp	r2, r3
80023db4:	3affffd2 	bcc	80023d04 <dirlookup+0x3c>
80023db8:	e3a03000 	mov	r3, #0
80023dbc:	e1a00003 	mov	r0, r3
80023dc0:	e24bd004 	sub	sp, fp, #4
80023dc4:	e8bd8800 	pop	{fp, pc}
80023dc8:	80029228 	.word	0x80029228
80023dcc:	8002923c 	.word	0x8002923c

80023dd0 <dirlink>:
80023dd0:	e92d4800 	push	{fp, lr}
80023dd4:	e28db004 	add	fp, sp, #4
80023dd8:	e24dd028 	sub	sp, sp, #40	; 0x28
80023ddc:	e50b0020 	str	r0, [fp, #-32]	; 0xffffffe0
80023de0:	e50b1024 	str	r1, [fp, #-36]	; 0xffffffdc
80023de4:	e50b2028 	str	r2, [fp, #-40]	; 0xffffffd8
80023de8:	e3a02000 	mov	r2, #0
80023dec:	e51b1024 	ldr	r1, [fp, #-36]	; 0xffffffdc
80023df0:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
80023df4:	ebffffb3 	bl	80023cc8 <dirlookup>
80023df8:	e50b000c 	str	r0, [fp, #-12]
80023dfc:	e51b300c 	ldr	r3, [fp, #-12]
80023e00:	e3530000 	cmp	r3, #0
80023e04:	0a000003 	beq	80023e18 <dirlink+0x48>
80023e08:	e51b000c 	ldr	r0, [fp, #-12]
80023e0c:	ebfffd78 	bl	800233f4 <iput>
80023e10:	e3e03000 	mvn	r3, #0
80023e14:	ea00002d 	b	80023ed0 <dirlink+0x100>
80023e18:	e3a03000 	mov	r3, #0
80023e1c:	e50b3008 	str	r3, [fp, #-8]
80023e20:	ea00000f 	b	80023e64 <dirlink+0x94>
80023e24:	e51b2008 	ldr	r2, [fp, #-8]
80023e28:	e24b101c 	sub	r1, fp, #28
80023e2c:	e3a03010 	mov	r3, #16
80023e30:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
80023e34:	ebfffe94 	bl	8002388c <readi>
80023e38:	e1a03000 	mov	r3, r0
80023e3c:	e3530010 	cmp	r3, #16
80023e40:	0a000001 	beq	80023e4c <dirlink+0x7c>
80023e44:	e59f0090 	ldr	r0, [pc, #144]	; 80023edc <dirlink+0x10c>
80023e48:	ebfff729 	bl	80021af4 <panic>
80023e4c:	e15b31bc 	ldrh	r3, [fp, #-28]	; 0xffffffe4
80023e50:	e3530000 	cmp	r3, #0
80023e54:	0a000008 	beq	80023e7c <dirlink+0xac>
80023e58:	e51b3008 	ldr	r3, [fp, #-8]
80023e5c:	e2833010 	add	r3, r3, #16
80023e60:	e50b3008 	str	r3, [fp, #-8]
80023e64:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80023e68:	e5932018 	ldr	r2, [r3, #24]
80023e6c:	e51b3008 	ldr	r3, [fp, #-8]
80023e70:	e1520003 	cmp	r2, r3
80023e74:	8affffea 	bhi	80023e24 <dirlink+0x54>
80023e78:	ea000000 	b	80023e80 <dirlink+0xb0>
80023e7c:	e1a00000 	nop			; (mov r0, r0)
80023e80:	e24b301c 	sub	r3, fp, #28
80023e84:	e2833002 	add	r3, r3, #2
80023e88:	e3a0200e 	mov	r2, #14
80023e8c:	e51b1024 	ldr	r1, [fp, #-36]	; 0xffffffdc
80023e90:	e1a00003 	mov	r0, r3
80023e94:	ebfff143 	bl	800203a8 <strncpy>
80023e98:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80023e9c:	e6ff3073 	uxth	r3, r3
80023ea0:	e14b31bc 	strh	r3, [fp, #-28]	; 0xffffffe4
80023ea4:	e51b2008 	ldr	r2, [fp, #-8]
80023ea8:	e24b101c 	sub	r1, fp, #28
80023eac:	e3a03010 	mov	r3, #16
80023eb0:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
80023eb4:	ebfffeef 	bl	80023a78 <writei>
80023eb8:	e1a03000 	mov	r3, r0
80023ebc:	e3530010 	cmp	r3, #16
80023ec0:	0a000001 	beq	80023ecc <dirlink+0xfc>
80023ec4:	e59f0014 	ldr	r0, [pc, #20]	; 80023ee0 <dirlink+0x110>
80023ec8:	ebfff709 	bl	80021af4 <panic>
80023ecc:	e3a03000 	mov	r3, #0
80023ed0:	e1a00003 	mov	r0, r3
80023ed4:	e24bd004 	sub	sp, fp, #4
80023ed8:	e8bd8800 	pop	{fp, pc}
80023edc:	8002923c 	.word	0x8002923c
80023ee0:	8002924c 	.word	0x8002924c

80023ee4 <skipelem>:
80023ee4:	e92d4800 	push	{fp, lr}
80023ee8:	e28db004 	add	fp, sp, #4
80023eec:	e24dd010 	sub	sp, sp, #16
80023ef0:	e50b0010 	str	r0, [fp, #-16]
80023ef4:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
80023ef8:	ea000002 	b	80023f08 <skipelem+0x24>
80023efc:	e51b3010 	ldr	r3, [fp, #-16]
80023f00:	e2833001 	add	r3, r3, #1
80023f04:	e50b3010 	str	r3, [fp, #-16]
80023f08:	e51b3010 	ldr	r3, [fp, #-16]
80023f0c:	e5d33000 	ldrb	r3, [r3]
80023f10:	e353002f 	cmp	r3, #47	; 0x2f
80023f14:	0afffff8 	beq	80023efc <skipelem+0x18>
80023f18:	e51b3010 	ldr	r3, [fp, #-16]
80023f1c:	e5d33000 	ldrb	r3, [r3]
80023f20:	e3530000 	cmp	r3, #0
80023f24:	1a000001 	bne	80023f30 <skipelem+0x4c>
80023f28:	e3a03000 	mov	r3, #0
80023f2c:	ea00002c 	b	80023fe4 <skipelem+0x100>
80023f30:	e51b3010 	ldr	r3, [fp, #-16]
80023f34:	e50b3008 	str	r3, [fp, #-8]
80023f38:	ea000002 	b	80023f48 <skipelem+0x64>
80023f3c:	e51b3010 	ldr	r3, [fp, #-16]
80023f40:	e2833001 	add	r3, r3, #1
80023f44:	e50b3010 	str	r3, [fp, #-16]
80023f48:	e51b3010 	ldr	r3, [fp, #-16]
80023f4c:	e5d33000 	ldrb	r3, [r3]
80023f50:	e353002f 	cmp	r3, #47	; 0x2f
80023f54:	0a000003 	beq	80023f68 <skipelem+0x84>
80023f58:	e51b3010 	ldr	r3, [fp, #-16]
80023f5c:	e5d33000 	ldrb	r3, [r3]
80023f60:	e3530000 	cmp	r3, #0
80023f64:	1afffff4 	bne	80023f3c <skipelem+0x58>
80023f68:	e51b2010 	ldr	r2, [fp, #-16]
80023f6c:	e51b3008 	ldr	r3, [fp, #-8]
80023f70:	e0423003 	sub	r3, r2, r3
80023f74:	e50b300c 	str	r3, [fp, #-12]
80023f78:	e51b300c 	ldr	r3, [fp, #-12]
80023f7c:	e353000d 	cmp	r3, #13
80023f80:	da000004 	ble	80023f98 <skipelem+0xb4>
80023f84:	e3a0200e 	mov	r2, #14
80023f88:	e51b1008 	ldr	r1, [fp, #-8]
80023f8c:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
80023f90:	ebfff08b 	bl	800201c4 <memmove>
80023f94:	ea00000d 	b	80023fd0 <skipelem+0xec>
80023f98:	e51b300c 	ldr	r3, [fp, #-12]
80023f9c:	e1a02003 	mov	r2, r3
80023fa0:	e51b1008 	ldr	r1, [fp, #-8]
80023fa4:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
80023fa8:	ebfff085 	bl	800201c4 <memmove>
80023fac:	e51b300c 	ldr	r3, [fp, #-12]
80023fb0:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
80023fb4:	e0823003 	add	r3, r2, r3
80023fb8:	e3a02000 	mov	r2, #0
80023fbc:	e5c32000 	strb	r2, [r3]
80023fc0:	ea000002 	b	80023fd0 <skipelem+0xec>
80023fc4:	e51b3010 	ldr	r3, [fp, #-16]
80023fc8:	e2833001 	add	r3, r3, #1
80023fcc:	e50b3010 	str	r3, [fp, #-16]
80023fd0:	e51b3010 	ldr	r3, [fp, #-16]
80023fd4:	e5d33000 	ldrb	r3, [r3]
80023fd8:	e353002f 	cmp	r3, #47	; 0x2f
80023fdc:	0afffff8 	beq	80023fc4 <skipelem+0xe0>
80023fe0:	e51b3010 	ldr	r3, [fp, #-16]
80023fe4:	e1a00003 	mov	r0, r3
80023fe8:	e24bd004 	sub	sp, fp, #4
80023fec:	e8bd8800 	pop	{fp, pc}

80023ff0 <namex>:
80023ff0:	e92d4800 	push	{fp, lr}
80023ff4:	e28db004 	add	fp, sp, #4
80023ff8:	e24dd018 	sub	sp, sp, #24
80023ffc:	e50b0010 	str	r0, [fp, #-16]
80024000:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
80024004:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
80024008:	e51b3010 	ldr	r3, [fp, #-16]
8002400c:	e5d33000 	ldrb	r3, [r3]
80024010:	e353002f 	cmp	r3, #47	; 0x2f
80024014:	1a000004 	bne	8002402c <namex+0x3c>
80024018:	e3a01001 	mov	r1, #1
8002401c:	e3a00001 	mov	r0, #1
80024020:	ebfffc0b 	bl	80023054 <iget>
80024024:	e50b0008 	str	r0, [fp, #-8]
80024028:	ea00002b 	b	800240dc <namex+0xec>
8002402c:	e59f30f0 	ldr	r3, [pc, #240]	; 80024124 <namex+0x134>
80024030:	e5933000 	ldr	r3, [r3]
80024034:	e5933068 	ldr	r3, [r3, #104]	; 0x68
80024038:	e1a00003 	mov	r0, r3
8002403c:	ebfffc54 	bl	80023194 <idup>
80024040:	e50b0008 	str	r0, [fp, #-8]
80024044:	ea000024 	b	800240dc <namex+0xec>
80024048:	e51b0008 	ldr	r0, [fp, #-8]
8002404c:	ebfffc62 	bl	800231dc <ilock>
80024050:	e51b3008 	ldr	r3, [fp, #-8]
80024054:	e1d331f0 	ldrsh	r3, [r3, #16]
80024058:	e3530001 	cmp	r3, #1
8002405c:	0a000003 	beq	80024070 <namex+0x80>
80024060:	e51b0008 	ldr	r0, [fp, #-8]
80024064:	ebfffd1d 	bl	800234e0 <iunlockput>
80024068:	e3a03000 	mov	r3, #0
8002406c:	ea000029 	b	80024118 <namex+0x128>
80024070:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80024074:	e3530000 	cmp	r3, #0
80024078:	0a000007 	beq	8002409c <namex+0xac>
8002407c:	e51b3010 	ldr	r3, [fp, #-16]
80024080:	e5d33000 	ldrb	r3, [r3]
80024084:	e3530000 	cmp	r3, #0
80024088:	1a000003 	bne	8002409c <namex+0xac>
8002408c:	e51b0008 	ldr	r0, [fp, #-8]
80024090:	ebfffcb5 	bl	8002336c <iunlock>
80024094:	e51b3008 	ldr	r3, [fp, #-8]
80024098:	ea00001e 	b	80024118 <namex+0x128>
8002409c:	e3a02000 	mov	r2, #0
800240a0:	e51b1018 	ldr	r1, [fp, #-24]	; 0xffffffe8
800240a4:	e51b0008 	ldr	r0, [fp, #-8]
800240a8:	ebffff06 	bl	80023cc8 <dirlookup>
800240ac:	e50b000c 	str	r0, [fp, #-12]
800240b0:	e51b300c 	ldr	r3, [fp, #-12]
800240b4:	e3530000 	cmp	r3, #0
800240b8:	1a000003 	bne	800240cc <namex+0xdc>
800240bc:	e51b0008 	ldr	r0, [fp, #-8]
800240c0:	ebfffd06 	bl	800234e0 <iunlockput>
800240c4:	e3a03000 	mov	r3, #0
800240c8:	ea000012 	b	80024118 <namex+0x128>
800240cc:	e51b0008 	ldr	r0, [fp, #-8]
800240d0:	ebfffd02 	bl	800234e0 <iunlockput>
800240d4:	e51b300c 	ldr	r3, [fp, #-12]
800240d8:	e50b3008 	str	r3, [fp, #-8]
800240dc:	e51b1018 	ldr	r1, [fp, #-24]	; 0xffffffe8
800240e0:	e51b0010 	ldr	r0, [fp, #-16]
800240e4:	ebffff7e 	bl	80023ee4 <skipelem>
800240e8:	e50b0010 	str	r0, [fp, #-16]
800240ec:	e51b3010 	ldr	r3, [fp, #-16]
800240f0:	e3530000 	cmp	r3, #0
800240f4:	1affffd3 	bne	80024048 <namex+0x58>
800240f8:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
800240fc:	e3530000 	cmp	r3, #0
80024100:	0a000003 	beq	80024114 <namex+0x124>
80024104:	e51b0008 	ldr	r0, [fp, #-8]
80024108:	ebfffcb9 	bl	800233f4 <iput>
8002410c:	e3a03000 	mov	r3, #0
80024110:	ea000000 	b	80024118 <namex+0x128>
80024114:	e51b3008 	ldr	r3, [fp, #-8]
80024118:	e1a00003 	mov	r0, r3
8002411c:	e24bd004 	sub	sp, fp, #4
80024120:	e8bd8800 	pop	{fp, pc}
80024124:	800af658 	.word	0x800af658

80024128 <namei>:
80024128:	e92d4800 	push	{fp, lr}
8002412c:	e28db004 	add	fp, sp, #4
80024130:	e24dd018 	sub	sp, sp, #24
80024134:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
80024138:	e24b3014 	sub	r3, fp, #20
8002413c:	e1a02003 	mov	r2, r3
80024140:	e3a01000 	mov	r1, #0
80024144:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
80024148:	ebffffa8 	bl	80023ff0 <namex>
8002414c:	e1a03000 	mov	r3, r0
80024150:	e1a00003 	mov	r0, r3
80024154:	e24bd004 	sub	sp, fp, #4
80024158:	e8bd8800 	pop	{fp, pc}

8002415c <nameiparent>:
8002415c:	e92d4800 	push	{fp, lr}
80024160:	e28db004 	add	fp, sp, #4
80024164:	e24dd008 	sub	sp, sp, #8
80024168:	e50b0008 	str	r0, [fp, #-8]
8002416c:	e50b100c 	str	r1, [fp, #-12]
80024170:	e51b200c 	ldr	r2, [fp, #-12]
80024174:	e3a01001 	mov	r1, #1
80024178:	e51b0008 	ldr	r0, [fp, #-8]
8002417c:	ebffff9b 	bl	80023ff0 <namex>
80024180:	e1a03000 	mov	r3, r0
80024184:	e1a00003 	mov	r0, r3
80024188:	e24bd004 	sub	sp, fp, #4
8002418c:	e8bd8800 	pop	{fp, pc}

80024190 <initlog>:
80024190:	e92d4800 	push	{fp, lr}
80024194:	e28db004 	add	fp, sp, #4
80024198:	e24dd010 	sub	sp, sp, #16
8002419c:	e59f1058 	ldr	r1, [pc, #88]	; 800241fc <initlog+0x6c>
800241a0:	e59f0058 	ldr	r0, [pc, #88]	; 80024200 <initlog+0x70>
800241a4:	eb0006ec 	bl	80025d5c <initlock>
800241a8:	e24b3014 	sub	r3, fp, #20
800241ac:	e1a01003 	mov	r1, r3
800241b0:	e3a00001 	mov	r0, #1
800241b4:	ebfffa36 	bl	80022a94 <readsb>
800241b8:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
800241bc:	e51b3008 	ldr	r3, [fp, #-8]
800241c0:	e0423003 	sub	r3, r2, r3
800241c4:	e1a02003 	mov	r2, r3
800241c8:	e59f3030 	ldr	r3, [pc, #48]	; 80024200 <initlog+0x70>
800241cc:	e5832034 	str	r2, [r3, #52]	; 0x34
800241d0:	e51b3008 	ldr	r3, [fp, #-8]
800241d4:	e1a02003 	mov	r2, r3
800241d8:	e59f3020 	ldr	r3, [pc, #32]	; 80024200 <initlog+0x70>
800241dc:	e5832038 	str	r2, [r3, #56]	; 0x38
800241e0:	e59f3018 	ldr	r3, [pc, #24]	; 80024200 <initlog+0x70>
800241e4:	e3a02001 	mov	r2, #1
800241e8:	e5832040 	str	r2, [r3, #64]	; 0x40
800241ec:	eb00009b 	bl	80024460 <recover_from_log>
800241f0:	e1a00000 	nop			; (mov r0, r0)
800241f4:	e24bd004 	sub	sp, fp, #4
800241f8:	e8bd8800 	pop	{fp, pc}
800241fc:	80029254 	.word	0x80029254
80024200:	800ad4c4 	.word	0x800ad4c4

80024204 <install_trans>:
80024204:	e92d4800 	push	{fp, lr}
80024208:	e28db004 	add	fp, sp, #4
8002420c:	e24dd010 	sub	sp, sp, #16
80024210:	e3a03000 	mov	r3, #0
80024214:	e50b3008 	str	r3, [fp, #-8]
80024218:	ea000026 	b	800242b8 <install_trans+0xb4>
8002421c:	e59f30b8 	ldr	r3, [pc, #184]	; 800242dc <install_trans+0xd8>
80024220:	e5933040 	ldr	r3, [r3, #64]	; 0x40
80024224:	e1a00003 	mov	r0, r3
80024228:	e59f30ac 	ldr	r3, [pc, #172]	; 800242dc <install_trans+0xd8>
8002422c:	e5932034 	ldr	r2, [r3, #52]	; 0x34
80024230:	e51b3008 	ldr	r3, [fp, #-8]
80024234:	e0823003 	add	r3, r2, r3
80024238:	e2833001 	add	r3, r3, #1
8002423c:	e1a01003 	mov	r1, r3
80024240:	ebfff231 	bl	80020b0c <bread>
80024244:	e50b000c 	str	r0, [fp, #-12]
80024248:	e59f308c 	ldr	r3, [pc, #140]	; 800242dc <install_trans+0xd8>
8002424c:	e5933040 	ldr	r3, [r3, #64]	; 0x40
80024250:	e1a00003 	mov	r0, r3
80024254:	e59f2080 	ldr	r2, [pc, #128]	; 800242dc <install_trans+0xd8>
80024258:	e51b3008 	ldr	r3, [fp, #-8]
8002425c:	e2833010 	add	r3, r3, #16
80024260:	e1a03103 	lsl	r3, r3, #2
80024264:	e0823003 	add	r3, r2, r3
80024268:	e5933008 	ldr	r3, [r3, #8]
8002426c:	e1a01003 	mov	r1, r3
80024270:	ebfff225 	bl	80020b0c <bread>
80024274:	e50b0010 	str	r0, [fp, #-16]
80024278:	e51b3010 	ldr	r3, [fp, #-16]
8002427c:	e2830018 	add	r0, r3, #24
80024280:	e51b300c 	ldr	r3, [fp, #-12]
80024284:	e2833018 	add	r3, r3, #24
80024288:	e3a02c02 	mov	r2, #512	; 0x200
8002428c:	e1a01003 	mov	r1, r3
80024290:	ebffefcb 	bl	800201c4 <memmove>
80024294:	e51b0010 	ldr	r0, [fp, #-16]
80024298:	ebfff22f 	bl	80020b5c <bwrite>
8002429c:	e51b000c 	ldr	r0, [fp, #-12]
800242a0:	ebfff243 	bl	80020bb4 <brelse>
800242a4:	e51b0010 	ldr	r0, [fp, #-16]
800242a8:	ebfff241 	bl	80020bb4 <brelse>
800242ac:	e51b3008 	ldr	r3, [fp, #-8]
800242b0:	e2833001 	add	r3, r3, #1
800242b4:	e50b3008 	str	r3, [fp, #-8]
800242b8:	e59f301c 	ldr	r3, [pc, #28]	; 800242dc <install_trans+0xd8>
800242bc:	e5933044 	ldr	r3, [r3, #68]	; 0x44
800242c0:	e51b2008 	ldr	r2, [fp, #-8]
800242c4:	e1520003 	cmp	r2, r3
800242c8:	baffffd3 	blt	8002421c <install_trans+0x18>
800242cc:	e1a00000 	nop			; (mov r0, r0)
800242d0:	e1a00000 	nop			; (mov r0, r0)
800242d4:	e24bd004 	sub	sp, fp, #4
800242d8:	e8bd8800 	pop	{fp, pc}
800242dc:	800ad4c4 	.word	0x800ad4c4

800242e0 <read_head>:
800242e0:	e92d4800 	push	{fp, lr}
800242e4:	e28db004 	add	fp, sp, #4
800242e8:	e24dd010 	sub	sp, sp, #16
800242ec:	e59f30a4 	ldr	r3, [pc, #164]	; 80024398 <read_head+0xb8>
800242f0:	e5933040 	ldr	r3, [r3, #64]	; 0x40
800242f4:	e1a02003 	mov	r2, r3
800242f8:	e59f3098 	ldr	r3, [pc, #152]	; 80024398 <read_head+0xb8>
800242fc:	e5933034 	ldr	r3, [r3, #52]	; 0x34
80024300:	e1a01003 	mov	r1, r3
80024304:	e1a00002 	mov	r0, r2
80024308:	ebfff1ff 	bl	80020b0c <bread>
8002430c:	e50b000c 	str	r0, [fp, #-12]
80024310:	e51b300c 	ldr	r3, [fp, #-12]
80024314:	e2833018 	add	r3, r3, #24
80024318:	e50b3010 	str	r3, [fp, #-16]
8002431c:	e51b3010 	ldr	r3, [fp, #-16]
80024320:	e5933000 	ldr	r3, [r3]
80024324:	e59f206c 	ldr	r2, [pc, #108]	; 80024398 <read_head+0xb8>
80024328:	e5823044 	str	r3, [r2, #68]	; 0x44
8002432c:	e3a03000 	mov	r3, #0
80024330:	e50b3008 	str	r3, [fp, #-8]
80024334:	ea00000d 	b	80024370 <read_head+0x90>
80024338:	e51b2010 	ldr	r2, [fp, #-16]
8002433c:	e51b3008 	ldr	r3, [fp, #-8]
80024340:	e1a03103 	lsl	r3, r3, #2
80024344:	e0823003 	add	r3, r2, r3
80024348:	e5932004 	ldr	r2, [r3, #4]
8002434c:	e59f1044 	ldr	r1, [pc, #68]	; 80024398 <read_head+0xb8>
80024350:	e51b3008 	ldr	r3, [fp, #-8]
80024354:	e2833010 	add	r3, r3, #16
80024358:	e1a03103 	lsl	r3, r3, #2
8002435c:	e0813003 	add	r3, r1, r3
80024360:	e5832008 	str	r2, [r3, #8]
80024364:	e51b3008 	ldr	r3, [fp, #-8]
80024368:	e2833001 	add	r3, r3, #1
8002436c:	e50b3008 	str	r3, [fp, #-8]
80024370:	e59f3020 	ldr	r3, [pc, #32]	; 80024398 <read_head+0xb8>
80024374:	e5933044 	ldr	r3, [r3, #68]	; 0x44
80024378:	e51b2008 	ldr	r2, [fp, #-8]
8002437c:	e1520003 	cmp	r2, r3
80024380:	baffffec 	blt	80024338 <read_head+0x58>
80024384:	e51b000c 	ldr	r0, [fp, #-12]
80024388:	ebfff209 	bl	80020bb4 <brelse>
8002438c:	e1a00000 	nop			; (mov r0, r0)
80024390:	e24bd004 	sub	sp, fp, #4
80024394:	e8bd8800 	pop	{fp, pc}
80024398:	800ad4c4 	.word	0x800ad4c4

8002439c <write_head>:
8002439c:	e92d4800 	push	{fp, lr}
800243a0:	e28db004 	add	fp, sp, #4
800243a4:	e24dd010 	sub	sp, sp, #16
800243a8:	e59f30ac 	ldr	r3, [pc, #172]	; 8002445c <write_head+0xc0>
800243ac:	e5933040 	ldr	r3, [r3, #64]	; 0x40
800243b0:	e1a02003 	mov	r2, r3
800243b4:	e59f30a0 	ldr	r3, [pc, #160]	; 8002445c <write_head+0xc0>
800243b8:	e5933034 	ldr	r3, [r3, #52]	; 0x34
800243bc:	e1a01003 	mov	r1, r3
800243c0:	e1a00002 	mov	r0, r2
800243c4:	ebfff1d0 	bl	80020b0c <bread>
800243c8:	e50b000c 	str	r0, [fp, #-12]
800243cc:	e51b300c 	ldr	r3, [fp, #-12]
800243d0:	e2833018 	add	r3, r3, #24
800243d4:	e50b3010 	str	r3, [fp, #-16]
800243d8:	e59f307c 	ldr	r3, [pc, #124]	; 8002445c <write_head+0xc0>
800243dc:	e5932044 	ldr	r2, [r3, #68]	; 0x44
800243e0:	e51b3010 	ldr	r3, [fp, #-16]
800243e4:	e5832000 	str	r2, [r3]
800243e8:	e3a03000 	mov	r3, #0
800243ec:	e50b3008 	str	r3, [fp, #-8]
800243f0:	ea00000d 	b	8002442c <write_head+0x90>
800243f4:	e59f2060 	ldr	r2, [pc, #96]	; 8002445c <write_head+0xc0>
800243f8:	e51b3008 	ldr	r3, [fp, #-8]
800243fc:	e2833010 	add	r3, r3, #16
80024400:	e1a03103 	lsl	r3, r3, #2
80024404:	e0823003 	add	r3, r2, r3
80024408:	e5932008 	ldr	r2, [r3, #8]
8002440c:	e51b1010 	ldr	r1, [fp, #-16]
80024410:	e51b3008 	ldr	r3, [fp, #-8]
80024414:	e1a03103 	lsl	r3, r3, #2
80024418:	e0813003 	add	r3, r1, r3
8002441c:	e5832004 	str	r2, [r3, #4]
80024420:	e51b3008 	ldr	r3, [fp, #-8]
80024424:	e2833001 	add	r3, r3, #1
80024428:	e50b3008 	str	r3, [fp, #-8]
8002442c:	e59f3028 	ldr	r3, [pc, #40]	; 8002445c <write_head+0xc0>
80024430:	e5933044 	ldr	r3, [r3, #68]	; 0x44
80024434:	e51b2008 	ldr	r2, [fp, #-8]
80024438:	e1520003 	cmp	r2, r3
8002443c:	baffffec 	blt	800243f4 <write_head+0x58>
80024440:	e51b000c 	ldr	r0, [fp, #-12]
80024444:	ebfff1c4 	bl	80020b5c <bwrite>
80024448:	e51b000c 	ldr	r0, [fp, #-12]
8002444c:	ebfff1d8 	bl	80020bb4 <brelse>
80024450:	e1a00000 	nop			; (mov r0, r0)
80024454:	e24bd004 	sub	sp, fp, #4
80024458:	e8bd8800 	pop	{fp, pc}
8002445c:	800ad4c4 	.word	0x800ad4c4

80024460 <recover_from_log>:
80024460:	e92d4800 	push	{fp, lr}
80024464:	e28db004 	add	fp, sp, #4
80024468:	ebffff9c 	bl	800242e0 <read_head>
8002446c:	ebffff64 	bl	80024204 <install_trans>
80024470:	e59f3010 	ldr	r3, [pc, #16]	; 80024488 <recover_from_log+0x28>
80024474:	e3a02000 	mov	r2, #0
80024478:	e5832044 	str	r2, [r3, #68]	; 0x44
8002447c:	ebffffc6 	bl	8002439c <write_head>
80024480:	e1a00000 	nop			; (mov r0, r0)
80024484:	e8bd8800 	pop	{fp, pc}
80024488:	800ad4c4 	.word	0x800ad4c4

8002448c <begin_trans>:
8002448c:	e92d4800 	push	{fp, lr}
80024490:	e28db004 	add	fp, sp, #4
80024494:	e59f003c 	ldr	r0, [pc, #60]	; 800244d8 <begin_trans+0x4c>
80024498:	eb000641 	bl	80025da4 <acquire>
8002449c:	ea000002 	b	800244ac <begin_trans+0x20>
800244a0:	e59f1030 	ldr	r1, [pc, #48]	; 800244d8 <begin_trans+0x4c>
800244a4:	e59f002c 	ldr	r0, [pc, #44]	; 800244d8 <begin_trans+0x4c>
800244a8:	eb00051b 	bl	8002591c <sleep>
800244ac:	e59f3024 	ldr	r3, [pc, #36]	; 800244d8 <begin_trans+0x4c>
800244b0:	e593303c 	ldr	r3, [r3, #60]	; 0x3c
800244b4:	e3530000 	cmp	r3, #0
800244b8:	1afffff8 	bne	800244a0 <begin_trans+0x14>
800244bc:	e59f3014 	ldr	r3, [pc, #20]	; 800244d8 <begin_trans+0x4c>
800244c0:	e3a02001 	mov	r2, #1
800244c4:	e583203c 	str	r2, [r3, #60]	; 0x3c
800244c8:	e59f0008 	ldr	r0, [pc, #8]	; 800244d8 <begin_trans+0x4c>
800244cc:	eb00063f 	bl	80025dd0 <release>
800244d0:	e1a00000 	nop			; (mov r0, r0)
800244d4:	e8bd8800 	pop	{fp, pc}
800244d8:	800ad4c4 	.word	0x800ad4c4

800244dc <commit_trans>:
800244dc:	e92d4800 	push	{fp, lr}
800244e0:	e28db004 	add	fp, sp, #4
800244e4:	e59f304c 	ldr	r3, [pc, #76]	; 80024538 <commit_trans+0x5c>
800244e8:	e5933044 	ldr	r3, [r3, #68]	; 0x44
800244ec:	e3530000 	cmp	r3, #0
800244f0:	da000005 	ble	8002450c <commit_trans+0x30>
800244f4:	ebffffa8 	bl	8002439c <write_head>
800244f8:	ebffff41 	bl	80024204 <install_trans>
800244fc:	e59f3034 	ldr	r3, [pc, #52]	; 80024538 <commit_trans+0x5c>
80024500:	e3a02000 	mov	r2, #0
80024504:	e5832044 	str	r2, [r3, #68]	; 0x44
80024508:	ebffffa3 	bl	8002439c <write_head>
8002450c:	e59f0024 	ldr	r0, [pc, #36]	; 80024538 <commit_trans+0x5c>
80024510:	eb000623 	bl	80025da4 <acquire>
80024514:	e59f301c 	ldr	r3, [pc, #28]	; 80024538 <commit_trans+0x5c>
80024518:	e3a02000 	mov	r2, #0
8002451c:	e583203c 	str	r2, [r3, #60]	; 0x3c
80024520:	e59f0010 	ldr	r0, [pc, #16]	; 80024538 <commit_trans+0x5c>
80024524:	eb000551 	bl	80025a70 <wakeup>
80024528:	e59f0008 	ldr	r0, [pc, #8]	; 80024538 <commit_trans+0x5c>
8002452c:	eb000627 	bl	80025dd0 <release>
80024530:	e1a00000 	nop			; (mov r0, r0)
80024534:	e8bd8800 	pop	{fp, pc}
80024538:	800ad4c4 	.word	0x800ad4c4

8002453c <log_write>:
8002453c:	e92d4800 	push	{fp, lr}
80024540:	e28db004 	add	fp, sp, #4
80024544:	e24dd010 	sub	sp, sp, #16
80024548:	e50b0010 	str	r0, [fp, #-16]
8002454c:	e59f3164 	ldr	r3, [pc, #356]	; 800246b8 <log_write+0x17c>
80024550:	e5933044 	ldr	r3, [r3, #68]	; 0x44
80024554:	e3530009 	cmp	r3, #9
80024558:	ca000006 	bgt	80024578 <log_write+0x3c>
8002455c:	e59f3154 	ldr	r3, [pc, #340]	; 800246b8 <log_write+0x17c>
80024560:	e5932044 	ldr	r2, [r3, #68]	; 0x44
80024564:	e59f314c 	ldr	r3, [pc, #332]	; 800246b8 <log_write+0x17c>
80024568:	e5933038 	ldr	r3, [r3, #56]	; 0x38
8002456c:	e2433001 	sub	r3, r3, #1
80024570:	e1520003 	cmp	r2, r3
80024574:	ba000001 	blt	80024580 <log_write+0x44>
80024578:	e59f013c 	ldr	r0, [pc, #316]	; 800246bc <log_write+0x180>
8002457c:	ebfff55c 	bl	80021af4 <panic>
80024580:	e59f3130 	ldr	r3, [pc, #304]	; 800246b8 <log_write+0x17c>
80024584:	e593303c 	ldr	r3, [r3, #60]	; 0x3c
80024588:	e3530000 	cmp	r3, #0
8002458c:	1a000001 	bne	80024598 <log_write+0x5c>
80024590:	e59f0128 	ldr	r0, [pc, #296]	; 800246c0 <log_write+0x184>
80024594:	ebfff556 	bl	80021af4 <panic>
80024598:	e3a03000 	mov	r3, #0
8002459c:	e50b3008 	str	r3, [fp, #-8]
800245a0:	ea00000d 	b	800245dc <log_write+0xa0>
800245a4:	e59f210c 	ldr	r2, [pc, #268]	; 800246b8 <log_write+0x17c>
800245a8:	e51b3008 	ldr	r3, [fp, #-8]
800245ac:	e2833010 	add	r3, r3, #16
800245b0:	e1a03103 	lsl	r3, r3, #2
800245b4:	e0823003 	add	r3, r2, r3
800245b8:	e5933008 	ldr	r3, [r3, #8]
800245bc:	e1a02003 	mov	r2, r3
800245c0:	e51b3010 	ldr	r3, [fp, #-16]
800245c4:	e5933008 	ldr	r3, [r3, #8]
800245c8:	e1520003 	cmp	r2, r3
800245cc:	0a000008 	beq	800245f4 <log_write+0xb8>
800245d0:	e51b3008 	ldr	r3, [fp, #-8]
800245d4:	e2833001 	add	r3, r3, #1
800245d8:	e50b3008 	str	r3, [fp, #-8]
800245dc:	e59f30d4 	ldr	r3, [pc, #212]	; 800246b8 <log_write+0x17c>
800245e0:	e5933044 	ldr	r3, [r3, #68]	; 0x44
800245e4:	e51b2008 	ldr	r2, [fp, #-8]
800245e8:	e1520003 	cmp	r2, r3
800245ec:	baffffec 	blt	800245a4 <log_write+0x68>
800245f0:	ea000000 	b	800245f8 <log_write+0xbc>
800245f4:	e1a00000 	nop			; (mov r0, r0)
800245f8:	e51b3010 	ldr	r3, [fp, #-16]
800245fc:	e5933008 	ldr	r3, [r3, #8]
80024600:	e1a01003 	mov	r1, r3
80024604:	e59f20ac 	ldr	r2, [pc, #172]	; 800246b8 <log_write+0x17c>
80024608:	e51b3008 	ldr	r3, [fp, #-8]
8002460c:	e2833010 	add	r3, r3, #16
80024610:	e1a03103 	lsl	r3, r3, #2
80024614:	e0823003 	add	r3, r2, r3
80024618:	e5831008 	str	r1, [r3, #8]
8002461c:	e51b3010 	ldr	r3, [fp, #-16]
80024620:	e5930004 	ldr	r0, [r3, #4]
80024624:	e59f308c 	ldr	r3, [pc, #140]	; 800246b8 <log_write+0x17c>
80024628:	e5932034 	ldr	r2, [r3, #52]	; 0x34
8002462c:	e51b3008 	ldr	r3, [fp, #-8]
80024630:	e0823003 	add	r3, r2, r3
80024634:	e2833001 	add	r3, r3, #1
80024638:	e1a01003 	mov	r1, r3
8002463c:	ebfff132 	bl	80020b0c <bread>
80024640:	e50b000c 	str	r0, [fp, #-12]
80024644:	e51b300c 	ldr	r3, [fp, #-12]
80024648:	e2830018 	add	r0, r3, #24
8002464c:	e51b3010 	ldr	r3, [fp, #-16]
80024650:	e2833018 	add	r3, r3, #24
80024654:	e3a02c02 	mov	r2, #512	; 0x200
80024658:	e1a01003 	mov	r1, r3
8002465c:	ebffeed8 	bl	800201c4 <memmove>
80024660:	e51b000c 	ldr	r0, [fp, #-12]
80024664:	ebfff13c 	bl	80020b5c <bwrite>
80024668:	e51b000c 	ldr	r0, [fp, #-12]
8002466c:	ebfff150 	bl	80020bb4 <brelse>
80024670:	e59f3040 	ldr	r3, [pc, #64]	; 800246b8 <log_write+0x17c>
80024674:	e5933044 	ldr	r3, [r3, #68]	; 0x44
80024678:	e51b2008 	ldr	r2, [fp, #-8]
8002467c:	e1520003 	cmp	r2, r3
80024680:	1a000004 	bne	80024698 <log_write+0x15c>
80024684:	e59f302c 	ldr	r3, [pc, #44]	; 800246b8 <log_write+0x17c>
80024688:	e5933044 	ldr	r3, [r3, #68]	; 0x44
8002468c:	e2833001 	add	r3, r3, #1
80024690:	e59f2020 	ldr	r2, [pc, #32]	; 800246b8 <log_write+0x17c>
80024694:	e5823044 	str	r3, [r2, #68]	; 0x44
80024698:	e51b3010 	ldr	r3, [fp, #-16]
8002469c:	e5933000 	ldr	r3, [r3]
800246a0:	e3832004 	orr	r2, r3, #4
800246a4:	e51b3010 	ldr	r3, [fp, #-16]
800246a8:	e5832000 	str	r2, [r3]
800246ac:	e1a00000 	nop			; (mov r0, r0)
800246b0:	e24bd004 	sub	sp, fp, #4
800246b4:	e8bd8800 	pop	{fp, pc}
800246b8:	800ad4c4 	.word	0x800ad4c4
800246bc:	80029258 	.word	0x80029258
800246c0:	80029270 	.word	0x80029270

800246c4 <kmain>:
800246c4:	e92d4800 	push	{fp, lr}
800246c8:	e28db004 	add	fp, sp, #4
800246cc:	e24dd008 	sub	sp, sp, #8
800246d0:	e59f30a4 	ldr	r3, [pc, #164]	; 8002477c <kmain+0xb8>
800246d4:	e59f20a4 	ldr	r2, [pc, #164]	; 80024780 <kmain+0xbc>
800246d8:	e5832000 	str	r2, [r3]
800246dc:	e59f00a0 	ldr	r0, [pc, #160]	; 80024784 <kmain+0xc0>
800246e0:	eb001128 	bl	80028b88 <uart_init>
800246e4:	e59f309c 	ldr	r3, [pc, #156]	; 80024788 <kmain+0xc4>
800246e8:	e50b3008 	str	r3, [fp, #-8]
800246ec:	eb000d23 	bl	80027b80 <init_vmm>
800246f0:	e59f3094 	ldr	r3, [pc, #148]	; 8002478c <kmain+0xc8>
800246f4:	e2833fff 	add	r3, r3, #1020	; 0x3fc
800246f8:	e2833003 	add	r3, r3, #3
800246fc:	e3c33fff 	bic	r3, r3, #1020	; 0x3fc
80024700:	e3c33003 	bic	r3, r3, #3
80024704:	e51b1008 	ldr	r1, [fp, #-8]
80024708:	e1a00003 	mov	r0, r3
8002470c:	eb000d4f 	bl	80027c50 <kpt_freerange>
80024710:	e51b3008 	ldr	r3, [fp, #-8]
80024714:	e2833b01 	add	r3, r3, #1024	; 0x400
80024718:	e59f1070 	ldr	r1, [pc, #112]	; 80024790 <kmain+0xcc>
8002471c:	e1a00003 	mov	r0, r3
80024720:	eb000d4a 	bl	80027c50 <kpt_freerange>
80024724:	e3a01302 	mov	r1, #134217728	; 0x8000000
80024728:	e3a00601 	mov	r0, #1048576	; 0x100000
8002472c:	eb001010 	bl	80028774 <paging_init>
80024730:	ebfff19e 	bl	80020db0 <kmem_init>
80024734:	e3a01322 	mov	r1, #-2013265920	; 0x88000000
80024738:	e59f0050 	ldr	r0, [pc, #80]	; 80024790 <kmain+0xcc>
8002473c:	ebfff1a4 	bl	80020dd4 <kmem_init2>
80024740:	eb000c12 	bl	80027790 <trap_init>
80024744:	e59f0048 	ldr	r0, [pc, #72]	; 80024794 <kmain+0xd0>
80024748:	eb00102a 	bl	800287f8 <pic_init>
8002474c:	eb00113e 	bl	80028c4c <uart_enable_rx>
80024750:	ebfff63e 	bl	80022050 <consoleinit>
80024754:	eb0001b7 	bl	80024e38 <pinit>
80024758:	ebfff05a 	bl	800208c8 <binit>
8002475c:	ebfff788 	bl	80022584 <fileinit>
80024760:	ebfff9ba 	bl	80022e50 <iinit>
80024764:	eb00000b 	bl	80024798 <ideinit>
80024768:	e3a0000a 	mov	r0, #10
8002476c:	eb0010b4 	bl	80028a44 <timer_init>
80024770:	ebffef7e 	bl	80020570 <sti>
80024774:	eb000224 	bl	8002500c <userinit>
80024778:	eb0003dd 	bl	800256f4 <scheduler>
8002477c:	800ad614 	.word	0x800ad614
80024780:	800ad534 	.word	0x800ad534
80024784:	901f1000 	.word	0x901f1000
80024788:	800f0000 	.word	0x800f0000
8002478c:	800b0000 	.word	0x800b0000
80024790:	80100000 	.word	0x80100000
80024794:	90140000 	.word	0x90140000

80024798 <ideinit>:
80024798:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
8002479c:	e28db000 	add	fp, sp, #0
800247a0:	e59f3028 	ldr	r3, [pc, #40]	; 800247d0 <ideinit+0x38>
800247a4:	e59f2028 	ldr	r2, [pc, #40]	; 800247d4 <ideinit+0x3c>
800247a8:	e5832000 	str	r2, [r3]
800247ac:	e59f3024 	ldr	r3, [pc, #36]	; 800247d8 <ideinit+0x40>
800247b0:	e1a034a3 	lsr	r3, r3, #9
800247b4:	e1a02003 	mov	r2, r3
800247b8:	e59f301c 	ldr	r3, [pc, #28]	; 800247dc <ideinit+0x44>
800247bc:	e5832000 	str	r2, [r3]
800247c0:	e1a00000 	nop			; (mov r0, r0)
800247c4:	e28bd000 	add	sp, fp, #0
800247c8:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
800247cc:	e12fff1e 	bx	lr
800247d0:	800ad61c 	.word	0x800ad61c
800247d4:	8002a0dc 	.word	0x8002a0dc
800247d8:	00080000 	.word	0x00080000
800247dc:	800ad618 	.word	0x800ad618

800247e0 <ideintr>:
800247e0:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
800247e4:	e28db000 	add	fp, sp, #0
800247e8:	e1a00000 	nop			; (mov r0, r0)
800247ec:	e28bd000 	add	sp, fp, #0
800247f0:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
800247f4:	e12fff1e 	bx	lr

800247f8 <iderw>:
800247f8:	e92d4800 	push	{fp, lr}
800247fc:	e28db004 	add	fp, sp, #4
80024800:	e24dd010 	sub	sp, sp, #16
80024804:	e50b0010 	str	r0, [fp, #-16]
80024808:	e51b3010 	ldr	r3, [fp, #-16]
8002480c:	e5933000 	ldr	r3, [r3]
80024810:	e2033001 	and	r3, r3, #1
80024814:	e3530000 	cmp	r3, #0
80024818:	1a000001 	bne	80024824 <iderw+0x2c>
8002481c:	e59f00ec 	ldr	r0, [pc, #236]	; 80024910 <iderw+0x118>
80024820:	ebfff4b3 	bl	80021af4 <panic>
80024824:	e51b3010 	ldr	r3, [fp, #-16]
80024828:	e5933000 	ldr	r3, [r3]
8002482c:	e2033006 	and	r3, r3, #6
80024830:	e3530002 	cmp	r3, #2
80024834:	1a000001 	bne	80024840 <iderw+0x48>
80024838:	e59f00d4 	ldr	r0, [pc, #212]	; 80024914 <iderw+0x11c>
8002483c:	ebfff4ac 	bl	80021af4 <panic>
80024840:	e51b3010 	ldr	r3, [fp, #-16]
80024844:	e5933004 	ldr	r3, [r3, #4]
80024848:	e3530001 	cmp	r3, #1
8002484c:	0a000001 	beq	80024858 <iderw+0x60>
80024850:	e59f00c0 	ldr	r0, [pc, #192]	; 80024918 <iderw+0x120>
80024854:	ebfff4a6 	bl	80021af4 <panic>
80024858:	e51b3010 	ldr	r3, [fp, #-16]
8002485c:	e5933008 	ldr	r3, [r3, #8]
80024860:	e59f20b4 	ldr	r2, [pc, #180]	; 8002491c <iderw+0x124>
80024864:	e5922000 	ldr	r2, [r2]
80024868:	e1530002 	cmp	r3, r2
8002486c:	3a000001 	bcc	80024878 <iderw+0x80>
80024870:	e59f00a8 	ldr	r0, [pc, #168]	; 80024920 <iderw+0x128>
80024874:	ebfff49e 	bl	80021af4 <panic>
80024878:	e59f30a4 	ldr	r3, [pc, #164]	; 80024924 <iderw+0x12c>
8002487c:	e5932000 	ldr	r2, [r3]
80024880:	e51b3010 	ldr	r3, [fp, #-16]
80024884:	e5933008 	ldr	r3, [r3, #8]
80024888:	e1a03483 	lsl	r3, r3, #9
8002488c:	e0823003 	add	r3, r2, r3
80024890:	e50b3008 	str	r3, [fp, #-8]
80024894:	e51b3010 	ldr	r3, [fp, #-16]
80024898:	e5933000 	ldr	r3, [r3]
8002489c:	e2033004 	and	r3, r3, #4
800248a0:	e3530000 	cmp	r3, #0
800248a4:	0a00000b 	beq	800248d8 <iderw+0xe0>
800248a8:	e51b3010 	ldr	r3, [fp, #-16]
800248ac:	e5933000 	ldr	r3, [r3]
800248b0:	e3c32004 	bic	r2, r3, #4
800248b4:	e51b3010 	ldr	r3, [fp, #-16]
800248b8:	e5832000 	str	r2, [r3]
800248bc:	e51b3010 	ldr	r3, [fp, #-16]
800248c0:	e2833018 	add	r3, r3, #24
800248c4:	e3a02c02 	mov	r2, #512	; 0x200
800248c8:	e1a01003 	mov	r1, r3
800248cc:	e51b0008 	ldr	r0, [fp, #-8]
800248d0:	ebffee3b 	bl	800201c4 <memmove>
800248d4:	ea000005 	b	800248f0 <iderw+0xf8>
800248d8:	e51b3010 	ldr	r3, [fp, #-16]
800248dc:	e2833018 	add	r3, r3, #24
800248e0:	e3a02c02 	mov	r2, #512	; 0x200
800248e4:	e51b1008 	ldr	r1, [fp, #-8]
800248e8:	e1a00003 	mov	r0, r3
800248ec:	ebffee34 	bl	800201c4 <memmove>
800248f0:	e51b3010 	ldr	r3, [fp, #-16]
800248f4:	e5933000 	ldr	r3, [r3]
800248f8:	e3832002 	orr	r2, r3, #2
800248fc:	e51b3010 	ldr	r3, [fp, #-16]
80024900:	e5832000 	str	r2, [r3]
80024904:	e1a00000 	nop			; (mov r0, r0)
80024908:	e24bd004 	sub	sp, fp, #4
8002490c:	e8bd8800 	pop	{fp, pc}
80024910:	80029288 	.word	0x80029288
80024914:	8002929c 	.word	0x8002929c
80024918:	800292b4 	.word	0x800292b4
8002491c:	800ad618 	.word	0x800ad618
80024920:	800292d4 	.word	0x800292d4
80024924:	800ad61c 	.word	0x800ad61c

80024928 <pipealloc>:
80024928:	e92d4800 	push	{fp, lr}
8002492c:	e28db004 	add	fp, sp, #4
80024930:	e24dd010 	sub	sp, sp, #16
80024934:	e50b0010 	str	r0, [fp, #-16]
80024938:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
8002493c:	e3a03000 	mov	r3, #0
80024940:	e50b3008 	str	r3, [fp, #-8]
80024944:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80024948:	e3a02000 	mov	r2, #0
8002494c:	e5832000 	str	r2, [r3]
80024950:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80024954:	e5932000 	ldr	r2, [r3]
80024958:	e51b3010 	ldr	r3, [fp, #-16]
8002495c:	e5832000 	str	r2, [r3]
80024960:	ebfff710 	bl	800225a8 <filealloc>
80024964:	e1a02000 	mov	r2, r0
80024968:	e51b3010 	ldr	r3, [fp, #-16]
8002496c:	e5832000 	str	r2, [r3]
80024970:	e51b3010 	ldr	r3, [fp, #-16]
80024974:	e5933000 	ldr	r3, [r3]
80024978:	e3530000 	cmp	r3, #0
8002497c:	0a000042 	beq	80024a8c <pipealloc+0x164>
80024980:	ebfff708 	bl	800225a8 <filealloc>
80024984:	e1a02000 	mov	r2, r0
80024988:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
8002498c:	e5832000 	str	r2, [r3]
80024990:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80024994:	e5933000 	ldr	r3, [r3]
80024998:	e3530000 	cmp	r3, #0
8002499c:	0a00003a 	beq	80024a8c <pipealloc+0x164>
800249a0:	e3a00f91 	mov	r0, #580	; 0x244
800249a4:	ebfff328 	bl	8002164c <get_order>
800249a8:	e1a03000 	mov	r3, r0
800249ac:	e1a00003 	mov	r0, r3
800249b0:	ebfff29b 	bl	80021424 <kmalloc>
800249b4:	e50b0008 	str	r0, [fp, #-8]
800249b8:	e51b3008 	ldr	r3, [fp, #-8]
800249bc:	e3530000 	cmp	r3, #0
800249c0:	0a000033 	beq	80024a94 <pipealloc+0x16c>
800249c4:	e51b3008 	ldr	r3, [fp, #-8]
800249c8:	e3a02001 	mov	r2, #1
800249cc:	e583223c 	str	r2, [r3, #572]	; 0x23c
800249d0:	e51b3008 	ldr	r3, [fp, #-8]
800249d4:	e3a02001 	mov	r2, #1
800249d8:	e5832240 	str	r2, [r3, #576]	; 0x240
800249dc:	e51b3008 	ldr	r3, [fp, #-8]
800249e0:	e3a02000 	mov	r2, #0
800249e4:	e5832238 	str	r2, [r3, #568]	; 0x238
800249e8:	e51b3008 	ldr	r3, [fp, #-8]
800249ec:	e3a02000 	mov	r2, #0
800249f0:	e5832234 	str	r2, [r3, #564]	; 0x234
800249f4:	e51b3008 	ldr	r3, [fp, #-8]
800249f8:	e59f110c 	ldr	r1, [pc, #268]	; 80024b0c <pipealloc+0x1e4>
800249fc:	e1a00003 	mov	r0, r3
80024a00:	eb0004d5 	bl	80025d5c <initlock>
80024a04:	e51b3010 	ldr	r3, [fp, #-16]
80024a08:	e5933000 	ldr	r3, [r3]
80024a0c:	e3a02001 	mov	r2, #1
80024a10:	e5c32000 	strb	r2, [r3]
80024a14:	e51b3010 	ldr	r3, [fp, #-16]
80024a18:	e5933000 	ldr	r3, [r3]
80024a1c:	e3a02001 	mov	r2, #1
80024a20:	e5c32008 	strb	r2, [r3, #8]
80024a24:	e51b3010 	ldr	r3, [fp, #-16]
80024a28:	e5933000 	ldr	r3, [r3]
80024a2c:	e3a02000 	mov	r2, #0
80024a30:	e5c32009 	strb	r2, [r3, #9]
80024a34:	e51b3010 	ldr	r3, [fp, #-16]
80024a38:	e5933000 	ldr	r3, [r3]
80024a3c:	e51b2008 	ldr	r2, [fp, #-8]
80024a40:	e583200c 	str	r2, [r3, #12]
80024a44:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80024a48:	e5933000 	ldr	r3, [r3]
80024a4c:	e3a02001 	mov	r2, #1
80024a50:	e5c32000 	strb	r2, [r3]
80024a54:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80024a58:	e5933000 	ldr	r3, [r3]
80024a5c:	e3a02000 	mov	r2, #0
80024a60:	e5c32008 	strb	r2, [r3, #8]
80024a64:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80024a68:	e5933000 	ldr	r3, [r3]
80024a6c:	e3a02001 	mov	r2, #1
80024a70:	e5c32009 	strb	r2, [r3, #9]
80024a74:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80024a78:	e5933000 	ldr	r3, [r3]
80024a7c:	e51b2008 	ldr	r2, [fp, #-8]
80024a80:	e583200c 	str	r2, [r3, #12]
80024a84:	e3a03000 	mov	r3, #0
80024a88:	ea00001c 	b	80024b00 <pipealloc+0x1d8>
80024a8c:	e1a00000 	nop			; (mov r0, r0)
80024a90:	ea000000 	b	80024a98 <pipealloc+0x170>
80024a94:	e1a00000 	nop			; (mov r0, r0)
80024a98:	e51b3008 	ldr	r3, [fp, #-8]
80024a9c:	e3530000 	cmp	r3, #0
80024aa0:	0a000005 	beq	80024abc <pipealloc+0x194>
80024aa4:	e3a00f91 	mov	r0, #580	; 0x244
80024aa8:	ebfff2e7 	bl	8002164c <get_order>
80024aac:	e1a03000 	mov	r3, r0
80024ab0:	e1a01003 	mov	r1, r3
80024ab4:	e51b0008 	ldr	r0, [fp, #-8]
80024ab8:	ebfff2b0 	bl	80021580 <kfree>
80024abc:	e51b3010 	ldr	r3, [fp, #-16]
80024ac0:	e5933000 	ldr	r3, [r3]
80024ac4:	e3530000 	cmp	r3, #0
80024ac8:	0a000003 	beq	80024adc <pipealloc+0x1b4>
80024acc:	e51b3010 	ldr	r3, [fp, #-16]
80024ad0:	e5933000 	ldr	r3, [r3]
80024ad4:	e1a00003 	mov	r0, r3
80024ad8:	ebfff6ee 	bl	80022698 <fileclose>
80024adc:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80024ae0:	e5933000 	ldr	r3, [r3]
80024ae4:	e3530000 	cmp	r3, #0
80024ae8:	0a000003 	beq	80024afc <pipealloc+0x1d4>
80024aec:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80024af0:	e5933000 	ldr	r3, [r3]
80024af4:	e1a00003 	mov	r0, r3
80024af8:	ebfff6e6 	bl	80022698 <fileclose>
80024afc:	e3e03000 	mvn	r3, #0
80024b00:	e1a00003 	mov	r0, r3
80024b04:	e24bd004 	sub	sp, fp, #4
80024b08:	e8bd8800 	pop	{fp, pc}
80024b0c:	800292f0 	.word	0x800292f0

80024b10 <pipeclose>:
80024b10:	e92d4800 	push	{fp, lr}
80024b14:	e28db004 	add	fp, sp, #4
80024b18:	e24dd008 	sub	sp, sp, #8
80024b1c:	e50b0008 	str	r0, [fp, #-8]
80024b20:	e50b100c 	str	r1, [fp, #-12]
80024b24:	e51b3008 	ldr	r3, [fp, #-8]
80024b28:	e1a00003 	mov	r0, r3
80024b2c:	eb00049c 	bl	80025da4 <acquire>
80024b30:	e51b300c 	ldr	r3, [fp, #-12]
80024b34:	e3530000 	cmp	r3, #0
80024b38:	0a000007 	beq	80024b5c <pipeclose+0x4c>
80024b3c:	e51b3008 	ldr	r3, [fp, #-8]
80024b40:	e3a02000 	mov	r2, #0
80024b44:	e5832240 	str	r2, [r3, #576]	; 0x240
80024b48:	e51b3008 	ldr	r3, [fp, #-8]
80024b4c:	e2833f8d 	add	r3, r3, #564	; 0x234
80024b50:	e1a00003 	mov	r0, r3
80024b54:	eb0003c5 	bl	80025a70 <wakeup>
80024b58:	ea000006 	b	80024b78 <pipeclose+0x68>
80024b5c:	e51b3008 	ldr	r3, [fp, #-8]
80024b60:	e3a02000 	mov	r2, #0
80024b64:	e583223c 	str	r2, [r3, #572]	; 0x23c
80024b68:	e51b3008 	ldr	r3, [fp, #-8]
80024b6c:	e2833f8e 	add	r3, r3, #568	; 0x238
80024b70:	e1a00003 	mov	r0, r3
80024b74:	eb0003bd 	bl	80025a70 <wakeup>
80024b78:	e51b3008 	ldr	r3, [fp, #-8]
80024b7c:	e593323c 	ldr	r3, [r3, #572]	; 0x23c
80024b80:	e3530000 	cmp	r3, #0
80024b84:	1a00000d 	bne	80024bc0 <pipeclose+0xb0>
80024b88:	e51b3008 	ldr	r3, [fp, #-8]
80024b8c:	e5933240 	ldr	r3, [r3, #576]	; 0x240
80024b90:	e3530000 	cmp	r3, #0
80024b94:	1a000009 	bne	80024bc0 <pipeclose+0xb0>
80024b98:	e51b3008 	ldr	r3, [fp, #-8]
80024b9c:	e1a00003 	mov	r0, r3
80024ba0:	eb00048a 	bl	80025dd0 <release>
80024ba4:	e3a00f91 	mov	r0, #580	; 0x244
80024ba8:	ebfff2a7 	bl	8002164c <get_order>
80024bac:	e1a03000 	mov	r3, r0
80024bb0:	e1a01003 	mov	r1, r3
80024bb4:	e51b0008 	ldr	r0, [fp, #-8]
80024bb8:	ebfff270 	bl	80021580 <kfree>
80024bbc:	ea000003 	b	80024bd0 <pipeclose+0xc0>
80024bc0:	e51b3008 	ldr	r3, [fp, #-8]
80024bc4:	e1a00003 	mov	r0, r3
80024bc8:	eb000480 	bl	80025dd0 <release>
80024bcc:	e1a00000 	nop			; (mov r0, r0)
80024bd0:	e1a00000 	nop			; (mov r0, r0)
80024bd4:	e24bd004 	sub	sp, fp, #4
80024bd8:	e8bd8800 	pop	{fp, pc}

80024bdc <pipewrite>:
80024bdc:	e92d4800 	push	{fp, lr}
80024be0:	e28db004 	add	fp, sp, #4
80024be4:	e24dd018 	sub	sp, sp, #24
80024be8:	e50b0010 	str	r0, [fp, #-16]
80024bec:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
80024bf0:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
80024bf4:	e51b3010 	ldr	r3, [fp, #-16]
80024bf8:	e1a00003 	mov	r0, r3
80024bfc:	eb000468 	bl	80025da4 <acquire>
80024c00:	e3a03000 	mov	r3, #0
80024c04:	e50b3008 	str	r3, [fp, #-8]
80024c08:	ea00002b 	b	80024cbc <pipewrite+0xe0>
80024c0c:	e51b3010 	ldr	r3, [fp, #-16]
80024c10:	e593323c 	ldr	r3, [r3, #572]	; 0x23c
80024c14:	e3530000 	cmp	r3, #0
80024c18:	1a000004 	bne	80024c30 <pipewrite+0x54>
80024c1c:	e51b3010 	ldr	r3, [fp, #-16]
80024c20:	e1a00003 	mov	r0, r3
80024c24:	eb000469 	bl	80025dd0 <release>
80024c28:	e3e03000 	mvn	r3, #0
80024c2c:	ea00002e 	b	80024cec <pipewrite+0x110>
80024c30:	e51b3010 	ldr	r3, [fp, #-16]
80024c34:	e2833f8d 	add	r3, r3, #564	; 0x234
80024c38:	e1a00003 	mov	r0, r3
80024c3c:	eb00038b 	bl	80025a70 <wakeup>
80024c40:	e51b3010 	ldr	r3, [fp, #-16]
80024c44:	e2833f8e 	add	r3, r3, #568	; 0x238
80024c48:	e51b2010 	ldr	r2, [fp, #-16]
80024c4c:	e1a01002 	mov	r1, r2
80024c50:	e1a00003 	mov	r0, r3
80024c54:	eb000330 	bl	8002591c <sleep>
80024c58:	e51b3010 	ldr	r3, [fp, #-16]
80024c5c:	e5932238 	ldr	r2, [r3, #568]	; 0x238
80024c60:	e51b3010 	ldr	r3, [fp, #-16]
80024c64:	e5933234 	ldr	r3, [r3, #564]	; 0x234
80024c68:	e2833c02 	add	r3, r3, #512	; 0x200
80024c6c:	e1520003 	cmp	r2, r3
80024c70:	0affffe5 	beq	80024c0c <pipewrite+0x30>
80024c74:	e51b3008 	ldr	r3, [fp, #-8]
80024c78:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
80024c7c:	e0822003 	add	r2, r2, r3
80024c80:	e51b3010 	ldr	r3, [fp, #-16]
80024c84:	e5933238 	ldr	r3, [r3, #568]	; 0x238
80024c88:	e2830001 	add	r0, r3, #1
80024c8c:	e51b1010 	ldr	r1, [fp, #-16]
80024c90:	e5810238 	str	r0, [r1, #568]	; 0x238
80024c94:	e1a03b83 	lsl	r3, r3, #23
80024c98:	e1a03ba3 	lsr	r3, r3, #23
80024c9c:	e5d21000 	ldrb	r1, [r2]
80024ca0:	e51b2010 	ldr	r2, [fp, #-16]
80024ca4:	e0823003 	add	r3, r2, r3
80024ca8:	e1a02001 	mov	r2, r1
80024cac:	e5c32034 	strb	r2, [r3, #52]	; 0x34
80024cb0:	e51b3008 	ldr	r3, [fp, #-8]
80024cb4:	e2833001 	add	r3, r3, #1
80024cb8:	e50b3008 	str	r3, [fp, #-8]
80024cbc:	e51b2008 	ldr	r2, [fp, #-8]
80024cc0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80024cc4:	e1520003 	cmp	r2, r3
80024cc8:	baffffe2 	blt	80024c58 <pipewrite+0x7c>
80024ccc:	e51b3010 	ldr	r3, [fp, #-16]
80024cd0:	e2833f8d 	add	r3, r3, #564	; 0x234
80024cd4:	e1a00003 	mov	r0, r3
80024cd8:	eb000364 	bl	80025a70 <wakeup>
80024cdc:	e51b3010 	ldr	r3, [fp, #-16]
80024ce0:	e1a00003 	mov	r0, r3
80024ce4:	eb000439 	bl	80025dd0 <release>
80024ce8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80024cec:	e1a00003 	mov	r0, r3
80024cf0:	e24bd004 	sub	sp, fp, #4
80024cf4:	e8bd8800 	pop	{fp, pc}

80024cf8 <piperead>:
80024cf8:	e92d4800 	push	{fp, lr}
80024cfc:	e28db004 	add	fp, sp, #4
80024d00:	e24dd018 	sub	sp, sp, #24
80024d04:	e50b0010 	str	r0, [fp, #-16]
80024d08:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
80024d0c:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
80024d10:	e51b3010 	ldr	r3, [fp, #-16]
80024d14:	e1a00003 	mov	r0, r3
80024d18:	eb000421 	bl	80025da4 <acquire>
80024d1c:	ea00000f 	b	80024d60 <piperead+0x68>
80024d20:	e59f310c 	ldr	r3, [pc, #268]	; 80024e34 <piperead+0x13c>
80024d24:	e5933000 	ldr	r3, [r3]
80024d28:	e5933024 	ldr	r3, [r3, #36]	; 0x24
80024d2c:	e3530000 	cmp	r3, #0
80024d30:	0a000004 	beq	80024d48 <piperead+0x50>
80024d34:	e51b3010 	ldr	r3, [fp, #-16]
80024d38:	e1a00003 	mov	r0, r3
80024d3c:	eb000423 	bl	80025dd0 <release>
80024d40:	e3e03000 	mvn	r3, #0
80024d44:	ea000037 	b	80024e28 <piperead+0x130>
80024d48:	e51b3010 	ldr	r3, [fp, #-16]
80024d4c:	e2833f8d 	add	r3, r3, #564	; 0x234
80024d50:	e51b2010 	ldr	r2, [fp, #-16]
80024d54:	e1a01002 	mov	r1, r2
80024d58:	e1a00003 	mov	r0, r3
80024d5c:	eb0002ee 	bl	8002591c <sleep>
80024d60:	e51b3010 	ldr	r3, [fp, #-16]
80024d64:	e5932234 	ldr	r2, [r3, #564]	; 0x234
80024d68:	e51b3010 	ldr	r3, [fp, #-16]
80024d6c:	e5933238 	ldr	r3, [r3, #568]	; 0x238
80024d70:	e1520003 	cmp	r2, r3
80024d74:	1a000003 	bne	80024d88 <piperead+0x90>
80024d78:	e51b3010 	ldr	r3, [fp, #-16]
80024d7c:	e5933240 	ldr	r3, [r3, #576]	; 0x240
80024d80:	e3530000 	cmp	r3, #0
80024d84:	1affffe5 	bne	80024d20 <piperead+0x28>
80024d88:	e3a03000 	mov	r3, #0
80024d8c:	e50b3008 	str	r3, [fp, #-8]
80024d90:	ea000016 	b	80024df0 <piperead+0xf8>
80024d94:	e51b3010 	ldr	r3, [fp, #-16]
80024d98:	e5932234 	ldr	r2, [r3, #564]	; 0x234
80024d9c:	e51b3010 	ldr	r3, [fp, #-16]
80024da0:	e5933238 	ldr	r3, [r3, #568]	; 0x238
80024da4:	e1520003 	cmp	r2, r3
80024da8:	0a000015 	beq	80024e04 <piperead+0x10c>
80024dac:	e51b3010 	ldr	r3, [fp, #-16]
80024db0:	e5933234 	ldr	r3, [r3, #564]	; 0x234
80024db4:	e2831001 	add	r1, r3, #1
80024db8:	e51b2010 	ldr	r2, [fp, #-16]
80024dbc:	e5821234 	str	r1, [r2, #564]	; 0x234
80024dc0:	e1a03b83 	lsl	r3, r3, #23
80024dc4:	e1a03ba3 	lsr	r3, r3, #23
80024dc8:	e51b2008 	ldr	r2, [fp, #-8]
80024dcc:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
80024dd0:	e0812002 	add	r2, r1, r2
80024dd4:	e51b1010 	ldr	r1, [fp, #-16]
80024dd8:	e0813003 	add	r3, r1, r3
80024ddc:	e5d33034 	ldrb	r3, [r3, #52]	; 0x34
80024de0:	e5c23000 	strb	r3, [r2]
80024de4:	e51b3008 	ldr	r3, [fp, #-8]
80024de8:	e2833001 	add	r3, r3, #1
80024dec:	e50b3008 	str	r3, [fp, #-8]
80024df0:	e51b2008 	ldr	r2, [fp, #-8]
80024df4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80024df8:	e1520003 	cmp	r2, r3
80024dfc:	baffffe4 	blt	80024d94 <piperead+0x9c>
80024e00:	ea000000 	b	80024e08 <piperead+0x110>
80024e04:	e1a00000 	nop			; (mov r0, r0)
80024e08:	e51b3010 	ldr	r3, [fp, #-16]
80024e0c:	e2833f8e 	add	r3, r3, #568	; 0x238
80024e10:	e1a00003 	mov	r0, r3
80024e14:	eb000315 	bl	80025a70 <wakeup>
80024e18:	e51b3010 	ldr	r3, [fp, #-16]
80024e1c:	e1a00003 	mov	r0, r3
80024e20:	eb0003ea 	bl	80025dd0 <release>
80024e24:	e51b3008 	ldr	r3, [fp, #-8]
80024e28:	e1a00003 	mov	r0, r3
80024e2c:	e24bd004 	sub	sp, fp, #4
80024e30:	e8bd8800 	pop	{fp, pc}
80024e34:	800af658 	.word	0x800af658

80024e38 <pinit>:
80024e38:	e92d4800 	push	{fp, lr}
80024e3c:	e28db004 	add	fp, sp, #4
80024e40:	e59f100c 	ldr	r1, [pc, #12]	; 80024e54 <pinit+0x1c>
80024e44:	e59f000c 	ldr	r0, [pc, #12]	; 80024e58 <pinit+0x20>
80024e48:	eb0003c3 	bl	80025d5c <initlock>
80024e4c:	e1a00000 	nop			; (mov r0, r0)
80024e50:	e8bd8800 	pop	{fp, pc}
80024e54:	800292f8 	.word	0x800292f8
80024e58:	800ad620 	.word	0x800ad620

80024e5c <allocproc>:
80024e5c:	e92d4800 	push	{fp, lr}
80024e60:	e28db004 	add	fp, sp, #4
80024e64:	e24dd008 	sub	sp, sp, #8
80024e68:	e59f0170 	ldr	r0, [pc, #368]	; 80024fe0 <allocproc+0x184>
80024e6c:	eb0003cc 	bl	80025da4 <acquire>
80024e70:	e59f316c 	ldr	r3, [pc, #364]	; 80024fe4 <allocproc+0x188>
80024e74:	e50b3008 	str	r3, [fp, #-8]
80024e78:	ea000006 	b	80024e98 <allocproc+0x3c>
80024e7c:	e51b3008 	ldr	r3, [fp, #-8]
80024e80:	e5d3300c 	ldrb	r3, [r3, #12]
80024e84:	e3530000 	cmp	r3, #0
80024e88:	0a00000a 	beq	80024eb8 <allocproc+0x5c>
80024e8c:	e51b3008 	ldr	r3, [fp, #-8]
80024e90:	e2833080 	add	r3, r3, #128	; 0x80
80024e94:	e50b3008 	str	r3, [fp, #-8]
80024e98:	e51b3008 	ldr	r3, [fp, #-8]
80024e9c:	e59f2144 	ldr	r2, [pc, #324]	; 80024fe8 <allocproc+0x18c>
80024ea0:	e1530002 	cmp	r3, r2
80024ea4:	3afffff4 	bcc	80024e7c <allocproc+0x20>
80024ea8:	e59f0130 	ldr	r0, [pc, #304]	; 80024fe0 <allocproc+0x184>
80024eac:	eb0003c7 	bl	80025dd0 <release>
80024eb0:	e3a03000 	mov	r3, #0
80024eb4:	ea000046 	b	80024fd4 <allocproc+0x178>
80024eb8:	e1a00000 	nop			; (mov r0, r0)
80024ebc:	e51b3008 	ldr	r3, [fp, #-8]
80024ec0:	e3a02001 	mov	r2, #1
80024ec4:	e5c3200c 	strb	r2, [r3, #12]
80024ec8:	e59f311c 	ldr	r3, [pc, #284]	; 80024fec <allocproc+0x190>
80024ecc:	e5933000 	ldr	r3, [r3]
80024ed0:	e2832001 	add	r2, r3, #1
80024ed4:	e59f1110 	ldr	r1, [pc, #272]	; 80024fec <allocproc+0x190>
80024ed8:	e5812000 	str	r2, [r1]
80024edc:	e51b2008 	ldr	r2, [fp, #-8]
80024ee0:	e5823010 	str	r3, [r2, #16]
80024ee4:	e51b3008 	ldr	r3, [fp, #-8]
80024ee8:	e3a02000 	mov	r2, #0
80024eec:	e583207c 	str	r2, [r3, #124]	; 0x7c
80024ef0:	e59f00e8 	ldr	r0, [pc, #232]	; 80024fe0 <allocproc+0x184>
80024ef4:	eb0003b5 	bl	80025dd0 <release>
80024ef8:	ebfff1cc 	bl	80021630 <alloc_page>
80024efc:	e1a02000 	mov	r2, r0
80024f00:	e51b3008 	ldr	r3, [fp, #-8]
80024f04:	e5832008 	str	r2, [r3, #8]
80024f08:	e51b3008 	ldr	r3, [fp, #-8]
80024f0c:	e5933008 	ldr	r3, [r3, #8]
80024f10:	e3530000 	cmp	r3, #0
80024f14:	1a000004 	bne	80024f2c <allocproc+0xd0>
80024f18:	e51b3008 	ldr	r3, [fp, #-8]
80024f1c:	e3a02000 	mov	r2, #0
80024f20:	e5c3200c 	strb	r2, [r3, #12]
80024f24:	e3a03000 	mov	r3, #0
80024f28:	ea000029 	b	80024fd4 <allocproc+0x178>
80024f2c:	e51b3008 	ldr	r3, [fp, #-8]
80024f30:	e5933008 	ldr	r3, [r3, #8]
80024f34:	e2833a01 	add	r3, r3, #4096	; 0x1000
80024f38:	e50b300c 	str	r3, [fp, #-12]
80024f3c:	e51b300c 	ldr	r3, [fp, #-12]
80024f40:	e2433048 	sub	r3, r3, #72	; 0x48
80024f44:	e50b300c 	str	r3, [fp, #-12]
80024f48:	e51b3008 	ldr	r3, [fp, #-8]
80024f4c:	e51b200c 	ldr	r2, [fp, #-12]
80024f50:	e5832018 	str	r2, [r3, #24]
80024f54:	e51b300c 	ldr	r3, [fp, #-12]
80024f58:	e2433004 	sub	r3, r3, #4
80024f5c:	e50b300c 	str	r3, [fp, #-12]
80024f60:	e59f2088 	ldr	r2, [pc, #136]	; 80024ff0 <allocproc+0x194>
80024f64:	e51b300c 	ldr	r3, [fp, #-12]
80024f68:	e5832000 	str	r2, [r3]
80024f6c:	e51b300c 	ldr	r3, [fp, #-12]
80024f70:	e2433004 	sub	r3, r3, #4
80024f74:	e50b300c 	str	r3, [fp, #-12]
80024f78:	e51b3008 	ldr	r3, [fp, #-8]
80024f7c:	e5933008 	ldr	r3, [r3, #8]
80024f80:	e2832a01 	add	r2, r3, #4096	; 0x1000
80024f84:	e51b300c 	ldr	r3, [fp, #-12]
80024f88:	e5832000 	str	r2, [r3]
80024f8c:	e51b300c 	ldr	r3, [fp, #-12]
80024f90:	e2433028 	sub	r3, r3, #40	; 0x28
80024f94:	e50b300c 	str	r3, [fp, #-12]
80024f98:	e51b3008 	ldr	r3, [fp, #-8]
80024f9c:	e51b200c 	ldr	r2, [fp, #-12]
80024fa0:	e583201c 	str	r2, [r3, #28]
80024fa4:	e51b3008 	ldr	r3, [fp, #-8]
80024fa8:	e593301c 	ldr	r3, [r3, #28]
80024fac:	e3a02028 	mov	r2, #40	; 0x28
80024fb0:	e3a01000 	mov	r1, #0
80024fb4:	e1a00003 	mov	r0, r3
80024fb8:	ebffec10 	bl	80020000 <memset>
80024fbc:	e59f2030 	ldr	r2, [pc, #48]	; 80024ff4 <allocproc+0x198>
80024fc0:	e51b3008 	ldr	r3, [fp, #-8]
80024fc4:	e593301c 	ldr	r3, [r3, #28]
80024fc8:	e2822004 	add	r2, r2, #4
80024fcc:	e5832024 	str	r2, [r3, #36]	; 0x24
80024fd0:	e51b3008 	ldr	r3, [fp, #-8]
80024fd4:	e1a00003 	mov	r0, r3
80024fd8:	e24bd004 	sub	sp, fp, #4
80024fdc:	e8bd8800 	pop	{fp, pc}
80024fe0:	800ad620 	.word	0x800ad620
80024fe4:	800ad654 	.word	0x800ad654
80024fe8:	800af654 	.word	0x800af654
80024fec:	8002a014 	.word	0x8002a014
80024ff0:	80027440 	.word	0x80027440
80024ff4:	800258dc 	.word	0x800258dc

80024ff8 <error_init>:
80024ff8:	e92d4800 	push	{fp, lr}
80024ffc:	e28db004 	add	fp, sp, #4
80025000:	e59f0000 	ldr	r0, [pc]	; 80025008 <error_init+0x10>
80025004:	ebfff2ba 	bl	80021af4 <panic>
80025008:	80029300 	.word	0x80029300

8002500c <userinit>:
8002500c:	e92d4810 	push	{r4, fp, lr}
80025010:	e28db008 	add	fp, sp, #8
80025014:	e24dd00c 	sub	sp, sp, #12
80025018:	ebffff8f 	bl	80024e5c <allocproc>
8002501c:	e50b0010 	str	r0, [fp, #-16]
80025020:	e59f2100 	ldr	r2, [pc, #256]	; 80025128 <userinit+0x11c>
80025024:	e51b3010 	ldr	r3, [fp, #-16]
80025028:	e5823000 	str	r3, [r2]
8002502c:	eb000b1b 	bl	80027ca0 <kpt_alloc>
80025030:	e1a02000 	mov	r2, r0
80025034:	e51b3010 	ldr	r3, [fp, #-16]
80025038:	e5832004 	str	r2, [r3, #4]
8002503c:	e51b3010 	ldr	r3, [fp, #-16]
80025040:	e5933004 	ldr	r3, [r3, #4]
80025044:	e3530000 	cmp	r3, #0
80025048:	1a000001 	bne	80025054 <userinit+0x48>
8002504c:	e59f00d8 	ldr	r0, [pc, #216]	; 8002512c <userinit+0x120>
80025050:	ebfff2a7 	bl	80021af4 <panic>
80025054:	e51b3010 	ldr	r3, [fp, #-16]
80025058:	e5933004 	ldr	r3, [r3, #4]
8002505c:	e59f20cc 	ldr	r2, [pc, #204]	; 80025130 <userinit+0x124>
80025060:	e59f10cc 	ldr	r1, [pc, #204]	; 80025134 <userinit+0x128>
80025064:	e1a00003 	mov	r0, r3
80025068:	eb000bca 	bl	80027f98 <inituvm>
8002506c:	e51b3010 	ldr	r3, [fp, #-16]
80025070:	e3a02a01 	mov	r2, #4096	; 0x1000
80025074:	e5832000 	str	r2, [r3]
80025078:	e51b3010 	ldr	r3, [fp, #-16]
8002507c:	e5933018 	ldr	r3, [r3, #24]
80025080:	e3a02048 	mov	r2, #72	; 0x48
80025084:	e3a01000 	mov	r1, #0
80025088:	e1a00003 	mov	r0, r3
8002508c:	ebffebdb 	bl	80020000 <memset>
80025090:	e51b3010 	ldr	r3, [fp, #-16]
80025094:	e5933018 	ldr	r3, [r3, #24]
80025098:	e59f2098 	ldr	r2, [pc, #152]	; 80025138 <userinit+0x12c>
8002509c:	e5832008 	str	r2, [r3, #8]
800250a0:	e51b3010 	ldr	r3, [fp, #-16]
800250a4:	e5934018 	ldr	r4, [r3, #24]
800250a8:	ebffed3e 	bl	800205a8 <spsr_usr>
800250ac:	e1a03000 	mov	r3, r0
800250b0:	e584300c 	str	r3, [r4, #12]
800250b4:	e51b3010 	ldr	r3, [fp, #-16]
800250b8:	e5933018 	ldr	r3, [r3, #24]
800250bc:	e3a02a01 	mov	r2, #4096	; 0x1000
800250c0:	e5832000 	str	r2, [r3]
800250c4:	e51b3010 	ldr	r3, [fp, #-16]
800250c8:	e5933018 	ldr	r3, [r3, #24]
800250cc:	e3a02000 	mov	r2, #0
800250d0:	e5832004 	str	r2, [r3, #4]
800250d4:	e51b3010 	ldr	r3, [fp, #-16]
800250d8:	e5933018 	ldr	r3, [r3, #24]
800250dc:	e3a02000 	mov	r2, #0
800250e0:	e5832044 	str	r2, [r3, #68]	; 0x44
800250e4:	e51b3010 	ldr	r3, [fp, #-16]
800250e8:	e283306c 	add	r3, r3, #108	; 0x6c
800250ec:	e3a02010 	mov	r2, #16
800250f0:	e59f1044 	ldr	r1, [pc, #68]	; 8002513c <userinit+0x130>
800250f4:	e1a00003 	mov	r0, r3
800250f8:	ebffecd3 	bl	8002044c <safestrcpy>
800250fc:	e59f003c 	ldr	r0, [pc, #60]	; 80025140 <userinit+0x134>
80025100:	ebfffc08 	bl	80024128 <namei>
80025104:	e1a02000 	mov	r2, r0
80025108:	e51b3010 	ldr	r3, [fp, #-16]
8002510c:	e5832068 	str	r2, [r3, #104]	; 0x68
80025110:	e51b3010 	ldr	r3, [fp, #-16]
80025114:	e3a02003 	mov	r2, #3
80025118:	e5c3200c 	strb	r2, [r3, #12]
8002511c:	e1a00000 	nop			; (mov r0, r0)
80025120:	e24bd008 	sub	sp, fp, #8
80025124:	e8bd8810 	pop	{r4, fp, pc}
80025128:	800af654 	.word	0x800af654
8002512c:	80029320 	.word	0x80029320
80025130:	00000034 	.word	0x00000034
80025134:	8002a0a8 	.word	0x8002a0a8
80025138:	80024ff8 	.word	0x80024ff8
8002513c:	8002933c 	.word	0x8002933c
80025140:	80029348 	.word	0x80029348

80025144 <growproc>:
80025144:	e92d4800 	push	{fp, lr}
80025148:	e28db004 	add	fp, sp, #4
8002514c:	e24dd010 	sub	sp, sp, #16
80025150:	e50b0010 	str	r0, [fp, #-16]
80025154:	e59f30d0 	ldr	r3, [pc, #208]	; 8002522c <growproc+0xe8>
80025158:	e5933000 	ldr	r3, [r3]
8002515c:	e5933000 	ldr	r3, [r3]
80025160:	e50b3008 	str	r3, [fp, #-8]
80025164:	e51b3010 	ldr	r3, [fp, #-16]
80025168:	e3530000 	cmp	r3, #0
8002516c:	da00000f 	ble	800251b0 <growproc+0x6c>
80025170:	e59f30b4 	ldr	r3, [pc, #180]	; 8002522c <growproc+0xe8>
80025174:	e5933000 	ldr	r3, [r3]
80025178:	e5930004 	ldr	r0, [r3, #4]
8002517c:	e51b2010 	ldr	r2, [fp, #-16]
80025180:	e51b3008 	ldr	r3, [fp, #-8]
80025184:	e0823003 	add	r3, r2, r3
80025188:	e1a02003 	mov	r2, r3
8002518c:	e51b1008 	ldr	r1, [fp, #-8]
80025190:	eb000bee 	bl	80028150 <allocuvm>
80025194:	e1a03000 	mov	r3, r0
80025198:	e50b3008 	str	r3, [fp, #-8]
8002519c:	e51b3008 	ldr	r3, [fp, #-8]
800251a0:	e3530000 	cmp	r3, #0
800251a4:	1a000014 	bne	800251fc <growproc+0xb8>
800251a8:	e3e03000 	mvn	r3, #0
800251ac:	ea00001b 	b	80025220 <growproc+0xdc>
800251b0:	e51b3010 	ldr	r3, [fp, #-16]
800251b4:	e3530000 	cmp	r3, #0
800251b8:	aa00000f 	bge	800251fc <growproc+0xb8>
800251bc:	e59f3068 	ldr	r3, [pc, #104]	; 8002522c <growproc+0xe8>
800251c0:	e5933000 	ldr	r3, [r3]
800251c4:	e5930004 	ldr	r0, [r3, #4]
800251c8:	e51b2010 	ldr	r2, [fp, #-16]
800251cc:	e51b3008 	ldr	r3, [fp, #-8]
800251d0:	e0823003 	add	r3, r2, r3
800251d4:	e1a02003 	mov	r2, r3
800251d8:	e51b1008 	ldr	r1, [fp, #-8]
800251dc:	eb000c1a 	bl	8002824c <deallocuvm>
800251e0:	e1a03000 	mov	r3, r0
800251e4:	e50b3008 	str	r3, [fp, #-8]
800251e8:	e51b3008 	ldr	r3, [fp, #-8]
800251ec:	e3530000 	cmp	r3, #0
800251f0:	1a000001 	bne	800251fc <growproc+0xb8>
800251f4:	e3e03000 	mvn	r3, #0
800251f8:	ea000008 	b	80025220 <growproc+0xdc>
800251fc:	e59f3028 	ldr	r3, [pc, #40]	; 8002522c <growproc+0xe8>
80025200:	e5933000 	ldr	r3, [r3]
80025204:	e51b2008 	ldr	r2, [fp, #-8]
80025208:	e5832000 	str	r2, [r3]
8002520c:	e59f3018 	ldr	r3, [pc, #24]	; 8002522c <growproc+0xe8>
80025210:	e5933000 	ldr	r3, [r3]
80025214:	e1a00003 	mov	r0, r3
80025218:	eb000b47 	bl	80027f3c <switchuvm>
8002521c:	e3a03000 	mov	r3, #0
80025220:	e1a00003 	mov	r0, r3
80025224:	e24bd004 	sub	sp, fp, #4
80025228:	e8bd8800 	pop	{fp, pc}
8002522c:	800af658 	.word	0x800af658

80025230 <fork>:
80025230:	e92d4800 	push	{fp, lr}
80025234:	e28db004 	add	fp, sp, #4
80025238:	e24dd010 	sub	sp, sp, #16
8002523c:	ebffff06 	bl	80024e5c <allocproc>
80025240:	e50b000c 	str	r0, [fp, #-12]
80025244:	e51b300c 	ldr	r3, [fp, #-12]
80025248:	e3530000 	cmp	r3, #0
8002524c:	1a000001 	bne	80025258 <fork+0x28>
80025250:	e3e03000 	mvn	r3, #0
80025254:	ea000065 	b	800253f0 <fork+0x1c0>
80025258:	e59f319c 	ldr	r3, [pc, #412]	; 800253fc <fork+0x1cc>
8002525c:	e5933000 	ldr	r3, [r3]
80025260:	e5932004 	ldr	r2, [r3, #4]
80025264:	e59f3190 	ldr	r3, [pc, #400]	; 800253fc <fork+0x1cc>
80025268:	e5933000 	ldr	r3, [r3]
8002526c:	e5933000 	ldr	r3, [r3]
80025270:	e1a01003 	mov	r1, r3
80025274:	e1a00002 	mov	r0, r2
80025278:	eb000c82 	bl	80028488 <copyuvm>
8002527c:	e1a02000 	mov	r2, r0
80025280:	e51b300c 	ldr	r3, [fp, #-12]
80025284:	e5832004 	str	r2, [r3, #4]
80025288:	e51b300c 	ldr	r3, [fp, #-12]
8002528c:	e5933004 	ldr	r3, [r3, #4]
80025290:	e3530000 	cmp	r3, #0
80025294:	1a00000b 	bne	800252c8 <fork+0x98>
80025298:	e51b300c 	ldr	r3, [fp, #-12]
8002529c:	e5933008 	ldr	r3, [r3, #8]
800252a0:	e1a00003 	mov	r0, r3
800252a4:	ebfff0d7 	bl	80021608 <free_page>
800252a8:	e51b300c 	ldr	r3, [fp, #-12]
800252ac:	e3a02000 	mov	r2, #0
800252b0:	e5832008 	str	r2, [r3, #8]
800252b4:	e51b300c 	ldr	r3, [fp, #-12]
800252b8:	e3a02000 	mov	r2, #0
800252bc:	e5c3200c 	strb	r2, [r3, #12]
800252c0:	e3e03000 	mvn	r3, #0
800252c4:	ea000049 	b	800253f0 <fork+0x1c0>
800252c8:	e59f312c 	ldr	r3, [pc, #300]	; 800253fc <fork+0x1cc>
800252cc:	e5933000 	ldr	r3, [r3]
800252d0:	e5932000 	ldr	r2, [r3]
800252d4:	e51b300c 	ldr	r3, [fp, #-12]
800252d8:	e5832000 	str	r2, [r3]
800252dc:	e59f3118 	ldr	r3, [pc, #280]	; 800253fc <fork+0x1cc>
800252e0:	e5932000 	ldr	r2, [r3]
800252e4:	e51b300c 	ldr	r3, [fp, #-12]
800252e8:	e5832014 	str	r2, [r3, #20]
800252ec:	e59f3108 	ldr	r3, [pc, #264]	; 800253fc <fork+0x1cc>
800252f0:	e5933000 	ldr	r3, [r3]
800252f4:	e5932018 	ldr	r2, [r3, #24]
800252f8:	e51b300c 	ldr	r3, [fp, #-12]
800252fc:	e5933018 	ldr	r3, [r3, #24]
80025300:	e1a00003 	mov	r0, r3
80025304:	e1a01002 	mov	r1, r2
80025308:	e3a03048 	mov	r3, #72	; 0x48
8002530c:	e1a02003 	mov	r2, r3
80025310:	ebffebea 	bl	800202c0 <memcpy>
80025314:	e51b300c 	ldr	r3, [fp, #-12]
80025318:	e5933018 	ldr	r3, [r3, #24]
8002531c:	e3a02000 	mov	r2, #0
80025320:	e5832010 	str	r2, [r3, #16]
80025324:	e3a03000 	mov	r3, #0
80025328:	e50b3008 	str	r3, [fp, #-8]
8002532c:	ea000015 	b	80025388 <fork+0x158>
80025330:	e59f30c4 	ldr	r3, [pc, #196]	; 800253fc <fork+0x1cc>
80025334:	e5933000 	ldr	r3, [r3]
80025338:	e51b2008 	ldr	r2, [fp, #-8]
8002533c:	e282200a 	add	r2, r2, #10
80025340:	e7933102 	ldr	r3, [r3, r2, lsl #2]
80025344:	e3530000 	cmp	r3, #0
80025348:	0a00000b 	beq	8002537c <fork+0x14c>
8002534c:	e59f30a8 	ldr	r3, [pc, #168]	; 800253fc <fork+0x1cc>
80025350:	e5933000 	ldr	r3, [r3]
80025354:	e51b2008 	ldr	r2, [fp, #-8]
80025358:	e282200a 	add	r2, r2, #10
8002535c:	e7933102 	ldr	r3, [r3, r2, lsl #2]
80025360:	e1a00003 	mov	r0, r3
80025364:	ebfff4b2 	bl	80022634 <filedup>
80025368:	e1a01000 	mov	r1, r0
8002536c:	e51b300c 	ldr	r3, [fp, #-12]
80025370:	e51b2008 	ldr	r2, [fp, #-8]
80025374:	e282200a 	add	r2, r2, #10
80025378:	e7831102 	str	r1, [r3, r2, lsl #2]
8002537c:	e51b3008 	ldr	r3, [fp, #-8]
80025380:	e2833001 	add	r3, r3, #1
80025384:	e50b3008 	str	r3, [fp, #-8]
80025388:	e51b3008 	ldr	r3, [fp, #-8]
8002538c:	e353000f 	cmp	r3, #15
80025390:	daffffe6 	ble	80025330 <fork+0x100>
80025394:	e59f3060 	ldr	r3, [pc, #96]	; 800253fc <fork+0x1cc>
80025398:	e5933000 	ldr	r3, [r3]
8002539c:	e5933068 	ldr	r3, [r3, #104]	; 0x68
800253a0:	e1a00003 	mov	r0, r3
800253a4:	ebfff77a 	bl	80023194 <idup>
800253a8:	e1a02000 	mov	r2, r0
800253ac:	e51b300c 	ldr	r3, [fp, #-12]
800253b0:	e5832068 	str	r2, [r3, #104]	; 0x68
800253b4:	e51b300c 	ldr	r3, [fp, #-12]
800253b8:	e5933010 	ldr	r3, [r3, #16]
800253bc:	e50b3010 	str	r3, [fp, #-16]
800253c0:	e51b300c 	ldr	r3, [fp, #-12]
800253c4:	e3a02003 	mov	r2, #3
800253c8:	e5c3200c 	strb	r2, [r3, #12]
800253cc:	e51b300c 	ldr	r3, [fp, #-12]
800253d0:	e283006c 	add	r0, r3, #108	; 0x6c
800253d4:	e59f3020 	ldr	r3, [pc, #32]	; 800253fc <fork+0x1cc>
800253d8:	e5933000 	ldr	r3, [r3]
800253dc:	e283306c 	add	r3, r3, #108	; 0x6c
800253e0:	e3a02010 	mov	r2, #16
800253e4:	e1a01003 	mov	r1, r3
800253e8:	ebffec17 	bl	8002044c <safestrcpy>
800253ec:	e51b3010 	ldr	r3, [fp, #-16]
800253f0:	e1a00003 	mov	r0, r3
800253f4:	e24bd004 	sub	sp, fp, #4
800253f8:	e8bd8800 	pop	{fp, pc}
800253fc:	800af658 	.word	0x800af658

80025400 <exit>:
80025400:	e92d4800 	push	{fp, lr}
80025404:	e28db004 	add	fp, sp, #4
80025408:	e24dd008 	sub	sp, sp, #8
8002540c:	e59f3158 	ldr	r3, [pc, #344]	; 8002556c <exit+0x16c>
80025410:	e5932000 	ldr	r2, [r3]
80025414:	e59f3154 	ldr	r3, [pc, #340]	; 80025570 <exit+0x170>
80025418:	e5933000 	ldr	r3, [r3]
8002541c:	e1520003 	cmp	r2, r3
80025420:	1a000001 	bne	8002542c <exit+0x2c>
80025424:	e59f0148 	ldr	r0, [pc, #328]	; 80025574 <exit+0x174>
80025428:	ebfff1b1 	bl	80021af4 <panic>
8002542c:	e3a03000 	mov	r3, #0
80025430:	e50b300c 	str	r3, [fp, #-12]
80025434:	ea000016 	b	80025494 <exit+0x94>
80025438:	e59f312c 	ldr	r3, [pc, #300]	; 8002556c <exit+0x16c>
8002543c:	e5933000 	ldr	r3, [r3]
80025440:	e51b200c 	ldr	r2, [fp, #-12]
80025444:	e282200a 	add	r2, r2, #10
80025448:	e7933102 	ldr	r3, [r3, r2, lsl #2]
8002544c:	e3530000 	cmp	r3, #0
80025450:	0a00000c 	beq	80025488 <exit+0x88>
80025454:	e59f3110 	ldr	r3, [pc, #272]	; 8002556c <exit+0x16c>
80025458:	e5933000 	ldr	r3, [r3]
8002545c:	e51b200c 	ldr	r2, [fp, #-12]
80025460:	e282200a 	add	r2, r2, #10
80025464:	e7933102 	ldr	r3, [r3, r2, lsl #2]
80025468:	e1a00003 	mov	r0, r3
8002546c:	ebfff489 	bl	80022698 <fileclose>
80025470:	e59f30f4 	ldr	r3, [pc, #244]	; 8002556c <exit+0x16c>
80025474:	e5933000 	ldr	r3, [r3]
80025478:	e51b200c 	ldr	r2, [fp, #-12]
8002547c:	e282200a 	add	r2, r2, #10
80025480:	e3a01000 	mov	r1, #0
80025484:	e7831102 	str	r1, [r3, r2, lsl #2]
80025488:	e51b300c 	ldr	r3, [fp, #-12]
8002548c:	e2833001 	add	r3, r3, #1
80025490:	e50b300c 	str	r3, [fp, #-12]
80025494:	e51b300c 	ldr	r3, [fp, #-12]
80025498:	e353000f 	cmp	r3, #15
8002549c:	daffffe5 	ble	80025438 <exit+0x38>
800254a0:	e59f30c4 	ldr	r3, [pc, #196]	; 8002556c <exit+0x16c>
800254a4:	e5933000 	ldr	r3, [r3]
800254a8:	e5933068 	ldr	r3, [r3, #104]	; 0x68
800254ac:	e1a00003 	mov	r0, r3
800254b0:	ebfff7cf 	bl	800233f4 <iput>
800254b4:	e59f30b0 	ldr	r3, [pc, #176]	; 8002556c <exit+0x16c>
800254b8:	e5933000 	ldr	r3, [r3]
800254bc:	e3a02000 	mov	r2, #0
800254c0:	e5832068 	str	r2, [r3, #104]	; 0x68
800254c4:	e59f00ac 	ldr	r0, [pc, #172]	; 80025578 <exit+0x178>
800254c8:	eb000235 	bl	80025da4 <acquire>
800254cc:	e59f3098 	ldr	r3, [pc, #152]	; 8002556c <exit+0x16c>
800254d0:	e5933000 	ldr	r3, [r3]
800254d4:	e5933014 	ldr	r3, [r3, #20]
800254d8:	e1a00003 	mov	r0, r3
800254dc:	eb000142 	bl	800259ec <wakeup1>
800254e0:	e59f3094 	ldr	r3, [pc, #148]	; 8002557c <exit+0x17c>
800254e4:	e50b3008 	str	r3, [fp, #-8]
800254e8:	ea000014 	b	80025540 <exit+0x140>
800254ec:	e51b3008 	ldr	r3, [fp, #-8]
800254f0:	e5932014 	ldr	r2, [r3, #20]
800254f4:	e59f3070 	ldr	r3, [pc, #112]	; 8002556c <exit+0x16c>
800254f8:	e5933000 	ldr	r3, [r3]
800254fc:	e1520003 	cmp	r2, r3
80025500:	1a00000b 	bne	80025534 <exit+0x134>
80025504:	e59f3064 	ldr	r3, [pc, #100]	; 80025570 <exit+0x170>
80025508:	e5932000 	ldr	r2, [r3]
8002550c:	e51b3008 	ldr	r3, [fp, #-8]
80025510:	e5832014 	str	r2, [r3, #20]
80025514:	e51b3008 	ldr	r3, [fp, #-8]
80025518:	e5d3300c 	ldrb	r3, [r3, #12]
8002551c:	e3530005 	cmp	r3, #5
80025520:	1a000003 	bne	80025534 <exit+0x134>
80025524:	e59f3044 	ldr	r3, [pc, #68]	; 80025570 <exit+0x170>
80025528:	e5933000 	ldr	r3, [r3]
8002552c:	e1a00003 	mov	r0, r3
80025530:	eb00012d 	bl	800259ec <wakeup1>
80025534:	e51b3008 	ldr	r3, [fp, #-8]
80025538:	e2833080 	add	r3, r3, #128	; 0x80
8002553c:	e50b3008 	str	r3, [fp, #-8]
80025540:	e51b3008 	ldr	r3, [fp, #-8]
80025544:	e59f2034 	ldr	r2, [pc, #52]	; 80025580 <exit+0x180>
80025548:	e1530002 	cmp	r3, r2
8002554c:	3affffe6 	bcc	800254ec <exit+0xec>
80025550:	e59f3014 	ldr	r3, [pc, #20]	; 8002556c <exit+0x16c>
80025554:	e5933000 	ldr	r3, [r3]
80025558:	e3a02005 	mov	r2, #5
8002555c:	e5c3200c 	strb	r2, [r3, #12]
80025560:	eb000095 	bl	800257bc <sched>
80025564:	e59f0018 	ldr	r0, [pc, #24]	; 80025584 <exit+0x184>
80025568:	ebfff161 	bl	80021af4 <panic>
8002556c:	800af658 	.word	0x800af658
80025570:	800af654 	.word	0x800af654
80025574:	8002934c 	.word	0x8002934c
80025578:	800ad620 	.word	0x800ad620
8002557c:	800ad654 	.word	0x800ad654
80025580:	800af654 	.word	0x800af654
80025584:	8002935c 	.word	0x8002935c

80025588 <wait>:
80025588:	e92d4800 	push	{fp, lr}
8002558c:	e28db004 	add	fp, sp, #4
80025590:	e24dd010 	sub	sp, sp, #16
80025594:	e59f0148 	ldr	r0, [pc, #328]	; 800256e4 <wait+0x15c>
80025598:	eb000201 	bl	80025da4 <acquire>
8002559c:	e3a03000 	mov	r3, #0
800255a0:	e50b300c 	str	r3, [fp, #-12]
800255a4:	e59f313c 	ldr	r3, [pc, #316]	; 800256e8 <wait+0x160>
800255a8:	e50b3008 	str	r3, [fp, #-8]
800255ac:	ea000033 	b	80025680 <wait+0xf8>
800255b0:	e51b3008 	ldr	r3, [fp, #-8]
800255b4:	e5932014 	ldr	r2, [r3, #20]
800255b8:	e59f312c 	ldr	r3, [pc, #300]	; 800256ec <wait+0x164>
800255bc:	e5933000 	ldr	r3, [r3]
800255c0:	e1520003 	cmp	r2, r3
800255c4:	1a000029 	bne	80025670 <wait+0xe8>
800255c8:	e3a03001 	mov	r3, #1
800255cc:	e50b300c 	str	r3, [fp, #-12]
800255d0:	e51b3008 	ldr	r3, [fp, #-8]
800255d4:	e5d3300c 	ldrb	r3, [r3, #12]
800255d8:	e3530005 	cmp	r3, #5
800255dc:	1a000024 	bne	80025674 <wait+0xec>
800255e0:	e51b3008 	ldr	r3, [fp, #-8]
800255e4:	e5933010 	ldr	r3, [r3, #16]
800255e8:	e50b3010 	str	r3, [fp, #-16]
800255ec:	e51b3008 	ldr	r3, [fp, #-8]
800255f0:	e5933008 	ldr	r3, [r3, #8]
800255f4:	e1a00003 	mov	r0, r3
800255f8:	ebfff002 	bl	80021608 <free_page>
800255fc:	e51b3008 	ldr	r3, [fp, #-8]
80025600:	e3a02000 	mov	r2, #0
80025604:	e5832008 	str	r2, [r3, #8]
80025608:	e51b3008 	ldr	r3, [fp, #-8]
8002560c:	e5933004 	ldr	r3, [r3, #4]
80025610:	e1a00003 	mov	r0, r3
80025614:	eb000b52 	bl	80028364 <freevm>
80025618:	e51b3008 	ldr	r3, [fp, #-8]
8002561c:	e3a02000 	mov	r2, #0
80025620:	e5c3200c 	strb	r2, [r3, #12]
80025624:	e51b3008 	ldr	r3, [fp, #-8]
80025628:	e3a02000 	mov	r2, #0
8002562c:	e5832010 	str	r2, [r3, #16]
80025630:	e51b3008 	ldr	r3, [fp, #-8]
80025634:	e3a02000 	mov	r2, #0
80025638:	e5832014 	str	r2, [r3, #20]
8002563c:	e51b3008 	ldr	r3, [fp, #-8]
80025640:	e3a02000 	mov	r2, #0
80025644:	e5c3206c 	strb	r2, [r3, #108]	; 0x6c
80025648:	e51b3008 	ldr	r3, [fp, #-8]
8002564c:	e3a02000 	mov	r2, #0
80025650:	e5832024 	str	r2, [r3, #36]	; 0x24
80025654:	e51b3008 	ldr	r3, [fp, #-8]
80025658:	e3a02000 	mov	r2, #0
8002565c:	e583207c 	str	r2, [r3, #124]	; 0x7c
80025660:	e59f007c 	ldr	r0, [pc, #124]	; 800256e4 <wait+0x15c>
80025664:	eb0001d9 	bl	80025dd0 <release>
80025668:	e51b3010 	ldr	r3, [fp, #-16]
8002566c:	ea000019 	b	800256d8 <wait+0x150>
80025670:	e1a00000 	nop			; (mov r0, r0)
80025674:	e51b3008 	ldr	r3, [fp, #-8]
80025678:	e2833080 	add	r3, r3, #128	; 0x80
8002567c:	e50b3008 	str	r3, [fp, #-8]
80025680:	e51b3008 	ldr	r3, [fp, #-8]
80025684:	e59f2064 	ldr	r2, [pc, #100]	; 800256f0 <wait+0x168>
80025688:	e1530002 	cmp	r3, r2
8002568c:	3affffc7 	bcc	800255b0 <wait+0x28>
80025690:	e51b300c 	ldr	r3, [fp, #-12]
80025694:	e3530000 	cmp	r3, #0
80025698:	0a000004 	beq	800256b0 <wait+0x128>
8002569c:	e59f3048 	ldr	r3, [pc, #72]	; 800256ec <wait+0x164>
800256a0:	e5933000 	ldr	r3, [r3]
800256a4:	e5933024 	ldr	r3, [r3, #36]	; 0x24
800256a8:	e3530000 	cmp	r3, #0
800256ac:	0a000003 	beq	800256c0 <wait+0x138>
800256b0:	e59f002c 	ldr	r0, [pc, #44]	; 800256e4 <wait+0x15c>
800256b4:	eb0001c5 	bl	80025dd0 <release>
800256b8:	e3e03000 	mvn	r3, #0
800256bc:	ea000005 	b	800256d8 <wait+0x150>
800256c0:	e59f3024 	ldr	r3, [pc, #36]	; 800256ec <wait+0x164>
800256c4:	e5933000 	ldr	r3, [r3]
800256c8:	e59f1014 	ldr	r1, [pc, #20]	; 800256e4 <wait+0x15c>
800256cc:	e1a00003 	mov	r0, r3
800256d0:	eb000091 	bl	8002591c <sleep>
800256d4:	eaffffb0 	b	8002559c <wait+0x14>
800256d8:	e1a00003 	mov	r0, r3
800256dc:	e24bd004 	sub	sp, fp, #4
800256e0:	e8bd8800 	pop	{fp, pc}
800256e4:	800ad620 	.word	0x800ad620
800256e8:	800ad654 	.word	0x800ad654
800256ec:	800af658 	.word	0x800af658
800256f0:	800af654 	.word	0x800af654

800256f4 <scheduler>:
800256f4:	e92d4800 	push	{fp, lr}
800256f8:	e28db004 	add	fp, sp, #4
800256fc:	e24dd008 	sub	sp, sp, #8
80025700:	ebffeb9a 	bl	80020570 <sti>
80025704:	e59f009c 	ldr	r0, [pc, #156]	; 800257a8 <scheduler+0xb4>
80025708:	eb0001a5 	bl	80025da4 <acquire>
8002570c:	e59f3098 	ldr	r3, [pc, #152]	; 800257ac <scheduler+0xb8>
80025710:	e50b3008 	str	r3, [fp, #-8]
80025714:	ea00001c 	b	8002578c <scheduler+0x98>
80025718:	e51b3008 	ldr	r3, [fp, #-8]
8002571c:	e5d3300c 	ldrb	r3, [r3, #12]
80025720:	e3530003 	cmp	r3, #3
80025724:	1a000014 	bne	8002577c <scheduler+0x88>
80025728:	e59f2080 	ldr	r2, [pc, #128]	; 800257b0 <scheduler+0xbc>
8002572c:	e51b3008 	ldr	r3, [fp, #-8]
80025730:	e5823000 	str	r3, [r2]
80025734:	e51b0008 	ldr	r0, [fp, #-8]
80025738:	eb0009ff 	bl	80027f3c <switchuvm>
8002573c:	e51b3008 	ldr	r3, [fp, #-8]
80025740:	e3a02004 	mov	r2, #4
80025744:	e5c3200c 	strb	r2, [r3, #12]
80025748:	e59f3064 	ldr	r3, [pc, #100]	; 800257b4 <scheduler+0xc0>
8002574c:	e5933000 	ldr	r3, [r3]
80025750:	e2832004 	add	r2, r3, #4
80025754:	e59f3054 	ldr	r3, [pc, #84]	; 800257b0 <scheduler+0xbc>
80025758:	e5933000 	ldr	r3, [r3]
8002575c:	e593301c 	ldr	r3, [r3, #28]
80025760:	e1a01003 	mov	r1, r3
80025764:	e1a00002 	mov	r0, r2
80025768:	eb0001ad 	bl	80025e24 <swtch>
8002576c:	e59f303c 	ldr	r3, [pc, #60]	; 800257b0 <scheduler+0xbc>
80025770:	e3a02000 	mov	r2, #0
80025774:	e5832000 	str	r2, [r3]
80025778:	ea000000 	b	80025780 <scheduler+0x8c>
8002577c:	e1a00000 	nop			; (mov r0, r0)
80025780:	e51b3008 	ldr	r3, [fp, #-8]
80025784:	e2833080 	add	r3, r3, #128	; 0x80
80025788:	e50b3008 	str	r3, [fp, #-8]
8002578c:	e51b3008 	ldr	r3, [fp, #-8]
80025790:	e59f2020 	ldr	r2, [pc, #32]	; 800257b8 <scheduler+0xc4>
80025794:	e1530002 	cmp	r3, r2
80025798:	3affffde 	bcc	80025718 <scheduler+0x24>
8002579c:	e59f0004 	ldr	r0, [pc, #4]	; 800257a8 <scheduler+0xb4>
800257a0:	eb00018a 	bl	80025dd0 <release>
800257a4:	eaffffd5 	b	80025700 <scheduler+0xc>
800257a8:	800ad620 	.word	0x800ad620
800257ac:	800ad654 	.word	0x800ad654
800257b0:	800af658 	.word	0x800af658
800257b4:	800ad614 	.word	0x800ad614
800257b8:	800af654 	.word	0x800af654

800257bc <sched>:
800257bc:	e92d4800 	push	{fp, lr}
800257c0:	e28db004 	add	fp, sp, #4
800257c4:	e24dd008 	sub	sp, sp, #8
800257c8:	e59f00b4 	ldr	r0, [pc, #180]	; 80025884 <sched+0xc8>
800257cc:	eb00018a 	bl	80025dfc <holding>
800257d0:	e1a03000 	mov	r3, r0
800257d4:	e3530000 	cmp	r3, #0
800257d8:	1a000001 	bne	800257e4 <sched+0x28>
800257dc:	e59f00a4 	ldr	r0, [pc, #164]	; 80025888 <sched+0xcc>
800257e0:	ebfff0c3 	bl	80021af4 <panic>
800257e4:	e59f30a0 	ldr	r3, [pc, #160]	; 8002588c <sched+0xd0>
800257e8:	e5933000 	ldr	r3, [r3]
800257ec:	e593300c 	ldr	r3, [r3, #12]
800257f0:	e3530001 	cmp	r3, #1
800257f4:	0a000001 	beq	80025800 <sched+0x44>
800257f8:	e59f0090 	ldr	r0, [pc, #144]	; 80025890 <sched+0xd4>
800257fc:	ebfff0bc 	bl	80021af4 <panic>
80025800:	e59f308c 	ldr	r3, [pc, #140]	; 80025894 <sched+0xd8>
80025804:	e5933000 	ldr	r3, [r3]
80025808:	e5d3300c 	ldrb	r3, [r3, #12]
8002580c:	e3530004 	cmp	r3, #4
80025810:	1a000001 	bne	8002581c <sched+0x60>
80025814:	e59f007c 	ldr	r0, [pc, #124]	; 80025898 <sched+0xdc>
80025818:	ebfff0b5 	bl	80021af4 <panic>
8002581c:	ebffeb71 	bl	800205e8 <int_enabled>
80025820:	e1a03000 	mov	r3, r0
80025824:	e3530000 	cmp	r3, #0
80025828:	0a000001 	beq	80025834 <sched+0x78>
8002582c:	e59f0068 	ldr	r0, [pc, #104]	; 8002589c <sched+0xe0>
80025830:	ebfff0af 	bl	80021af4 <panic>
80025834:	e59f3050 	ldr	r3, [pc, #80]	; 8002588c <sched+0xd0>
80025838:	e5933000 	ldr	r3, [r3]
8002583c:	e5933010 	ldr	r3, [r3, #16]
80025840:	e50b3008 	str	r3, [fp, #-8]
80025844:	e59f3048 	ldr	r3, [pc, #72]	; 80025894 <sched+0xd8>
80025848:	e5933000 	ldr	r3, [r3]
8002584c:	e283201c 	add	r2, r3, #28
80025850:	e59f3034 	ldr	r3, [pc, #52]	; 8002588c <sched+0xd0>
80025854:	e5933000 	ldr	r3, [r3]
80025858:	e5933004 	ldr	r3, [r3, #4]
8002585c:	e1a01003 	mov	r1, r3
80025860:	e1a00002 	mov	r0, r2
80025864:	eb00016e 	bl	80025e24 <swtch>
80025868:	e59f301c 	ldr	r3, [pc, #28]	; 8002588c <sched+0xd0>
8002586c:	e5933000 	ldr	r3, [r3]
80025870:	e51b2008 	ldr	r2, [fp, #-8]
80025874:	e5832010 	str	r2, [r3, #16]
80025878:	e1a00000 	nop			; (mov r0, r0)
8002587c:	e24bd004 	sub	sp, fp, #4
80025880:	e8bd8800 	pop	{fp, pc}
80025884:	800ad620 	.word	0x800ad620
80025888:	80029368 	.word	0x80029368
8002588c:	800ad614 	.word	0x800ad614
80025890:	8002937c 	.word	0x8002937c
80025894:	800af658 	.word	0x800af658
80025898:	80029388 	.word	0x80029388
8002589c:	80029398 	.word	0x80029398

800258a0 <yield>:
800258a0:	e92d4800 	push	{fp, lr}
800258a4:	e28db004 	add	fp, sp, #4
800258a8:	e59f0024 	ldr	r0, [pc, #36]	; 800258d4 <yield+0x34>
800258ac:	eb00013c 	bl	80025da4 <acquire>
800258b0:	e59f3020 	ldr	r3, [pc, #32]	; 800258d8 <yield+0x38>
800258b4:	e5933000 	ldr	r3, [r3]
800258b8:	e3a02003 	mov	r2, #3
800258bc:	e5c3200c 	strb	r2, [r3, #12]
800258c0:	ebffffbd 	bl	800257bc <sched>
800258c4:	e59f0008 	ldr	r0, [pc, #8]	; 800258d4 <yield+0x34>
800258c8:	eb000140 	bl	80025dd0 <release>
800258cc:	e1a00000 	nop			; (mov r0, r0)
800258d0:	e8bd8800 	pop	{fp, pc}
800258d4:	800ad620 	.word	0x800ad620
800258d8:	800af658 	.word	0x800af658

800258dc <forkret>:
800258dc:	e92d4800 	push	{fp, lr}
800258e0:	e28db004 	add	fp, sp, #4
800258e4:	e59f0028 	ldr	r0, [pc, #40]	; 80025914 <forkret+0x38>
800258e8:	eb000138 	bl	80025dd0 <release>
800258ec:	e59f3024 	ldr	r3, [pc, #36]	; 80025918 <forkret+0x3c>
800258f0:	e5933000 	ldr	r3, [r3]
800258f4:	e3530000 	cmp	r3, #0
800258f8:	0a000003 	beq	8002590c <forkret+0x30>
800258fc:	e59f3014 	ldr	r3, [pc, #20]	; 80025918 <forkret+0x3c>
80025900:	e3a02000 	mov	r2, #0
80025904:	e5832000 	str	r2, [r3]
80025908:	ebfffa20 	bl	80024190 <initlog>
8002590c:	e1a00000 	nop			; (mov r0, r0)
80025910:	e8bd8800 	pop	{fp, pc}
80025914:	800ad620 	.word	0x800ad620
80025918:	8002a018 	.word	0x8002a018

8002591c <sleep>:
8002591c:	e92d4800 	push	{fp, lr}
80025920:	e28db004 	add	fp, sp, #4
80025924:	e24dd008 	sub	sp, sp, #8
80025928:	e50b0008 	str	r0, [fp, #-8]
8002592c:	e50b100c 	str	r1, [fp, #-12]
80025930:	e59f30a4 	ldr	r3, [pc, #164]	; 800259dc <sleep+0xc0>
80025934:	e5933000 	ldr	r3, [r3]
80025938:	e3530000 	cmp	r3, #0
8002593c:	1a000001 	bne	80025948 <sleep+0x2c>
80025940:	e59f0098 	ldr	r0, [pc, #152]	; 800259e0 <sleep+0xc4>
80025944:	ebfff06a 	bl	80021af4 <panic>
80025948:	e51b300c 	ldr	r3, [fp, #-12]
8002594c:	e3530000 	cmp	r3, #0
80025950:	1a000001 	bne	8002595c <sleep+0x40>
80025954:	e59f0088 	ldr	r0, [pc, #136]	; 800259e4 <sleep+0xc8>
80025958:	ebfff065 	bl	80021af4 <panic>
8002595c:	e51b300c 	ldr	r3, [fp, #-12]
80025960:	e59f2080 	ldr	r2, [pc, #128]	; 800259e8 <sleep+0xcc>
80025964:	e1530002 	cmp	r3, r2
80025968:	0a000003 	beq	8002597c <sleep+0x60>
8002596c:	e59f0074 	ldr	r0, [pc, #116]	; 800259e8 <sleep+0xcc>
80025970:	eb00010b 	bl	80025da4 <acquire>
80025974:	e51b000c 	ldr	r0, [fp, #-12]
80025978:	eb000114 	bl	80025dd0 <release>
8002597c:	e59f3058 	ldr	r3, [pc, #88]	; 800259dc <sleep+0xc0>
80025980:	e5933000 	ldr	r3, [r3]
80025984:	e51b2008 	ldr	r2, [fp, #-8]
80025988:	e5832020 	str	r2, [r3, #32]
8002598c:	e59f3048 	ldr	r3, [pc, #72]	; 800259dc <sleep+0xc0>
80025990:	e5933000 	ldr	r3, [r3]
80025994:	e3a02002 	mov	r2, #2
80025998:	e5c3200c 	strb	r2, [r3, #12]
8002599c:	ebffff86 	bl	800257bc <sched>
800259a0:	e59f3034 	ldr	r3, [pc, #52]	; 800259dc <sleep+0xc0>
800259a4:	e5933000 	ldr	r3, [r3]
800259a8:	e3a02000 	mov	r2, #0
800259ac:	e5832020 	str	r2, [r3, #32]
800259b0:	e51b300c 	ldr	r3, [fp, #-12]
800259b4:	e59f202c 	ldr	r2, [pc, #44]	; 800259e8 <sleep+0xcc>
800259b8:	e1530002 	cmp	r3, r2
800259bc:	0a000003 	beq	800259d0 <sleep+0xb4>
800259c0:	e59f0020 	ldr	r0, [pc, #32]	; 800259e8 <sleep+0xcc>
800259c4:	eb000101 	bl	80025dd0 <release>
800259c8:	e51b000c 	ldr	r0, [fp, #-12]
800259cc:	eb0000f4 	bl	80025da4 <acquire>
800259d0:	e1a00000 	nop			; (mov r0, r0)
800259d4:	e24bd004 	sub	sp, fp, #4
800259d8:	e8bd8800 	pop	{fp, pc}
800259dc:	800af658 	.word	0x800af658
800259e0:	800293ac 	.word	0x800293ac
800259e4:	800293b4 	.word	0x800293b4
800259e8:	800ad620 	.word	0x800ad620

800259ec <wakeup1>:
800259ec:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
800259f0:	e28db000 	add	fp, sp, #0
800259f4:	e24dd014 	sub	sp, sp, #20
800259f8:	e50b0010 	str	r0, [fp, #-16]
800259fc:	e59f3064 	ldr	r3, [pc, #100]	; 80025a68 <wakeup1+0x7c>
80025a00:	e50b3008 	str	r3, [fp, #-8]
80025a04:	ea00000e 	b	80025a44 <wakeup1+0x58>
80025a08:	e51b3008 	ldr	r3, [fp, #-8]
80025a0c:	e5d3300c 	ldrb	r3, [r3, #12]
80025a10:	e3530002 	cmp	r3, #2
80025a14:	1a000007 	bne	80025a38 <wakeup1+0x4c>
80025a18:	e51b3008 	ldr	r3, [fp, #-8]
80025a1c:	e5933020 	ldr	r3, [r3, #32]
80025a20:	e51b2010 	ldr	r2, [fp, #-16]
80025a24:	e1520003 	cmp	r2, r3
80025a28:	1a000002 	bne	80025a38 <wakeup1+0x4c>
80025a2c:	e51b3008 	ldr	r3, [fp, #-8]
80025a30:	e3a02003 	mov	r2, #3
80025a34:	e5c3200c 	strb	r2, [r3, #12]
80025a38:	e51b3008 	ldr	r3, [fp, #-8]
80025a3c:	e2833080 	add	r3, r3, #128	; 0x80
80025a40:	e50b3008 	str	r3, [fp, #-8]
80025a44:	e51b3008 	ldr	r3, [fp, #-8]
80025a48:	e59f201c 	ldr	r2, [pc, #28]	; 80025a6c <wakeup1+0x80>
80025a4c:	e1530002 	cmp	r3, r2
80025a50:	3affffec 	bcc	80025a08 <wakeup1+0x1c>
80025a54:	e1a00000 	nop			; (mov r0, r0)
80025a58:	e1a00000 	nop			; (mov r0, r0)
80025a5c:	e28bd000 	add	sp, fp, #0
80025a60:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80025a64:	e12fff1e 	bx	lr
80025a68:	800ad654 	.word	0x800ad654
80025a6c:	800af654 	.word	0x800af654

80025a70 <wakeup>:
80025a70:	e92d4800 	push	{fp, lr}
80025a74:	e28db004 	add	fp, sp, #4
80025a78:	e24dd008 	sub	sp, sp, #8
80025a7c:	e50b0008 	str	r0, [fp, #-8]
80025a80:	e59f001c 	ldr	r0, [pc, #28]	; 80025aa4 <wakeup+0x34>
80025a84:	eb0000c6 	bl	80025da4 <acquire>
80025a88:	e51b0008 	ldr	r0, [fp, #-8]
80025a8c:	ebffffd6 	bl	800259ec <wakeup1>
80025a90:	e59f000c 	ldr	r0, [pc, #12]	; 80025aa4 <wakeup+0x34>
80025a94:	eb0000cd 	bl	80025dd0 <release>
80025a98:	e1a00000 	nop			; (mov r0, r0)
80025a9c:	e24bd004 	sub	sp, fp, #4
80025aa0:	e8bd8800 	pop	{fp, pc}
80025aa4:	800ad620 	.word	0x800ad620

80025aa8 <kill>:
80025aa8:	e92d4800 	push	{fp, lr}
80025aac:	e28db004 	add	fp, sp, #4
80025ab0:	e24dd010 	sub	sp, sp, #16
80025ab4:	e50b0010 	str	r0, [fp, #-16]
80025ab8:	e59f008c 	ldr	r0, [pc, #140]	; 80025b4c <kill+0xa4>
80025abc:	eb0000b8 	bl	80025da4 <acquire>
80025ac0:	e59f3088 	ldr	r3, [pc, #136]	; 80025b50 <kill+0xa8>
80025ac4:	e50b3008 	str	r3, [fp, #-8]
80025ac8:	ea000015 	b	80025b24 <kill+0x7c>
80025acc:	e51b3008 	ldr	r3, [fp, #-8]
80025ad0:	e5933010 	ldr	r3, [r3, #16]
80025ad4:	e51b2010 	ldr	r2, [fp, #-16]
80025ad8:	e1520003 	cmp	r2, r3
80025adc:	1a00000d 	bne	80025b18 <kill+0x70>
80025ae0:	e51b3008 	ldr	r3, [fp, #-8]
80025ae4:	e3a02001 	mov	r2, #1
80025ae8:	e5832024 	str	r2, [r3, #36]	; 0x24
80025aec:	e51b3008 	ldr	r3, [fp, #-8]
80025af0:	e5d3300c 	ldrb	r3, [r3, #12]
80025af4:	e3530002 	cmp	r3, #2
80025af8:	1a000002 	bne	80025b08 <kill+0x60>
80025afc:	e51b3008 	ldr	r3, [fp, #-8]
80025b00:	e3a02003 	mov	r2, #3
80025b04:	e5c3200c 	strb	r2, [r3, #12]
80025b08:	e59f003c 	ldr	r0, [pc, #60]	; 80025b4c <kill+0xa4>
80025b0c:	eb0000af 	bl	80025dd0 <release>
80025b10:	e3a03000 	mov	r3, #0
80025b14:	ea000009 	b	80025b40 <kill+0x98>
80025b18:	e51b3008 	ldr	r3, [fp, #-8]
80025b1c:	e2833080 	add	r3, r3, #128	; 0x80
80025b20:	e50b3008 	str	r3, [fp, #-8]
80025b24:	e51b3008 	ldr	r3, [fp, #-8]
80025b28:	e59f2024 	ldr	r2, [pc, #36]	; 80025b54 <kill+0xac>
80025b2c:	e1530002 	cmp	r3, r2
80025b30:	3affffe5 	bcc	80025acc <kill+0x24>
80025b34:	e59f0010 	ldr	r0, [pc, #16]	; 80025b4c <kill+0xa4>
80025b38:	eb0000a4 	bl	80025dd0 <release>
80025b3c:	e3e03000 	mvn	r3, #0
80025b40:	e1a00003 	mov	r0, r3
80025b44:	e24bd004 	sub	sp, fp, #4
80025b48:	e8bd8800 	pop	{fp, pc}
80025b4c:	800ad620 	.word	0x800ad620
80025b50:	800ad654 	.word	0x800ad654
80025b54:	800af654 	.word	0x800af654

80025b58 <procdump>:
80025b58:	e92d4800 	push	{fp, lr}
80025b5c:	e28db004 	add	fp, sp, #4
80025b60:	e24dd008 	sub	sp, sp, #8
80025b64:	e59f30b8 	ldr	r3, [pc, #184]	; 80025c24 <procdump+0xcc>
80025b68:	e50b3008 	str	r3, [fp, #-8]
80025b6c:	ea000023 	b	80025c00 <procdump+0xa8>
80025b70:	e51b3008 	ldr	r3, [fp, #-8]
80025b74:	e5d3300c 	ldrb	r3, [r3, #12]
80025b78:	e3530000 	cmp	r3, #0
80025b7c:	0a00001b 	beq	80025bf0 <procdump+0x98>
80025b80:	e51b3008 	ldr	r3, [fp, #-8]
80025b84:	e5d3300c 	ldrb	r3, [r3, #12]
80025b88:	e3530005 	cmp	r3, #5
80025b8c:	8a00000d 	bhi	80025bc8 <procdump+0x70>
80025b90:	e51b3008 	ldr	r3, [fp, #-8]
80025b94:	e5d3300c 	ldrb	r3, [r3, #12]
80025b98:	e1a02003 	mov	r2, r3
80025b9c:	e59f3084 	ldr	r3, [pc, #132]	; 80025c28 <procdump+0xd0>
80025ba0:	e7933102 	ldr	r3, [r3, r2, lsl #2]
80025ba4:	e3530000 	cmp	r3, #0
80025ba8:	0a000006 	beq	80025bc8 <procdump+0x70>
80025bac:	e51b3008 	ldr	r3, [fp, #-8]
80025bb0:	e5d3300c 	ldrb	r3, [r3, #12]
80025bb4:	e1a02003 	mov	r2, r3
80025bb8:	e59f3068 	ldr	r3, [pc, #104]	; 80025c28 <procdump+0xd0>
80025bbc:	e7933102 	ldr	r3, [r3, r2, lsl #2]
80025bc0:	e50b300c 	str	r3, [fp, #-12]
80025bc4:	ea000001 	b	80025bd0 <procdump+0x78>
80025bc8:	e59f305c 	ldr	r3, [pc, #92]	; 80025c2c <procdump+0xd4>
80025bcc:	e50b300c 	str	r3, [fp, #-12]
80025bd0:	e51b3008 	ldr	r3, [fp, #-8]
80025bd4:	e5931010 	ldr	r1, [r3, #16]
80025bd8:	e51b3008 	ldr	r3, [fp, #-8]
80025bdc:	e283306c 	add	r3, r3, #108	; 0x6c
80025be0:	e51b200c 	ldr	r2, [fp, #-12]
80025be4:	e59f0044 	ldr	r0, [pc, #68]	; 80025c30 <procdump+0xd8>
80025be8:	ebffef29 	bl	80021894 <cprintf>
80025bec:	ea000000 	b	80025bf4 <procdump+0x9c>
80025bf0:	e1a00000 	nop			; (mov r0, r0)
80025bf4:	e51b3008 	ldr	r3, [fp, #-8]
80025bf8:	e2833080 	add	r3, r3, #128	; 0x80
80025bfc:	e50b3008 	str	r3, [fp, #-8]
80025c00:	e51b3008 	ldr	r3, [fp, #-8]
80025c04:	e59f2028 	ldr	r2, [pc, #40]	; 80025c34 <procdump+0xdc>
80025c08:	e1530002 	cmp	r3, r2
80025c0c:	3affffd7 	bcc	80025b70 <procdump+0x18>
80025c10:	e59f0020 	ldr	r0, [pc, #32]	; 80025c38 <procdump+0xe0>
80025c14:	ebffeafa 	bl	80020804 <show_callstk>
80025c18:	e1a00000 	nop			; (mov r0, r0)
80025c1c:	e24bd004 	sub	sp, fp, #4
80025c20:	e8bd8800 	pop	{fp, pc}
80025c24:	800ad654 	.word	0x800ad654
80025c28:	8002a01c 	.word	0x8002a01c
80025c2c:	800293c8 	.word	0x800293c8
80025c30:	800293cc 	.word	0x800293cc
80025c34:	800af654 	.word	0x800af654
80025c38:	800293d8 	.word	0x800293d8

80025c3c <procdump_ps>:
80025c3c:	e92d4800 	push	{fp, lr}
80025c40:	e28db004 	add	fp, sp, #4
80025c44:	e24dd010 	sub	sp, sp, #16
80025c48:	e59f00f4 	ldr	r0, [pc, #244]	; 80025d44 <procdump_ps+0x108>
80025c4c:	ebffef10 	bl	80021894 <cprintf>
80025c50:	e59f30f0 	ldr	r3, [pc, #240]	; 80025d48 <procdump_ps+0x10c>
80025c54:	e50b3008 	str	r3, [fp, #-8]
80025c58:	ea000031 	b	80025d24 <procdump_ps+0xe8>
80025c5c:	e51b3008 	ldr	r3, [fp, #-8]
80025c60:	e5d3300c 	ldrb	r3, [r3, #12]
80025c64:	e3530000 	cmp	r3, #0
80025c68:	0a000029 	beq	80025d14 <procdump_ps+0xd8>
80025c6c:	e51b3008 	ldr	r3, [fp, #-8]
80025c70:	e5d3300c 	ldrb	r3, [r3, #12]
80025c74:	e3530005 	cmp	r3, #5
80025c78:	8a00000d 	bhi	80025cb4 <procdump_ps+0x78>
80025c7c:	e51b3008 	ldr	r3, [fp, #-8]
80025c80:	e5d3300c 	ldrb	r3, [r3, #12]
80025c84:	e1a02003 	mov	r2, r3
80025c88:	e59f30bc 	ldr	r3, [pc, #188]	; 80025d4c <procdump_ps+0x110>
80025c8c:	e7933102 	ldr	r3, [r3, r2, lsl #2]
80025c90:	e3530000 	cmp	r3, #0
80025c94:	0a000006 	beq	80025cb4 <procdump_ps+0x78>
80025c98:	e51b3008 	ldr	r3, [fp, #-8]
80025c9c:	e5d3300c 	ldrb	r3, [r3, #12]
80025ca0:	e1a02003 	mov	r2, r3
80025ca4:	e59f30a0 	ldr	r3, [pc, #160]	; 80025d4c <procdump_ps+0x110>
80025ca8:	e7933102 	ldr	r3, [r3, r2, lsl #2]
80025cac:	e50b300c 	str	r3, [fp, #-12]
80025cb0:	ea000001 	b	80025cbc <procdump_ps+0x80>
80025cb4:	e59f3094 	ldr	r3, [pc, #148]	; 80025d50 <procdump_ps+0x114>
80025cb8:	e50b300c 	str	r3, [fp, #-12]
80025cbc:	e51b3008 	ldr	r3, [fp, #-8]
80025cc0:	e5930010 	ldr	r0, [r3, #16]
80025cc4:	e51b3008 	ldr	r3, [fp, #-8]
80025cc8:	e5933014 	ldr	r3, [r3, #20]
80025ccc:	e3530000 	cmp	r3, #0
80025cd0:	0a000003 	beq	80025ce4 <procdump_ps+0xa8>
80025cd4:	e51b3008 	ldr	r3, [fp, #-8]
80025cd8:	e5933014 	ldr	r3, [r3, #20]
80025cdc:	e5932010 	ldr	r2, [r3, #16]
80025ce0:	ea000000 	b	80025ce8 <procdump_ps+0xac>
80025ce4:	e3a02000 	mov	r2, #0
80025ce8:	e51b3008 	ldr	r3, [fp, #-8]
80025cec:	e283306c 	add	r3, r3, #108	; 0x6c
80025cf0:	e51b1008 	ldr	r1, [fp, #-8]
80025cf4:	e591107c 	ldr	r1, [r1, #124]	; 0x7c
80025cf8:	e58d1004 	str	r1, [sp, #4]
80025cfc:	e58d3000 	str	r3, [sp]
80025d00:	e51b300c 	ldr	r3, [fp, #-12]
80025d04:	e1a01000 	mov	r1, r0
80025d08:	e59f0044 	ldr	r0, [pc, #68]	; 80025d54 <procdump_ps+0x118>
80025d0c:	ebffeee0 	bl	80021894 <cprintf>
80025d10:	ea000000 	b	80025d18 <procdump_ps+0xdc>
80025d14:	e1a00000 	nop			; (mov r0, r0)
80025d18:	e51b3008 	ldr	r3, [fp, #-8]
80025d1c:	e2833080 	add	r3, r3, #128	; 0x80
80025d20:	e50b3008 	str	r3, [fp, #-8]
80025d24:	e51b3008 	ldr	r3, [fp, #-8]
80025d28:	e59f2028 	ldr	r2, [pc, #40]	; 80025d58 <procdump_ps+0x11c>
80025d2c:	e1530002 	cmp	r3, r2
80025d30:	3affffc9 	bcc	80025c5c <procdump_ps+0x20>
80025d34:	e1a00000 	nop			; (mov r0, r0)
80025d38:	e1a00000 	nop			; (mov r0, r0)
80025d3c:	e24bd004 	sub	sp, fp, #4
80025d40:	e8bd8800 	pop	{fp, pc}
80025d44:	800293e4 	.word	0x800293e4
80025d48:	800ad654 	.word	0x800ad654
80025d4c:	8002a034 	.word	0x8002a034
80025d50:	800293c8 	.word	0x800293c8
80025d54:	80029404 	.word	0x80029404
80025d58:	800af654 	.word	0x800af654

80025d5c <initlock>:
80025d5c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80025d60:	e28db000 	add	fp, sp, #0
80025d64:	e24dd00c 	sub	sp, sp, #12
80025d68:	e50b0008 	str	r0, [fp, #-8]
80025d6c:	e50b100c 	str	r1, [fp, #-12]
80025d70:	e51b3008 	ldr	r3, [fp, #-8]
80025d74:	e51b200c 	ldr	r2, [fp, #-12]
80025d78:	e5832004 	str	r2, [r3, #4]
80025d7c:	e51b3008 	ldr	r3, [fp, #-8]
80025d80:	e3a02000 	mov	r2, #0
80025d84:	e5832000 	str	r2, [r3]
80025d88:	e51b3008 	ldr	r3, [fp, #-8]
80025d8c:	e3a02000 	mov	r2, #0
80025d90:	e5832008 	str	r2, [r3, #8]
80025d94:	e1a00000 	nop			; (mov r0, r0)
80025d98:	e28bd000 	add	sp, fp, #0
80025d9c:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80025da0:	e12fff1e 	bx	lr

80025da4 <acquire>:
80025da4:	e92d4800 	push	{fp, lr}
80025da8:	e28db004 	add	fp, sp, #4
80025dac:	e24dd008 	sub	sp, sp, #8
80025db0:	e50b0008 	str	r0, [fp, #-8]
80025db4:	ebffea1a 	bl	80020624 <pushcli>
80025db8:	e51b3008 	ldr	r3, [fp, #-8]
80025dbc:	e3a02001 	mov	r2, #1
80025dc0:	e5832000 	str	r2, [r3]
80025dc4:	e1a00000 	nop			; (mov r0, r0)
80025dc8:	e24bd004 	sub	sp, fp, #4
80025dcc:	e8bd8800 	pop	{fp, pc}

80025dd0 <release>:
80025dd0:	e92d4800 	push	{fp, lr}
80025dd4:	e28db004 	add	fp, sp, #4
80025dd8:	e24dd008 	sub	sp, sp, #8
80025ddc:	e50b0008 	str	r0, [fp, #-8]
80025de0:	e51b3008 	ldr	r3, [fp, #-8]
80025de4:	e3a02000 	mov	r2, #0
80025de8:	e5832000 	str	r2, [r3]
80025dec:	ebffea21 	bl	80020678 <popcli>
80025df0:	e1a00000 	nop			; (mov r0, r0)
80025df4:	e24bd004 	sub	sp, fp, #4
80025df8:	e8bd8800 	pop	{fp, pc}

80025dfc <holding>:
80025dfc:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80025e00:	e28db000 	add	fp, sp, #0
80025e04:	e24dd00c 	sub	sp, sp, #12
80025e08:	e50b0008 	str	r0, [fp, #-8]
80025e0c:	e51b3008 	ldr	r3, [fp, #-8]
80025e10:	e5933000 	ldr	r3, [r3]
80025e14:	e1a00003 	mov	r0, r3
80025e18:	e28bd000 	add	sp, fp, #0
80025e1c:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80025e20:	e12fff1e 	bx	lr

80025e24 <swtch>:
80025e24:	e92d5ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
80025e28:	e580d000 	str	sp, [r0]
80025e2c:	e1a0d001 	mov	sp, r1
80025e30:	e8bd5ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
80025e34:	e12fff1e 	bx	lr

80025e38 <fetchint>:
80025e38:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80025e3c:	e28db000 	add	fp, sp, #0
80025e40:	e24dd00c 	sub	sp, sp, #12
80025e44:	e50b0008 	str	r0, [fp, #-8]
80025e48:	e50b100c 	str	r1, [fp, #-12]
80025e4c:	e59f3058 	ldr	r3, [pc, #88]	; 80025eac <fetchint+0x74>
80025e50:	e5933000 	ldr	r3, [r3]
80025e54:	e5933000 	ldr	r3, [r3]
80025e58:	e51b2008 	ldr	r2, [fp, #-8]
80025e5c:	e1520003 	cmp	r2, r3
80025e60:	2a000006 	bcs	80025e80 <fetchint+0x48>
80025e64:	e51b3008 	ldr	r3, [fp, #-8]
80025e68:	e2832004 	add	r2, r3, #4
80025e6c:	e59f3038 	ldr	r3, [pc, #56]	; 80025eac <fetchint+0x74>
80025e70:	e5933000 	ldr	r3, [r3]
80025e74:	e5933000 	ldr	r3, [r3]
80025e78:	e1520003 	cmp	r2, r3
80025e7c:	9a000001 	bls	80025e88 <fetchint+0x50>
80025e80:	e3e03000 	mvn	r3, #0
80025e84:	ea000004 	b	80025e9c <fetchint+0x64>
80025e88:	e51b3008 	ldr	r3, [fp, #-8]
80025e8c:	e5932000 	ldr	r2, [r3]
80025e90:	e51b300c 	ldr	r3, [fp, #-12]
80025e94:	e5832000 	str	r2, [r3]
80025e98:	e3a03000 	mov	r3, #0
80025e9c:	e1a00003 	mov	r0, r3
80025ea0:	e28bd000 	add	sp, fp, #0
80025ea4:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80025ea8:	e12fff1e 	bx	lr
80025eac:	800af658 	.word	0x800af658

80025eb0 <fetchstr>:
80025eb0:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80025eb4:	e28db000 	add	fp, sp, #0
80025eb8:	e24dd014 	sub	sp, sp, #20
80025ebc:	e50b0010 	str	r0, [fp, #-16]
80025ec0:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
80025ec4:	e59f3098 	ldr	r3, [pc, #152]	; 80025f64 <fetchstr+0xb4>
80025ec8:	e5933000 	ldr	r3, [r3]
80025ecc:	e5933000 	ldr	r3, [r3]
80025ed0:	e51b2010 	ldr	r2, [fp, #-16]
80025ed4:	e1520003 	cmp	r2, r3
80025ed8:	3a000001 	bcc	80025ee4 <fetchstr+0x34>
80025edc:	e3e03000 	mvn	r3, #0
80025ee0:	ea00001b 	b	80025f54 <fetchstr+0xa4>
80025ee4:	e51b2010 	ldr	r2, [fp, #-16]
80025ee8:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80025eec:	e5832000 	str	r2, [r3]
80025ef0:	e59f306c 	ldr	r3, [pc, #108]	; 80025f64 <fetchstr+0xb4>
80025ef4:	e5933000 	ldr	r3, [r3]
80025ef8:	e5933000 	ldr	r3, [r3]
80025efc:	e50b300c 	str	r3, [fp, #-12]
80025f00:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80025f04:	e5933000 	ldr	r3, [r3]
80025f08:	e50b3008 	str	r3, [fp, #-8]
80025f0c:	ea00000b 	b	80025f40 <fetchstr+0x90>
80025f10:	e51b3008 	ldr	r3, [fp, #-8]
80025f14:	e5d33000 	ldrb	r3, [r3]
80025f18:	e3530000 	cmp	r3, #0
80025f1c:	1a000004 	bne	80025f34 <fetchstr+0x84>
80025f20:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80025f24:	e5933000 	ldr	r3, [r3]
80025f28:	e51b2008 	ldr	r2, [fp, #-8]
80025f2c:	e0423003 	sub	r3, r2, r3
80025f30:	ea000007 	b	80025f54 <fetchstr+0xa4>
80025f34:	e51b3008 	ldr	r3, [fp, #-8]
80025f38:	e2833001 	add	r3, r3, #1
80025f3c:	e50b3008 	str	r3, [fp, #-8]
80025f40:	e51b2008 	ldr	r2, [fp, #-8]
80025f44:	e51b300c 	ldr	r3, [fp, #-12]
80025f48:	e1520003 	cmp	r2, r3
80025f4c:	3affffef 	bcc	80025f10 <fetchstr+0x60>
80025f50:	e3e03000 	mvn	r3, #0
80025f54:	e1a00003 	mov	r0, r3
80025f58:	e28bd000 	add	sp, fp, #0
80025f5c:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80025f60:	e12fff1e 	bx	lr
80025f64:	800af658 	.word	0x800af658

80025f68 <argint>:
80025f68:	e92d4800 	push	{fp, lr}
80025f6c:	e28db004 	add	fp, sp, #4
80025f70:	e24dd008 	sub	sp, sp, #8
80025f74:	e50b0008 	str	r0, [fp, #-8]
80025f78:	e50b100c 	str	r1, [fp, #-12]
80025f7c:	e51b3008 	ldr	r3, [fp, #-8]
80025f80:	e3530003 	cmp	r3, #3
80025f84:	da000001 	ble	80025f90 <argint+0x28>
80025f88:	e59f003c 	ldr	r0, [pc, #60]	; 80025fcc <argint+0x64>
80025f8c:	ebffeed8 	bl	80021af4 <panic>
80025f90:	e59f3038 	ldr	r3, [pc, #56]	; 80025fd0 <argint+0x68>
80025f94:	e5933000 	ldr	r3, [r3]
80025f98:	e5933018 	ldr	r3, [r3, #24]
80025f9c:	e2832014 	add	r2, r3, #20
80025fa0:	e51b3008 	ldr	r3, [fp, #-8]
80025fa4:	e1a03103 	lsl	r3, r3, #2
80025fa8:	e0823003 	add	r3, r2, r3
80025fac:	e5933000 	ldr	r3, [r3]
80025fb0:	e1a02003 	mov	r2, r3
80025fb4:	e51b300c 	ldr	r3, [fp, #-12]
80025fb8:	e5832000 	str	r2, [r3]
80025fbc:	e3a03000 	mov	r3, #0
80025fc0:	e1a00003 	mov	r0, r3
80025fc4:	e24bd004 	sub	sp, fp, #4
80025fc8:	e8bd8800 	pop	{fp, pc}
80025fcc:	80029448 	.word	0x80029448
80025fd0:	800af658 	.word	0x800af658

80025fd4 <argptr>:
80025fd4:	e92d4800 	push	{fp, lr}
80025fd8:	e28db004 	add	fp, sp, #4
80025fdc:	e24dd018 	sub	sp, sp, #24
80025fe0:	e50b0010 	str	r0, [fp, #-16]
80025fe4:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
80025fe8:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
80025fec:	e24b3008 	sub	r3, fp, #8
80025ff0:	e1a01003 	mov	r1, r3
80025ff4:	e51b0010 	ldr	r0, [fp, #-16]
80025ff8:	ebffffda 	bl	80025f68 <argint>
80025ffc:	e1a03000 	mov	r3, r0
80026000:	e3530000 	cmp	r3, #0
80026004:	aa000001 	bge	80026010 <argptr+0x3c>
80026008:	e3e03000 	mvn	r3, #0
8002600c:	ea000015 	b	80026068 <argptr+0x94>
80026010:	e59f305c 	ldr	r3, [pc, #92]	; 80026074 <argptr+0xa0>
80026014:	e5933000 	ldr	r3, [r3]
80026018:	e5933000 	ldr	r3, [r3]
8002601c:	e51b2008 	ldr	r2, [fp, #-8]
80026020:	e1530002 	cmp	r3, r2
80026024:	9a000008 	bls	8002604c <argptr+0x78>
80026028:	e51b3008 	ldr	r3, [fp, #-8]
8002602c:	e1a02003 	mov	r2, r3
80026030:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80026034:	e0822003 	add	r2, r2, r3
80026038:	e59f3034 	ldr	r3, [pc, #52]	; 80026074 <argptr+0xa0>
8002603c:	e5933000 	ldr	r3, [r3]
80026040:	e5933000 	ldr	r3, [r3]
80026044:	e1520003 	cmp	r2, r3
80026048:	9a000001 	bls	80026054 <argptr+0x80>
8002604c:	e3e03000 	mvn	r3, #0
80026050:	ea000004 	b	80026068 <argptr+0x94>
80026054:	e51b3008 	ldr	r3, [fp, #-8]
80026058:	e1a02003 	mov	r2, r3
8002605c:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80026060:	e5832000 	str	r2, [r3]
80026064:	e3a03000 	mov	r3, #0
80026068:	e1a00003 	mov	r0, r3
8002606c:	e24bd004 	sub	sp, fp, #4
80026070:	e8bd8800 	pop	{fp, pc}
80026074:	800af658 	.word	0x800af658

80026078 <argstr>:
80026078:	e92d4800 	push	{fp, lr}
8002607c:	e28db004 	add	fp, sp, #4
80026080:	e24dd010 	sub	sp, sp, #16
80026084:	e50b0010 	str	r0, [fp, #-16]
80026088:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
8002608c:	e24b3008 	sub	r3, fp, #8
80026090:	e1a01003 	mov	r1, r3
80026094:	e51b0010 	ldr	r0, [fp, #-16]
80026098:	ebffffb2 	bl	80025f68 <argint>
8002609c:	e1a03000 	mov	r3, r0
800260a0:	e3530000 	cmp	r3, #0
800260a4:	aa000001 	bge	800260b0 <argstr+0x38>
800260a8:	e3e03000 	mvn	r3, #0
800260ac:	ea000004 	b	800260c4 <argstr+0x4c>
800260b0:	e51b3008 	ldr	r3, [fp, #-8]
800260b4:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
800260b8:	e1a00003 	mov	r0, r3
800260bc:	ebffff7b 	bl	80025eb0 <fetchstr>
800260c0:	e1a03000 	mov	r3, r0
800260c4:	e1a00003 	mov	r0, r3
800260c8:	e24bd004 	sub	sp, fp, #4
800260cc:	e8bd8800 	pop	{fp, pc}

800260d0 <syscall>:
800260d0:	e92d4800 	push	{fp, lr}
800260d4:	e28db004 	add	fp, sp, #4
800260d8:	e24dd008 	sub	sp, sp, #8
800260dc:	e59f30cc 	ldr	r3, [pc, #204]	; 800261b0 <syscall+0xe0>
800260e0:	e5933000 	ldr	r3, [r3]
800260e4:	e5933018 	ldr	r3, [r3, #24]
800260e8:	e5933010 	ldr	r3, [r3, #16]
800260ec:	e50b3008 	str	r3, [fp, #-8]
800260f0:	e51b3008 	ldr	r3, [fp, #-8]
800260f4:	e3530000 	cmp	r3, #0
800260f8:	da00001a 	ble	80026168 <syscall+0x98>
800260fc:	e51b3008 	ldr	r3, [fp, #-8]
80026100:	e3530016 	cmp	r3, #22
80026104:	8a000017 	bhi	80026168 <syscall+0x98>
80026108:	e59f20a4 	ldr	r2, [pc, #164]	; 800261b4 <syscall+0xe4>
8002610c:	e51b3008 	ldr	r3, [fp, #-8]
80026110:	e7923103 	ldr	r3, [r2, r3, lsl #2]
80026114:	e3530000 	cmp	r3, #0
80026118:	0a000012 	beq	80026168 <syscall+0x98>
8002611c:	e59f308c 	ldr	r3, [pc, #140]	; 800261b0 <syscall+0xe0>
80026120:	e5933000 	ldr	r3, [r3]
80026124:	e593207c 	ldr	r2, [r3, #124]	; 0x7c
80026128:	e2822001 	add	r2, r2, #1
8002612c:	e583207c 	str	r2, [r3, #124]	; 0x7c
80026130:	e59f207c 	ldr	r2, [pc, #124]	; 800261b4 <syscall+0xe4>
80026134:	e51b3008 	ldr	r3, [fp, #-8]
80026138:	e7923103 	ldr	r3, [r2, r3, lsl #2]
8002613c:	e12fff33 	blx	r3
80026140:	e50b000c 	str	r0, [fp, #-12]
80026144:	e51b3008 	ldr	r3, [fp, #-8]
80026148:	e3530007 	cmp	r3, #7
8002614c:	0a000014 	beq	800261a4 <syscall+0xd4>
80026150:	e59f3058 	ldr	r3, [pc, #88]	; 800261b0 <syscall+0xe0>
80026154:	e5933000 	ldr	r3, [r3]
80026158:	e5933018 	ldr	r3, [r3, #24]
8002615c:	e51b200c 	ldr	r2, [fp, #-12]
80026160:	e5832010 	str	r2, [r3, #16]
80026164:	ea00000e 	b	800261a4 <syscall+0xd4>
80026168:	e59f3040 	ldr	r3, [pc, #64]	; 800261b0 <syscall+0xe0>
8002616c:	e5933000 	ldr	r3, [r3]
80026170:	e5931010 	ldr	r1, [r3, #16]
80026174:	e59f3034 	ldr	r3, [pc, #52]	; 800261b0 <syscall+0xe0>
80026178:	e5933000 	ldr	r3, [r3]
8002617c:	e283206c 	add	r2, r3, #108	; 0x6c
80026180:	e51b3008 	ldr	r3, [fp, #-8]
80026184:	e59f002c 	ldr	r0, [pc, #44]	; 800261b8 <syscall+0xe8>
80026188:	ebffedc1 	bl	80021894 <cprintf>
8002618c:	e59f301c 	ldr	r3, [pc, #28]	; 800261b0 <syscall+0xe0>
80026190:	e5933000 	ldr	r3, [r3]
80026194:	e5933018 	ldr	r3, [r3, #24]
80026198:	e3e02000 	mvn	r2, #0
8002619c:	e5832010 	str	r2, [r3, #16]
800261a0:	e1a00000 	nop			; (mov r0, r0)
800261a4:	e1a00000 	nop			; (mov r0, r0)
800261a8:	e24bd004 	sub	sp, fp, #4
800261ac:	e8bd8800 	pop	{fp, pc}
800261b0:	800af658 	.word	0x800af658
800261b4:	8002a04c 	.word	0x8002a04c
800261b8:	8002946c 	.word	0x8002946c

800261bc <argfd>:
800261bc:	e92d4800 	push	{fp, lr}
800261c0:	e28db004 	add	fp, sp, #4
800261c4:	e24dd018 	sub	sp, sp, #24
800261c8:	e50b0010 	str	r0, [fp, #-16]
800261cc:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
800261d0:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
800261d4:	e24b300c 	sub	r3, fp, #12
800261d8:	e1a01003 	mov	r1, r3
800261dc:	e51b0010 	ldr	r0, [fp, #-16]
800261e0:	ebffff60 	bl	80025f68 <argint>
800261e4:	e1a03000 	mov	r3, r0
800261e8:	e3530000 	cmp	r3, #0
800261ec:	aa000001 	bge	800261f8 <argfd+0x3c>
800261f0:	e3e03000 	mvn	r3, #0
800261f4:	ea00001d 	b	80026270 <argfd+0xb4>
800261f8:	e51b300c 	ldr	r3, [fp, #-12]
800261fc:	e3530000 	cmp	r3, #0
80026200:	ba00000b 	blt	80026234 <argfd+0x78>
80026204:	e51b300c 	ldr	r3, [fp, #-12]
80026208:	e353000f 	cmp	r3, #15
8002620c:	ca000008 	bgt	80026234 <argfd+0x78>
80026210:	e59f3064 	ldr	r3, [pc, #100]	; 8002627c <argfd+0xc0>
80026214:	e5933000 	ldr	r3, [r3]
80026218:	e51b200c 	ldr	r2, [fp, #-12]
8002621c:	e282200a 	add	r2, r2, #10
80026220:	e7933102 	ldr	r3, [r3, r2, lsl #2]
80026224:	e50b3008 	str	r3, [fp, #-8]
80026228:	e51b3008 	ldr	r3, [fp, #-8]
8002622c:	e3530000 	cmp	r3, #0
80026230:	1a000001 	bne	8002623c <argfd+0x80>
80026234:	e3e03000 	mvn	r3, #0
80026238:	ea00000c 	b	80026270 <argfd+0xb4>
8002623c:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80026240:	e3530000 	cmp	r3, #0
80026244:	0a000002 	beq	80026254 <argfd+0x98>
80026248:	e51b200c 	ldr	r2, [fp, #-12]
8002624c:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80026250:	e5832000 	str	r2, [r3]
80026254:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80026258:	e3530000 	cmp	r3, #0
8002625c:	0a000002 	beq	8002626c <argfd+0xb0>
80026260:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80026264:	e51b2008 	ldr	r2, [fp, #-8]
80026268:	e5832000 	str	r2, [r3]
8002626c:	e3a03000 	mov	r3, #0
80026270:	e1a00003 	mov	r0, r3
80026274:	e24bd004 	sub	sp, fp, #4
80026278:	e8bd8800 	pop	{fp, pc}
8002627c:	800af658 	.word	0x800af658

80026280 <fdalloc>:
80026280:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80026284:	e28db000 	add	fp, sp, #0
80026288:	e24dd014 	sub	sp, sp, #20
8002628c:	e50b0010 	str	r0, [fp, #-16]
80026290:	e3a03000 	mov	r3, #0
80026294:	e50b3008 	str	r3, [fp, #-8]
80026298:	ea000011 	b	800262e4 <fdalloc+0x64>
8002629c:	e59f3060 	ldr	r3, [pc, #96]	; 80026304 <fdalloc+0x84>
800262a0:	e5933000 	ldr	r3, [r3]
800262a4:	e51b2008 	ldr	r2, [fp, #-8]
800262a8:	e282200a 	add	r2, r2, #10
800262ac:	e7933102 	ldr	r3, [r3, r2, lsl #2]
800262b0:	e3530000 	cmp	r3, #0
800262b4:	1a000007 	bne	800262d8 <fdalloc+0x58>
800262b8:	e59f3044 	ldr	r3, [pc, #68]	; 80026304 <fdalloc+0x84>
800262bc:	e5933000 	ldr	r3, [r3]
800262c0:	e51b2008 	ldr	r2, [fp, #-8]
800262c4:	e282200a 	add	r2, r2, #10
800262c8:	e51b1010 	ldr	r1, [fp, #-16]
800262cc:	e7831102 	str	r1, [r3, r2, lsl #2]
800262d0:	e51b3008 	ldr	r3, [fp, #-8]
800262d4:	ea000006 	b	800262f4 <fdalloc+0x74>
800262d8:	e51b3008 	ldr	r3, [fp, #-8]
800262dc:	e2833001 	add	r3, r3, #1
800262e0:	e50b3008 	str	r3, [fp, #-8]
800262e4:	e51b3008 	ldr	r3, [fp, #-8]
800262e8:	e353000f 	cmp	r3, #15
800262ec:	daffffea 	ble	8002629c <fdalloc+0x1c>
800262f0:	e3e03000 	mvn	r3, #0
800262f4:	e1a00003 	mov	r0, r3
800262f8:	e28bd000 	add	sp, fp, #0
800262fc:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80026300:	e12fff1e 	bx	lr
80026304:	800af658 	.word	0x800af658

80026308 <sys_dup>:
80026308:	e92d4800 	push	{fp, lr}
8002630c:	e28db004 	add	fp, sp, #4
80026310:	e24dd008 	sub	sp, sp, #8
80026314:	e24b300c 	sub	r3, fp, #12
80026318:	e1a02003 	mov	r2, r3
8002631c:	e3a01000 	mov	r1, #0
80026320:	e3a00000 	mov	r0, #0
80026324:	ebffffa4 	bl	800261bc <argfd>
80026328:	e1a03000 	mov	r3, r0
8002632c:	e3530000 	cmp	r3, #0
80026330:	aa000001 	bge	8002633c <sys_dup+0x34>
80026334:	e3e03000 	mvn	r3, #0
80026338:	ea00000c 	b	80026370 <sys_dup+0x68>
8002633c:	e51b300c 	ldr	r3, [fp, #-12]
80026340:	e1a00003 	mov	r0, r3
80026344:	ebffffcd 	bl	80026280 <fdalloc>
80026348:	e50b0008 	str	r0, [fp, #-8]
8002634c:	e51b3008 	ldr	r3, [fp, #-8]
80026350:	e3530000 	cmp	r3, #0
80026354:	aa000001 	bge	80026360 <sys_dup+0x58>
80026358:	e3e03000 	mvn	r3, #0
8002635c:	ea000003 	b	80026370 <sys_dup+0x68>
80026360:	e51b300c 	ldr	r3, [fp, #-12]
80026364:	e1a00003 	mov	r0, r3
80026368:	ebfff0b1 	bl	80022634 <filedup>
8002636c:	e51b3008 	ldr	r3, [fp, #-8]
80026370:	e1a00003 	mov	r0, r3
80026374:	e24bd004 	sub	sp, fp, #4
80026378:	e8bd8800 	pop	{fp, pc}

8002637c <sys_read>:
8002637c:	e92d4800 	push	{fp, lr}
80026380:	e28db004 	add	fp, sp, #4
80026384:	e24dd010 	sub	sp, sp, #16
80026388:	e24b3008 	sub	r3, fp, #8
8002638c:	e1a02003 	mov	r2, r3
80026390:	e3a01000 	mov	r1, #0
80026394:	e3a00000 	mov	r0, #0
80026398:	ebffff87 	bl	800261bc <argfd>
8002639c:	e1a03000 	mov	r3, r0
800263a0:	e3530000 	cmp	r3, #0
800263a4:	ba00000e 	blt	800263e4 <sys_read+0x68>
800263a8:	e24b300c 	sub	r3, fp, #12
800263ac:	e1a01003 	mov	r1, r3
800263b0:	e3a00002 	mov	r0, #2
800263b4:	ebfffeeb 	bl	80025f68 <argint>
800263b8:	e1a03000 	mov	r3, r0
800263bc:	e3530000 	cmp	r3, #0
800263c0:	ba000007 	blt	800263e4 <sys_read+0x68>
800263c4:	e51b200c 	ldr	r2, [fp, #-12]
800263c8:	e24b3010 	sub	r3, fp, #16
800263cc:	e1a01003 	mov	r1, r3
800263d0:	e3a00001 	mov	r0, #1
800263d4:	ebfffefe 	bl	80025fd4 <argptr>
800263d8:	e1a03000 	mov	r3, r0
800263dc:	e3530000 	cmp	r3, #0
800263e0:	aa000001 	bge	800263ec <sys_read+0x70>
800263e4:	e3e03000 	mvn	r3, #0
800263e8:	ea000005 	b	80026404 <sys_read+0x88>
800263ec:	e51b3008 	ldr	r3, [fp, #-8]
800263f0:	e51b1010 	ldr	r1, [fp, #-16]
800263f4:	e51b200c 	ldr	r2, [fp, #-12]
800263f8:	e1a00003 	mov	r0, r3
800263fc:	ebfff0fd 	bl	800227f8 <fileread>
80026400:	e1a03000 	mov	r3, r0
80026404:	e1a00003 	mov	r0, r3
80026408:	e24bd004 	sub	sp, fp, #4
8002640c:	e8bd8800 	pop	{fp, pc}

80026410 <sys_write>:
80026410:	e92d4800 	push	{fp, lr}
80026414:	e28db004 	add	fp, sp, #4
80026418:	e24dd010 	sub	sp, sp, #16
8002641c:	e24b3008 	sub	r3, fp, #8
80026420:	e1a02003 	mov	r2, r3
80026424:	e3a01000 	mov	r1, #0
80026428:	e3a00000 	mov	r0, #0
8002642c:	ebffff62 	bl	800261bc <argfd>
80026430:	e1a03000 	mov	r3, r0
80026434:	e3530000 	cmp	r3, #0
80026438:	ba00000e 	blt	80026478 <sys_write+0x68>
8002643c:	e24b300c 	sub	r3, fp, #12
80026440:	e1a01003 	mov	r1, r3
80026444:	e3a00002 	mov	r0, #2
80026448:	ebfffec6 	bl	80025f68 <argint>
8002644c:	e1a03000 	mov	r3, r0
80026450:	e3530000 	cmp	r3, #0
80026454:	ba000007 	blt	80026478 <sys_write+0x68>
80026458:	e51b200c 	ldr	r2, [fp, #-12]
8002645c:	e24b3010 	sub	r3, fp, #16
80026460:	e1a01003 	mov	r1, r3
80026464:	e3a00001 	mov	r0, #1
80026468:	ebfffed9 	bl	80025fd4 <argptr>
8002646c:	e1a03000 	mov	r3, r0
80026470:	e3530000 	cmp	r3, #0
80026474:	aa000001 	bge	80026480 <sys_write+0x70>
80026478:	e3e03000 	mvn	r3, #0
8002647c:	ea000005 	b	80026498 <sys_write+0x88>
80026480:	e51b3008 	ldr	r3, [fp, #-8]
80026484:	e51b1010 	ldr	r1, [fp, #-16]
80026488:	e51b200c 	ldr	r2, [fp, #-12]
8002648c:	e1a00003 	mov	r0, r3
80026490:	ebfff115 	bl	800228ec <filewrite>
80026494:	e1a03000 	mov	r3, r0
80026498:	e1a00003 	mov	r0, r3
8002649c:	e24bd004 	sub	sp, fp, #4
800264a0:	e8bd8800 	pop	{fp, pc}

800264a4 <sys_close>:
800264a4:	e92d4800 	push	{fp, lr}
800264a8:	e28db004 	add	fp, sp, #4
800264ac:	e24dd008 	sub	sp, sp, #8
800264b0:	e24b200c 	sub	r2, fp, #12
800264b4:	e24b3008 	sub	r3, fp, #8
800264b8:	e1a01003 	mov	r1, r3
800264bc:	e3a00000 	mov	r0, #0
800264c0:	ebffff3d 	bl	800261bc <argfd>
800264c4:	e1a03000 	mov	r3, r0
800264c8:	e3530000 	cmp	r3, #0
800264cc:	aa000001 	bge	800264d8 <sys_close+0x34>
800264d0:	e3e03000 	mvn	r3, #0
800264d4:	ea000009 	b	80026500 <sys_close+0x5c>
800264d8:	e59f302c 	ldr	r3, [pc, #44]	; 8002650c <sys_close+0x68>
800264dc:	e5933000 	ldr	r3, [r3]
800264e0:	e51b2008 	ldr	r2, [fp, #-8]
800264e4:	e282200a 	add	r2, r2, #10
800264e8:	e3a01000 	mov	r1, #0
800264ec:	e7831102 	str	r1, [r3, r2, lsl #2]
800264f0:	e51b300c 	ldr	r3, [fp, #-12]
800264f4:	e1a00003 	mov	r0, r3
800264f8:	ebfff066 	bl	80022698 <fileclose>
800264fc:	e3a03000 	mov	r3, #0
80026500:	e1a00003 	mov	r0, r3
80026504:	e24bd004 	sub	sp, fp, #4
80026508:	e8bd8800 	pop	{fp, pc}
8002650c:	800af658 	.word	0x800af658

80026510 <sys_fstat>:
80026510:	e92d4800 	push	{fp, lr}
80026514:	e28db004 	add	fp, sp, #4
80026518:	e24dd008 	sub	sp, sp, #8
8002651c:	e24b3008 	sub	r3, fp, #8
80026520:	e1a02003 	mov	r2, r3
80026524:	e3a01000 	mov	r1, #0
80026528:	e3a00000 	mov	r0, #0
8002652c:	ebffff22 	bl	800261bc <argfd>
80026530:	e1a03000 	mov	r3, r0
80026534:	e3530000 	cmp	r3, #0
80026538:	ba000007 	blt	8002655c <sys_fstat+0x4c>
8002653c:	e24b300c 	sub	r3, fp, #12
80026540:	e3a02014 	mov	r2, #20
80026544:	e1a01003 	mov	r1, r3
80026548:	e3a00001 	mov	r0, #1
8002654c:	ebfffea0 	bl	80025fd4 <argptr>
80026550:	e1a03000 	mov	r3, r0
80026554:	e3530000 	cmp	r3, #0
80026558:	aa000001 	bge	80026564 <sys_fstat+0x54>
8002655c:	e3e03000 	mvn	r3, #0
80026560:	ea000005 	b	8002657c <sys_fstat+0x6c>
80026564:	e51b3008 	ldr	r3, [fp, #-8]
80026568:	e51b200c 	ldr	r2, [fp, #-12]
8002656c:	e1a01002 	mov	r1, r2
80026570:	e1a00003 	mov	r0, r3
80026574:	ebfff083 	bl	80022788 <filestat>
80026578:	e1a03000 	mov	r3, r0
8002657c:	e1a00003 	mov	r0, r3
80026580:	e24bd004 	sub	sp, fp, #4
80026584:	e8bd8800 	pop	{fp, pc}

80026588 <sys_link>:
80026588:	e92d4800 	push	{fp, lr}
8002658c:	e28db004 	add	fp, sp, #4
80026590:	e24dd020 	sub	sp, sp, #32
80026594:	e24b3024 	sub	r3, fp, #36	; 0x24
80026598:	e1a01003 	mov	r1, r3
8002659c:	e3a00000 	mov	r0, #0
800265a0:	ebfffeb4 	bl	80026078 <argstr>
800265a4:	e1a03000 	mov	r3, r0
800265a8:	e3530000 	cmp	r3, #0
800265ac:	ba000006 	blt	800265cc <sys_link+0x44>
800265b0:	e24b3020 	sub	r3, fp, #32
800265b4:	e1a01003 	mov	r1, r3
800265b8:	e3a00001 	mov	r0, #1
800265bc:	ebfffead 	bl	80026078 <argstr>
800265c0:	e1a03000 	mov	r3, r0
800265c4:	e3530000 	cmp	r3, #0
800265c8:	aa000001 	bge	800265d4 <sys_link+0x4c>
800265cc:	e3e03000 	mvn	r3, #0
800265d0:	ea000055 	b	8002672c <sys_link+0x1a4>
800265d4:	e51b3024 	ldr	r3, [fp, #-36]	; 0xffffffdc
800265d8:	e1a00003 	mov	r0, r3
800265dc:	ebfff6d1 	bl	80024128 <namei>
800265e0:	e50b0008 	str	r0, [fp, #-8]
800265e4:	e51b3008 	ldr	r3, [fp, #-8]
800265e8:	e3530000 	cmp	r3, #0
800265ec:	1a000001 	bne	800265f8 <sys_link+0x70>
800265f0:	e3e03000 	mvn	r3, #0
800265f4:	ea00004c 	b	8002672c <sys_link+0x1a4>
800265f8:	ebfff7a3 	bl	8002448c <begin_trans>
800265fc:	e51b0008 	ldr	r0, [fp, #-8]
80026600:	ebfff2f5 	bl	800231dc <ilock>
80026604:	e51b3008 	ldr	r3, [fp, #-8]
80026608:	e1d331f0 	ldrsh	r3, [r3, #16]
8002660c:	e3530001 	cmp	r3, #1
80026610:	1a000004 	bne	80026628 <sys_link+0xa0>
80026614:	e51b0008 	ldr	r0, [fp, #-8]
80026618:	ebfff3b0 	bl	800234e0 <iunlockput>
8002661c:	ebfff7ae 	bl	800244dc <commit_trans>
80026620:	e3e03000 	mvn	r3, #0
80026624:	ea000040 	b	8002672c <sys_link+0x1a4>
80026628:	e51b3008 	ldr	r3, [fp, #-8]
8002662c:	e1d331f6 	ldrsh	r3, [r3, #22]
80026630:	e6ff3073 	uxth	r3, r3
80026634:	e2833001 	add	r3, r3, #1
80026638:	e6ff3073 	uxth	r3, r3
8002663c:	e6bf2073 	sxth	r2, r3
80026640:	e51b3008 	ldr	r3, [fp, #-8]
80026644:	e1c321b6 	strh	r2, [r3, #22]
80026648:	e51b0008 	ldr	r0, [fp, #-8]
8002664c:	ebfff248 	bl	80022f74 <iupdate>
80026650:	e51b0008 	ldr	r0, [fp, #-8]
80026654:	ebfff344 	bl	8002336c <iunlock>
80026658:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
8002665c:	e24b201c 	sub	r2, fp, #28
80026660:	e1a01002 	mov	r1, r2
80026664:	e1a00003 	mov	r0, r3
80026668:	ebfff6bb 	bl	8002415c <nameiparent>
8002666c:	e50b000c 	str	r0, [fp, #-12]
80026670:	e51b300c 	ldr	r3, [fp, #-12]
80026674:	e3530000 	cmp	r3, #0
80026678:	0a00001a 	beq	800266e8 <sys_link+0x160>
8002667c:	e51b000c 	ldr	r0, [fp, #-12]
80026680:	ebfff2d5 	bl	800231dc <ilock>
80026684:	e51b300c 	ldr	r3, [fp, #-12]
80026688:	e5932000 	ldr	r2, [r3]
8002668c:	e51b3008 	ldr	r3, [fp, #-8]
80026690:	e5933000 	ldr	r3, [r3]
80026694:	e1520003 	cmp	r2, r3
80026698:	1a000008 	bne	800266c0 <sys_link+0x138>
8002669c:	e51b3008 	ldr	r3, [fp, #-8]
800266a0:	e5932004 	ldr	r2, [r3, #4]
800266a4:	e24b301c 	sub	r3, fp, #28
800266a8:	e1a01003 	mov	r1, r3
800266ac:	e51b000c 	ldr	r0, [fp, #-12]
800266b0:	ebfff5c6 	bl	80023dd0 <dirlink>
800266b4:	e1a03000 	mov	r3, r0
800266b8:	e3530000 	cmp	r3, #0
800266bc:	aa000002 	bge	800266cc <sys_link+0x144>
800266c0:	e51b000c 	ldr	r0, [fp, #-12]
800266c4:	ebfff385 	bl	800234e0 <iunlockput>
800266c8:	ea000007 	b	800266ec <sys_link+0x164>
800266cc:	e51b000c 	ldr	r0, [fp, #-12]
800266d0:	ebfff382 	bl	800234e0 <iunlockput>
800266d4:	e51b0008 	ldr	r0, [fp, #-8]
800266d8:	ebfff345 	bl	800233f4 <iput>
800266dc:	ebfff77e 	bl	800244dc <commit_trans>
800266e0:	e3a03000 	mov	r3, #0
800266e4:	ea000010 	b	8002672c <sys_link+0x1a4>
800266e8:	e1a00000 	nop			; (mov r0, r0)
800266ec:	e51b0008 	ldr	r0, [fp, #-8]
800266f0:	ebfff2b9 	bl	800231dc <ilock>
800266f4:	e51b3008 	ldr	r3, [fp, #-8]
800266f8:	e1d331f6 	ldrsh	r3, [r3, #22]
800266fc:	e6ff3073 	uxth	r3, r3
80026700:	e2433001 	sub	r3, r3, #1
80026704:	e6ff3073 	uxth	r3, r3
80026708:	e6bf2073 	sxth	r2, r3
8002670c:	e51b3008 	ldr	r3, [fp, #-8]
80026710:	e1c321b6 	strh	r2, [r3, #22]
80026714:	e51b0008 	ldr	r0, [fp, #-8]
80026718:	ebfff215 	bl	80022f74 <iupdate>
8002671c:	e51b0008 	ldr	r0, [fp, #-8]
80026720:	ebfff36e 	bl	800234e0 <iunlockput>
80026724:	ebfff76c 	bl	800244dc <commit_trans>
80026728:	e3e03000 	mvn	r3, #0
8002672c:	e1a00003 	mov	r0, r3
80026730:	e24bd004 	sub	sp, fp, #4
80026734:	e8bd8800 	pop	{fp, pc}

80026738 <isdirempty>:
80026738:	e92d4800 	push	{fp, lr}
8002673c:	e28db004 	add	fp, sp, #4
80026740:	e24dd020 	sub	sp, sp, #32
80026744:	e50b0020 	str	r0, [fp, #-32]	; 0xffffffe0
80026748:	e3a03020 	mov	r3, #32
8002674c:	e50b3008 	str	r3, [fp, #-8]
80026750:	ea000011 	b	8002679c <isdirempty+0x64>
80026754:	e51b2008 	ldr	r2, [fp, #-8]
80026758:	e24b1018 	sub	r1, fp, #24
8002675c:	e3a03010 	mov	r3, #16
80026760:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
80026764:	ebfff448 	bl	8002388c <readi>
80026768:	e1a03000 	mov	r3, r0
8002676c:	e3530010 	cmp	r3, #16
80026770:	0a000001 	beq	8002677c <isdirempty+0x44>
80026774:	e59f0044 	ldr	r0, [pc, #68]	; 800267c0 <isdirempty+0x88>
80026778:	ebffecdd 	bl	80021af4 <panic>
8002677c:	e15b31b8 	ldrh	r3, [fp, #-24]	; 0xffffffe8
80026780:	e3530000 	cmp	r3, #0
80026784:	0a000001 	beq	80026790 <isdirempty+0x58>
80026788:	e3a03000 	mov	r3, #0
8002678c:	ea000008 	b	800267b4 <isdirempty+0x7c>
80026790:	e51b3008 	ldr	r3, [fp, #-8]
80026794:	e2833010 	add	r3, r3, #16
80026798:	e50b3008 	str	r3, [fp, #-8]
8002679c:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
800267a0:	e5932018 	ldr	r2, [r3, #24]
800267a4:	e51b3008 	ldr	r3, [fp, #-8]
800267a8:	e1520003 	cmp	r2, r3
800267ac:	8affffe8 	bhi	80026754 <isdirempty+0x1c>
800267b0:	e3a03001 	mov	r3, #1
800267b4:	e1a00003 	mov	r0, r3
800267b8:	e24bd004 	sub	sp, fp, #4
800267bc:	e8bd8800 	pop	{fp, pc}
800267c0:	80029488 	.word	0x80029488

800267c4 <sys_unlink>:
800267c4:	e92d4800 	push	{fp, lr}
800267c8:	e28db004 	add	fp, sp, #4
800267cc:	e24dd030 	sub	sp, sp, #48	; 0x30
800267d0:	e24b3030 	sub	r3, fp, #48	; 0x30
800267d4:	e1a01003 	mov	r1, r3
800267d8:	e3a00000 	mov	r0, #0
800267dc:	ebfffe25 	bl	80026078 <argstr>
800267e0:	e1a03000 	mov	r3, r0
800267e4:	e3530000 	cmp	r3, #0
800267e8:	aa000001 	bge	800267f4 <sys_unlink+0x30>
800267ec:	e3e03000 	mvn	r3, #0
800267f0:	ea00006d 	b	800269ac <sys_unlink+0x1e8>
800267f4:	e51b3030 	ldr	r3, [fp, #-48]	; 0xffffffd0
800267f8:	e24b202c 	sub	r2, fp, #44	; 0x2c
800267fc:	e1a01002 	mov	r1, r2
80026800:	e1a00003 	mov	r0, r3
80026804:	ebfff654 	bl	8002415c <nameiparent>
80026808:	e50b0008 	str	r0, [fp, #-8]
8002680c:	e51b3008 	ldr	r3, [fp, #-8]
80026810:	e3530000 	cmp	r3, #0
80026814:	1a000001 	bne	80026820 <sys_unlink+0x5c>
80026818:	e3e03000 	mvn	r3, #0
8002681c:	ea000062 	b	800269ac <sys_unlink+0x1e8>
80026820:	ebfff719 	bl	8002448c <begin_trans>
80026824:	e51b0008 	ldr	r0, [fp, #-8]
80026828:	ebfff26b 	bl	800231dc <ilock>
8002682c:	e24b302c 	sub	r3, fp, #44	; 0x2c
80026830:	e59f1180 	ldr	r1, [pc, #384]	; 800269b8 <sys_unlink+0x1f4>
80026834:	e1a00003 	mov	r0, r3
80026838:	ebfff515 	bl	80023c94 <namecmp>
8002683c:	e1a03000 	mov	r3, r0
80026840:	e3530000 	cmp	r3, #0
80026844:	0a000051 	beq	80026990 <sys_unlink+0x1cc>
80026848:	e24b302c 	sub	r3, fp, #44	; 0x2c
8002684c:	e59f1168 	ldr	r1, [pc, #360]	; 800269bc <sys_unlink+0x1f8>
80026850:	e1a00003 	mov	r0, r3
80026854:	ebfff50e 	bl	80023c94 <namecmp>
80026858:	e1a03000 	mov	r3, r0
8002685c:	e3530000 	cmp	r3, #0
80026860:	0a00004a 	beq	80026990 <sys_unlink+0x1cc>
80026864:	e24b2034 	sub	r2, fp, #52	; 0x34
80026868:	e24b302c 	sub	r3, fp, #44	; 0x2c
8002686c:	e1a01003 	mov	r1, r3
80026870:	e51b0008 	ldr	r0, [fp, #-8]
80026874:	ebfff513 	bl	80023cc8 <dirlookup>
80026878:	e50b000c 	str	r0, [fp, #-12]
8002687c:	e51b300c 	ldr	r3, [fp, #-12]
80026880:	e3530000 	cmp	r3, #0
80026884:	0a000043 	beq	80026998 <sys_unlink+0x1d4>
80026888:	e51b000c 	ldr	r0, [fp, #-12]
8002688c:	ebfff252 	bl	800231dc <ilock>
80026890:	e51b300c 	ldr	r3, [fp, #-12]
80026894:	e1d331f6 	ldrsh	r3, [r3, #22]
80026898:	e3530000 	cmp	r3, #0
8002689c:	ca000001 	bgt	800268a8 <sys_unlink+0xe4>
800268a0:	e59f0118 	ldr	r0, [pc, #280]	; 800269c0 <sys_unlink+0x1fc>
800268a4:	ebffec92 	bl	80021af4 <panic>
800268a8:	e51b300c 	ldr	r3, [fp, #-12]
800268ac:	e1d331f0 	ldrsh	r3, [r3, #16]
800268b0:	e3530001 	cmp	r3, #1
800268b4:	1a000007 	bne	800268d8 <sys_unlink+0x114>
800268b8:	e51b000c 	ldr	r0, [fp, #-12]
800268bc:	ebffff9d 	bl	80026738 <isdirempty>
800268c0:	e1a03000 	mov	r3, r0
800268c4:	e3530000 	cmp	r3, #0
800268c8:	1a000002 	bne	800268d8 <sys_unlink+0x114>
800268cc:	e51b000c 	ldr	r0, [fp, #-12]
800268d0:	ebfff302 	bl	800234e0 <iunlockput>
800268d4:	ea000030 	b	8002699c <sys_unlink+0x1d8>
800268d8:	e24b301c 	sub	r3, fp, #28
800268dc:	e3a02010 	mov	r2, #16
800268e0:	e3a01000 	mov	r1, #0
800268e4:	e1a00003 	mov	r0, r3
800268e8:	ebffe5c4 	bl	80020000 <memset>
800268ec:	e51b2034 	ldr	r2, [fp, #-52]	; 0xffffffcc
800268f0:	e24b101c 	sub	r1, fp, #28
800268f4:	e3a03010 	mov	r3, #16
800268f8:	e51b0008 	ldr	r0, [fp, #-8]
800268fc:	ebfff45d 	bl	80023a78 <writei>
80026900:	e1a03000 	mov	r3, r0
80026904:	e3530010 	cmp	r3, #16
80026908:	0a000001 	beq	80026914 <sys_unlink+0x150>
8002690c:	e59f00b0 	ldr	r0, [pc, #176]	; 800269c4 <sys_unlink+0x200>
80026910:	ebffec77 	bl	80021af4 <panic>
80026914:	e51b300c 	ldr	r3, [fp, #-12]
80026918:	e1d331f0 	ldrsh	r3, [r3, #16]
8002691c:	e3530001 	cmp	r3, #1
80026920:	1a000009 	bne	8002694c <sys_unlink+0x188>
80026924:	e51b3008 	ldr	r3, [fp, #-8]
80026928:	e1d331f6 	ldrsh	r3, [r3, #22]
8002692c:	e6ff3073 	uxth	r3, r3
80026930:	e2433001 	sub	r3, r3, #1
80026934:	e6ff3073 	uxth	r3, r3
80026938:	e6bf2073 	sxth	r2, r3
8002693c:	e51b3008 	ldr	r3, [fp, #-8]
80026940:	e1c321b6 	strh	r2, [r3, #22]
80026944:	e51b0008 	ldr	r0, [fp, #-8]
80026948:	ebfff189 	bl	80022f74 <iupdate>
8002694c:	e51b0008 	ldr	r0, [fp, #-8]
80026950:	ebfff2e2 	bl	800234e0 <iunlockput>
80026954:	e51b300c 	ldr	r3, [fp, #-12]
80026958:	e1d331f6 	ldrsh	r3, [r3, #22]
8002695c:	e6ff3073 	uxth	r3, r3
80026960:	e2433001 	sub	r3, r3, #1
80026964:	e6ff3073 	uxth	r3, r3
80026968:	e6bf2073 	sxth	r2, r3
8002696c:	e51b300c 	ldr	r3, [fp, #-12]
80026970:	e1c321b6 	strh	r2, [r3, #22]
80026974:	e51b000c 	ldr	r0, [fp, #-12]
80026978:	ebfff17d 	bl	80022f74 <iupdate>
8002697c:	e51b000c 	ldr	r0, [fp, #-12]
80026980:	ebfff2d6 	bl	800234e0 <iunlockput>
80026984:	ebfff6d4 	bl	800244dc <commit_trans>
80026988:	e3a03000 	mov	r3, #0
8002698c:	ea000006 	b	800269ac <sys_unlink+0x1e8>
80026990:	e1a00000 	nop			; (mov r0, r0)
80026994:	ea000000 	b	8002699c <sys_unlink+0x1d8>
80026998:	e1a00000 	nop			; (mov r0, r0)
8002699c:	e51b0008 	ldr	r0, [fp, #-8]
800269a0:	ebfff2ce 	bl	800234e0 <iunlockput>
800269a4:	ebfff6cc 	bl	800244dc <commit_trans>
800269a8:	e3e03000 	mvn	r3, #0
800269ac:	e1a00003 	mov	r0, r3
800269b0:	e24bd004 	sub	sp, fp, #4
800269b4:	e8bd8800 	pop	{fp, pc}
800269b8:	8002949c 	.word	0x8002949c
800269bc:	800294a0 	.word	0x800294a0
800269c0:	800294a4 	.word	0x800294a4
800269c4:	800294b8 	.word	0x800294b8

800269c8 <create>:
800269c8:	e92d4800 	push	{fp, lr}
800269cc:	e28db004 	add	fp, sp, #4
800269d0:	e24dd030 	sub	sp, sp, #48	; 0x30
800269d4:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
800269d8:	e1a00001 	mov	r0, r1
800269dc:	e1a01002 	mov	r1, r2
800269e0:	e1a02003 	mov	r2, r3
800269e4:	e1a03000 	mov	r3, r0
800269e8:	e14b32ba 	strh	r3, [fp, #-42]	; 0xffffffd6
800269ec:	e1a03001 	mov	r3, r1
800269f0:	e14b32bc 	strh	r3, [fp, #-44]	; 0xffffffd4
800269f4:	e1a03002 	mov	r3, r2
800269f8:	e14b32be 	strh	r3, [fp, #-46]	; 0xffffffd2
800269fc:	e24b3020 	sub	r3, fp, #32
80026a00:	e1a01003 	mov	r1, r3
80026a04:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
80026a08:	ebfff5d3 	bl	8002415c <nameiparent>
80026a0c:	e50b0008 	str	r0, [fp, #-8]
80026a10:	e51b3008 	ldr	r3, [fp, #-8]
80026a14:	e3530000 	cmp	r3, #0
80026a18:	1a000001 	bne	80026a24 <create+0x5c>
80026a1c:	e3a03000 	mov	r3, #0
80026a20:	ea000063 	b	80026bb4 <create+0x1ec>
80026a24:	e51b0008 	ldr	r0, [fp, #-8]
80026a28:	ebfff1eb 	bl	800231dc <ilock>
80026a2c:	e24b2010 	sub	r2, fp, #16
80026a30:	e24b3020 	sub	r3, fp, #32
80026a34:	e1a01003 	mov	r1, r3
80026a38:	e51b0008 	ldr	r0, [fp, #-8]
80026a3c:	ebfff4a1 	bl	80023cc8 <dirlookup>
80026a40:	e50b000c 	str	r0, [fp, #-12]
80026a44:	e51b300c 	ldr	r3, [fp, #-12]
80026a48:	e3530000 	cmp	r3, #0
80026a4c:	0a000010 	beq	80026a94 <create+0xcc>
80026a50:	e51b0008 	ldr	r0, [fp, #-8]
80026a54:	ebfff2a1 	bl	800234e0 <iunlockput>
80026a58:	e51b000c 	ldr	r0, [fp, #-12]
80026a5c:	ebfff1de 	bl	800231dc <ilock>
80026a60:	e15b32fa 	ldrsh	r3, [fp, #-42]	; 0xffffffd6
80026a64:	e3530002 	cmp	r3, #2
80026a68:	1a000005 	bne	80026a84 <create+0xbc>
80026a6c:	e51b300c 	ldr	r3, [fp, #-12]
80026a70:	e1d331f0 	ldrsh	r3, [r3, #16]
80026a74:	e3530002 	cmp	r3, #2
80026a78:	1a000001 	bne	80026a84 <create+0xbc>
80026a7c:	e51b300c 	ldr	r3, [fp, #-12]
80026a80:	ea00004b 	b	80026bb4 <create+0x1ec>
80026a84:	e51b000c 	ldr	r0, [fp, #-12]
80026a88:	ebfff294 	bl	800234e0 <iunlockput>
80026a8c:	e3a03000 	mov	r3, #0
80026a90:	ea000047 	b	80026bb4 <create+0x1ec>
80026a94:	e51b3008 	ldr	r3, [fp, #-8]
80026a98:	e5933000 	ldr	r3, [r3]
80026a9c:	e15b22fa 	ldrsh	r2, [fp, #-42]	; 0xffffffd6
80026aa0:	e1a01002 	mov	r1, r2
80026aa4:	e1a00003 	mov	r0, r3
80026aa8:	ebfff0f1 	bl	80022e74 <ialloc>
80026aac:	e50b000c 	str	r0, [fp, #-12]
80026ab0:	e51b300c 	ldr	r3, [fp, #-12]
80026ab4:	e3530000 	cmp	r3, #0
80026ab8:	1a000001 	bne	80026ac4 <create+0xfc>
80026abc:	e59f00fc 	ldr	r0, [pc, #252]	; 80026bc0 <create+0x1f8>
80026ac0:	ebffec0b 	bl	80021af4 <panic>
80026ac4:	e51b000c 	ldr	r0, [fp, #-12]
80026ac8:	ebfff1c3 	bl	800231dc <ilock>
80026acc:	e51b300c 	ldr	r3, [fp, #-12]
80026ad0:	e15b22bc 	ldrh	r2, [fp, #-44]	; 0xffffffd4
80026ad4:	e1c321b2 	strh	r2, [r3, #18]
80026ad8:	e51b300c 	ldr	r3, [fp, #-12]
80026adc:	e15b22be 	ldrh	r2, [fp, #-46]	; 0xffffffd2
80026ae0:	e1c321b4 	strh	r2, [r3, #20]
80026ae4:	e51b300c 	ldr	r3, [fp, #-12]
80026ae8:	e3a02001 	mov	r2, #1
80026aec:	e1c321b6 	strh	r2, [r3, #22]
80026af0:	e51b000c 	ldr	r0, [fp, #-12]
80026af4:	ebfff11e 	bl	80022f74 <iupdate>
80026af8:	e15b32fa 	ldrsh	r3, [fp, #-42]	; 0xffffffd6
80026afc:	e3530001 	cmp	r3, #1
80026b00:	1a00001d 	bne	80026b7c <create+0x1b4>
80026b04:	e51b3008 	ldr	r3, [fp, #-8]
80026b08:	e1d331f6 	ldrsh	r3, [r3, #22]
80026b0c:	e6ff3073 	uxth	r3, r3
80026b10:	e2833001 	add	r3, r3, #1
80026b14:	e6ff3073 	uxth	r3, r3
80026b18:	e6bf2073 	sxth	r2, r3
80026b1c:	e51b3008 	ldr	r3, [fp, #-8]
80026b20:	e1c321b6 	strh	r2, [r3, #22]
80026b24:	e51b0008 	ldr	r0, [fp, #-8]
80026b28:	ebfff111 	bl	80022f74 <iupdate>
80026b2c:	e51b300c 	ldr	r3, [fp, #-12]
80026b30:	e5933004 	ldr	r3, [r3, #4]
80026b34:	e1a02003 	mov	r2, r3
80026b38:	e59f1084 	ldr	r1, [pc, #132]	; 80026bc4 <create+0x1fc>
80026b3c:	e51b000c 	ldr	r0, [fp, #-12]
80026b40:	ebfff4a2 	bl	80023dd0 <dirlink>
80026b44:	e1a03000 	mov	r3, r0
80026b48:	e3530000 	cmp	r3, #0
80026b4c:	ba000008 	blt	80026b74 <create+0x1ac>
80026b50:	e51b3008 	ldr	r3, [fp, #-8]
80026b54:	e5933004 	ldr	r3, [r3, #4]
80026b58:	e1a02003 	mov	r2, r3
80026b5c:	e59f1064 	ldr	r1, [pc, #100]	; 80026bc8 <create+0x200>
80026b60:	e51b000c 	ldr	r0, [fp, #-12]
80026b64:	ebfff499 	bl	80023dd0 <dirlink>
80026b68:	e1a03000 	mov	r3, r0
80026b6c:	e3530000 	cmp	r3, #0
80026b70:	aa000001 	bge	80026b7c <create+0x1b4>
80026b74:	e59f0050 	ldr	r0, [pc, #80]	; 80026bcc <create+0x204>
80026b78:	ebffebdd 	bl	80021af4 <panic>
80026b7c:	e51b300c 	ldr	r3, [fp, #-12]
80026b80:	e5932004 	ldr	r2, [r3, #4]
80026b84:	e24b3020 	sub	r3, fp, #32
80026b88:	e1a01003 	mov	r1, r3
80026b8c:	e51b0008 	ldr	r0, [fp, #-8]
80026b90:	ebfff48e 	bl	80023dd0 <dirlink>
80026b94:	e1a03000 	mov	r3, r0
80026b98:	e3530000 	cmp	r3, #0
80026b9c:	aa000001 	bge	80026ba8 <create+0x1e0>
80026ba0:	e59f0028 	ldr	r0, [pc, #40]	; 80026bd0 <create+0x208>
80026ba4:	ebffebd2 	bl	80021af4 <panic>
80026ba8:	e51b0008 	ldr	r0, [fp, #-8]
80026bac:	ebfff24b 	bl	800234e0 <iunlockput>
80026bb0:	e51b300c 	ldr	r3, [fp, #-12]
80026bb4:	e1a00003 	mov	r0, r3
80026bb8:	e24bd004 	sub	sp, fp, #4
80026bbc:	e8bd8800 	pop	{fp, pc}
80026bc0:	800294c8 	.word	0x800294c8
80026bc4:	8002949c 	.word	0x8002949c
80026bc8:	800294a0 	.word	0x800294a0
80026bcc:	800294d8 	.word	0x800294d8
80026bd0:	800294e4 	.word	0x800294e4

80026bd4 <sys_open>:
80026bd4:	e92d4800 	push	{fp, lr}
80026bd8:	e28db004 	add	fp, sp, #4
80026bdc:	e24dd018 	sub	sp, sp, #24
80026be0:	e24b3014 	sub	r3, fp, #20
80026be4:	e1a01003 	mov	r1, r3
80026be8:	e3a00000 	mov	r0, #0
80026bec:	ebfffd21 	bl	80026078 <argstr>
80026bf0:	e1a03000 	mov	r3, r0
80026bf4:	e3530000 	cmp	r3, #0
80026bf8:	ba000006 	blt	80026c18 <sys_open+0x44>
80026bfc:	e24b3018 	sub	r3, fp, #24
80026c00:	e1a01003 	mov	r1, r3
80026c04:	e3a00001 	mov	r0, #1
80026c08:	ebfffcd6 	bl	80025f68 <argint>
80026c0c:	e1a03000 	mov	r3, r0
80026c10:	e3530000 	cmp	r3, #0
80026c14:	aa000001 	bge	80026c20 <sys_open+0x4c>
80026c18:	e3e03000 	mvn	r3, #0
80026c1c:	ea00005d 	b	80026d98 <sys_open+0x1c4>
80026c20:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80026c24:	e2033c02 	and	r3, r3, #512	; 0x200
80026c28:	e3530000 	cmp	r3, #0
80026c2c:	0a00000c 	beq	80026c64 <sys_open+0x90>
80026c30:	ebfff615 	bl	8002448c <begin_trans>
80026c34:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
80026c38:	e3a03000 	mov	r3, #0
80026c3c:	e3a02000 	mov	r2, #0
80026c40:	e3a01002 	mov	r1, #2
80026c44:	ebffff5f 	bl	800269c8 <create>
80026c48:	e50b0008 	str	r0, [fp, #-8]
80026c4c:	ebfff622 	bl	800244dc <commit_trans>
80026c50:	e51b3008 	ldr	r3, [fp, #-8]
80026c54:	e3530000 	cmp	r3, #0
80026c58:	1a000017 	bne	80026cbc <sys_open+0xe8>
80026c5c:	e3e03000 	mvn	r3, #0
80026c60:	ea00004c 	b	80026d98 <sys_open+0x1c4>
80026c64:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80026c68:	e1a00003 	mov	r0, r3
80026c6c:	ebfff52d 	bl	80024128 <namei>
80026c70:	e50b0008 	str	r0, [fp, #-8]
80026c74:	e51b3008 	ldr	r3, [fp, #-8]
80026c78:	e3530000 	cmp	r3, #0
80026c7c:	1a000001 	bne	80026c88 <sys_open+0xb4>
80026c80:	e3e03000 	mvn	r3, #0
80026c84:	ea000043 	b	80026d98 <sys_open+0x1c4>
80026c88:	e51b0008 	ldr	r0, [fp, #-8]
80026c8c:	ebfff152 	bl	800231dc <ilock>
80026c90:	e51b3008 	ldr	r3, [fp, #-8]
80026c94:	e1d331f0 	ldrsh	r3, [r3, #16]
80026c98:	e3530001 	cmp	r3, #1
80026c9c:	1a000006 	bne	80026cbc <sys_open+0xe8>
80026ca0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80026ca4:	e3530000 	cmp	r3, #0
80026ca8:	0a000003 	beq	80026cbc <sys_open+0xe8>
80026cac:	e51b0008 	ldr	r0, [fp, #-8]
80026cb0:	ebfff20a 	bl	800234e0 <iunlockput>
80026cb4:	e3e03000 	mvn	r3, #0
80026cb8:	ea000036 	b	80026d98 <sys_open+0x1c4>
80026cbc:	ebffee39 	bl	800225a8 <filealloc>
80026cc0:	e50b000c 	str	r0, [fp, #-12]
80026cc4:	e51b300c 	ldr	r3, [fp, #-12]
80026cc8:	e3530000 	cmp	r3, #0
80026ccc:	0a000005 	beq	80026ce8 <sys_open+0x114>
80026cd0:	e51b000c 	ldr	r0, [fp, #-12]
80026cd4:	ebfffd69 	bl	80026280 <fdalloc>
80026cd8:	e50b0010 	str	r0, [fp, #-16]
80026cdc:	e51b3010 	ldr	r3, [fp, #-16]
80026ce0:	e3530000 	cmp	r3, #0
80026ce4:	aa000008 	bge	80026d0c <sys_open+0x138>
80026ce8:	e51b300c 	ldr	r3, [fp, #-12]
80026cec:	e3530000 	cmp	r3, #0
80026cf0:	0a000001 	beq	80026cfc <sys_open+0x128>
80026cf4:	e51b000c 	ldr	r0, [fp, #-12]
80026cf8:	ebffee66 	bl	80022698 <fileclose>
80026cfc:	e51b0008 	ldr	r0, [fp, #-8]
80026d00:	ebfff1f6 	bl	800234e0 <iunlockput>
80026d04:	e3e03000 	mvn	r3, #0
80026d08:	ea000022 	b	80026d98 <sys_open+0x1c4>
80026d0c:	e51b0008 	ldr	r0, [fp, #-8]
80026d10:	ebfff195 	bl	8002336c <iunlock>
80026d14:	e51b300c 	ldr	r3, [fp, #-12]
80026d18:	e3a02002 	mov	r2, #2
80026d1c:	e5c32000 	strb	r2, [r3]
80026d20:	e51b300c 	ldr	r3, [fp, #-12]
80026d24:	e51b2008 	ldr	r2, [fp, #-8]
80026d28:	e5832010 	str	r2, [r3, #16]
80026d2c:	e51b300c 	ldr	r3, [fp, #-12]
80026d30:	e3a02000 	mov	r2, #0
80026d34:	e5832014 	str	r2, [r3, #20]
80026d38:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80026d3c:	e2033001 	and	r3, r3, #1
80026d40:	e3530000 	cmp	r3, #0
80026d44:	03a03001 	moveq	r3, #1
80026d48:	13a03000 	movne	r3, #0
80026d4c:	e6ef3073 	uxtb	r3, r3
80026d50:	e1a02003 	mov	r2, r3
80026d54:	e51b300c 	ldr	r3, [fp, #-12]
80026d58:	e5c32008 	strb	r2, [r3, #8]
80026d5c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80026d60:	e2033001 	and	r3, r3, #1
80026d64:	e3530000 	cmp	r3, #0
80026d68:	1a000003 	bne	80026d7c <sys_open+0x1a8>
80026d6c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80026d70:	e2033002 	and	r3, r3, #2
80026d74:	e3530000 	cmp	r3, #0
80026d78:	0a000001 	beq	80026d84 <sys_open+0x1b0>
80026d7c:	e3a03001 	mov	r3, #1
80026d80:	ea000000 	b	80026d88 <sys_open+0x1b4>
80026d84:	e3a03000 	mov	r3, #0
80026d88:	e6ef2073 	uxtb	r2, r3
80026d8c:	e51b300c 	ldr	r3, [fp, #-12]
80026d90:	e5c32009 	strb	r2, [r3, #9]
80026d94:	e51b3010 	ldr	r3, [fp, #-16]
80026d98:	e1a00003 	mov	r0, r3
80026d9c:	e24bd004 	sub	sp, fp, #4
80026da0:	e8bd8800 	pop	{fp, pc}

80026da4 <sys_mkdir>:
80026da4:	e92d4800 	push	{fp, lr}
80026da8:	e28db004 	add	fp, sp, #4
80026dac:	e24dd008 	sub	sp, sp, #8
80026db0:	ebfff5b5 	bl	8002448c <begin_trans>
80026db4:	e24b300c 	sub	r3, fp, #12
80026db8:	e1a01003 	mov	r1, r3
80026dbc:	e3a00000 	mov	r0, #0
80026dc0:	ebfffcac 	bl	80026078 <argstr>
80026dc4:	e1a03000 	mov	r3, r0
80026dc8:	e3530000 	cmp	r3, #0
80026dcc:	ba000008 	blt	80026df4 <sys_mkdir+0x50>
80026dd0:	e51b000c 	ldr	r0, [fp, #-12]
80026dd4:	e3a03000 	mov	r3, #0
80026dd8:	e3a02000 	mov	r2, #0
80026ddc:	e3a01001 	mov	r1, #1
80026de0:	ebfffef8 	bl	800269c8 <create>
80026de4:	e50b0008 	str	r0, [fp, #-8]
80026de8:	e51b3008 	ldr	r3, [fp, #-8]
80026dec:	e3530000 	cmp	r3, #0
80026df0:	1a000002 	bne	80026e00 <sys_mkdir+0x5c>
80026df4:	ebfff5b8 	bl	800244dc <commit_trans>
80026df8:	e3e03000 	mvn	r3, #0
80026dfc:	ea000003 	b	80026e10 <sys_mkdir+0x6c>
80026e00:	e51b0008 	ldr	r0, [fp, #-8]
80026e04:	ebfff1b5 	bl	800234e0 <iunlockput>
80026e08:	ebfff5b3 	bl	800244dc <commit_trans>
80026e0c:	e3a03000 	mov	r3, #0
80026e10:	e1a00003 	mov	r0, r3
80026e14:	e24bd004 	sub	sp, fp, #4
80026e18:	e8bd8800 	pop	{fp, pc}

80026e1c <sys_mknod>:
80026e1c:	e92d4800 	push	{fp, lr}
80026e20:	e28db004 	add	fp, sp, #4
80026e24:	e24dd018 	sub	sp, sp, #24
80026e28:	ebfff597 	bl	8002448c <begin_trans>
80026e2c:	e24b3010 	sub	r3, fp, #16
80026e30:	e1a01003 	mov	r1, r3
80026e34:	e3a00000 	mov	r0, #0
80026e38:	ebfffc8e 	bl	80026078 <argstr>
80026e3c:	e50b0008 	str	r0, [fp, #-8]
80026e40:	e51b3008 	ldr	r3, [fp, #-8]
80026e44:	e3530000 	cmp	r3, #0
80026e48:	ba000018 	blt	80026eb0 <sys_mknod+0x94>
80026e4c:	e24b3014 	sub	r3, fp, #20
80026e50:	e1a01003 	mov	r1, r3
80026e54:	e3a00001 	mov	r0, #1
80026e58:	ebfffc42 	bl	80025f68 <argint>
80026e5c:	e1a03000 	mov	r3, r0
80026e60:	e3530000 	cmp	r3, #0
80026e64:	ba000011 	blt	80026eb0 <sys_mknod+0x94>
80026e68:	e24b3018 	sub	r3, fp, #24
80026e6c:	e1a01003 	mov	r1, r3
80026e70:	e3a00002 	mov	r0, #2
80026e74:	ebfffc3b 	bl	80025f68 <argint>
80026e78:	e1a03000 	mov	r3, r0
80026e7c:	e3530000 	cmp	r3, #0
80026e80:	ba00000a 	blt	80026eb0 <sys_mknod+0x94>
80026e84:	e51b0010 	ldr	r0, [fp, #-16]
80026e88:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80026e8c:	e6bf2073 	sxth	r2, r3
80026e90:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80026e94:	e6bf3073 	sxth	r3, r3
80026e98:	e3a01003 	mov	r1, #3
80026e9c:	ebfffec9 	bl	800269c8 <create>
80026ea0:	e50b000c 	str	r0, [fp, #-12]
80026ea4:	e51b300c 	ldr	r3, [fp, #-12]
80026ea8:	e3530000 	cmp	r3, #0
80026eac:	1a000002 	bne	80026ebc <sys_mknod+0xa0>
80026eb0:	ebfff589 	bl	800244dc <commit_trans>
80026eb4:	e3e03000 	mvn	r3, #0
80026eb8:	ea000003 	b	80026ecc <sys_mknod+0xb0>
80026ebc:	e51b000c 	ldr	r0, [fp, #-12]
80026ec0:	ebfff186 	bl	800234e0 <iunlockput>
80026ec4:	ebfff584 	bl	800244dc <commit_trans>
80026ec8:	e3a03000 	mov	r3, #0
80026ecc:	e1a00003 	mov	r0, r3
80026ed0:	e24bd004 	sub	sp, fp, #4
80026ed4:	e8bd8800 	pop	{fp, pc}

80026ed8 <sys_chdir>:
80026ed8:	e92d4800 	push	{fp, lr}
80026edc:	e28db004 	add	fp, sp, #4
80026ee0:	e24dd008 	sub	sp, sp, #8
80026ee4:	e24b300c 	sub	r3, fp, #12
80026ee8:	e1a01003 	mov	r1, r3
80026eec:	e3a00000 	mov	r0, #0
80026ef0:	ebfffc60 	bl	80026078 <argstr>
80026ef4:	e1a03000 	mov	r3, r0
80026ef8:	e3530000 	cmp	r3, #0
80026efc:	ba000006 	blt	80026f1c <sys_chdir+0x44>
80026f00:	e51b300c 	ldr	r3, [fp, #-12]
80026f04:	e1a00003 	mov	r0, r3
80026f08:	ebfff486 	bl	80024128 <namei>
80026f0c:	e50b0008 	str	r0, [fp, #-8]
80026f10:	e51b3008 	ldr	r3, [fp, #-8]
80026f14:	e3530000 	cmp	r3, #0
80026f18:	1a000001 	bne	80026f24 <sys_chdir+0x4c>
80026f1c:	e3e03000 	mvn	r3, #0
80026f20:	ea000015 	b	80026f7c <sys_chdir+0xa4>
80026f24:	e51b0008 	ldr	r0, [fp, #-8]
80026f28:	ebfff0ab 	bl	800231dc <ilock>
80026f2c:	e51b3008 	ldr	r3, [fp, #-8]
80026f30:	e1d331f0 	ldrsh	r3, [r3, #16]
80026f34:	e3530001 	cmp	r3, #1
80026f38:	0a000003 	beq	80026f4c <sys_chdir+0x74>
80026f3c:	e51b0008 	ldr	r0, [fp, #-8]
80026f40:	ebfff166 	bl	800234e0 <iunlockput>
80026f44:	e3e03000 	mvn	r3, #0
80026f48:	ea00000b 	b	80026f7c <sys_chdir+0xa4>
80026f4c:	e51b0008 	ldr	r0, [fp, #-8]
80026f50:	ebfff105 	bl	8002336c <iunlock>
80026f54:	e59f302c 	ldr	r3, [pc, #44]	; 80026f88 <sys_chdir+0xb0>
80026f58:	e5933000 	ldr	r3, [r3]
80026f5c:	e5933068 	ldr	r3, [r3, #104]	; 0x68
80026f60:	e1a00003 	mov	r0, r3
80026f64:	ebfff122 	bl	800233f4 <iput>
80026f68:	e59f3018 	ldr	r3, [pc, #24]	; 80026f88 <sys_chdir+0xb0>
80026f6c:	e5933000 	ldr	r3, [r3]
80026f70:	e51b2008 	ldr	r2, [fp, #-8]
80026f74:	e5832068 	str	r2, [r3, #104]	; 0x68
80026f78:	e3a03000 	mov	r3, #0
80026f7c:	e1a00003 	mov	r0, r3
80026f80:	e24bd004 	sub	sp, fp, #4
80026f84:	e8bd8800 	pop	{fp, pc}
80026f88:	800af658 	.word	0x800af658

80026f8c <sys_exec>:
80026f8c:	e92d4800 	push	{fp, lr}
80026f90:	e28db004 	add	fp, sp, #4
80026f94:	e24dd090 	sub	sp, sp, #144	; 0x90
80026f98:	e24b300c 	sub	r3, fp, #12
80026f9c:	e1a01003 	mov	r1, r3
80026fa0:	e3a00000 	mov	r0, #0
80026fa4:	ebfffc33 	bl	80026078 <argstr>
80026fa8:	e1a03000 	mov	r3, r0
80026fac:	e3530000 	cmp	r3, #0
80026fb0:	ba000006 	blt	80026fd0 <sys_exec+0x44>
80026fb4:	e24b3090 	sub	r3, fp, #144	; 0x90
80026fb8:	e1a01003 	mov	r1, r3
80026fbc:	e3a00001 	mov	r0, #1
80026fc0:	ebfffbe8 	bl	80025f68 <argint>
80026fc4:	e1a03000 	mov	r3, r0
80026fc8:	e3530000 	cmp	r3, #0
80026fcc:	aa000001 	bge	80026fd8 <sys_exec+0x4c>
80026fd0:	e3e03000 	mvn	r3, #0
80026fd4:	ea00003a 	b	800270c4 <sys_exec+0x138>
80026fd8:	e24b308c 	sub	r3, fp, #140	; 0x8c
80026fdc:	e3a02080 	mov	r2, #128	; 0x80
80026fe0:	e3a01000 	mov	r1, #0
80026fe4:	e1a00003 	mov	r0, r3
80026fe8:	ebffe404 	bl	80020000 <memset>
80026fec:	e3a03000 	mov	r3, #0
80026ff0:	e50b3008 	str	r3, [fp, #-8]
80026ff4:	e51b3008 	ldr	r3, [fp, #-8]
80026ff8:	e353001f 	cmp	r3, #31
80026ffc:	9a000001 	bls	80027008 <sys_exec+0x7c>
80027000:	e3e03000 	mvn	r3, #0
80027004:	ea00002e 	b	800270c4 <sys_exec+0x138>
80027008:	e51b3008 	ldr	r3, [fp, #-8]
8002700c:	e1a03103 	lsl	r3, r3, #2
80027010:	e1a02003 	mov	r2, r3
80027014:	e51b3090 	ldr	r3, [fp, #-144]	; 0xffffff70
80027018:	e0823003 	add	r3, r2, r3
8002701c:	e24b2094 	sub	r2, fp, #148	; 0x94
80027020:	e1a01002 	mov	r1, r2
80027024:	e1a00003 	mov	r0, r3
80027028:	ebfffb82 	bl	80025e38 <fetchint>
8002702c:	e1a03000 	mov	r3, r0
80027030:	e3530000 	cmp	r3, #0
80027034:	aa000001 	bge	80027040 <sys_exec+0xb4>
80027038:	e3e03000 	mvn	r3, #0
8002703c:	ea000020 	b	800270c4 <sys_exec+0x138>
80027040:	e51b3094 	ldr	r3, [fp, #-148]	; 0xffffff6c
80027044:	e3530000 	cmp	r3, #0
80027048:	1a00000d 	bne	80027084 <sys_exec+0xf8>
8002704c:	e51b3008 	ldr	r3, [fp, #-8]
80027050:	e1a03103 	lsl	r3, r3, #2
80027054:	e2433004 	sub	r3, r3, #4
80027058:	e083300b 	add	r3, r3, fp
8002705c:	e3a02000 	mov	r2, #0
80027060:	e5032088 	str	r2, [r3, #-136]	; 0xffffff78
80027064:	e1a00000 	nop			; (mov r0, r0)
80027068:	e51b300c 	ldr	r3, [fp, #-12]
8002706c:	e24b208c 	sub	r2, fp, #140	; 0x8c
80027070:	e1a01002 	mov	r1, r2
80027074:	e1a00003 	mov	r0, r3
80027078:	ebffec0e 	bl	800220b8 <exec>
8002707c:	e1a03000 	mov	r3, r0
80027080:	ea00000f 	b	800270c4 <sys_exec+0x138>
80027084:	e51b0094 	ldr	r0, [fp, #-148]	; 0xffffff6c
80027088:	e24b208c 	sub	r2, fp, #140	; 0x8c
8002708c:	e51b3008 	ldr	r3, [fp, #-8]
80027090:	e1a03103 	lsl	r3, r3, #2
80027094:	e0823003 	add	r3, r2, r3
80027098:	e1a01003 	mov	r1, r3
8002709c:	ebfffb83 	bl	80025eb0 <fetchstr>
800270a0:	e1a03000 	mov	r3, r0
800270a4:	e3530000 	cmp	r3, #0
800270a8:	aa000001 	bge	800270b4 <sys_exec+0x128>
800270ac:	e3e03000 	mvn	r3, #0
800270b0:	ea000003 	b	800270c4 <sys_exec+0x138>
800270b4:	e51b3008 	ldr	r3, [fp, #-8]
800270b8:	e2833001 	add	r3, r3, #1
800270bc:	e50b3008 	str	r3, [fp, #-8]
800270c0:	eaffffcb 	b	80026ff4 <sys_exec+0x68>
800270c4:	e1a00003 	mov	r0, r3
800270c8:	e24bd004 	sub	sp, fp, #4
800270cc:	e8bd8800 	pop	{fp, pc}

800270d0 <sys_pipe>:
800270d0:	e92d4800 	push	{fp, lr}
800270d4:	e28db004 	add	fp, sp, #4
800270d8:	e24dd018 	sub	sp, sp, #24
800270dc:	e24b3010 	sub	r3, fp, #16
800270e0:	e3a02008 	mov	r2, #8
800270e4:	e1a01003 	mov	r1, r3
800270e8:	e3a00000 	mov	r0, #0
800270ec:	ebfffbb8 	bl	80025fd4 <argptr>
800270f0:	e1a03000 	mov	r3, r0
800270f4:	e3530000 	cmp	r3, #0
800270f8:	aa000001 	bge	80027104 <sys_pipe+0x34>
800270fc:	e3e03000 	mvn	r3, #0
80027100:	ea000032 	b	800271d0 <sys_pipe+0x100>
80027104:	e24b2018 	sub	r2, fp, #24
80027108:	e24b3014 	sub	r3, fp, #20
8002710c:	e1a01002 	mov	r1, r2
80027110:	e1a00003 	mov	r0, r3
80027114:	ebfff603 	bl	80024928 <pipealloc>
80027118:	e1a03000 	mov	r3, r0
8002711c:	e3530000 	cmp	r3, #0
80027120:	aa000001 	bge	8002712c <sys_pipe+0x5c>
80027124:	e3e03000 	mvn	r3, #0
80027128:	ea000028 	b	800271d0 <sys_pipe+0x100>
8002712c:	e3e03000 	mvn	r3, #0
80027130:	e50b3008 	str	r3, [fp, #-8]
80027134:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80027138:	e1a00003 	mov	r0, r3
8002713c:	ebfffc4f 	bl	80026280 <fdalloc>
80027140:	e50b0008 	str	r0, [fp, #-8]
80027144:	e51b3008 	ldr	r3, [fp, #-8]
80027148:	e3530000 	cmp	r3, #0
8002714c:	ba000006 	blt	8002716c <sys_pipe+0x9c>
80027150:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80027154:	e1a00003 	mov	r0, r3
80027158:	ebfffc48 	bl	80026280 <fdalloc>
8002715c:	e50b000c 	str	r0, [fp, #-12]
80027160:	e51b300c 	ldr	r3, [fp, #-12]
80027164:	e3530000 	cmp	r3, #0
80027168:	aa000010 	bge	800271b0 <sys_pipe+0xe0>
8002716c:	e51b3008 	ldr	r3, [fp, #-8]
80027170:	e3530000 	cmp	r3, #0
80027174:	ba000005 	blt	80027190 <sys_pipe+0xc0>
80027178:	e59f305c 	ldr	r3, [pc, #92]	; 800271dc <sys_pipe+0x10c>
8002717c:	e5933000 	ldr	r3, [r3]
80027180:	e51b2008 	ldr	r2, [fp, #-8]
80027184:	e282200a 	add	r2, r2, #10
80027188:	e3a01000 	mov	r1, #0
8002718c:	e7831102 	str	r1, [r3, r2, lsl #2]
80027190:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80027194:	e1a00003 	mov	r0, r3
80027198:	ebffed3e 	bl	80022698 <fileclose>
8002719c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800271a0:	e1a00003 	mov	r0, r3
800271a4:	ebffed3b 	bl	80022698 <fileclose>
800271a8:	e3e03000 	mvn	r3, #0
800271ac:	ea000007 	b	800271d0 <sys_pipe+0x100>
800271b0:	e51b3010 	ldr	r3, [fp, #-16]
800271b4:	e51b2008 	ldr	r2, [fp, #-8]
800271b8:	e5832000 	str	r2, [r3]
800271bc:	e51b3010 	ldr	r3, [fp, #-16]
800271c0:	e2833004 	add	r3, r3, #4
800271c4:	e51b200c 	ldr	r2, [fp, #-12]
800271c8:	e5832000 	str	r2, [r3]
800271cc:	e3a03000 	mov	r3, #0
800271d0:	e1a00003 	mov	r0, r3
800271d4:	e24bd004 	sub	sp, fp, #4
800271d8:	e8bd8800 	pop	{fp, pc}
800271dc:	800af658 	.word	0x800af658

800271e0 <sys_fork>:
800271e0:	e92d4800 	push	{fp, lr}
800271e4:	e28db004 	add	fp, sp, #4
800271e8:	ebfff810 	bl	80025230 <fork>
800271ec:	e1a03000 	mov	r3, r0
800271f0:	e1a00003 	mov	r0, r3
800271f4:	e8bd8800 	pop	{fp, pc}

800271f8 <sys_exit>:
800271f8:	e92d4800 	push	{fp, lr}
800271fc:	e28db004 	add	fp, sp, #4
80027200:	ebfff87e 	bl	80025400 <exit>
80027204:	e3a03000 	mov	r3, #0
80027208:	e1a00003 	mov	r0, r3
8002720c:	e8bd8800 	pop	{fp, pc}

80027210 <sys_wait>:
80027210:	e92d4800 	push	{fp, lr}
80027214:	e28db004 	add	fp, sp, #4
80027218:	ebfff8da 	bl	80025588 <wait>
8002721c:	e1a03000 	mov	r3, r0
80027220:	e1a00003 	mov	r0, r3
80027224:	e8bd8800 	pop	{fp, pc}

80027228 <sys_kill>:
80027228:	e92d4800 	push	{fp, lr}
8002722c:	e28db004 	add	fp, sp, #4
80027230:	e24dd008 	sub	sp, sp, #8
80027234:	e24b3008 	sub	r3, fp, #8
80027238:	e1a01003 	mov	r1, r3
8002723c:	e3a00000 	mov	r0, #0
80027240:	ebfffb48 	bl	80025f68 <argint>
80027244:	e1a03000 	mov	r3, r0
80027248:	e3530000 	cmp	r3, #0
8002724c:	aa000001 	bge	80027258 <sys_kill+0x30>
80027250:	e3e03000 	mvn	r3, #0
80027254:	ea000003 	b	80027268 <sys_kill+0x40>
80027258:	e51b3008 	ldr	r3, [fp, #-8]
8002725c:	e1a00003 	mov	r0, r3
80027260:	ebfffa10 	bl	80025aa8 <kill>
80027264:	e1a03000 	mov	r3, r0
80027268:	e1a00003 	mov	r0, r3
8002726c:	e24bd004 	sub	sp, fp, #4
80027270:	e8bd8800 	pop	{fp, pc}

80027274 <sys_getpid>:
80027274:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80027278:	e28db000 	add	fp, sp, #0
8002727c:	e59f3014 	ldr	r3, [pc, #20]	; 80027298 <sys_getpid+0x24>
80027280:	e5933000 	ldr	r3, [r3]
80027284:	e5933010 	ldr	r3, [r3, #16]
80027288:	e1a00003 	mov	r0, r3
8002728c:	e28bd000 	add	sp, fp, #0
80027290:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80027294:	e12fff1e 	bx	lr
80027298:	800af658 	.word	0x800af658

8002729c <sys_sbrk>:
8002729c:	e92d4800 	push	{fp, lr}
800272a0:	e28db004 	add	fp, sp, #4
800272a4:	e24dd008 	sub	sp, sp, #8
800272a8:	e24b300c 	sub	r3, fp, #12
800272ac:	e1a01003 	mov	r1, r3
800272b0:	e3a00000 	mov	r0, #0
800272b4:	ebfffb2b 	bl	80025f68 <argint>
800272b8:	e1a03000 	mov	r3, r0
800272bc:	e3530000 	cmp	r3, #0
800272c0:	aa000001 	bge	800272cc <sys_sbrk+0x30>
800272c4:	e3e03000 	mvn	r3, #0
800272c8:	ea00000c 	b	80027300 <sys_sbrk+0x64>
800272cc:	e59f3038 	ldr	r3, [pc, #56]	; 8002730c <sys_sbrk+0x70>
800272d0:	e5933000 	ldr	r3, [r3]
800272d4:	e5933000 	ldr	r3, [r3]
800272d8:	e50b3008 	str	r3, [fp, #-8]
800272dc:	e51b300c 	ldr	r3, [fp, #-12]
800272e0:	e1a00003 	mov	r0, r3
800272e4:	ebfff796 	bl	80025144 <growproc>
800272e8:	e1a03000 	mov	r3, r0
800272ec:	e3530000 	cmp	r3, #0
800272f0:	aa000001 	bge	800272fc <sys_sbrk+0x60>
800272f4:	e3e03000 	mvn	r3, #0
800272f8:	ea000000 	b	80027300 <sys_sbrk+0x64>
800272fc:	e51b3008 	ldr	r3, [fp, #-8]
80027300:	e1a00003 	mov	r0, r3
80027304:	e24bd004 	sub	sp, fp, #4
80027308:	e8bd8800 	pop	{fp, pc}
8002730c:	800af658 	.word	0x800af658

80027310 <sys_sleep>:
80027310:	e92d4800 	push	{fp, lr}
80027314:	e28db004 	add	fp, sp, #4
80027318:	e24dd008 	sub	sp, sp, #8
8002731c:	e24b300c 	sub	r3, fp, #12
80027320:	e1a01003 	mov	r1, r3
80027324:	e3a00000 	mov	r0, #0
80027328:	ebfffb0e 	bl	80025f68 <argint>
8002732c:	e1a03000 	mov	r3, r0
80027330:	e3530000 	cmp	r3, #0
80027334:	aa000001 	bge	80027340 <sys_sleep+0x30>
80027338:	e3e03000 	mvn	r3, #0
8002733c:	ea00001b 	b	800273b0 <sys_sleep+0xa0>
80027340:	e59f0074 	ldr	r0, [pc, #116]	; 800273bc <sys_sleep+0xac>
80027344:	ebfffa96 	bl	80025da4 <acquire>
80027348:	e59f3070 	ldr	r3, [pc, #112]	; 800273c0 <sys_sleep+0xb0>
8002734c:	e5933000 	ldr	r3, [r3]
80027350:	e50b3008 	str	r3, [fp, #-8]
80027354:	ea00000b 	b	80027388 <sys_sleep+0x78>
80027358:	e59f3064 	ldr	r3, [pc, #100]	; 800273c4 <sys_sleep+0xb4>
8002735c:	e5933000 	ldr	r3, [r3]
80027360:	e5933024 	ldr	r3, [r3, #36]	; 0x24
80027364:	e3530000 	cmp	r3, #0
80027368:	0a000003 	beq	8002737c <sys_sleep+0x6c>
8002736c:	e59f0048 	ldr	r0, [pc, #72]	; 800273bc <sys_sleep+0xac>
80027370:	ebfffa96 	bl	80025dd0 <release>
80027374:	e3e03000 	mvn	r3, #0
80027378:	ea00000c 	b	800273b0 <sys_sleep+0xa0>
8002737c:	e59f1038 	ldr	r1, [pc, #56]	; 800273bc <sys_sleep+0xac>
80027380:	e59f0038 	ldr	r0, [pc, #56]	; 800273c0 <sys_sleep+0xb0>
80027384:	ebfff964 	bl	8002591c <sleep>
80027388:	e59f3030 	ldr	r3, [pc, #48]	; 800273c0 <sys_sleep+0xb0>
8002738c:	e5932000 	ldr	r2, [r3]
80027390:	e51b3008 	ldr	r3, [fp, #-8]
80027394:	e0423003 	sub	r3, r2, r3
80027398:	e51b200c 	ldr	r2, [fp, #-12]
8002739c:	e1530002 	cmp	r3, r2
800273a0:	3affffec 	bcc	80027358 <sys_sleep+0x48>
800273a4:	e59f0010 	ldr	r0, [pc, #16]	; 800273bc <sys_sleep+0xac>
800273a8:	ebfffa88 	bl	80025dd0 <release>
800273ac:	e3a03000 	mov	r3, #0
800273b0:	e1a00003 	mov	r0, r3
800273b4:	e24bd004 	sub	sp, fp, #4
800273b8:	e8bd8800 	pop	{fp, pc}
800273bc:	800af71c 	.word	0x800af71c
800273c0:	800af750 	.word	0x800af750
800273c4:	800af658 	.word	0x800af658

800273c8 <sys_uptime>:
800273c8:	e92d4800 	push	{fp, lr}
800273cc:	e28db004 	add	fp, sp, #4
800273d0:	e24dd008 	sub	sp, sp, #8
800273d4:	e59f0024 	ldr	r0, [pc, #36]	; 80027400 <sys_uptime+0x38>
800273d8:	ebfffa71 	bl	80025da4 <acquire>
800273dc:	e59f3020 	ldr	r3, [pc, #32]	; 80027404 <sys_uptime+0x3c>
800273e0:	e5933000 	ldr	r3, [r3]
800273e4:	e50b3008 	str	r3, [fp, #-8]
800273e8:	e59f0010 	ldr	r0, [pc, #16]	; 80027400 <sys_uptime+0x38>
800273ec:	ebfffa77 	bl	80025dd0 <release>
800273f0:	e51b3008 	ldr	r3, [fp, #-8]
800273f4:	e1a00003 	mov	r0, r3
800273f8:	e24bd004 	sub	sp, fp, #4
800273fc:	e8bd8800 	pop	{fp, pc}
80027400:	800af71c 	.word	0x800af71c
80027404:	800af750 	.word	0x800af750

80027408 <sys_ps>:
80027408:	e92d4800 	push	{fp, lr}
8002740c:	e28db004 	add	fp, sp, #4
80027410:	ebfffa09 	bl	80025c3c <procdump_ps>
80027414:	e3a03000 	mov	r3, #0
80027418:	e1a00003 	mov	r0, r3
8002741c:	e8bd8800 	pop	{fp, pc}

80027420 <trap_swi>:
80027420:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
80027424:	e14f2000 	mrs	r2, SPSR
80027428:	e92d0004 	stmfd	sp!, {r2}
8002742c:	e92d4000 	stmfd	sp!, {lr}
80027430:	e94d6000 	stmdb	sp, {sp, lr}^
80027434:	e24dd008 	sub	sp, sp, #8
80027438:	e1a0000d 	mov	r0, sp
8002743c:	eb000054 	bl	80027594 <swi_handler>

80027440 <trapret>:
80027440:	e8dd6000 	ldm	sp, {sp, lr}^
80027444:	e28dd008 	add	sp, sp, #8
80027448:	e8bd4000 	ldmfd	sp!, {lr}
8002744c:	e8bd0004 	ldmfd	sp!, {r2}
80027450:	e16ff002 	msr	SPSR_fsxc, r2
80027454:	e8fd9fff 	ldm	sp!, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}^

80027458 <trap_irq>:
80027458:	e24ee004 	sub	lr, lr, #4
8002745c:	e92d4007 	push	{r0, r1, r2, lr}
80027460:	e14f1000 	mrs	r1, SPSR
80027464:	e1a0000d 	mov	r0, sp
80027468:	e28dd010 	add	sp, sp, #16
8002746c:	e10f2000 	mrs	r2, CPSR
80027470:	e3c2201f 	bic	r2, r2, #31
80027474:	e3822013 	orr	r2, r2, #19
80027478:	e12ff002 	msr	CPSR_fsxc, r2
8002747c:	e590200c 	ldr	r2, [r0, #12]
80027480:	e92d0004 	stmfd	sp!, {r2}
80027484:	e92d1ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, ip}
80027488:	e8900038 	ldm	r0, {r3, r4, r5}
8002748c:	e92d0038 	push	{r3, r4, r5}
80027490:	e92d0002 	stmfd	sp!, {r1}
80027494:	e92d4000 	stmfd	sp!, {lr}
80027498:	e94d6000 	stmdb	sp, {sp, lr}^
8002749c:	e24dd008 	sub	sp, sp, #8
800274a0:	e1a0000d 	mov	r0, sp
800274a4:	eb000047 	bl	800275c8 <irq_handler>
800274a8:	eaffffe4 	b	80027440 <trapret>

800274ac <trap_reset>:
800274ac:	e3a0e000 	mov	lr, #0
800274b0:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
800274b4:	e14f2000 	mrs	r2, SPSR
800274b8:	e92d0004 	stmfd	sp!, {r2}
800274bc:	e92d4000 	stmfd	sp!, {lr}
800274c0:	e94d6000 	stmdb	sp, {sp, lr}^
800274c4:	e24dd008 	sub	sp, sp, #8
800274c8:	e1a0000d 	mov	r0, sp
800274cc:	eb00004f 	bl	80027610 <reset_handler>
800274d0:	eafffffe 	b	800274d0 <trap_reset+0x24>

800274d4 <trap_und>:
800274d4:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
800274d8:	e14f2000 	mrs	r2, SPSR
800274dc:	e92d0004 	stmfd	sp!, {r2}
800274e0:	e92d4000 	stmfd	sp!, {lr}
800274e4:	e94d6000 	stmdb	sp, {sp, lr}^
800274e8:	e24dd008 	sub	sp, sp, #8
800274ec:	e1a0000d 	mov	r0, sp
800274f0:	eb000054 	bl	80027648 <und_handler>
800274f4:	eafffffe 	b	800274f4 <trap_und+0x20>

800274f8 <trap_iabort>:
800274f8:	e24ee004 	sub	lr, lr, #4
800274fc:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
80027500:	e14f2000 	mrs	r2, SPSR
80027504:	e92d0004 	stmfd	sp!, {r2}
80027508:	e92d4000 	stmfd	sp!, {lr}
8002750c:	e94d6000 	stmdb	sp, {sp, lr}^
80027510:	e24dd008 	sub	sp, sp, #8
80027514:	e1a0000d 	mov	r0, sp
80027518:	eb00006d 	bl	800276d4 <iabort_handler>
8002751c:	eafffffe 	b	8002751c <trap_iabort+0x24>

80027520 <trap_dabort>:
80027520:	e24ee008 	sub	lr, lr, #8
80027524:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
80027528:	e14f2000 	mrs	r2, SPSR
8002752c:	e92d0004 	stmfd	sp!, {r2}
80027530:	e92d4000 	stmfd	sp!, {lr}
80027534:	e94d6000 	stmdb	sp, {sp, lr}^
80027538:	e24dd008 	sub	sp, sp, #8
8002753c:	e1a0000d 	mov	r0, sp
80027540:	eb00004e 	bl	80027680 <dabort_handler>
80027544:	eafffffe 	b	80027544 <trap_dabort+0x24>

80027548 <trap_na>:
80027548:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
8002754c:	e14f2000 	mrs	r2, SPSR
80027550:	e92d0004 	stmfd	sp!, {r2}
80027554:	e92d4000 	stmfd	sp!, {lr}
80027558:	e94d6000 	stmdb	sp, {sp, lr}^
8002755c:	e24dd008 	sub	sp, sp, #8
80027560:	e1a0000d 	mov	r0, sp
80027564:	eb00006d 	bl	80027720 <na_handler>
80027568:	eafffffe 	b	80027568 <trap_na+0x20>

8002756c <trap_fiq>:
8002756c:	e24ee004 	sub	lr, lr, #4
80027570:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
80027574:	e14f2000 	mrs	r2, SPSR
80027578:	e92d0004 	stmfd	sp!, {r2}
8002757c:	e92d4000 	stmfd	sp!, {lr}
80027580:	e94d6000 	stmdb	sp, {sp, lr}^
80027584:	e24dd008 	sub	sp, sp, #8
80027588:	e1a0000d 	mov	r0, sp
8002758c:	eb000071 	bl	80027758 <fiq_handler>
80027590:	eafffffe 	b	80027590 <trap_fiq+0x24>

80027594 <swi_handler>:
80027594:	e92d4800 	push	{fp, lr}
80027598:	e28db004 	add	fp, sp, #4
8002759c:	e24dd008 	sub	sp, sp, #8
800275a0:	e50b0008 	str	r0, [fp, #-8]
800275a4:	e59f3018 	ldr	r3, [pc, #24]	; 800275c4 <swi_handler+0x30>
800275a8:	e5933000 	ldr	r3, [r3]
800275ac:	e51b2008 	ldr	r2, [fp, #-8]
800275b0:	e5832018 	str	r2, [r3, #24]
800275b4:	ebfffac5 	bl	800260d0 <syscall>
800275b8:	e1a00000 	nop			; (mov r0, r0)
800275bc:	e24bd004 	sub	sp, fp, #4
800275c0:	e8bd8800 	pop	{fp, pc}
800275c4:	800af658 	.word	0x800af658

800275c8 <irq_handler>:
800275c8:	e92d4800 	push	{fp, lr}
800275cc:	e28db004 	add	fp, sp, #4
800275d0:	e24dd008 	sub	sp, sp, #8
800275d4:	e50b0008 	str	r0, [fp, #-8]
800275d8:	e59f302c 	ldr	r3, [pc, #44]	; 8002760c <irq_handler+0x44>
800275dc:	e5933000 	ldr	r3, [r3]
800275e0:	e3530000 	cmp	r3, #0
800275e4:	0a000003 	beq	800275f8 <irq_handler+0x30>
800275e8:	e59f301c 	ldr	r3, [pc, #28]	; 8002760c <irq_handler+0x44>
800275ec:	e5933000 	ldr	r3, [r3]
800275f0:	e51b2008 	ldr	r2, [fp, #-8]
800275f4:	e5832018 	str	r2, [r3, #24]
800275f8:	e51b0008 	ldr	r0, [fp, #-8]
800275fc:	eb0004da 	bl	8002896c <pic_dispatch>
80027600:	e1a00000 	nop			; (mov r0, r0)
80027604:	e24bd004 	sub	sp, fp, #4
80027608:	e8bd8800 	pop	{fp, pc}
8002760c:	800af658 	.word	0x800af658

80027610 <reset_handler>:
80027610:	e92d4800 	push	{fp, lr}
80027614:	e28db004 	add	fp, sp, #4
80027618:	e24dd008 	sub	sp, sp, #8
8002761c:	e50b0008 	str	r0, [fp, #-8]
80027620:	ebffe3c4 	bl	80020538 <cli>
80027624:	e51b3008 	ldr	r3, [fp, #-8]
80027628:	e5933044 	ldr	r3, [r3, #68]	; 0x44
8002762c:	e1a01003 	mov	r1, r3
80027630:	e59f000c 	ldr	r0, [pc, #12]	; 80027644 <reset_handler+0x34>
80027634:	ebffe896 	bl	80021894 <cprintf>
80027638:	e1a00000 	nop			; (mov r0, r0)
8002763c:	e24bd004 	sub	sp, fp, #4
80027640:	e8bd8800 	pop	{fp, pc}
80027644:	800294f4 	.word	0x800294f4

80027648 <und_handler>:
80027648:	e92d4800 	push	{fp, lr}
8002764c:	e28db004 	add	fp, sp, #4
80027650:	e24dd008 	sub	sp, sp, #8
80027654:	e50b0008 	str	r0, [fp, #-8]
80027658:	ebffe3b6 	bl	80020538 <cli>
8002765c:	e51b3008 	ldr	r3, [fp, #-8]
80027660:	e5933044 	ldr	r3, [r3, #68]	; 0x44
80027664:	e1a01003 	mov	r1, r3
80027668:	e59f000c 	ldr	r0, [pc, #12]	; 8002767c <und_handler+0x34>
8002766c:	ebffe888 	bl	80021894 <cprintf>
80027670:	e1a00000 	nop			; (mov r0, r0)
80027674:	e24bd004 	sub	sp, fp, #4
80027678:	e8bd8800 	pop	{fp, pc}
8002767c:	80029508 	.word	0x80029508

80027680 <dabort_handler>:
80027680:	e92d4800 	push	{fp, lr}
80027684:	e28db004 	add	fp, sp, #4
80027688:	e24dd010 	sub	sp, sp, #16
8002768c:	e50b0010 	str	r0, [fp, #-16]
80027690:	ebffe3a8 	bl	80020538 <cli>
80027694:	ee153f10 	mrc	15, 0, r3, cr5, cr0, {0}
80027698:	e50b3008 	str	r3, [fp, #-8]
8002769c:	ee163f10 	mrc	15, 0, r3, cr6, cr0, {0}
800276a0:	e50b300c 	str	r3, [fp, #-12]
800276a4:	e51b3010 	ldr	r3, [fp, #-16]
800276a8:	e5931044 	ldr	r1, [r3, #68]	; 0x44
800276ac:	e51b3008 	ldr	r3, [fp, #-8]
800276b0:	e51b200c 	ldr	r2, [fp, #-12]
800276b4:	e59f0014 	ldr	r0, [pc, #20]	; 800276d0 <dabort_handler+0x50>
800276b8:	ebffe875 	bl	80021894 <cprintf>
800276bc:	e51b0010 	ldr	r0, [fp, #-16]
800276c0:	eb0000b3 	bl	80027994 <dump_trapframe>
800276c4:	e1a00000 	nop			; (mov r0, r0)
800276c8:	e24bd004 	sub	sp, fp, #4
800276cc:	e8bd8800 	pop	{fp, pc}
800276d0:	80029518 	.word	0x80029518

800276d4 <iabort_handler>:
800276d4:	e92d4800 	push	{fp, lr}
800276d8:	e28db004 	add	fp, sp, #4
800276dc:	e24dd010 	sub	sp, sp, #16
800276e0:	e50b0010 	str	r0, [fp, #-16]
800276e4:	ee153f10 	mrc	15, 0, r3, cr5, cr0, {0}
800276e8:	e50b3008 	str	r3, [fp, #-8]
800276ec:	ebffe391 	bl	80020538 <cli>
800276f0:	e51b3010 	ldr	r3, [fp, #-16]
800276f4:	e5933044 	ldr	r3, [r3, #68]	; 0x44
800276f8:	e51b2008 	ldr	r2, [fp, #-8]
800276fc:	e1a01003 	mov	r1, r3
80027700:	e59f0014 	ldr	r0, [pc, #20]	; 8002771c <iabort_handler+0x48>
80027704:	ebffe862 	bl	80021894 <cprintf>
80027708:	e51b0010 	ldr	r0, [fp, #-16]
8002770c:	eb0000a0 	bl	80027994 <dump_trapframe>
80027710:	e1a00000 	nop			; (mov r0, r0)
80027714:	e24bd004 	sub	sp, fp, #4
80027718:	e8bd8800 	pop	{fp, pc}
8002771c:	80029558 	.word	0x80029558

80027720 <na_handler>:
80027720:	e92d4800 	push	{fp, lr}
80027724:	e28db004 	add	fp, sp, #4
80027728:	e24dd008 	sub	sp, sp, #8
8002772c:	e50b0008 	str	r0, [fp, #-8]
80027730:	ebffe380 	bl	80020538 <cli>
80027734:	e51b3008 	ldr	r3, [fp, #-8]
80027738:	e5933044 	ldr	r3, [r3, #68]	; 0x44
8002773c:	e1a01003 	mov	r1, r3
80027740:	e59f000c 	ldr	r0, [pc, #12]	; 80027754 <na_handler+0x34>
80027744:	ebffe852 	bl	80021894 <cprintf>
80027748:	e1a00000 	nop			; (mov r0, r0)
8002774c:	e24bd004 	sub	sp, fp, #4
80027750:	e8bd8800 	pop	{fp, pc}
80027754:	80029580 	.word	0x80029580

80027758 <fiq_handler>:
80027758:	e92d4800 	push	{fp, lr}
8002775c:	e28db004 	add	fp, sp, #4
80027760:	e24dd008 	sub	sp, sp, #8
80027764:	e50b0008 	str	r0, [fp, #-8]
80027768:	ebffe372 	bl	80020538 <cli>
8002776c:	e51b3008 	ldr	r3, [fp, #-8]
80027770:	e5933044 	ldr	r3, [r3, #68]	; 0x44
80027774:	e1a01003 	mov	r1, r3
80027778:	e59f000c 	ldr	r0, [pc, #12]	; 8002778c <fiq_handler+0x34>
8002777c:	ebffe844 	bl	80021894 <cprintf>
80027780:	e1a00000 	nop			; (mov r0, r0)
80027784:	e24bd004 	sub	sp, fp, #4
80027788:	e8bd8800 	pop	{fp, pc}
8002778c:	80029590 	.word	0x80029590

80027790 <trap_init>:
80027790:	e92d4800 	push	{fp, lr}
80027794:	e28db004 	add	fp, sp, #4
80027798:	e24dd020 	sub	sp, sp, #32
8002779c:	e59f31c0 	ldr	r3, [pc, #448]	; 80027964 <trap_init+0x1d4>
800277a0:	e24bc020 	sub	ip, fp, #32
800277a4:	e893000f 	ldm	r3, {r0, r1, r2, r3}
800277a8:	e88c000f 	stm	ip, {r0, r1, r2, r3}
800277ac:	e59f31b4 	ldr	r3, [pc, #436]	; 80027968 <trap_init+0x1d8>
800277b0:	e50b300c 	str	r3, [fp, #-12]
800277b4:	e59f31b0 	ldr	r3, [pc, #432]	; 8002796c <trap_init+0x1dc>
800277b8:	e5933000 	ldr	r3, [r3]
800277bc:	e3832018 	orr	r2, r3, #24
800277c0:	e51b300c 	ldr	r3, [fp, #-12]
800277c4:	e5832000 	str	r2, [r3]
800277c8:	e59f319c 	ldr	r3, [pc, #412]	; 8002796c <trap_init+0x1dc>
800277cc:	e5932000 	ldr	r2, [r3]
800277d0:	e51b300c 	ldr	r3, [fp, #-12]
800277d4:	e2833004 	add	r3, r3, #4
800277d8:	e3822018 	orr	r2, r2, #24
800277dc:	e5832000 	str	r2, [r3]
800277e0:	e59f3184 	ldr	r3, [pc, #388]	; 8002796c <trap_init+0x1dc>
800277e4:	e5932000 	ldr	r2, [r3]
800277e8:	e51b300c 	ldr	r3, [fp, #-12]
800277ec:	e2833008 	add	r3, r3, #8
800277f0:	e3822018 	orr	r2, r2, #24
800277f4:	e5832000 	str	r2, [r3]
800277f8:	e59f316c 	ldr	r3, [pc, #364]	; 8002796c <trap_init+0x1dc>
800277fc:	e5932000 	ldr	r2, [r3]
80027800:	e51b300c 	ldr	r3, [fp, #-12]
80027804:	e283300c 	add	r3, r3, #12
80027808:	e3822018 	orr	r2, r2, #24
8002780c:	e5832000 	str	r2, [r3]
80027810:	e59f3154 	ldr	r3, [pc, #340]	; 8002796c <trap_init+0x1dc>
80027814:	e5932000 	ldr	r2, [r3]
80027818:	e51b300c 	ldr	r3, [fp, #-12]
8002781c:	e2833010 	add	r3, r3, #16
80027820:	e3822018 	orr	r2, r2, #24
80027824:	e5832000 	str	r2, [r3]
80027828:	e59f313c 	ldr	r3, [pc, #316]	; 8002796c <trap_init+0x1dc>
8002782c:	e5932000 	ldr	r2, [r3]
80027830:	e51b300c 	ldr	r3, [fp, #-12]
80027834:	e2833014 	add	r3, r3, #20
80027838:	e3822018 	orr	r2, r2, #24
8002783c:	e5832000 	str	r2, [r3]
80027840:	e59f3124 	ldr	r3, [pc, #292]	; 8002796c <trap_init+0x1dc>
80027844:	e5932000 	ldr	r2, [r3]
80027848:	e51b300c 	ldr	r3, [fp, #-12]
8002784c:	e2833018 	add	r3, r3, #24
80027850:	e3822018 	orr	r2, r2, #24
80027854:	e5832000 	str	r2, [r3]
80027858:	e59f310c 	ldr	r3, [pc, #268]	; 8002796c <trap_init+0x1dc>
8002785c:	e5932000 	ldr	r2, [r3]
80027860:	e51b300c 	ldr	r3, [fp, #-12]
80027864:	e283301c 	add	r3, r3, #28
80027868:	e3822018 	orr	r2, r2, #24
8002786c:	e5832000 	str	r2, [r3]
80027870:	e51b300c 	ldr	r3, [fp, #-12]
80027874:	e2833020 	add	r3, r3, #32
80027878:	e59f20f0 	ldr	r2, [pc, #240]	; 80027970 <trap_init+0x1e0>
8002787c:	e5832000 	str	r2, [r3]
80027880:	e51b300c 	ldr	r3, [fp, #-12]
80027884:	e2833024 	add	r3, r3, #36	; 0x24
80027888:	e59f20e4 	ldr	r2, [pc, #228]	; 80027974 <trap_init+0x1e4>
8002788c:	e5832000 	str	r2, [r3]
80027890:	e51b300c 	ldr	r3, [fp, #-12]
80027894:	e2833028 	add	r3, r3, #40	; 0x28
80027898:	e59f20d8 	ldr	r2, [pc, #216]	; 80027978 <trap_init+0x1e8>
8002789c:	e5832000 	str	r2, [r3]
800278a0:	e51b300c 	ldr	r3, [fp, #-12]
800278a4:	e283302c 	add	r3, r3, #44	; 0x2c
800278a8:	e59f20cc 	ldr	r2, [pc, #204]	; 8002797c <trap_init+0x1ec>
800278ac:	e5832000 	str	r2, [r3]
800278b0:	e51b300c 	ldr	r3, [fp, #-12]
800278b4:	e2833030 	add	r3, r3, #48	; 0x30
800278b8:	e59f20c0 	ldr	r2, [pc, #192]	; 80027980 <trap_init+0x1f0>
800278bc:	e5832000 	str	r2, [r3]
800278c0:	e51b300c 	ldr	r3, [fp, #-12]
800278c4:	e2833034 	add	r3, r3, #52	; 0x34
800278c8:	e59f20b4 	ldr	r2, [pc, #180]	; 80027984 <trap_init+0x1f4>
800278cc:	e5832000 	str	r2, [r3]
800278d0:	e51b300c 	ldr	r3, [fp, #-12]
800278d4:	e2833038 	add	r3, r3, #56	; 0x38
800278d8:	e59f20a8 	ldr	r2, [pc, #168]	; 80027988 <trap_init+0x1f8>
800278dc:	e5832000 	str	r2, [r3]
800278e0:	e51b300c 	ldr	r3, [fp, #-12]
800278e4:	e283303c 	add	r3, r3, #60	; 0x3c
800278e8:	e59f209c 	ldr	r2, [pc, #156]	; 8002798c <trap_init+0x1fc>
800278ec:	e5832000 	str	r2, [r3]
800278f0:	e3a03000 	mov	r3, #0
800278f4:	e50b3008 	str	r3, [fp, #-8]
800278f8:	ea000012 	b	80027948 <trap_init+0x1b8>
800278fc:	ebffe74b 	bl	80021630 <alloc_page>
80027900:	e50b0010 	str	r0, [fp, #-16]
80027904:	e51b3010 	ldr	r3, [fp, #-16]
80027908:	e3530000 	cmp	r3, #0
8002790c:	1a000001 	bne	80027918 <trap_init+0x188>
80027910:	e59f0078 	ldr	r0, [pc, #120]	; 80027990 <trap_init+0x200>
80027914:	ebffe876 	bl	80021af4 <panic>
80027918:	e51b3008 	ldr	r3, [fp, #-8]
8002791c:	e1a03103 	lsl	r3, r3, #2
80027920:	e2433004 	sub	r3, r3, #4
80027924:	e083300b 	add	r3, r3, fp
80027928:	e513301c 	ldr	r3, [r3, #-28]	; 0xffffffe4
8002792c:	e51b2010 	ldr	r2, [fp, #-16]
80027930:	e1a01002 	mov	r1, r2
80027934:	e1a00003 	mov	r0, r3
80027938:	ebffe3d7 	bl	8002089c <set_stk>
8002793c:	e51b3008 	ldr	r3, [fp, #-8]
80027940:	e2833001 	add	r3, r3, #1
80027944:	e50b3008 	str	r3, [fp, #-8]
80027948:	e51b3008 	ldr	r3, [fp, #-8]
8002794c:	e3530003 	cmp	r3, #3
80027950:	9affffe9 	bls	800278fc <trap_init+0x16c>
80027954:	e1a00000 	nop			; (mov r0, r0)
80027958:	e1a00000 	nop			; (mov r0, r0)
8002795c:	e24bd004 	sub	sp, fp, #4
80027960:	e8bd8800 	pop	{fp, pc}
80027964:	800295c8 	.word	0x800295c8
80027968:	ffff0000 	.word	0xffff0000
8002796c:	800296d8 	.word	0x800296d8
80027970:	800274ac 	.word	0x800274ac
80027974:	800274d4 	.word	0x800274d4
80027978:	80027420 	.word	0x80027420
8002797c:	800274f8 	.word	0x800274f8
80027980:	80027520 	.word	0x80027520
80027984:	80027548 	.word	0x80027548
80027988:	80027458 	.word	0x80027458
8002798c:	8002756c 	.word	0x8002756c
80027990:	800295a0 	.word	0x800295a0

80027994 <dump_trapframe>:
80027994:	e92d4800 	push	{fp, lr}
80027998:	e28db004 	add	fp, sp, #4
8002799c:	e24dd008 	sub	sp, sp, #8
800279a0:	e50b0008 	str	r0, [fp, #-8]
800279a4:	e51b3008 	ldr	r3, [fp, #-8]
800279a8:	e5933008 	ldr	r3, [r3, #8]
800279ac:	e1a01003 	mov	r1, r3
800279b0:	e59f0138 	ldr	r0, [pc, #312]	; 80027af0 <dump_trapframe+0x15c>
800279b4:	ebffe7b6 	bl	80021894 <cprintf>
800279b8:	e51b3008 	ldr	r3, [fp, #-8]
800279bc:	e593300c 	ldr	r3, [r3, #12]
800279c0:	e1a01003 	mov	r1, r3
800279c4:	e59f0128 	ldr	r0, [pc, #296]	; 80027af4 <dump_trapframe+0x160>
800279c8:	ebffe7b1 	bl	80021894 <cprintf>
800279cc:	e51b3008 	ldr	r3, [fp, #-8]
800279d0:	e5933010 	ldr	r3, [r3, #16]
800279d4:	e1a01003 	mov	r1, r3
800279d8:	e59f0118 	ldr	r0, [pc, #280]	; 80027af8 <dump_trapframe+0x164>
800279dc:	ebffe7ac 	bl	80021894 <cprintf>
800279e0:	e51b3008 	ldr	r3, [fp, #-8]
800279e4:	e5933014 	ldr	r3, [r3, #20]
800279e8:	e1a01003 	mov	r1, r3
800279ec:	e59f0108 	ldr	r0, [pc, #264]	; 80027afc <dump_trapframe+0x168>
800279f0:	ebffe7a7 	bl	80021894 <cprintf>
800279f4:	e51b3008 	ldr	r3, [fp, #-8]
800279f8:	e5933018 	ldr	r3, [r3, #24]
800279fc:	e1a01003 	mov	r1, r3
80027a00:	e59f00f8 	ldr	r0, [pc, #248]	; 80027b00 <dump_trapframe+0x16c>
80027a04:	ebffe7a2 	bl	80021894 <cprintf>
80027a08:	e51b3008 	ldr	r3, [fp, #-8]
80027a0c:	e593301c 	ldr	r3, [r3, #28]
80027a10:	e1a01003 	mov	r1, r3
80027a14:	e59f00e8 	ldr	r0, [pc, #232]	; 80027b04 <dump_trapframe+0x170>
80027a18:	ebffe79d 	bl	80021894 <cprintf>
80027a1c:	e51b3008 	ldr	r3, [fp, #-8]
80027a20:	e5933020 	ldr	r3, [r3, #32]
80027a24:	e1a01003 	mov	r1, r3
80027a28:	e59f00d8 	ldr	r0, [pc, #216]	; 80027b08 <dump_trapframe+0x174>
80027a2c:	ebffe798 	bl	80021894 <cprintf>
80027a30:	e51b3008 	ldr	r3, [fp, #-8]
80027a34:	e5933024 	ldr	r3, [r3, #36]	; 0x24
80027a38:	e1a01003 	mov	r1, r3
80027a3c:	e59f00c8 	ldr	r0, [pc, #200]	; 80027b0c <dump_trapframe+0x178>
80027a40:	ebffe793 	bl	80021894 <cprintf>
80027a44:	e51b3008 	ldr	r3, [fp, #-8]
80027a48:	e5933028 	ldr	r3, [r3, #40]	; 0x28
80027a4c:	e1a01003 	mov	r1, r3
80027a50:	e59f00b8 	ldr	r0, [pc, #184]	; 80027b10 <dump_trapframe+0x17c>
80027a54:	ebffe78e 	bl	80021894 <cprintf>
80027a58:	e51b3008 	ldr	r3, [fp, #-8]
80027a5c:	e593302c 	ldr	r3, [r3, #44]	; 0x2c
80027a60:	e1a01003 	mov	r1, r3
80027a64:	e59f00a8 	ldr	r0, [pc, #168]	; 80027b14 <dump_trapframe+0x180>
80027a68:	ebffe789 	bl	80021894 <cprintf>
80027a6c:	e51b3008 	ldr	r3, [fp, #-8]
80027a70:	e5933030 	ldr	r3, [r3, #48]	; 0x30
80027a74:	e1a01003 	mov	r1, r3
80027a78:	e59f0098 	ldr	r0, [pc, #152]	; 80027b18 <dump_trapframe+0x184>
80027a7c:	ebffe784 	bl	80021894 <cprintf>
80027a80:	e51b3008 	ldr	r3, [fp, #-8]
80027a84:	e5933034 	ldr	r3, [r3, #52]	; 0x34
80027a88:	e1a01003 	mov	r1, r3
80027a8c:	e59f0088 	ldr	r0, [pc, #136]	; 80027b1c <dump_trapframe+0x188>
80027a90:	ebffe77f 	bl	80021894 <cprintf>
80027a94:	e51b3008 	ldr	r3, [fp, #-8]
80027a98:	e5933038 	ldr	r3, [r3, #56]	; 0x38
80027a9c:	e1a01003 	mov	r1, r3
80027aa0:	e59f0078 	ldr	r0, [pc, #120]	; 80027b20 <dump_trapframe+0x18c>
80027aa4:	ebffe77a 	bl	80021894 <cprintf>
80027aa8:	e51b3008 	ldr	r3, [fp, #-8]
80027aac:	e593303c 	ldr	r3, [r3, #60]	; 0x3c
80027ab0:	e1a01003 	mov	r1, r3
80027ab4:	e59f0068 	ldr	r0, [pc, #104]	; 80027b24 <dump_trapframe+0x190>
80027ab8:	ebffe775 	bl	80021894 <cprintf>
80027abc:	e51b3008 	ldr	r3, [fp, #-8]
80027ac0:	e5933040 	ldr	r3, [r3, #64]	; 0x40
80027ac4:	e1a01003 	mov	r1, r3
80027ac8:	e59f0058 	ldr	r0, [pc, #88]	; 80027b28 <dump_trapframe+0x194>
80027acc:	ebffe770 	bl	80021894 <cprintf>
80027ad0:	e51b3008 	ldr	r3, [fp, #-8]
80027ad4:	e5933044 	ldr	r3, [r3, #68]	; 0x44
80027ad8:	e1a01003 	mov	r1, r3
80027adc:	e59f0048 	ldr	r0, [pc, #72]	; 80027b2c <dump_trapframe+0x198>
80027ae0:	ebffe76b 	bl	80021894 <cprintf>
80027ae4:	e1a00000 	nop			; (mov r0, r0)
80027ae8:	e24bd004 	sub	sp, fp, #4
80027aec:	e8bd8800 	pop	{fp, pc}
80027af0:	800295d8 	.word	0x800295d8
80027af4:	800295e8 	.word	0x800295e8
80027af8:	800295f8 	.word	0x800295f8
80027afc:	80029608 	.word	0x80029608
80027b00:	80029618 	.word	0x80029618
80027b04:	80029628 	.word	0x80029628
80027b08:	80029638 	.word	0x80029638
80027b0c:	80029648 	.word	0x80029648
80027b10:	80029658 	.word	0x80029658
80027b14:	80029668 	.word	0x80029668
80027b18:	80029678 	.word	0x80029678
80027b1c:	80029688 	.word	0x80029688
80027b20:	80029698 	.word	0x80029698
80027b24:	800296a8 	.word	0x800296a8
80027b28:	800296b8 	.word	0x800296b8
80027b2c:	800296c8 	.word	0x800296c8

80027b30 <v2p>:
80027b30:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80027b34:	e28db000 	add	fp, sp, #0
80027b38:	e24dd00c 	sub	sp, sp, #12
80027b3c:	e50b0008 	str	r0, [fp, #-8]
80027b40:	e51b3008 	ldr	r3, [fp, #-8]
80027b44:	e2833102 	add	r3, r3, #-2147483648	; 0x80000000
80027b48:	e1a00003 	mov	r0, r3
80027b4c:	e28bd000 	add	sp, fp, #0
80027b50:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80027b54:	e12fff1e 	bx	lr

80027b58 <p2v>:
80027b58:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80027b5c:	e28db000 	add	fp, sp, #0
80027b60:	e24dd00c 	sub	sp, sp, #12
80027b64:	e50b0008 	str	r0, [fp, #-8]
80027b68:	e51b3008 	ldr	r3, [fp, #-8]
80027b6c:	e2833102 	add	r3, r3, #-2147483648	; 0x80000000
80027b70:	e1a00003 	mov	r0, r3
80027b74:	e28bd000 	add	sp, fp, #0
80027b78:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80027b7c:	e12fff1e 	bx	lr

80027b80 <init_vmm>:
80027b80:	e92d4800 	push	{fp, lr}
80027b84:	e28db004 	add	fp, sp, #4
80027b88:	e59f1018 	ldr	r1, [pc, #24]	; 80027ba8 <init_vmm+0x28>
80027b8c:	e59f0018 	ldr	r0, [pc, #24]	; 80027bac <init_vmm+0x2c>
80027b90:	ebfff871 	bl	80025d5c <initlock>
80027b94:	e59f3010 	ldr	r3, [pc, #16]	; 80027bac <init_vmm+0x2c>
80027b98:	e3a02000 	mov	r2, #0
80027b9c:	e5832034 	str	r2, [r3, #52]	; 0x34
80027ba0:	e1a00000 	nop			; (mov r0, r0)
80027ba4:	e8bd8800 	pop	{fp, pc}
80027ba8:	800296dc 	.word	0x800296dc
80027bac:	800af660 	.word	0x800af660

80027bb0 <_kpt_free>:
80027bb0:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80027bb4:	e28db000 	add	fp, sp, #0
80027bb8:	e24dd014 	sub	sp, sp, #20
80027bbc:	e50b0010 	str	r0, [fp, #-16]
80027bc0:	e51b3010 	ldr	r3, [fp, #-16]
80027bc4:	e50b3008 	str	r3, [fp, #-8]
80027bc8:	e59f3024 	ldr	r3, [pc, #36]	; 80027bf4 <_kpt_free+0x44>
80027bcc:	e5932034 	ldr	r2, [r3, #52]	; 0x34
80027bd0:	e51b3008 	ldr	r3, [fp, #-8]
80027bd4:	e5832000 	str	r2, [r3]
80027bd8:	e59f2014 	ldr	r2, [pc, #20]	; 80027bf4 <_kpt_free+0x44>
80027bdc:	e51b3008 	ldr	r3, [fp, #-8]
80027be0:	e5823034 	str	r3, [r2, #52]	; 0x34
80027be4:	e1a00000 	nop			; (mov r0, r0)
80027be8:	e28bd000 	add	sp, fp, #0
80027bec:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80027bf0:	e12fff1e 	bx	lr
80027bf4:	800af660 	.word	0x800af660

80027bf8 <kpt_free>:
80027bf8:	e92d4800 	push	{fp, lr}
80027bfc:	e28db004 	add	fp, sp, #4
80027c00:	e24dd008 	sub	sp, sp, #8
80027c04:	e50b0008 	str	r0, [fp, #-8]
80027c08:	e51b3008 	ldr	r3, [fp, #-8]
80027c0c:	e59f2034 	ldr	r2, [pc, #52]	; 80027c48 <kpt_free+0x50>
80027c10:	e1530002 	cmp	r3, r2
80027c14:	9a000003 	bls	80027c28 <kpt_free+0x30>
80027c18:	e3a0100a 	mov	r1, #10
80027c1c:	e51b0008 	ldr	r0, [fp, #-8]
80027c20:	ebffe656 	bl	80021580 <kfree>
80027c24:	ea000005 	b	80027c40 <kpt_free+0x48>
80027c28:	e59f001c 	ldr	r0, [pc, #28]	; 80027c4c <kpt_free+0x54>
80027c2c:	ebfff85c 	bl	80025da4 <acquire>
80027c30:	e51b0008 	ldr	r0, [fp, #-8]
80027c34:	ebffffdd 	bl	80027bb0 <_kpt_free>
80027c38:	e59f000c 	ldr	r0, [pc, #12]	; 80027c4c <kpt_free+0x54>
80027c3c:	ebfff863 	bl	80025dd0 <release>
80027c40:	e24bd004 	sub	sp, fp, #4
80027c44:	e8bd8800 	pop	{fp, pc}
80027c48:	800fffff 	.word	0x800fffff
80027c4c:	800af660 	.word	0x800af660

80027c50 <kpt_freerange>:
80027c50:	e92d4800 	push	{fp, lr}
80027c54:	e28db004 	add	fp, sp, #4
80027c58:	e24dd008 	sub	sp, sp, #8
80027c5c:	e50b0008 	str	r0, [fp, #-8]
80027c60:	e50b100c 	str	r1, [fp, #-12]
80027c64:	ea000005 	b	80027c80 <kpt_freerange+0x30>
80027c68:	e51b3008 	ldr	r3, [fp, #-8]
80027c6c:	e1a00003 	mov	r0, r3
80027c70:	ebffffce 	bl	80027bb0 <_kpt_free>
80027c74:	e51b3008 	ldr	r3, [fp, #-8]
80027c78:	e2833b01 	add	r3, r3, #1024	; 0x400
80027c7c:	e50b3008 	str	r3, [fp, #-8]
80027c80:	e51b2008 	ldr	r2, [fp, #-8]
80027c84:	e51b300c 	ldr	r3, [fp, #-12]
80027c88:	e1520003 	cmp	r2, r3
80027c8c:	3afffff5 	bcc	80027c68 <kpt_freerange+0x18>
80027c90:	e1a00000 	nop			; (mov r0, r0)
80027c94:	e1a00000 	nop			; (mov r0, r0)
80027c98:	e24bd004 	sub	sp, fp, #4
80027c9c:	e8bd8800 	pop	{fp, pc}

80027ca0 <kpt_alloc>:
80027ca0:	e92d4800 	push	{fp, lr}
80027ca4:	e28db004 	add	fp, sp, #4
80027ca8:	e24dd008 	sub	sp, sp, #8
80027cac:	e59f007c 	ldr	r0, [pc, #124]	; 80027d30 <kpt_alloc+0x90>
80027cb0:	ebfff83b 	bl	80025da4 <acquire>
80027cb4:	e59f3074 	ldr	r3, [pc, #116]	; 80027d30 <kpt_alloc+0x90>
80027cb8:	e5933034 	ldr	r3, [r3, #52]	; 0x34
80027cbc:	e50b3008 	str	r3, [fp, #-8]
80027cc0:	e51b3008 	ldr	r3, [fp, #-8]
80027cc4:	e3530000 	cmp	r3, #0
80027cc8:	0a000003 	beq	80027cdc <kpt_alloc+0x3c>
80027ccc:	e51b3008 	ldr	r3, [fp, #-8]
80027cd0:	e5933000 	ldr	r3, [r3]
80027cd4:	e59f2054 	ldr	r2, [pc, #84]	; 80027d30 <kpt_alloc+0x90>
80027cd8:	e5823034 	str	r3, [r2, #52]	; 0x34
80027cdc:	e59f004c 	ldr	r0, [pc, #76]	; 80027d30 <kpt_alloc+0x90>
80027ce0:	ebfff83a 	bl	80025dd0 <release>
80027ce4:	e51b3008 	ldr	r3, [fp, #-8]
80027ce8:	e3530000 	cmp	r3, #0
80027cec:	1a000007 	bne	80027d10 <kpt_alloc+0x70>
80027cf0:	e3a0000a 	mov	r0, #10
80027cf4:	ebffe5ca 	bl	80021424 <kmalloc>
80027cf8:	e50b0008 	str	r0, [fp, #-8]
80027cfc:	e51b3008 	ldr	r3, [fp, #-8]
80027d00:	e3530000 	cmp	r3, #0
80027d04:	1a000001 	bne	80027d10 <kpt_alloc+0x70>
80027d08:	e59f0024 	ldr	r0, [pc, #36]	; 80027d34 <kpt_alloc+0x94>
80027d0c:	ebffe778 	bl	80021af4 <panic>
80027d10:	e3a02b01 	mov	r2, #1024	; 0x400
80027d14:	e3a01000 	mov	r1, #0
80027d18:	e51b0008 	ldr	r0, [fp, #-8]
80027d1c:	ebffe0b7 	bl	80020000 <memset>
80027d20:	e51b3008 	ldr	r3, [fp, #-8]
80027d24:	e1a00003 	mov	r0, r3
80027d28:	e24bd004 	sub	sp, fp, #4
80027d2c:	e8bd8800 	pop	{fp, pc}
80027d30:	800af660 	.word	0x800af660
80027d34:	800296e0 	.word	0x800296e0

80027d38 <walkpgdir>:
80027d38:	e92d4800 	push	{fp, lr}
80027d3c:	e28db004 	add	fp, sp, #4
80027d40:	e24dd018 	sub	sp, sp, #24
80027d44:	e50b0010 	str	r0, [fp, #-16]
80027d48:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
80027d4c:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
80027d50:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80027d54:	e1a03a23 	lsr	r3, r3, #20
80027d58:	e1a03103 	lsl	r3, r3, #2
80027d5c:	e51b2010 	ldr	r2, [fp, #-16]
80027d60:	e0823003 	add	r3, r2, r3
80027d64:	e50b300c 	str	r3, [fp, #-12]
80027d68:	e51b300c 	ldr	r3, [fp, #-12]
80027d6c:	e5933000 	ldr	r3, [r3]
80027d70:	e2033003 	and	r3, r3, #3
80027d74:	e3530000 	cmp	r3, #0
80027d78:	0a000007 	beq	80027d9c <walkpgdir+0x64>
80027d7c:	e51b300c 	ldr	r3, [fp, #-12]
80027d80:	e5933000 	ldr	r3, [r3]
80027d84:	e3c33fff 	bic	r3, r3, #1020	; 0x3fc
80027d88:	e3c33003 	bic	r3, r3, #3
80027d8c:	e1a00003 	mov	r0, r3
80027d90:	ebffff70 	bl	80027b58 <p2v>
80027d94:	e50b0008 	str	r0, [fp, #-8]
80027d98:	ea000013 	b	80027dec <walkpgdir+0xb4>
80027d9c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80027da0:	e3530000 	cmp	r3, #0
80027da4:	0a000004 	beq	80027dbc <walkpgdir+0x84>
80027da8:	ebffffbc 	bl	80027ca0 <kpt_alloc>
80027dac:	e50b0008 	str	r0, [fp, #-8]
80027db0:	e51b3008 	ldr	r3, [fp, #-8]
80027db4:	e3530000 	cmp	r3, #0
80027db8:	1a000001 	bne	80027dc4 <walkpgdir+0x8c>
80027dbc:	e3a03000 	mov	r3, #0
80027dc0:	ea00000f 	b	80027e04 <walkpgdir+0xcc>
80027dc4:	e3a02b01 	mov	r2, #1024	; 0x400
80027dc8:	e3a01000 	mov	r1, #0
80027dcc:	e51b0008 	ldr	r0, [fp, #-8]
80027dd0:	ebffe08a 	bl	80020000 <memset>
80027dd4:	e51b0008 	ldr	r0, [fp, #-8]
80027dd8:	ebffff54 	bl	80027b30 <v2p>
80027ddc:	e1a03000 	mov	r3, r0
80027de0:	e3832001 	orr	r2, r3, #1
80027de4:	e51b300c 	ldr	r3, [fp, #-12]
80027de8:	e5832000 	str	r2, [r3]
80027dec:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80027df0:	e1a03623 	lsr	r3, r3, #12
80027df4:	e6ef3073 	uxtb	r3, r3
80027df8:	e1a03103 	lsl	r3, r3, #2
80027dfc:	e51b2008 	ldr	r2, [fp, #-8]
80027e00:	e0823003 	add	r3, r2, r3
80027e04:	e1a00003 	mov	r0, r3
80027e08:	e24bd004 	sub	sp, fp, #4
80027e0c:	e8bd8800 	pop	{fp, pc}

80027e10 <mappages>:
80027e10:	e92d4800 	push	{fp, lr}
80027e14:	e28db004 	add	fp, sp, #4
80027e18:	e24dd020 	sub	sp, sp, #32
80027e1c:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
80027e20:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
80027e24:	e50b2020 	str	r2, [fp, #-32]	; 0xffffffe0
80027e28:	e50b3024 	str	r3, [fp, #-36]	; 0xffffffdc
80027e2c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
80027e30:	e3c33eff 	bic	r3, r3, #4080	; 0xff0
80027e34:	e3c3300f 	bic	r3, r3, #15
80027e38:	e50b3008 	str	r3, [fp, #-8]
80027e3c:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
80027e40:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80027e44:	e0823003 	add	r3, r2, r3
80027e48:	e2433001 	sub	r3, r3, #1
80027e4c:	e3c33eff 	bic	r3, r3, #4080	; 0xff0
80027e50:	e3c3300f 	bic	r3, r3, #15
80027e54:	e50b300c 	str	r3, [fp, #-12]
80027e58:	e3a02001 	mov	r2, #1
80027e5c:	e51b1008 	ldr	r1, [fp, #-8]
80027e60:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
80027e64:	ebffffb3 	bl	80027d38 <walkpgdir>
80027e68:	e50b0010 	str	r0, [fp, #-16]
80027e6c:	e51b3010 	ldr	r3, [fp, #-16]
80027e70:	e3530000 	cmp	r3, #0
80027e74:	1a000001 	bne	80027e80 <mappages+0x70>
80027e78:	e3e03000 	mvn	r3, #0
80027e7c:	ea00001b 	b	80027ef0 <mappages+0xe0>
80027e80:	e51b3010 	ldr	r3, [fp, #-16]
80027e84:	e5933000 	ldr	r3, [r3]
80027e88:	e2033003 	and	r3, r3, #3
80027e8c:	e3530000 	cmp	r3, #0
80027e90:	0a000001 	beq	80027e9c <mappages+0x8c>
80027e94:	e59f0060 	ldr	r0, [pc, #96]	; 80027efc <mappages+0xec>
80027e98:	ebffe715 	bl	80021af4 <panic>
80027e9c:	e59b3004 	ldr	r3, [fp, #4]
80027ea0:	e1a03203 	lsl	r3, r3, #4
80027ea4:	e2032030 	and	r2, r3, #48	; 0x30
80027ea8:	e51b3024 	ldr	r3, [fp, #-36]	; 0xffffffdc
80027eac:	e1823003 	orr	r3, r2, r3
80027eb0:	e383200e 	orr	r2, r3, #14
80027eb4:	e51b3010 	ldr	r3, [fp, #-16]
80027eb8:	e5832000 	str	r2, [r3]
80027ebc:	e51b2008 	ldr	r2, [fp, #-8]
80027ec0:	e51b300c 	ldr	r3, [fp, #-12]
80027ec4:	e1520003 	cmp	r2, r3
80027ec8:	0a000006 	beq	80027ee8 <mappages+0xd8>
80027ecc:	e51b3008 	ldr	r3, [fp, #-8]
80027ed0:	e2833a01 	add	r3, r3, #4096	; 0x1000
80027ed4:	e50b3008 	str	r3, [fp, #-8]
80027ed8:	e51b3024 	ldr	r3, [fp, #-36]	; 0xffffffdc
80027edc:	e2833a01 	add	r3, r3, #4096	; 0x1000
80027ee0:	e50b3024 	str	r3, [fp, #-36]	; 0xffffffdc
80027ee4:	eaffffdb 	b	80027e58 <mappages+0x48>
80027ee8:	e1a00000 	nop			; (mov r0, r0)
80027eec:	e3a03000 	mov	r3, #0
80027ef0:	e1a00003 	mov	r0, r3
80027ef4:	e24bd004 	sub	sp, fp, #4
80027ef8:	e8bd8800 	pop	{fp, pc}
80027efc:	800296f0 	.word	0x800296f0

80027f00 <flush_tlb>:
80027f00:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80027f04:	e28db000 	add	fp, sp, #0
80027f08:	e24dd00c 	sub	sp, sp, #12
80027f0c:	e3a03000 	mov	r3, #0
80027f10:	e50b3008 	str	r3, [fp, #-8]
80027f14:	e51b3008 	ldr	r3, [fp, #-8]
80027f18:	ee083f17 	mcr	15, 0, r3, cr8, cr7, {0}
80027f1c:	e51b3008 	ldr	r3, [fp, #-8]
80027f20:	ee073f1a 	mcr	15, 0, r3, cr7, cr10, {0}
80027f24:	e51b3008 	ldr	r3, [fp, #-8]
80027f28:	ee073f1b 	mcr	15, 0, r3, cr7, cr11, {0}
80027f2c:	e1a00000 	nop			; (mov r0, r0)
80027f30:	e28bd000 	add	sp, fp, #0
80027f34:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80027f38:	e12fff1e 	bx	lr

80027f3c <switchuvm>:
80027f3c:	e92d4800 	push	{fp, lr}
80027f40:	e28db004 	add	fp, sp, #4
80027f44:	e24dd010 	sub	sp, sp, #16
80027f48:	e50b0010 	str	r0, [fp, #-16]
80027f4c:	ebffe1b4 	bl	80020624 <pushcli>
80027f50:	e51b3010 	ldr	r3, [fp, #-16]
80027f54:	e5933004 	ldr	r3, [r3, #4]
80027f58:	e3530000 	cmp	r3, #0
80027f5c:	1a000001 	bne	80027f68 <switchuvm+0x2c>
80027f60:	e59f002c 	ldr	r0, [pc, #44]	; 80027f94 <switchuvm+0x58>
80027f64:	ebffe6e2 	bl	80021af4 <panic>
80027f68:	e51b3010 	ldr	r3, [fp, #-16]
80027f6c:	e5933004 	ldr	r3, [r3, #4]
80027f70:	e2833102 	add	r3, r3, #-2147483648	; 0x80000000
80027f74:	e50b3008 	str	r3, [fp, #-8]
80027f78:	e51b3008 	ldr	r3, [fp, #-8]
80027f7c:	ee023f10 	mcr	15, 0, r3, cr2, cr0, {0}
80027f80:	ebffffde 	bl	80027f00 <flush_tlb>
80027f84:	ebffe1bb 	bl	80020678 <popcli>
80027f88:	e1a00000 	nop			; (mov r0, r0)
80027f8c:	e24bd004 	sub	sp, fp, #4
80027f90:	e8bd8800 	pop	{fp, pc}
80027f94:	800296f8 	.word	0x800296f8

80027f98 <inituvm>:
80027f98:	e92d4800 	push	{fp, lr}
80027f9c:	e28db004 	add	fp, sp, #4
80027fa0:	e24dd020 	sub	sp, sp, #32
80027fa4:	e50b0010 	str	r0, [fp, #-16]
80027fa8:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
80027fac:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
80027fb0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80027fb4:	e3530a01 	cmp	r3, #4096	; 0x1000
80027fb8:	3a000001 	bcc	80027fc4 <inituvm+0x2c>
80027fbc:	e59f0058 	ldr	r0, [pc, #88]	; 8002801c <inituvm+0x84>
80027fc0:	ebffe6cb 	bl	80021af4 <panic>
80027fc4:	ebffe599 	bl	80021630 <alloc_page>
80027fc8:	e50b0008 	str	r0, [fp, #-8]
80027fcc:	e3a02a01 	mov	r2, #4096	; 0x1000
80027fd0:	e3a01000 	mov	r1, #0
80027fd4:	e51b0008 	ldr	r0, [fp, #-8]
80027fd8:	ebffe008 	bl	80020000 <memset>
80027fdc:	e51b0008 	ldr	r0, [fp, #-8]
80027fe0:	ebfffed2 	bl	80027b30 <v2p>
80027fe4:	e1a03000 	mov	r3, r0
80027fe8:	e3a02003 	mov	r2, #3
80027fec:	e58d2000 	str	r2, [sp]
80027ff0:	e3a02a01 	mov	r2, #4096	; 0x1000
80027ff4:	e3a01000 	mov	r1, #0
80027ff8:	e51b0010 	ldr	r0, [fp, #-16]
80027ffc:	ebffff83 	bl	80027e10 <mappages>
80028000:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
80028004:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
80028008:	e51b0008 	ldr	r0, [fp, #-8]
8002800c:	ebffe06c 	bl	800201c4 <memmove>
80028010:	e1a00000 	nop			; (mov r0, r0)
80028014:	e24bd004 	sub	sp, fp, #4
80028018:	e8bd8800 	pop	{fp, pc}
8002801c:	8002970c 	.word	0x8002970c

80028020 <loaduvm>:
80028020:	e92d4800 	push	{fp, lr}
80028024:	e28db004 	add	fp, sp, #4
80028028:	e24dd020 	sub	sp, sp, #32
8002802c:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
80028030:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
80028034:	e50b2020 	str	r2, [fp, #-32]	; 0xffffffe0
80028038:	e50b3024 	str	r3, [fp, #-36]	; 0xffffffdc
8002803c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
80028040:	e1a03a03 	lsl	r3, r3, #20
80028044:	e1a03a23 	lsr	r3, r3, #20
80028048:	e3530000 	cmp	r3, #0
8002804c:	0a000001 	beq	80028058 <loaduvm+0x38>
80028050:	e59f00f0 	ldr	r0, [pc, #240]	; 80028148 <loaduvm+0x128>
80028054:	ebffe6a6 	bl	80021af4 <panic>
80028058:	e3a03000 	mov	r3, #0
8002805c:	e50b3008 	str	r3, [fp, #-8]
80028060:	ea000030 	b	80028128 <loaduvm+0x108>
80028064:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
80028068:	e51b3008 	ldr	r3, [fp, #-8]
8002806c:	e0823003 	add	r3, r2, r3
80028070:	e3a02000 	mov	r2, #0
80028074:	e1a01003 	mov	r1, r3
80028078:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
8002807c:	ebffff2d 	bl	80027d38 <walkpgdir>
80028080:	e50b0010 	str	r0, [fp, #-16]
80028084:	e51b3010 	ldr	r3, [fp, #-16]
80028088:	e3530000 	cmp	r3, #0
8002808c:	1a000001 	bne	80028098 <loaduvm+0x78>
80028090:	e59f00b4 	ldr	r0, [pc, #180]	; 8002814c <loaduvm+0x12c>
80028094:	ebffe696 	bl	80021af4 <panic>
80028098:	e51b3010 	ldr	r3, [fp, #-16]
8002809c:	e5933000 	ldr	r3, [r3]
800280a0:	e3c33eff 	bic	r3, r3, #4080	; 0xff0
800280a4:	e3c3300f 	bic	r3, r3, #15
800280a8:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
800280ac:	e59b2004 	ldr	r2, [fp, #4]
800280b0:	e51b3008 	ldr	r3, [fp, #-8]
800280b4:	e0423003 	sub	r3, r2, r3
800280b8:	e3530a01 	cmp	r3, #4096	; 0x1000
800280bc:	2a000004 	bcs	800280d4 <loaduvm+0xb4>
800280c0:	e59b2004 	ldr	r2, [fp, #4]
800280c4:	e51b3008 	ldr	r3, [fp, #-8]
800280c8:	e0423003 	sub	r3, r2, r3
800280cc:	e50b300c 	str	r3, [fp, #-12]
800280d0:	ea000001 	b	800280dc <loaduvm+0xbc>
800280d4:	e3a03a01 	mov	r3, #4096	; 0x1000
800280d8:	e50b300c 	str	r3, [fp, #-12]
800280dc:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
800280e0:	ebfffe9c 	bl	80027b58 <p2v>
800280e4:	e1a01000 	mov	r1, r0
800280e8:	e51b2024 	ldr	r2, [fp, #-36]	; 0xffffffdc
800280ec:	e51b3008 	ldr	r3, [fp, #-8]
800280f0:	e0822003 	add	r2, r2, r3
800280f4:	e51b300c 	ldr	r3, [fp, #-12]
800280f8:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
800280fc:	ebffede2 	bl	8002388c <readi>
80028100:	e1a03000 	mov	r3, r0
80028104:	e1a02003 	mov	r2, r3
80028108:	e51b300c 	ldr	r3, [fp, #-12]
8002810c:	e1530002 	cmp	r3, r2
80028110:	0a000001 	beq	8002811c <loaduvm+0xfc>
80028114:	e3e03000 	mvn	r3, #0
80028118:	ea000007 	b	8002813c <loaduvm+0x11c>
8002811c:	e51b3008 	ldr	r3, [fp, #-8]
80028120:	e2833a01 	add	r3, r3, #4096	; 0x1000
80028124:	e50b3008 	str	r3, [fp, #-8]
80028128:	e51b2008 	ldr	r2, [fp, #-8]
8002812c:	e59b3004 	ldr	r3, [fp, #4]
80028130:	e1520003 	cmp	r2, r3
80028134:	3affffca 	bcc	80028064 <loaduvm+0x44>
80028138:	e3a03000 	mov	r3, #0
8002813c:	e1a00003 	mov	r0, r3
80028140:	e24bd004 	sub	sp, fp, #4
80028144:	e8bd8800 	pop	{fp, pc}
80028148:	80029728 	.word	0x80029728
8002814c:	8002974c 	.word	0x8002974c

80028150 <allocuvm>:
80028150:	e92d4810 	push	{r4, fp, lr}
80028154:	e28db008 	add	fp, sp, #8
80028158:	e24dd024 	sub	sp, sp, #36	; 0x24
8002815c:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
80028160:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
80028164:	e50b2020 	str	r2, [fp, #-32]	; 0xffffffe0
80028168:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
8002816c:	e373021f 	cmn	r3, #-268435455	; 0xf0000001
80028170:	9a000001 	bls	8002817c <allocuvm+0x2c>
80028174:	e3a03000 	mov	r3, #0
80028178:	ea00002f 	b	8002823c <allocuvm+0xec>
8002817c:	e51b2020 	ldr	r2, [fp, #-32]	; 0xffffffe0
80028180:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
80028184:	e1520003 	cmp	r2, r3
80028188:	2a000001 	bcs	80028194 <allocuvm+0x44>
8002818c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
80028190:	ea000029 	b	8002823c <allocuvm+0xec>
80028194:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
80028198:	e2833eff 	add	r3, r3, #4080	; 0xff0
8002819c:	e283300f 	add	r3, r3, #15
800281a0:	e3c33eff 	bic	r3, r3, #4080	; 0xff0
800281a4:	e3c3300f 	bic	r3, r3, #15
800281a8:	e50b3010 	str	r3, [fp, #-16]
800281ac:	ea00001d 	b	80028228 <allocuvm+0xd8>
800281b0:	ebffe51e 	bl	80021630 <alloc_page>
800281b4:	e50b0014 	str	r0, [fp, #-20]	; 0xffffffec
800281b8:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
800281bc:	e3530000 	cmp	r3, #0
800281c0:	1a000007 	bne	800281e4 <allocuvm+0x94>
800281c4:	e59f007c 	ldr	r0, [pc, #124]	; 80028248 <allocuvm+0xf8>
800281c8:	ebffe5b1 	bl	80021894 <cprintf>
800281cc:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
800281d0:	e51b1020 	ldr	r1, [fp, #-32]	; 0xffffffe0
800281d4:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
800281d8:	eb00001b 	bl	8002824c <deallocuvm>
800281dc:	e3a03000 	mov	r3, #0
800281e0:	ea000015 	b	8002823c <allocuvm+0xec>
800281e4:	e3a02a01 	mov	r2, #4096	; 0x1000
800281e8:	e3a01000 	mov	r1, #0
800281ec:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
800281f0:	ebffdf82 	bl	80020000 <memset>
800281f4:	e51b4010 	ldr	r4, [fp, #-16]
800281f8:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
800281fc:	ebfffe4b 	bl	80027b30 <v2p>
80028200:	e1a03000 	mov	r3, r0
80028204:	e3a02003 	mov	r2, #3
80028208:	e58d2000 	str	r2, [sp]
8002820c:	e3a02a01 	mov	r2, #4096	; 0x1000
80028210:	e1a01004 	mov	r1, r4
80028214:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
80028218:	ebfffefc 	bl	80027e10 <mappages>
8002821c:	e51b3010 	ldr	r3, [fp, #-16]
80028220:	e2833a01 	add	r3, r3, #4096	; 0x1000
80028224:	e50b3010 	str	r3, [fp, #-16]
80028228:	e51b2010 	ldr	r2, [fp, #-16]
8002822c:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80028230:	e1520003 	cmp	r2, r3
80028234:	3affffdd 	bcc	800281b0 <allocuvm+0x60>
80028238:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
8002823c:	e1a00003 	mov	r0, r3
80028240:	e24bd008 	sub	sp, fp, #8
80028244:	e8bd8810 	pop	{r4, fp, pc}
80028248:	8002976c 	.word	0x8002976c

8002824c <deallocuvm>:
8002824c:	e92d4800 	push	{fp, lr}
80028250:	e28db004 	add	fp, sp, #4
80028254:	e24dd020 	sub	sp, sp, #32
80028258:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
8002825c:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
80028260:	e50b2020 	str	r2, [fp, #-32]	; 0xffffffe0
80028264:	e51b2020 	ldr	r2, [fp, #-32]	; 0xffffffe0
80028268:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
8002826c:	e1520003 	cmp	r2, r3
80028270:	3a000001 	bcc	8002827c <deallocuvm+0x30>
80028274:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
80028278:	ea000035 	b	80028354 <deallocuvm+0x108>
8002827c:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80028280:	e2833eff 	add	r3, r3, #4080	; 0xff0
80028284:	e283300f 	add	r3, r3, #15
80028288:	e3c33eff 	bic	r3, r3, #4080	; 0xff0
8002828c:	e3c3300f 	bic	r3, r3, #15
80028290:	e50b3008 	str	r3, [fp, #-8]
80028294:	ea000029 	b	80028340 <deallocuvm+0xf4>
80028298:	e51b3008 	ldr	r3, [fp, #-8]
8002829c:	e3a02000 	mov	r2, #0
800282a0:	e1a01003 	mov	r1, r3
800282a4:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
800282a8:	ebfffea2 	bl	80027d38 <walkpgdir>
800282ac:	e50b000c 	str	r0, [fp, #-12]
800282b0:	e51b300c 	ldr	r3, [fp, #-12]
800282b4:	e3530000 	cmp	r3, #0
800282b8:	1a000006 	bne	800282d8 <deallocuvm+0x8c>
800282bc:	e51b3008 	ldr	r3, [fp, #-8]
800282c0:	e243337f 	sub	r3, r3, #-67108863	; 0xfc000001
800282c4:	e243363f 	sub	r3, r3, #66060288	; 0x3f00000
800282c8:	e1a03a23 	lsr	r3, r3, #20
800282cc:	e1a03a03 	lsl	r3, r3, #20
800282d0:	e50b3008 	str	r3, [fp, #-8]
800282d4:	ea000016 	b	80028334 <deallocuvm+0xe8>
800282d8:	e51b300c 	ldr	r3, [fp, #-12]
800282dc:	e5933000 	ldr	r3, [r3]
800282e0:	e2033003 	and	r3, r3, #3
800282e4:	e3530000 	cmp	r3, #0
800282e8:	0a000011 	beq	80028334 <deallocuvm+0xe8>
800282ec:	e51b300c 	ldr	r3, [fp, #-12]
800282f0:	e5933000 	ldr	r3, [r3]
800282f4:	e3c33eff 	bic	r3, r3, #4080	; 0xff0
800282f8:	e3c3300f 	bic	r3, r3, #15
800282fc:	e50b3010 	str	r3, [fp, #-16]
80028300:	e51b3010 	ldr	r3, [fp, #-16]
80028304:	e3530000 	cmp	r3, #0
80028308:	1a000001 	bne	80028314 <deallocuvm+0xc8>
8002830c:	e59f004c 	ldr	r0, [pc, #76]	; 80028360 <deallocuvm+0x114>
80028310:	ebffe5f7 	bl	80021af4 <panic>
80028314:	e51b0010 	ldr	r0, [fp, #-16]
80028318:	ebfffe0e 	bl	80027b58 <p2v>
8002831c:	e1a03000 	mov	r3, r0
80028320:	e1a00003 	mov	r0, r3
80028324:	ebffe4b7 	bl	80021608 <free_page>
80028328:	e51b300c 	ldr	r3, [fp, #-12]
8002832c:	e3a02000 	mov	r2, #0
80028330:	e5832000 	str	r2, [r3]
80028334:	e51b3008 	ldr	r3, [fp, #-8]
80028338:	e2833a01 	add	r3, r3, #4096	; 0x1000
8002833c:	e50b3008 	str	r3, [fp, #-8]
80028340:	e51b2008 	ldr	r2, [fp, #-8]
80028344:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
80028348:	e1520003 	cmp	r2, r3
8002834c:	3affffd1 	bcc	80028298 <deallocuvm+0x4c>
80028350:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80028354:	e1a00003 	mov	r0, r3
80028358:	e24bd004 	sub	sp, fp, #4
8002835c:	e8bd8800 	pop	{fp, pc}
80028360:	80029784 	.word	0x80029784

80028364 <freevm>:
80028364:	e92d4800 	push	{fp, lr}
80028368:	e28db004 	add	fp, sp, #4
8002836c:	e24dd010 	sub	sp, sp, #16
80028370:	e50b0010 	str	r0, [fp, #-16]
80028374:	e51b3010 	ldr	r3, [fp, #-16]
80028378:	e3530000 	cmp	r3, #0
8002837c:	1a000001 	bne	80028388 <freevm+0x24>
80028380:	e59f0098 	ldr	r0, [pc, #152]	; 80028420 <freevm+0xbc>
80028384:	ebffe5da 	bl	80021af4 <panic>
80028388:	e3a02000 	mov	r2, #0
8002838c:	e3a01201 	mov	r1, #268435456	; 0x10000000
80028390:	e51b0010 	ldr	r0, [fp, #-16]
80028394:	ebffffac 	bl	8002824c <deallocuvm>
80028398:	e3a03000 	mov	r3, #0
8002839c:	e50b3008 	str	r3, [fp, #-8]
800283a0:	ea000016 	b	80028400 <freevm+0x9c>
800283a4:	e51b3008 	ldr	r3, [fp, #-8]
800283a8:	e1a03103 	lsl	r3, r3, #2
800283ac:	e51b2010 	ldr	r2, [fp, #-16]
800283b0:	e0823003 	add	r3, r2, r3
800283b4:	e5933000 	ldr	r3, [r3]
800283b8:	e2033003 	and	r3, r3, #3
800283bc:	e3530000 	cmp	r3, #0
800283c0:	0a00000b 	beq	800283f4 <freevm+0x90>
800283c4:	e51b3008 	ldr	r3, [fp, #-8]
800283c8:	e1a03103 	lsl	r3, r3, #2
800283cc:	e51b2010 	ldr	r2, [fp, #-16]
800283d0:	e0823003 	add	r3, r2, r3
800283d4:	e5933000 	ldr	r3, [r3]
800283d8:	e3c33fff 	bic	r3, r3, #1020	; 0x3fc
800283dc:	e3c33003 	bic	r3, r3, #3
800283e0:	e1a00003 	mov	r0, r3
800283e4:	ebfffddb 	bl	80027b58 <p2v>
800283e8:	e50b000c 	str	r0, [fp, #-12]
800283ec:	e51b000c 	ldr	r0, [fp, #-12]
800283f0:	ebfffe00 	bl	80027bf8 <kpt_free>
800283f4:	e51b3008 	ldr	r3, [fp, #-8]
800283f8:	e2833001 	add	r3, r3, #1
800283fc:	e50b3008 	str	r3, [fp, #-8]
80028400:	e51b3008 	ldr	r3, [fp, #-8]
80028404:	e35300ff 	cmp	r3, #255	; 0xff
80028408:	9affffe5 	bls	800283a4 <freevm+0x40>
8002840c:	e51b0010 	ldr	r0, [fp, #-16]
80028410:	ebfffdf8 	bl	80027bf8 <kpt_free>
80028414:	e1a00000 	nop			; (mov r0, r0)
80028418:	e24bd004 	sub	sp, fp, #4
8002841c:	e8bd8800 	pop	{fp, pc}
80028420:	80029790 	.word	0x80029790

80028424 <clearpteu>:
80028424:	e92d4800 	push	{fp, lr}
80028428:	e28db004 	add	fp, sp, #4
8002842c:	e24dd010 	sub	sp, sp, #16
80028430:	e50b0010 	str	r0, [fp, #-16]
80028434:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
80028438:	e3a02000 	mov	r2, #0
8002843c:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
80028440:	e51b0010 	ldr	r0, [fp, #-16]
80028444:	ebfffe3b 	bl	80027d38 <walkpgdir>
80028448:	e50b0008 	str	r0, [fp, #-8]
8002844c:	e51b3008 	ldr	r3, [fp, #-8]
80028450:	e3530000 	cmp	r3, #0
80028454:	1a000001 	bne	80028460 <clearpteu+0x3c>
80028458:	e59f0024 	ldr	r0, [pc, #36]	; 80028484 <clearpteu+0x60>
8002845c:	ebffe5a4 	bl	80021af4 <panic>
80028460:	e51b3008 	ldr	r3, [fp, #-8]
80028464:	e5933000 	ldr	r3, [r3]
80028468:	e3c33030 	bic	r3, r3, #48	; 0x30
8002846c:	e3832010 	orr	r2, r3, #16
80028470:	e51b3008 	ldr	r3, [fp, #-8]
80028474:	e5832000 	str	r2, [r3]
80028478:	e1a00000 	nop			; (mov r0, r0)
8002847c:	e24bd004 	sub	sp, fp, #4
80028480:	e8bd8800 	pop	{fp, pc}
80028484:	800297a4 	.word	0x800297a4

80028488 <copyuvm>:
80028488:	e92d4810 	push	{r4, fp, lr}
8002848c:	e28db008 	add	fp, sp, #8
80028490:	e24dd02c 	sub	sp, sp, #44	; 0x2c
80028494:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
80028498:	e50b102c 	str	r1, [fp, #-44]	; 0xffffffd4
8002849c:	ebfffdff 	bl	80027ca0 <kpt_alloc>
800284a0:	e50b0014 	str	r0, [fp, #-20]	; 0xffffffec
800284a4:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
800284a8:	e3530000 	cmp	r3, #0
800284ac:	1a000001 	bne	800284b8 <copyuvm+0x30>
800284b0:	e3a03000 	mov	r3, #0
800284b4:	ea000047 	b	800285d8 <copyuvm+0x150>
800284b8:	e3a03000 	mov	r3, #0
800284bc:	e50b3010 	str	r3, [fp, #-16]
800284c0:	ea000038 	b	800285a8 <copyuvm+0x120>
800284c4:	e51b3010 	ldr	r3, [fp, #-16]
800284c8:	e3a02000 	mov	r2, #0
800284cc:	e1a01003 	mov	r1, r3
800284d0:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
800284d4:	ebfffe17 	bl	80027d38 <walkpgdir>
800284d8:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
800284dc:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800284e0:	e3530000 	cmp	r3, #0
800284e4:	1a000001 	bne	800284f0 <copyuvm+0x68>
800284e8:	e59f00f4 	ldr	r0, [pc, #244]	; 800285e4 <copyuvm+0x15c>
800284ec:	ebffe580 	bl	80021af4 <panic>
800284f0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800284f4:	e5933000 	ldr	r3, [r3]
800284f8:	e2033003 	and	r3, r3, #3
800284fc:	e3530000 	cmp	r3, #0
80028500:	1a000001 	bne	8002850c <copyuvm+0x84>
80028504:	e59f00dc 	ldr	r0, [pc, #220]	; 800285e8 <copyuvm+0x160>
80028508:	ebffe579 	bl	80021af4 <panic>
8002850c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80028510:	e5933000 	ldr	r3, [r3]
80028514:	e3c33eff 	bic	r3, r3, #4080	; 0xff0
80028518:	e3c3300f 	bic	r3, r3, #15
8002851c:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
80028520:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80028524:	e5933000 	ldr	r3, [r3]
80028528:	e1a03223 	lsr	r3, r3, #4
8002852c:	e2033003 	and	r3, r3, #3
80028530:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
80028534:	ebffe43d 	bl	80021630 <alloc_page>
80028538:	e50b0024 	str	r0, [fp, #-36]	; 0xffffffdc
8002853c:	e51b3024 	ldr	r3, [fp, #-36]	; 0xffffffdc
80028540:	e3530000 	cmp	r3, #0
80028544:	0a00001d 	beq	800285c0 <copyuvm+0x138>
80028548:	e51b001c 	ldr	r0, [fp, #-28]	; 0xffffffe4
8002854c:	ebfffd81 	bl	80027b58 <p2v>
80028550:	e1a03000 	mov	r3, r0
80028554:	e3a02a01 	mov	r2, #4096	; 0x1000
80028558:	e1a01003 	mov	r1, r3
8002855c:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
80028560:	ebffdf17 	bl	800201c4 <memmove>
80028564:	e51b4010 	ldr	r4, [fp, #-16]
80028568:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
8002856c:	ebfffd6f 	bl	80027b30 <v2p>
80028570:	e1a02000 	mov	r2, r0
80028574:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80028578:	e58d3000 	str	r3, [sp]
8002857c:	e1a03002 	mov	r3, r2
80028580:	e3a02a01 	mov	r2, #4096	; 0x1000
80028584:	e1a01004 	mov	r1, r4
80028588:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
8002858c:	ebfffe1f 	bl	80027e10 <mappages>
80028590:	e1a03000 	mov	r3, r0
80028594:	e3530000 	cmp	r3, #0
80028598:	ba00000a 	blt	800285c8 <copyuvm+0x140>
8002859c:	e51b3010 	ldr	r3, [fp, #-16]
800285a0:	e2833a01 	add	r3, r3, #4096	; 0x1000
800285a4:	e50b3010 	str	r3, [fp, #-16]
800285a8:	e51b2010 	ldr	r2, [fp, #-16]
800285ac:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
800285b0:	e1520003 	cmp	r2, r3
800285b4:	3affffc2 	bcc	800284c4 <copyuvm+0x3c>
800285b8:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
800285bc:	ea000005 	b	800285d8 <copyuvm+0x150>
800285c0:	e1a00000 	nop			; (mov r0, r0)
800285c4:	ea000000 	b	800285cc <copyuvm+0x144>
800285c8:	e1a00000 	nop			; (mov r0, r0)
800285cc:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
800285d0:	ebffff63 	bl	80028364 <freevm>
800285d4:	e3a03000 	mov	r3, #0
800285d8:	e1a00003 	mov	r0, r3
800285dc:	e24bd008 	sub	sp, fp, #8
800285e0:	e8bd8810 	pop	{r4, fp, pc}
800285e4:	800297b0 	.word	0x800297b0
800285e8:	800297cc 	.word	0x800297cc

800285ec <uva2ka>:
800285ec:	e92d4800 	push	{fp, lr}
800285f0:	e28db004 	add	fp, sp, #4
800285f4:	e24dd010 	sub	sp, sp, #16
800285f8:	e50b0010 	str	r0, [fp, #-16]
800285fc:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
80028600:	e3a02000 	mov	r2, #0
80028604:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
80028608:	e51b0010 	ldr	r0, [fp, #-16]
8002860c:	ebfffdc9 	bl	80027d38 <walkpgdir>
80028610:	e50b0008 	str	r0, [fp, #-8]
80028614:	e51b3008 	ldr	r3, [fp, #-8]
80028618:	e5933000 	ldr	r3, [r3]
8002861c:	e2033003 	and	r3, r3, #3
80028620:	e3530000 	cmp	r3, #0
80028624:	1a000001 	bne	80028630 <uva2ka+0x44>
80028628:	e3a03000 	mov	r3, #0
8002862c:	ea00000f 	b	80028670 <uva2ka+0x84>
80028630:	e51b3008 	ldr	r3, [fp, #-8]
80028634:	e5933000 	ldr	r3, [r3]
80028638:	e1a03223 	lsr	r3, r3, #4
8002863c:	e2033003 	and	r3, r3, #3
80028640:	e3530003 	cmp	r3, #3
80028644:	0a000001 	beq	80028650 <uva2ka+0x64>
80028648:	e3a03000 	mov	r3, #0
8002864c:	ea000007 	b	80028670 <uva2ka+0x84>
80028650:	e51b3008 	ldr	r3, [fp, #-8]
80028654:	e5933000 	ldr	r3, [r3]
80028658:	e3c33eff 	bic	r3, r3, #4080	; 0xff0
8002865c:	e3c3300f 	bic	r3, r3, #15
80028660:	e1a00003 	mov	r0, r3
80028664:	ebfffd3b 	bl	80027b58 <p2v>
80028668:	e1a03000 	mov	r3, r0
8002866c:	e1a00000 	nop			; (mov r0, r0)
80028670:	e1a00003 	mov	r0, r3
80028674:	e24bd004 	sub	sp, fp, #4
80028678:	e8bd8800 	pop	{fp, pc}

8002867c <copyout>:
8002867c:	e92d4800 	push	{fp, lr}
80028680:	e28db004 	add	fp, sp, #4
80028684:	e24dd020 	sub	sp, sp, #32
80028688:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
8002868c:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
80028690:	e50b2020 	str	r2, [fp, #-32]	; 0xffffffe0
80028694:	e50b3024 	str	r3, [fp, #-36]	; 0xffffffdc
80028698:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
8002869c:	e50b3008 	str	r3, [fp, #-8]
800286a0:	ea00002c 	b	80028758 <copyout+0xdc>
800286a4:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
800286a8:	e3c33eff 	bic	r3, r3, #4080	; 0xff0
800286ac:	e3c3300f 	bic	r3, r3, #15
800286b0:	e50b3010 	str	r3, [fp, #-16]
800286b4:	e51b3010 	ldr	r3, [fp, #-16]
800286b8:	e1a01003 	mov	r1, r3
800286bc:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
800286c0:	ebffffc9 	bl	800285ec <uva2ka>
800286c4:	e50b0014 	str	r0, [fp, #-20]	; 0xffffffec
800286c8:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
800286cc:	e3530000 	cmp	r3, #0
800286d0:	1a000001 	bne	800286dc <copyout+0x60>
800286d4:	e3e03000 	mvn	r3, #0
800286d8:	ea000022 	b	80028768 <copyout+0xec>
800286dc:	e51b2010 	ldr	r2, [fp, #-16]
800286e0:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
800286e4:	e0423003 	sub	r3, r2, r3
800286e8:	e2833a01 	add	r3, r3, #4096	; 0x1000
800286ec:	e50b300c 	str	r3, [fp, #-12]
800286f0:	e51b200c 	ldr	r2, [fp, #-12]
800286f4:	e51b3024 	ldr	r3, [fp, #-36]	; 0xffffffdc
800286f8:	e1520003 	cmp	r2, r3
800286fc:	9a000001 	bls	80028708 <copyout+0x8c>
80028700:	e51b3024 	ldr	r3, [fp, #-36]	; 0xffffffdc
80028704:	e50b300c 	str	r3, [fp, #-12]
80028708:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
8002870c:	e51b3010 	ldr	r3, [fp, #-16]
80028710:	e0423003 	sub	r3, r2, r3
80028714:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
80028718:	e0823003 	add	r3, r2, r3
8002871c:	e51b200c 	ldr	r2, [fp, #-12]
80028720:	e51b1008 	ldr	r1, [fp, #-8]
80028724:	e1a00003 	mov	r0, r3
80028728:	ebffdea5 	bl	800201c4 <memmove>
8002872c:	e51b2024 	ldr	r2, [fp, #-36]	; 0xffffffdc
80028730:	e51b300c 	ldr	r3, [fp, #-12]
80028734:	e0423003 	sub	r3, r2, r3
80028738:	e50b3024 	str	r3, [fp, #-36]	; 0xffffffdc
8002873c:	e51b2008 	ldr	r2, [fp, #-8]
80028740:	e51b300c 	ldr	r3, [fp, #-12]
80028744:	e0823003 	add	r3, r2, r3
80028748:	e50b3008 	str	r3, [fp, #-8]
8002874c:	e51b3010 	ldr	r3, [fp, #-16]
80028750:	e2833a01 	add	r3, r3, #4096	; 0x1000
80028754:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
80028758:	e51b3024 	ldr	r3, [fp, #-36]	; 0xffffffdc
8002875c:	e3530000 	cmp	r3, #0
80028760:	1affffcf 	bne	800286a4 <copyout+0x28>
80028764:	e3a03000 	mov	r3, #0
80028768:	e1a00003 	mov	r0, r3
8002876c:	e24bd004 	sub	sp, fp, #4
80028770:	e8bd8800 	pop	{fp, pc}

80028774 <paging_init>:
80028774:	e92d4800 	push	{fp, lr}
80028778:	e28db004 	add	fp, sp, #4
8002877c:	e24dd010 	sub	sp, sp, #16
80028780:	e50b0008 	str	r0, [fp, #-8]
80028784:	e50b100c 	str	r1, [fp, #-12]
80028788:	e59f0034 	ldr	r0, [pc, #52]	; 800287c4 <paging_init+0x50>
8002878c:	e51b3008 	ldr	r3, [fp, #-8]
80028790:	e2833102 	add	r3, r3, #-2147483648	; 0x80000000
80028794:	e1a01003 	mov	r1, r3
80028798:	e51b200c 	ldr	r2, [fp, #-12]
8002879c:	e51b3008 	ldr	r3, [fp, #-8]
800287a0:	e0422003 	sub	r2, r2, r3
800287a4:	e3a03003 	mov	r3, #3
800287a8:	e58d3000 	str	r3, [sp]
800287ac:	e51b3008 	ldr	r3, [fp, #-8]
800287b0:	ebfffd96 	bl	80027e10 <mappages>
800287b4:	ebfffdd1 	bl	80027f00 <flush_tlb>
800287b8:	e1a00000 	nop			; (mov r0, r0)
800287bc:	e24bd004 	sub	sp, fp, #4
800287c0:	e8bd8800 	pop	{fp, pc}
800287c4:	80014000 	.word	0x80014000

800287c8 <default_isr>:
800287c8:	e92d4800 	push	{fp, lr}
800287cc:	e28db004 	add	fp, sp, #4
800287d0:	e24dd008 	sub	sp, sp, #8
800287d4:	e50b0008 	str	r0, [fp, #-8]
800287d8:	e50b100c 	str	r1, [fp, #-12]
800287dc:	e51b100c 	ldr	r1, [fp, #-12]
800287e0:	e59f000c 	ldr	r0, [pc, #12]	; 800287f4 <default_isr+0x2c>
800287e4:	ebffe42a 	bl	80021894 <cprintf>
800287e8:	e1a00000 	nop			; (mov r0, r0)
800287ec:	e24bd004 	sub	sp, fp, #4
800287f0:	e8bd8800 	pop	{fp, pc}
800287f4:	800297e8 	.word	0x800297e8

800287f8 <pic_init>:
800287f8:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
800287fc:	e28db000 	add	fp, sp, #0
80028800:	e24dd014 	sub	sp, sp, #20
80028804:	e50b0010 	str	r0, [fp, #-16]
80028808:	e59f2060 	ldr	r2, [pc, #96]	; 80028870 <pic_init+0x78>
8002880c:	e51b3010 	ldr	r3, [fp, #-16]
80028810:	e5823000 	str	r3, [r2]
80028814:	e59f3054 	ldr	r3, [pc, #84]	; 80028870 <pic_init+0x78>
80028818:	e5933000 	ldr	r3, [r3]
8002881c:	e2833014 	add	r3, r3, #20
80028820:	e3e02000 	mvn	r2, #0
80028824:	e5832000 	str	r2, [r3]
80028828:	e3a03000 	mov	r3, #0
8002882c:	e50b3008 	str	r3, [fp, #-8]
80028830:	ea000006 	b	80028850 <pic_init+0x58>
80028834:	e59f2038 	ldr	r2, [pc, #56]	; 80028874 <pic_init+0x7c>
80028838:	e51b3008 	ldr	r3, [fp, #-8]
8002883c:	e59f1034 	ldr	r1, [pc, #52]	; 80028878 <pic_init+0x80>
80028840:	e7821103 	str	r1, [r2, r3, lsl #2]
80028844:	e51b3008 	ldr	r3, [fp, #-8]
80028848:	e2833001 	add	r3, r3, #1
8002884c:	e50b3008 	str	r3, [fp, #-8]
80028850:	e51b3008 	ldr	r3, [fp, #-8]
80028854:	e353001f 	cmp	r3, #31
80028858:	dafffff5 	ble	80028834 <pic_init+0x3c>
8002885c:	e1a00000 	nop			; (mov r0, r0)
80028860:	e1a00000 	nop			; (mov r0, r0)
80028864:	e28bd000 	add	sp, fp, #0
80028868:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
8002886c:	e12fff1e 	bx	lr
80028870:	800af698 	.word	0x800af698
80028874:	800af69c 	.word	0x800af69c
80028878:	800287c8 	.word	0x800287c8

8002887c <pic_enable>:
8002887c:	e92d4800 	push	{fp, lr}
80028880:	e28db004 	add	fp, sp, #4
80028884:	e24dd008 	sub	sp, sp, #8
80028888:	e50b0008 	str	r0, [fp, #-8]
8002888c:	e50b100c 	str	r1, [fp, #-12]
80028890:	e51b3008 	ldr	r3, [fp, #-8]
80028894:	e3530000 	cmp	r3, #0
80028898:	ba000002 	blt	800288a8 <pic_enable+0x2c>
8002889c:	e51b3008 	ldr	r3, [fp, #-8]
800288a0:	e353001f 	cmp	r3, #31
800288a4:	da000001 	ble	800288b0 <pic_enable+0x34>
800288a8:	e59f0038 	ldr	r0, [pc, #56]	; 800288e8 <pic_enable+0x6c>
800288ac:	ebffe490 	bl	80021af4 <panic>
800288b0:	e59f1034 	ldr	r1, [pc, #52]	; 800288ec <pic_enable+0x70>
800288b4:	e51b3008 	ldr	r3, [fp, #-8]
800288b8:	e51b200c 	ldr	r2, [fp, #-12]
800288bc:	e7812103 	str	r2, [r1, r3, lsl #2]
800288c0:	e3a02001 	mov	r2, #1
800288c4:	e51b3008 	ldr	r3, [fp, #-8]
800288c8:	e1a02312 	lsl	r2, r2, r3
800288cc:	e59f301c 	ldr	r3, [pc, #28]	; 800288f0 <pic_enable+0x74>
800288d0:	e5933000 	ldr	r3, [r3]
800288d4:	e2833010 	add	r3, r3, #16
800288d8:	e5832000 	str	r2, [r3]
800288dc:	e1a00000 	nop			; (mov r0, r0)
800288e0:	e24bd004 	sub	sp, fp, #4
800288e4:	e8bd8800 	pop	{fp, pc}
800288e8:	80029804 	.word	0x80029804
800288ec:	800af69c 	.word	0x800af69c
800288f0:	800af698 	.word	0x800af698

800288f4 <pic_disable>:
800288f4:	e92d4800 	push	{fp, lr}
800288f8:	e28db004 	add	fp, sp, #4
800288fc:	e24dd008 	sub	sp, sp, #8
80028900:	e50b0008 	str	r0, [fp, #-8]
80028904:	e51b3008 	ldr	r3, [fp, #-8]
80028908:	e3530000 	cmp	r3, #0
8002890c:	ba000002 	blt	8002891c <pic_disable+0x28>
80028910:	e51b3008 	ldr	r3, [fp, #-8]
80028914:	e353001f 	cmp	r3, #31
80028918:	da000001 	ble	80028924 <pic_disable+0x30>
8002891c:	e59f0038 	ldr	r0, [pc, #56]	; 8002895c <pic_disable+0x68>
80028920:	ebffe473 	bl	80021af4 <panic>
80028924:	e3a02001 	mov	r2, #1
80028928:	e51b3008 	ldr	r3, [fp, #-8]
8002892c:	e1a02312 	lsl	r2, r2, r3
80028930:	e59f3028 	ldr	r3, [pc, #40]	; 80028960 <pic_disable+0x6c>
80028934:	e5933000 	ldr	r3, [r3]
80028938:	e2833014 	add	r3, r3, #20
8002893c:	e5832000 	str	r2, [r3]
80028940:	e59f201c 	ldr	r2, [pc, #28]	; 80028964 <pic_disable+0x70>
80028944:	e51b3008 	ldr	r3, [fp, #-8]
80028948:	e59f1018 	ldr	r1, [pc, #24]	; 80028968 <pic_disable+0x74>
8002894c:	e7821103 	str	r1, [r2, r3, lsl #2]
80028950:	e1a00000 	nop			; (mov r0, r0)
80028954:	e24bd004 	sub	sp, fp, #4
80028958:	e8bd8800 	pop	{fp, pc}
8002895c:	80029804 	.word	0x80029804
80028960:	800af698 	.word	0x800af698
80028964:	800af69c 	.word	0x800af69c
80028968:	800287c8 	.word	0x800287c8

8002896c <pic_dispatch>:
8002896c:	e92d4800 	push	{fp, lr}
80028970:	e28db004 	add	fp, sp, #4
80028974:	e24dd010 	sub	sp, sp, #16
80028978:	e50b0010 	str	r0, [fp, #-16]
8002897c:	e59f3080 	ldr	r3, [pc, #128]	; 80028a04 <pic_dispatch+0x98>
80028980:	e5933000 	ldr	r3, [r3]
80028984:	e5933000 	ldr	r3, [r3]
80028988:	e50b300c 	str	r3, [fp, #-12]
8002898c:	e3a03000 	mov	r3, #0
80028990:	e50b3008 	str	r3, [fp, #-8]
80028994:	ea000010 	b	800289dc <pic_dispatch+0x70>
80028998:	e3a02001 	mov	r2, #1
8002899c:	e51b3008 	ldr	r3, [fp, #-8]
800289a0:	e1a03312 	lsl	r3, r2, r3
800289a4:	e1a02003 	mov	r2, r3
800289a8:	e51b300c 	ldr	r3, [fp, #-12]
800289ac:	e0033002 	and	r3, r3, r2
800289b0:	e3530000 	cmp	r3, #0
800289b4:	0a000005 	beq	800289d0 <pic_dispatch+0x64>
800289b8:	e59f2048 	ldr	r2, [pc, #72]	; 80028a08 <pic_dispatch+0x9c>
800289bc:	e51b3008 	ldr	r3, [fp, #-8]
800289c0:	e7923103 	ldr	r3, [r2, r3, lsl #2]
800289c4:	e51b1008 	ldr	r1, [fp, #-8]
800289c8:	e51b0010 	ldr	r0, [fp, #-16]
800289cc:	e12fff33 	blx	r3
800289d0:	e51b3008 	ldr	r3, [fp, #-8]
800289d4:	e2833001 	add	r3, r3, #1
800289d8:	e50b3008 	str	r3, [fp, #-8]
800289dc:	e51b3008 	ldr	r3, [fp, #-8]
800289e0:	e353001f 	cmp	r3, #31
800289e4:	daffffeb 	ble	80028998 <pic_dispatch+0x2c>
800289e8:	e59f3014 	ldr	r3, [pc, #20]	; 80028a04 <pic_dispatch+0x98>
800289ec:	e5933000 	ldr	r3, [r3]
800289f0:	e5933000 	ldr	r3, [r3]
800289f4:	e50b300c 	str	r3, [fp, #-12]
800289f8:	e1a00000 	nop			; (mov r0, r0)
800289fc:	e24bd004 	sub	sp, fp, #4
80028a00:	e8bd8800 	pop	{fp, pc}
80028a04:	800af698 	.word	0x800af698
80028a08:	800af69c 	.word	0x800af69c

80028a0c <ack_timer>:
80028a0c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80028a10:	e28db000 	add	fp, sp, #0
80028a14:	e24dd00c 	sub	sp, sp, #12
80028a18:	e59f3020 	ldr	r3, [pc, #32]	; 80028a40 <ack_timer+0x34>
80028a1c:	e50b3008 	str	r3, [fp, #-8]
80028a20:	e51b3008 	ldr	r3, [fp, #-8]
80028a24:	e283300c 	add	r3, r3, #12
80028a28:	e3a02001 	mov	r2, #1
80028a2c:	e5832000 	str	r2, [r3]
80028a30:	e1a00000 	nop			; (mov r0, r0)
80028a34:	e28bd000 	add	sp, fp, #0
80028a38:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80028a3c:	e12fff1e 	bx	lr
80028a40:	901e2000 	.word	0x901e2000

80028a44 <timer_init>:
80028a44:	e92d4800 	push	{fp, lr}
80028a48:	e28db004 	add	fp, sp, #4
80028a4c:	e24dd010 	sub	sp, sp, #16
80028a50:	e50b0010 	str	r0, [fp, #-16]
80028a54:	e59f3050 	ldr	r3, [pc, #80]	; 80028aac <timer_init+0x68>
80028a58:	e50b3008 	str	r3, [fp, #-8]
80028a5c:	e59f104c 	ldr	r1, [pc, #76]	; 80028ab0 <timer_init+0x6c>
80028a60:	e59f004c 	ldr	r0, [pc, #76]	; 80028ab4 <timer_init+0x70>
80028a64:	ebfff4bc 	bl	80025d5c <initlock>
80028a68:	e51b1010 	ldr	r1, [fp, #-16]
80028a6c:	e59f0044 	ldr	r0, [pc, #68]	; 80028ab8 <timer_init+0x74>
80028a70:	eb000109 	bl	80028e9c <__divsi3>
80028a74:	e1a03000 	mov	r3, r0
80028a78:	e1a02003 	mov	r2, r3
80028a7c:	e51b3008 	ldr	r3, [fp, #-8]
80028a80:	e5832000 	str	r2, [r3]
80028a84:	e51b3008 	ldr	r3, [fp, #-8]
80028a88:	e2833008 	add	r3, r3, #8
80028a8c:	e3a020e2 	mov	r2, #226	; 0xe2
80028a90:	e5832000 	str	r2, [r3]
80028a94:	e59f1020 	ldr	r1, [pc, #32]	; 80028abc <timer_init+0x78>
80028a98:	e3a00004 	mov	r0, #4
80028a9c:	ebffff76 	bl	8002887c <pic_enable>
80028aa0:	e1a00000 	nop			; (mov r0, r0)
80028aa4:	e24bd004 	sub	sp, fp, #4
80028aa8:	e8bd8800 	pop	{fp, pc}
80028aac:	901e2000 	.word	0x901e2000
80028ab0:	80029820 	.word	0x80029820
80028ab4:	800af71c 	.word	0x800af71c
80028ab8:	000f4240 	.word	0x000f4240
80028abc:	80028ac0 	.word	0x80028ac0

80028ac0 <isr_timer>:
80028ac0:	e92d4800 	push	{fp, lr}
80028ac4:	e28db004 	add	fp, sp, #4
80028ac8:	e24dd008 	sub	sp, sp, #8
80028acc:	e50b0008 	str	r0, [fp, #-8]
80028ad0:	e50b100c 	str	r1, [fp, #-12]
80028ad4:	e59f0034 	ldr	r0, [pc, #52]	; 80028b10 <isr_timer+0x50>
80028ad8:	ebfff4b1 	bl	80025da4 <acquire>
80028adc:	e59f3030 	ldr	r3, [pc, #48]	; 80028b14 <isr_timer+0x54>
80028ae0:	e5933000 	ldr	r3, [r3]
80028ae4:	e2833001 	add	r3, r3, #1
80028ae8:	e59f2024 	ldr	r2, [pc, #36]	; 80028b14 <isr_timer+0x54>
80028aec:	e5823000 	str	r3, [r2]
80028af0:	e59f001c 	ldr	r0, [pc, #28]	; 80028b14 <isr_timer+0x54>
80028af4:	ebfff3dd 	bl	80025a70 <wakeup>
80028af8:	e59f0010 	ldr	r0, [pc, #16]	; 80028b10 <isr_timer+0x50>
80028afc:	ebfff4b3 	bl	80025dd0 <release>
80028b00:	ebffffc1 	bl	80028a0c <ack_timer>
80028b04:	e1a00000 	nop			; (mov r0, r0)
80028b08:	e24bd004 	sub	sp, fp, #4
80028b0c:	e8bd8800 	pop	{fp, pc}
80028b10:	800af71c 	.word	0x800af71c
80028b14:	800af750 	.word	0x800af750

80028b18 <micro_delay>:
80028b18:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80028b1c:	e28db000 	add	fp, sp, #0
80028b20:	e24dd014 	sub	sp, sp, #20
80028b24:	e50b0010 	str	r0, [fp, #-16]
80028b28:	e59f3054 	ldr	r3, [pc, #84]	; 80028b84 <micro_delay+0x6c>
80028b2c:	e50b3008 	str	r3, [fp, #-8]
80028b30:	e51b3008 	ldr	r3, [fp, #-8]
80028b34:	e2833008 	add	r3, r3, #8
80028b38:	e3a02082 	mov	r2, #130	; 0x82
80028b3c:	e5832000 	str	r2, [r3]
80028b40:	e51b2010 	ldr	r2, [fp, #-16]
80028b44:	e51b3008 	ldr	r3, [fp, #-8]
80028b48:	e5832000 	str	r2, [r3]
80028b4c:	e1a00000 	nop			; (mov r0, r0)
80028b50:	e51b3008 	ldr	r3, [fp, #-8]
80028b54:	e2833004 	add	r3, r3, #4
80028b58:	e5933000 	ldr	r3, [r3]
80028b5c:	e3530000 	cmp	r3, #0
80028b60:	cafffffa 	bgt	80028b50 <micro_delay+0x38>
80028b64:	e51b3008 	ldr	r3, [fp, #-8]
80028b68:	e2833008 	add	r3, r3, #8
80028b6c:	e3a02000 	mov	r2, #0
80028b70:	e5832000 	str	r2, [r3]
80028b74:	e1a00000 	nop			; (mov r0, r0)
80028b78:	e28bd000 	add	sp, fp, #0
80028b7c:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80028b80:	e12fff1e 	bx	lr
80028b84:	901e2020 	.word	0x901e2020

80028b88 <uart_init>:
80028b88:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80028b8c:	e28db000 	add	fp, sp, #0
80028b90:	e24dd014 	sub	sp, sp, #20
80028b94:	e50b0010 	str	r0, [fp, #-16]
80028b98:	e59f20a4 	ldr	r2, [pc, #164]	; 80028c44 <uart_init+0xbc>
80028b9c:	e51b3010 	ldr	r3, [fp, #-16]
80028ba0:	e5823000 	str	r3, [r2]
80028ba4:	e59f3098 	ldr	r3, [pc, #152]	; 80028c44 <uart_init+0xbc>
80028ba8:	e5933000 	ldr	r3, [r3]
80028bac:	e2833024 	add	r3, r3, #36	; 0x24
80028bb0:	e3a0204e 	mov	r2, #78	; 0x4e
80028bb4:	e5832000 	str	r2, [r3]
80028bb8:	e3a03c96 	mov	r3, #38400	; 0x9600
80028bbc:	e50b3008 	str	r3, [fp, #-8]
80028bc0:	e51b3008 	ldr	r3, [fp, #-8]
80028bc4:	e2833e96 	add	r3, r3, #2400	; 0x960
80028bc8:	e1a02103 	lsl	r2, r3, #2
80028bcc:	e59f3070 	ldr	r3, [pc, #112]	; 80028c44 <uart_init+0xbc>
80028bd0:	e5933000 	ldr	r3, [r3]
80028bd4:	e2833028 	add	r3, r3, #40	; 0x28
80028bd8:	e59f1068 	ldr	r1, [pc, #104]	; 80028c48 <uart_init+0xc0>
80028bdc:	e0821291 	umull	r1, r2, r1, r2
80028be0:	e1a025a2 	lsr	r2, r2, #11
80028be4:	e5832000 	str	r2, [r3]
80028be8:	e59f3054 	ldr	r3, [pc, #84]	; 80028c44 <uart_init+0xbc>
80028bec:	e5933000 	ldr	r3, [r3]
80028bf0:	e2833030 	add	r3, r3, #48	; 0x30
80028bf4:	e5933000 	ldr	r3, [r3]
80028bf8:	e59f2044 	ldr	r2, [pc, #68]	; 80028c44 <uart_init+0xbc>
80028bfc:	e5922000 	ldr	r2, [r2]
80028c00:	e2822030 	add	r2, r2, #48	; 0x30
80028c04:	e3833c03 	orr	r3, r3, #768	; 0x300
80028c08:	e3833001 	orr	r3, r3, #1
80028c0c:	e5823000 	str	r3, [r2]
80028c10:	e59f302c 	ldr	r3, [pc, #44]	; 80028c44 <uart_init+0xbc>
80028c14:	e5933000 	ldr	r3, [r3]
80028c18:	e283302c 	add	r3, r3, #44	; 0x2c
80028c1c:	e5932000 	ldr	r2, [r3]
80028c20:	e59f301c 	ldr	r3, [pc, #28]	; 80028c44 <uart_init+0xbc>
80028c24:	e5933000 	ldr	r3, [r3]
80028c28:	e283302c 	add	r3, r3, #44	; 0x2c
80028c2c:	e3822010 	orr	r2, r2, #16
80028c30:	e5832000 	str	r2, [r3]
80028c34:	e1a00000 	nop			; (mov r0, r0)
80028c38:	e28bd000 	add	sp, fp, #0
80028c3c:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80028c40:	e12fff1e 	bx	lr
80028c44:	800af754 	.word	0x800af754
80028c48:	1b4e81b5 	.word	0x1b4e81b5

80028c4c <uart_enable_rx>:
80028c4c:	e92d4800 	push	{fp, lr}
80028c50:	e28db004 	add	fp, sp, #4
80028c54:	e59f3020 	ldr	r3, [pc, #32]	; 80028c7c <uart_enable_rx+0x30>
80028c58:	e5933000 	ldr	r3, [r3]
80028c5c:	e2833038 	add	r3, r3, #56	; 0x38
80028c60:	e3a02010 	mov	r2, #16
80028c64:	e5832000 	str	r2, [r3]
80028c68:	e59f1010 	ldr	r1, [pc, #16]	; 80028c80 <uart_enable_rx+0x34>
80028c6c:	e3a0000c 	mov	r0, #12
80028c70:	ebffff01 	bl	8002887c <pic_enable>
80028c74:	e1a00000 	nop			; (mov r0, r0)
80028c78:	e8bd8800 	pop	{fp, pc}
80028c7c:	800af754 	.word	0x800af754
80028c80:	80028d28 	.word	0x80028d28

80028c84 <uartputc>:
80028c84:	e92d4800 	push	{fp, lr}
80028c88:	e28db004 	add	fp, sp, #4
80028c8c:	e24dd008 	sub	sp, sp, #8
80028c90:	e50b0008 	str	r0, [fp, #-8]
80028c94:	ea000001 	b	80028ca0 <uartputc+0x1c>
80028c98:	e3a0000a 	mov	r0, #10
80028c9c:	ebffff9d 	bl	80028b18 <micro_delay>
80028ca0:	e59f3030 	ldr	r3, [pc, #48]	; 80028cd8 <uartputc+0x54>
80028ca4:	e5933000 	ldr	r3, [r3]
80028ca8:	e2833018 	add	r3, r3, #24
80028cac:	e5933000 	ldr	r3, [r3]
80028cb0:	e2033020 	and	r3, r3, #32
80028cb4:	e3530000 	cmp	r3, #0
80028cb8:	1afffff6 	bne	80028c98 <uartputc+0x14>
80028cbc:	e59f3014 	ldr	r3, [pc, #20]	; 80028cd8 <uartputc+0x54>
80028cc0:	e5933000 	ldr	r3, [r3]
80028cc4:	e51b2008 	ldr	r2, [fp, #-8]
80028cc8:	e5832000 	str	r2, [r3]
80028ccc:	e1a00000 	nop			; (mov r0, r0)
80028cd0:	e24bd004 	sub	sp, fp, #4
80028cd4:	e8bd8800 	pop	{fp, pc}
80028cd8:	800af754 	.word	0x800af754

80028cdc <uartgetc>:
80028cdc:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80028ce0:	e28db000 	add	fp, sp, #0
80028ce4:	e59f3038 	ldr	r3, [pc, #56]	; 80028d24 <uartgetc+0x48>
80028ce8:	e5933000 	ldr	r3, [r3]
80028cec:	e2833018 	add	r3, r3, #24
80028cf0:	e5933000 	ldr	r3, [r3]
80028cf4:	e2033010 	and	r3, r3, #16
80028cf8:	e3530000 	cmp	r3, #0
80028cfc:	0a000001 	beq	80028d08 <uartgetc+0x2c>
80028d00:	e3e03000 	mvn	r3, #0
80028d04:	ea000002 	b	80028d14 <uartgetc+0x38>
80028d08:	e59f3014 	ldr	r3, [pc, #20]	; 80028d24 <uartgetc+0x48>
80028d0c:	e5933000 	ldr	r3, [r3]
80028d10:	e5933000 	ldr	r3, [r3]
80028d14:	e1a00003 	mov	r0, r3
80028d18:	e28bd000 	add	sp, fp, #0
80028d1c:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80028d20:	e12fff1e 	bx	lr
80028d24:	800af754 	.word	0x800af754

80028d28 <isr_uart>:
80028d28:	e92d4800 	push	{fp, lr}
80028d2c:	e28db004 	add	fp, sp, #4
80028d30:	e24dd008 	sub	sp, sp, #8
80028d34:	e50b0008 	str	r0, [fp, #-8]
80028d38:	e50b100c 	str	r1, [fp, #-12]
80028d3c:	e59f303c 	ldr	r3, [pc, #60]	; 80028d80 <isr_uart+0x58>
80028d40:	e5933000 	ldr	r3, [r3]
80028d44:	e2833040 	add	r3, r3, #64	; 0x40
80028d48:	e5933000 	ldr	r3, [r3]
80028d4c:	e2033010 	and	r3, r3, #16
80028d50:	e3530000 	cmp	r3, #0
80028d54:	0a000001 	beq	80028d60 <isr_uart+0x38>
80028d58:	e59f0024 	ldr	r0, [pc, #36]	; 80028d84 <isr_uart+0x5c>
80028d5c:	ebffe396 	bl	80021bbc <consoleintr>
80028d60:	e59f3018 	ldr	r3, [pc, #24]	; 80028d80 <isr_uart+0x58>
80028d64:	e5933000 	ldr	r3, [r3]
80028d68:	e2833044 	add	r3, r3, #68	; 0x44
80028d6c:	e3a02030 	mov	r2, #48	; 0x30
80028d70:	e5832000 	str	r2, [r3]
80028d74:	e1a00000 	nop			; (mov r0, r0)
80028d78:	e24bd004 	sub	sp, fp, #4
80028d7c:	e8bd8800 	pop	{fp, pc}
80028d80:	800af754 	.word	0x800af754
80028d84:	80028cdc 	.word	0x80028cdc

80028d88 <__udivsi3>:
80028d88:	e2512001 	subs	r2, r1, #1
80028d8c:	012fff1e 	bxeq	lr
80028d90:	3a000036 	bcc	80028e70 <__udivsi3+0xe8>
80028d94:	e1500001 	cmp	r0, r1
80028d98:	9a000022 	bls	80028e28 <__udivsi3+0xa0>
80028d9c:	e1110002 	tst	r1, r2
80028da0:	0a000023 	beq	80028e34 <__udivsi3+0xac>
80028da4:	e311020e 	tst	r1, #-536870912	; 0xe0000000
80028da8:	01a01181 	lsleq	r1, r1, #3
80028dac:	03a03008 	moveq	r3, #8
80028db0:	13a03001 	movne	r3, #1
80028db4:	e3510201 	cmp	r1, #268435456	; 0x10000000
80028db8:	31510000 	cmpcc	r1, r0
80028dbc:	31a01201 	lslcc	r1, r1, #4
80028dc0:	31a03203 	lslcc	r3, r3, #4
80028dc4:	3afffffa 	bcc	80028db4 <__udivsi3+0x2c>
80028dc8:	e3510102 	cmp	r1, #-2147483648	; 0x80000000
80028dcc:	31510000 	cmpcc	r1, r0
80028dd0:	31a01081 	lslcc	r1, r1, #1
80028dd4:	31a03083 	lslcc	r3, r3, #1
80028dd8:	3afffffa 	bcc	80028dc8 <__udivsi3+0x40>
80028ddc:	e3a02000 	mov	r2, #0
80028de0:	e1500001 	cmp	r0, r1
80028de4:	20400001 	subcs	r0, r0, r1
80028de8:	21822003 	orrcs	r2, r2, r3
80028dec:	e15000a1 	cmp	r0, r1, lsr #1
80028df0:	204000a1 	subcs	r0, r0, r1, lsr #1
80028df4:	218220a3 	orrcs	r2, r2, r3, lsr #1
80028df8:	e1500121 	cmp	r0, r1, lsr #2
80028dfc:	20400121 	subcs	r0, r0, r1, lsr #2
80028e00:	21822123 	orrcs	r2, r2, r3, lsr #2
80028e04:	e15001a1 	cmp	r0, r1, lsr #3
80028e08:	204001a1 	subcs	r0, r0, r1, lsr #3
80028e0c:	218221a3 	orrcs	r2, r2, r3, lsr #3
80028e10:	e3500000 	cmp	r0, #0
80028e14:	11b03223 	lsrsne	r3, r3, #4
80028e18:	11a01221 	lsrne	r1, r1, #4
80028e1c:	1affffef 	bne	80028de0 <__udivsi3+0x58>
80028e20:	e1a00002 	mov	r0, r2
80028e24:	e12fff1e 	bx	lr
80028e28:	03a00001 	moveq	r0, #1
80028e2c:	13a00000 	movne	r0, #0
80028e30:	e12fff1e 	bx	lr
80028e34:	e3510801 	cmp	r1, #65536	; 0x10000
80028e38:	21a01821 	lsrcs	r1, r1, #16
80028e3c:	23a02010 	movcs	r2, #16
80028e40:	33a02000 	movcc	r2, #0
80028e44:	e3510c01 	cmp	r1, #256	; 0x100
80028e48:	21a01421 	lsrcs	r1, r1, #8
80028e4c:	22822008 	addcs	r2, r2, #8
80028e50:	e3510010 	cmp	r1, #16
80028e54:	21a01221 	lsrcs	r1, r1, #4
80028e58:	22822004 	addcs	r2, r2, #4
80028e5c:	e3510004 	cmp	r1, #4
80028e60:	82822003 	addhi	r2, r2, #3
80028e64:	908220a1 	addls	r2, r2, r1, lsr #1
80028e68:	e1a00230 	lsr	r0, r0, r2
80028e6c:	e12fff1e 	bx	lr
80028e70:	e3500000 	cmp	r0, #0
80028e74:	13e00000 	mvnne	r0, #0
80028e78:	ea000059 	b	80028fe4 <__aeabi_idiv0>

80028e7c <__aeabi_uidivmod>:
80028e7c:	e3510000 	cmp	r1, #0
80028e80:	0afffffa 	beq	80028e70 <__udivsi3+0xe8>
80028e84:	e92d4003 	push	{r0, r1, lr}
80028e88:	ebffffbe 	bl	80028d88 <__udivsi3>
80028e8c:	e8bd4006 	pop	{r1, r2, lr}
80028e90:	e0030092 	mul	r3, r2, r0
80028e94:	e0411003 	sub	r1, r1, r3
80028e98:	e12fff1e 	bx	lr

80028e9c <__divsi3>:
80028e9c:	e3510000 	cmp	r1, #0
80028ea0:	0a000043 	beq	80028fb4 <.divsi3_skip_div0_test+0x110>

80028ea4 <.divsi3_skip_div0_test>:
80028ea4:	e020c001 	eor	ip, r0, r1
80028ea8:	42611000 	rsbmi	r1, r1, #0
80028eac:	e2512001 	subs	r2, r1, #1
80028eb0:	0a000027 	beq	80028f54 <.divsi3_skip_div0_test+0xb0>
80028eb4:	e1b03000 	movs	r3, r0
80028eb8:	42603000 	rsbmi	r3, r0, #0
80028ebc:	e1530001 	cmp	r3, r1
80028ec0:	9a000026 	bls	80028f60 <.divsi3_skip_div0_test+0xbc>
80028ec4:	e1110002 	tst	r1, r2
80028ec8:	0a000028 	beq	80028f70 <.divsi3_skip_div0_test+0xcc>
80028ecc:	e311020e 	tst	r1, #-536870912	; 0xe0000000
80028ed0:	01a01181 	lsleq	r1, r1, #3
80028ed4:	03a02008 	moveq	r2, #8
80028ed8:	13a02001 	movne	r2, #1
80028edc:	e3510201 	cmp	r1, #268435456	; 0x10000000
80028ee0:	31510003 	cmpcc	r1, r3
80028ee4:	31a01201 	lslcc	r1, r1, #4
80028ee8:	31a02202 	lslcc	r2, r2, #4
80028eec:	3afffffa 	bcc	80028edc <.divsi3_skip_div0_test+0x38>
80028ef0:	e3510102 	cmp	r1, #-2147483648	; 0x80000000
80028ef4:	31510003 	cmpcc	r1, r3
80028ef8:	31a01081 	lslcc	r1, r1, #1
80028efc:	31a02082 	lslcc	r2, r2, #1
80028f00:	3afffffa 	bcc	80028ef0 <.divsi3_skip_div0_test+0x4c>
80028f04:	e3a00000 	mov	r0, #0
80028f08:	e1530001 	cmp	r3, r1
80028f0c:	20433001 	subcs	r3, r3, r1
80028f10:	21800002 	orrcs	r0, r0, r2
80028f14:	e15300a1 	cmp	r3, r1, lsr #1
80028f18:	204330a1 	subcs	r3, r3, r1, lsr #1
80028f1c:	218000a2 	orrcs	r0, r0, r2, lsr #1
80028f20:	e1530121 	cmp	r3, r1, lsr #2
80028f24:	20433121 	subcs	r3, r3, r1, lsr #2
80028f28:	21800122 	orrcs	r0, r0, r2, lsr #2
80028f2c:	e15301a1 	cmp	r3, r1, lsr #3
80028f30:	204331a1 	subcs	r3, r3, r1, lsr #3
80028f34:	218001a2 	orrcs	r0, r0, r2, lsr #3
80028f38:	e3530000 	cmp	r3, #0
80028f3c:	11b02222 	lsrsne	r2, r2, #4
80028f40:	11a01221 	lsrne	r1, r1, #4
80028f44:	1affffef 	bne	80028f08 <.divsi3_skip_div0_test+0x64>
80028f48:	e35c0000 	cmp	ip, #0
80028f4c:	42600000 	rsbmi	r0, r0, #0
80028f50:	e12fff1e 	bx	lr
80028f54:	e13c0000 	teq	ip, r0
80028f58:	42600000 	rsbmi	r0, r0, #0
80028f5c:	e12fff1e 	bx	lr
80028f60:	33a00000 	movcc	r0, #0
80028f64:	01a00fcc 	asreq	r0, ip, #31
80028f68:	03800001 	orreq	r0, r0, #1
80028f6c:	e12fff1e 	bx	lr
80028f70:	e3510801 	cmp	r1, #65536	; 0x10000
80028f74:	21a01821 	lsrcs	r1, r1, #16
80028f78:	23a02010 	movcs	r2, #16
80028f7c:	33a02000 	movcc	r2, #0
80028f80:	e3510c01 	cmp	r1, #256	; 0x100
80028f84:	21a01421 	lsrcs	r1, r1, #8
80028f88:	22822008 	addcs	r2, r2, #8
80028f8c:	e3510010 	cmp	r1, #16
80028f90:	21a01221 	lsrcs	r1, r1, #4
80028f94:	22822004 	addcs	r2, r2, #4
80028f98:	e3510004 	cmp	r1, #4
80028f9c:	82822003 	addhi	r2, r2, #3
80028fa0:	908220a1 	addls	r2, r2, r1, lsr #1
80028fa4:	e35c0000 	cmp	ip, #0
80028fa8:	e1a00233 	lsr	r0, r3, r2
80028fac:	42600000 	rsbmi	r0, r0, #0
80028fb0:	e12fff1e 	bx	lr
80028fb4:	e3500000 	cmp	r0, #0
80028fb8:	c3e00102 	mvngt	r0, #-2147483648	; 0x80000000
80028fbc:	b3a00102 	movlt	r0, #-2147483648	; 0x80000000
80028fc0:	ea000007 	b	80028fe4 <__aeabi_idiv0>

80028fc4 <__aeabi_idivmod>:
80028fc4:	e3510000 	cmp	r1, #0
80028fc8:	0afffff9 	beq	80028fb4 <.divsi3_skip_div0_test+0x110>
80028fcc:	e92d4003 	push	{r0, r1, lr}
80028fd0:	ebffffb3 	bl	80028ea4 <.divsi3_skip_div0_test>
80028fd4:	e8bd4006 	pop	{r1, r2, lr}
80028fd8:	e0030092 	mul	r3, r2, r0
80028fdc:	e0411003 	sub	r1, r1, r3
80028fe0:	e12fff1e 	bx	lr

80028fe4 <__aeabi_idiv0>:
80028fe4:	e12fff1e 	bx	lr
