	.area PROG (ABS)

	.org 		0x100

pantalla .equ 0xff00
fin      .equ 0xff01
teclado  .equ 0xff02
cadena .equ 0xE000
	.org 0x1000
menor: .byte 255
programa:
	ldx #cadena

lectura:
	lda teclado
	sta ,x+
	cmpa #'\n
	bne lectura

	clr ,-x

busca_menor:
	ldx #cadena
	lda #255
	sta menor

sigue_buscando:
	lda ,x+
	beq fin_busqueda
	cmpa #32
	beq sigue_buscando
	cmpa menor
	bhs sigue_buscando
	sta menor
	bra sigue_buscando

fin_busqueda:
	lda menor
	cmpa #255
	beq acabar
	sta pantalla

acabar:
	lda #'\n
	sta pantalla
	sta fin
	clra
	sta			0xFF01
	
	.org		0xFFFE	; Vector de RESET
	.word		programa
	