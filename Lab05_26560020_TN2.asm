# Name: Nguyen Minh Hoang
# Student ID: 26560020
# Purpose: Decode a 32-bit MIPS machine code instruction into its binary fields (op, rs, rt, rd, funct, and signed imm).
.data
code:   .word 0x8E09FFFC
mOp:    .asciiz "op    = "
mRs:    .asciiz "rs    = "
mRt:    .asciiz "rt    = "
mRd:    .asciiz "rd    = "
mFun:   .asciiz "funct = "
mImm:   .asciiz "imm   = "
nl:     .asciiz "\n"
        .text
        .globl main
main:
        la   $t0, code
        lw   $s0, 0($t0)

        srl  $a1, $s0, 26
        la   $a0, mOp
        jal  show

        srl  $a1, $s0, 21
        andi $a1, $a1, 31
        la   $a0, mRs
        jal  show

        srl  $a1, $s0, 16
        andi $a1, $a1, 31
        la   $a0, mRt
        jal  show

        srl  $a1, $s0, 11
        andi $a1, $a1, 31
        la   $a0, mRd
        jal  show

        andi $a1, $s0, 63
        la   $a0, mFun
        jal  show

        sll  $a1, $s0, 16
        sra  $a1, $a1, 16
        la   $a0, mImm
        jal  show

        li   $v0, 10
        syscall

show:
        li   $v0, 4
        syscall
        move $a0, $a1
        li   $v0, 1
        syscall
        la   $a0, nl
        li   $v0, 4
        syscall
        jr   $ra
