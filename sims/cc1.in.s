gcc2_compiled.:
___gnu_compiled_c:
.text
	.align 4
	.proc	0110
_label_rtx:
	!#PROLOGUE# 0
	save %sp,-112,%sp
	!#PROLOGUE# 1
	st %i0,[%fp+68]
	ld [%fp+68],%o0
	ldub [%o0+12],%o1
	and %o1,0xff,%o0
	cmp %o0,40
	be L2
	nop
	call _abort,0
	nop
L2:
	ld [%fp+68],%o0
	ld [%o0+64],%o1
	cmp %o1,0
	be L3
	nop
	ld [%fp+68],%o0
	ld [%o0+64],%i0
	b L1
	nop
L3:
	call _gen_label_rtx,0
	nop
	ld [%fp+68],%o1
	st %o0,[%o1+64]
	mov %o0,%i0
	b L1
	nop
L1:
	ret
	restore
	.align 4
	.global _emit_jump
	.proc	020
_emit_jump:
	!#PROLOGUE# 0
	save %sp,-112,%sp
	!#PROLOGUE# 1
	st %i0,[%fp+68]
	call _do_pending_stack_adjust,0
	nop
	ld [%fp+68],%o0
	call _gen_jump,0
	nop
	mov %o0,%o1
	mov %o1,%o0
	call _emit_jump_insn,0
	nop
	call _emit_barrier,0
	nop
L4:
	ret
	restore
	.align 4
	.global _expand_label
	.proc	020
_expand_label:
	!#PROLOGUE# 0
	save %sp,-120,%sp
	!#PROLOGUE# 1
	st %i0,[%fp+68]
	call _do_pending_stack_adjust,0
	nop
	ld [%fp+68],%o0
	call _label_rtx,0
	nop
	mov %o0,%o1
	mov %o1,%o0
	call _emit_label,0
	nop
	sethi %hi(_stack_block_stack),%o0
	ld [%o0+%lo(_stack_block_stack)],%o1
	cmp %o1,0
	be L6
	nop
	mov 8,%o0
	call _oballoc,0
	nop
	st %o0,[%fp-20]
	ld [%fp-20],%o0
	sethi %hi(_stack_block_stack),%o2
	ld [%o2+%lo(_stack_block_stack)],%o1
	ld [%o1+36],%o2
	st %o2,[%o0]
	sethi %hi(_stack_block_stack),%o1
	ld [%o1+%lo(_stack_block_stack)],%o0
	ld [%fp-20],%o1
	st %o1,[%o0+36]
	ld [%fp-20],%o0
	ld [%fp+68],%o1
	st %o1,[%o0+4]
L6:
L5:
	ret
	restore
	.align 4
	.global _expand_goto
	.proc	020
_expand_goto:
	!#PROLOGUE# 0
	save %sp,-112,%sp
	!#PROLOGUE# 1
	st %i0,[%fp+68]
	ld [%fp+68],%o0
	call _label_rtx,0
	nop
	mov %o0,%o1
	ld [%fp+68],%o0
	mov 0,%o2
	call _expand_goto_internal,0
	nop
L7:
	ret
	restore
	.align 8
LC0:
	.ascii "jump to `%s' invalidly jumps into binding contour\0"
	.align 4
	.proc	020
_expand_goto_internal:
	!#PROLOGUE# 0
	save %sp,-120,%sp
	!#PROLOGUE# 1
	st %i0,[%fp+68]
	st %i1,[%fp+72]
	st %i2,[%fp+76]
	st %g0,[%fp-24]
	ld [%fp+72],%o0
	lduh [%o0],%o1
	sll %o1,16,%o2
	srl %o2,16,%o0
	cmp %o0,17
	be L9
	nop
	call _abort,0
	nop
L9:
	ld [%fp+72],%o0
	ld [%o0+8],%o1
	cmp %o1,0
	be L10
	nop
	sethi %hi(_block_stack),%o0
	ld [%o0+%lo(_block_stack)],%o1
	st %o1,[%fp-20]
L11:
	ld [%fp-20],%o0
	cmp %o0,0
	be L12
	nop
	ld [%fp-20],%o0
	ld [%o0+20],%o1
	ld [%fp+72],%o0
	ld [%o1+4],%o1
	ld [%o0+4],%o0
	cmp %o1,%o0
	bge L14
	nop
	b L12
	nop
L14:
	ld [%fp-20],%o0
	ld [%o0+16],%o1
	cmp %o1,0
	be L15
	nop
	ld [%fp-20],%o0
	ld [%o0+16],%o1
	st %o1,[%fp-24]
L15:
	ld [%fp-20],%o0
	ld [%o0+28],%o1
	cmp %o1,0
	be L16
	nop
	ld [%fp-20],%o1
	ld [%o1+28],%o0
	mov 0,%o1
	call _expand_cleanups,0
	nop
L16:
L13:
	ld [%fp-20],%o0
	ld [%o0+4],%o1
	st %o1,[%fp-20]
	b L11
	nop
L12:
	ld [%fp-24],%o0
	cmp %o0,0
	be L17
	nop
	sethi %hi(_stack_pointer_rtx),%o1
	ld [%o1+%lo(_stack_pointer_rtx)],%o0
	ld [%fp-24],%o1
	call _emit_move_insn,0
	nop
L17:
	ld [%fp+68],%o0
	cmp %o0,0
	be L18
	nop
	ld [%fp+68],%o0
	ld [%o0+12],%o1
	sethi %hi(524288),%o2
	and %o1,%o2,%o0
	cmp %o0,0
	be L18
	nop
	ld [%fp+68],%o0
	ld [%o0+36],%o1
	sethi %hi(LC0),%o2
	or %o2,%lo(LC0),%o0
	ld [%o1+20],%o1
	call _error,0
	nop
L18:
	b L19
	nop
L10:
	ld [%fp+68],%o0
	ld [%fp+72],%o1
	ld [%fp+76],%o2
	call _expand_fixup,0
	nop
	cmp %o0,0
	bne L20
	nop
	ld [%fp+68],%o0
	cmp %o0,0
	be L21
	nop
	ld [%fp+68],%o0
	ld [%o0+12],%o1
	sethi %hi(16384),%o2
	or %o1,%o2,%o1
	st %o1,[%o0+12]
L21:
L20:
L19:
	ld [%fp+72],%o0
	call _emit_jump,0
	nop
L8:
	ret
	restore
	.align 4
	.proc	04
_expand_fixup:
	!#PROLOGUE# 0
	save %sp,-128,%sp
	!#PROLOGUE# 1
	st %i0,[%fp+68]
	st %i1,[%fp+72]
	st %i2,[%fp+76]
	sethi %hi(_cond_stack),%o0
	ld [%o0+%lo(_cond_stack)],%o1
	cmp %o1,0
	be L23
	nop
	sethi %hi(_cond_stack),%o1
	ld [%o1+%lo(_cond_stack)],%o0
	ld [%fp+72],%o1
	ld [%o0+16],%o0
	cmp %o1,%o0
	be L24
	nop
	sethi %hi(_cond_stack),%o1
	ld [%o1+%lo(_cond_stack)],%o0
	ld [%fp+72],%o1
	ld [%o0+20],%o0
	cmp %o1,%o0
	be L24
	nop
	b L23
	nop
L24:
	sethi %hi(_cond_stack),%o0
	ld [%o0+%lo(_cond_stack)],%o1
	st %o1,[%fp-24]
	b L25
	nop
L23:
	sethi %hi(_loop_stack),%o0
	ld [%o0+%lo(_loop_stack)],%o1
	cmp %o1,0
	be L26
	nop
	sethi %hi(_loop_stack),%o1
	ld [%o1+%lo(_loop_stack)],%o0
	ld [%fp+72],%o1
	ld [%o0+16],%o0
	cmp %o1,%o0
	be L27
	nop
	sethi %hi(_loop_stack),%o1
	ld [%o1+%lo(_loop_stack)],%o0
	ld [%fp+72],%o1
	ld [%o0+20],%o0
	cmp %o1,%o0
	be L27
	nop
	sethi %hi(_loop_stack),%o1
	ld [%o1+%lo(_loop_stack)],%o0
	ld [%fp+72],%o1
	ld [%o0+24],%o0
	cmp %o1,%o0
	be L27
	nop
	b L26
	nop
L27:
	sethi %hi(_loop_stack),%o0
	ld [%o0+%lo(_loop_stack)],%o1
	st %o1,[%fp-24]
	b L28
	nop
L26:
	st %g0,[%fp-24]
L28:
L25:
	ld [%fp-24],%o0
	cmp %o0,0
	be L29
	nop
	ld [%fp-24],%o0
	ld [%o0],%o1
	st %o1,[%fp-28]
	sethi %hi(_block_stack),%o0
	ld [%o0+%lo(_block_stack)],%o1
	st %o1,[%fp-20]
L30:
	ld [%fp-28],%o0
	cmp %o0,0
	be L31
	nop
	ld [%fp-28],%o0
	ld [%fp-20],%o1
	cmp %o0,%o1
	be L31
	nop
	ld [%fp-28],%o0
	ld [%o0],%o1
	st %o1,[%fp-28]
	b L30
	nop
L31:
	ld [%fp-28],%o0
	cmp %o0,0
	be L32
	nop
	mov 0,%i0
	b L22
	nop
L32:
	sethi %hi(_block_stack),%o1
	ld [%o1+%lo(_block_stack)],%o0
	ld [%o0+4],%o1
	st %o1,[%fp-28]
	sethi %hi(_block_stack),%o0
	ld [%o0+%lo(_block_stack)],%o1
	st %o1,[%fp-20]
L33:
	ld [%fp-20],%o0
	ld [%fp-24],%o1
	cmp %o0,%o1
	be L34
	nop
	ld [%fp-20],%o0
	ld [%fp-28],%o1
	cmp %o0,%o1
	bne L36
	nop
	ld [%fp-28],%o0
	ld [%o0+4],%o1
	st %o1,[%fp-28]
L36:
L35:
	ld [%fp-20],%o0
	ld [%o0],%o1
	st %o1,[%fp-20]
	b L33
	nop
L34:
	ld [%fp-28],%o0
	st %o0,[%fp-24]
L29:
	nop
	sethi %hi(_block_stack),%o0
	ld [%o0+%lo(_block_stack)],%o1
	st %o1,[%fp-20]
L37:
	ld [%fp-20],%o0
	ld [%fp-24],%o1
	cmp %o0,%o1
	be L38
	nop
	ld [%fp-20],%o0
	ld [%o0+16],%o1
	cmp %o1,0
	bne L41
	nop
	ld [%fp-20],%o0
	ld [%o0+28],%o1
	cmp %o1,0
	bne L41
	nop
	b L40
	nop
L41:
	b L38
	nop
L40:
L39:
	ld [%fp-20],%o0
	ld [%o0+4],%o1
	st %o1,[%fp-20]
	b L37
	nop
L38:
	ld [%fp-20],%o0
	ld [%fp-24],%o1
	cmp %o0,%o1
	be L42
	nop
	mov 24,%o0
	call _oballoc,0
	nop
	st %o0,[%fp-28]
	call _do_pending_stack_adjust,0
	nop
	ld [%fp-28],%l0
	ld [%fp+76],%l1
	ld [%fp+76],%o0
	cmp %o0,0
	bne L43
	nop
	call _get_last_insn,0
	nop
	mov %o0,%l1
L43:
	st %l1,[%l0+4]
	ld [%fp-28],%o0
	ld [%fp+68],%o1
	st %o1,[%o0+8]
	ld [%fp-28],%o0
	ld [%fp+72],%o1
	st %o1,[%o0+12]
	ld [%fp-28],%o0
	st %g0,[%o0+16]
	ld [%fp-28],%l0
	ld [%fp-20],%o0
	ld [%o0+32],%o1
	cmp %o1,0
	bne L46
	nop
	ld [%fp-20],%o0
	ld [%o0+28],%o1
	cmp %o1,0
	bne L46
	nop
	b L44
	nop
L46:
	ld [%fp-20],%o1
	ld [%fp-20],%o2
	mov 0,%o0
	ld [%o1+28],%o1
	ld [%o2+32],%o2
	call _tree_cons,0
	nop
	b L45
	nop
L44:
	mov 0,%o0
L45:
	st %o0,[%l0+20]
	ld [%fp-28],%o0
	sethi %hi(_goto_fixup_chain),%o1
	ld [%o1+%lo(_goto_fixup_chain)],%o2
	st %o2,[%o0]
	sethi %hi(_goto_fixup_chain),%o0
	ld [%fp-28],%o1
	st %o1,[%o0+%lo(_goto_fixup_chain)]
L42:
	ld [%fp-20],%o0
	xor %o0,0,%o1
	subcc %g0,%o1,%g0
	addx %g0,0,%o0
	mov %o0,%i0
	b L22
	nop
L22:
	ret
	restore
	.align 8
LC1:
	.ascii "label `%s' used before containing binding contour\0"
	.align 4
	.proc	020
_fixup_gotos:
	!#PROLOGUE# 0
	save %sp,-120,%sp
	!#PROLOGUE# 1
	st %i0,[%fp+68]
	st %i1,[%fp+72]
	st %i2,[%fp+76]
	st %i3,[%fp+80]
	st %i4,[%fp+84]
	mov 0,%l1
	sethi %hi(_goto_fixup_chain),%o0
	ld [%o0+%lo(_goto_fixup_chain)],%l0
L48:
	cmp %l0,0
	be L49
	nop
	ld [%l0+4],%o0
	cmp %o0,0
	bne L51
	nop
	cmp %l1,0
	be L52
	nop
	ld [%l0],%o0
	st %o0,[%l1]
L52:
	b L53
	nop
L51:
	ld [%l0+12],%o0
	ld [%o0+8],%o1
	cmp %o1,0
	be L54
	nop
	ld [%l0+8],%o0
	cmp %o0,0
	be L55
	nop
	ld [%fp+84],%o0
	cmp %o0,0
	bne L56
	nop
	ld [%fp+72],%o0
	cmp %o0,0
	bne L56
	nop
	ld [%fp+76],%o0
	cmp %o0,0
	bne L56
	nop
	b L55
	nop
L56:
	ld [%fp+80],%o0
	ld [%l0+4],%o1
	ld [%o0+4],%o0
	ld [%o1+4],%o1
	cmp %o0,%o1
	ble L55
	nop
	ld [%l0+8],%o0
	ld [%o0+12],%o1
	sethi %hi(16384),%o2
	and %o1,%o2,%o0
	cmp %o0,0
	bne L55
	nop
	ld [%l0+8],%o0
	sethi %hi(LC1),%o2
	or %o2,%lo(LC1),%o1
	call _error_with_decl,0
	nop
	ld [%l0+8],%o0
	ld [%o0+12],%o1
	sethi %hi(16384),%o2
	or %o1,%o2,%o1
	st %o1,[%o0+12]
L55:
	ld [%l0+20],%o0
	cmp %o0,0
	be L57
	nop
	ld [%l0+20],%o0
	st %o0,[%fp-20]
L58:
	ld [%fp-20],%o0
	cmp %o0,0
	be L59
	nop
	ld [%fp-20],%o0
	ld [%o0+12],%o1
	sethi %hi(16384),%o2
	and %o1,%o2,%o0
	cmp %o0,0
	be L61
	nop
	ld [%fp-20],%o0
	ld [%o0+20],%o1
	cmp %o1,0
	be L61
	nop
	ld [%fp-20],%o0
	add %l0,4,%o1
	ld [%o0+20],%o0
	call _fixup_cleanups,0
	nop
L61:
L60:
	ld [%fp-20],%o0
	ld [%o0+4],%o1
	st %o1,[%fp-20]
	b L58
	nop
L59:
L57:
	ld [%l0+16],%o0
	cmp %o0,0
	be L62
	nop
	sethi %hi(_stack_pointer_rtx),%o1
	ld [%o1+%lo(_stack_pointer_rtx)],%o0
	ld [%l0+16],%o1
	call _gen_move_insn,0
	nop
	mov %o0,%o1
	mov %o1,%o0
	ld [%l0+4],%o1
	call _emit_insn_after,0
	nop
L62:
	st %g0,[%l0+4]
	b L63
	nop
L54:
	ld [%fp+68],%o0
	cmp %o0,0
	be L64
	nop
	ld [%l0+20],%o0
	st %o0,[%fp-20]
L65:
	ld [%fp-20],%o0
	cmp %o0,0
	be L66
	nop
	ld [%fp-20],%o0
	ld [%fp+68],%o1
	ld [%o0+4],%o0
	ld [%o1+32],%o1
	cmp %o0,%o1
	bne L68
	nop
	ld [%fp-20],%o0
	ld [%o0+12],%o1
	sethi %hi(16384),%o2
	or %o1,%o2,%o1
	st %o1,[%o0+12]
L68:
L67:
	ld [%fp-20],%o0
	ld [%o0+4],%o1
	st %o1,[%fp-20]
	b L65
	nop
L66:
	ld [%fp+72],%o0
	cmp %o0,0
	be L69
	nop
	ld [%fp+72],%o0
	st %o0,[%l0+16]
L69:
L64:
L63:
L53:
L50:
	mov %l0,%l1
	ld [%l0],%l0
	b L48
	nop
L49:
L47:
	ret
	restore
	.align 4
	.global _expand_asm
	.proc	020
_expand_asm:
	!#PROLOGUE# 0
	save %sp,-112,%sp
	!#PROLOGUE# 1
	st %i0,[%fp+68]
	ld [%fp+68],%o2
	mov 21,%o0
	mov 0,%o1
	ld [%o2+24],%o2
	call _gen_rtx,0
	nop
	mov %o0,%o1
	mov %o1,%o0
	call _emit_insn,0
	nop
	sethi %hi(_last_expr_type),%o0
	st %g0,[%o0+%lo(_last_expr_type)]
L70:
	ret
	restore
