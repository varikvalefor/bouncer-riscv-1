# bouncer
.text
top:
	li	a2,	50	# posX
	li	a3,	62	# posY
	li	a4,	1	# dirX
	li	a5,	1	# dirY
lupe:
	mv	s0,	a2
	mv	s1,	a3
muvdu:
	add	a2,	a2,	a4
	mv	s2,	a2
	add	a3,	a3,	a5
	mv	s3,	a3

	mv	a0,	a2
	li	a1,	511
	jal	min
	li	a1,	0
	jal	max
	mv	a2,	a0

	mv	a0,	a3
	li	a1,	255
	jal	min
	li	a1,	0
	jal	max
	mv	a3,	a0
	
	bne	s2,	a2,	negate_a4
muvdu_na5:
	bne	s3,	a3,	negate_a5
muvdu_na_p:
	mv	s2,	a4
	mv	s3,	a5
cusku:
	mv	a0,	a2
	mv	a1,	a3
	li	a6,	0xffffffff
	jal	pxup

	mv	a0,	s0
	mv	a1,	s1
	li	a6,	0
	jal	pxup

denpa:
	li	t0,	512
denpa_l:
	addi	t0,	t0,	-1
	bge	t0,	x0,	denpa_l
	
	j	lupe

max:
	addi	sp,	sp,	-4
	sw	x1,	(sp)
	
	blt	a0,	a1,	max_m
	
	lw	x1,	(sp)
	addi	sp,	sp,	4
	ret
max_m:
	mv	a0,	a1
	ret

min:
	bgt	a0,	a1,	min_m
	ret
min_m:
	mv	a0,	a1
	ret

negate_a4:
	li	t0,	-1
	mul	a4,	a4,	t0
	j	muvdu_na5
negate_a5:
	li	t0,	-1
	mul	a5,	a5,	t0
	j	muvdu_na_p

pxup:
	mv	t0,	a0
	li	t1,	512
	mul	t2,	a1,	t1
	add	t0,	t0,	t2
	li	t2,	4
	mul	t0,	t0,	t2
	li	t2,	0x10040000
	add	t0,	t0,	t2

	sw	a6,	(t0)
	
	ret
