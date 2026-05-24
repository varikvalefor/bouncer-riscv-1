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
	# s2 - pos-1X
	# s3 - pos-1Y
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
	blt	a0,	a1,	max_m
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

# ni'o la'oi .pxup. jai rinka lo nu rejgau pe'a la'oi .a6.
# lo se judri be lo sumji be le pa moi be lo'i me'oi .heap.
# judri be'o be'o bei lo pilji be li vo bei lo sumji be...
#	* la'oi .a0. bei
#	* lo pilji be li mu pa re bei la'oi .a1.
#
# .i pilno la'oi .pxup. tu'a lo vidnysle noi ke'a du la'oi .a6.
# je cu zvati la'oi .a0. ce'o la'oi .a1.
pxup:
	mv	t0,	a0

	# .i pau nai zvati ma
	li	t1,	512
	mul	t2,	a1,	t1
	add	t0,	t0,	t2

	# .i li vo jai sarcu tu'a lo se judri...
	# noi ke'a se baitni le pilji be li vo
	# bei li bi
	li	t2,	4
	mul	t0,	t0,	t2

	# .i sruma lo du'u lo pa moi be lo'i me'oi .heap.
	# judri cu judri lo pa moi be lo'i vidnysle
	# .i la .varik. cu jinvi le du'u la'oi .addi. na'e jai frili
	# ni'i zo'e joi le su'u barda fa le judri
	li	t2,	0x10040000
	add	t0,	t0,	t2

	sw	a6,	(t0)
	
	ret
