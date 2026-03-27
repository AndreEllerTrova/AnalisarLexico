.data
    .align 3
RES_ARRAY: .space 800      @ Memória para 100 resultados double
RES_COUNT: .word 0         @ Contador de resultados
MEM_VAR:   .double 0.0     @ Espaço real na RAM para a memória (MEM/STO)
CONST_1:   .double 1.0     
CONST_0:   .double 0.0     
num_0: .double 10.0
num_1: .double 5.0
num_2: .double 8.0
num_3: .double 2.0
num_4: .double 0.0
num_6: .double 1.0
num_8: .double 2.0
num_10: .double 2.0
num_11: .double 3.0
num_13: .double 2.0
num_14: .double 4.0
num_16: .double 5.0
num_17: .double 5.0
num_19: .double 4.0
num_20: .double 6.0
num_22: .double 3.0
num_23: .double 7.0
num_25: .double 10.0
num_26: .double 8.0
num_28: .double 3.0

.text
.global _start
_start:
    LDR fp, =0xFFFFFFFF

    @ --- PROCESSANDO LINHA 2 ---
    LDR r0, =num_0
    VLDR d0, [r0]
    VPUSH {d0}
    LDR r0, =num_1
    VLDR d0, [r0]
    VPUSH {d0}
    VPOP {d1}
    VPOP {d0}
    VADD.F64 d2, d0, d1
    VPUSH {d2}
    @ Salva o resultado no histórico
    VPOP {d0}
    LDR r0, =RES_COUNT
    LDR r1, [r0]
    LDR r2, =RES_ARRAY
    ADD r3, r2, r1, LSL #3
    VSTR d0, [r3]
    ADD r1, r1, #1
    STR r1, [r0]

    @ --- PROCESSANDO LINHA 5 ---
    LDR r0, =num_2
    VLDR d0, [r0]
    VPUSH {d0}
    LDR r0, =num_3
    VLDR d0, [r0]
    VPUSH {d0}
    VPOP {d1}
    VPOP {d0}
    VMUL.F64 d2, d0, d1
    VPUSH {d2}
    @ Salva o resultado no histórico
    VPOP {d0}
    LDR r0, =RES_COUNT
    LDR r1, [r0]
    LDR r2, =RES_ARRAY
    ADD r3, r2, r1, LSL #3
    VSTR d0, [r3]
    ADD r1, r1, #1
    STR r1, [r0]

    @ --- PROCESSANDO LINHA 8 ---
    LDR r0, =num_4
    VLDR d0, [r0]
    VPUSH {d0}
    VPOP {d0}            
    VCVT.S32.F64 s0, d0  
    VMOV r1, s0          
    LDR r0, =RES_COUNT
    LDR r2, [r0]
    CMP r1, r2
    BGE _out_of_bounds_5
    CMP r1, #0
    BLT _out_of_bounds_5
    LDR r0, =RES_ARRAY
    LSL r1, r1, #3       
    ADD r0, r0, r1
    VLDR d2, [r0]
    B _push_res_5
_out_of_bounds_5:
    LDR r0, =CONST_0     
    VLDR d2, [r0]
_push_res_5:
    VPUSH {d2}           
    LDR r0, =num_6
    VLDR d0, [r0]
    VPUSH {d0}
    VPOP {d0}            
    VCVT.S32.F64 s0, d0  
    VMOV r1, s0          
    LDR r0, =RES_COUNT
    LDR r2, [r0]
    CMP r1, r2
    BGE _out_of_bounds_7
    CMP r1, #0
    BLT _out_of_bounds_7
    LDR r0, =RES_ARRAY
    LSL r1, r1, #3       
    ADD r0, r0, r1
    VLDR d2, [r0]
    B _push_res_7
_out_of_bounds_7:
    LDR r0, =CONST_0     
    VLDR d2, [r0]
_push_res_7:
    VPUSH {d2}           
    VPOP {d1}
    VPOP {d0}
    VADD.F64 d2, d0, d1
    VPUSH {d2}
    @ Salva o resultado no histórico
    VPOP {d0}
    LDR r0, =RES_COUNT
    LDR r1, [r0]
    LDR r2, =RES_ARRAY
    ADD r3, r2, r1, LSL #3
    VSTR d0, [r3]
    ADD r1, r1, #1
    STR r1, [r0]

    @ --- PROCESSANDO LINHA 11 ---
    LDR r0, =num_8
    VLDR d0, [r0]
    VPUSH {d0}
    VPOP {d0}            
    VCVT.S32.F64 s0, d0  
    VMOV r1, s0          
    LDR r0, =RES_COUNT
    LDR r2, [r0]
    CMP r1, r2
    BGE _out_of_bounds_9
    CMP r1, #0
    BLT _out_of_bounds_9
    LDR r0, =RES_ARRAY
    LSL r1, r1, #3       
    ADD r0, r0, r1
    VLDR d2, [r0]
    B _push_res_9
_out_of_bounds_9:
    LDR r0, =CONST_0     
    VLDR d2, [r0]
_push_res_9:
    VPUSH {d2}           
    LDR r0, =num_10
    VLDR d0, [r0]
    VPUSH {d0}
    VPOP {d1}
    VPOP {d0}
    VMUL.F64 d2, d0, d1
    VPUSH {d2}
    @ Salva o resultado no histórico
    VPOP {d0}
    LDR r0, =RES_COUNT
    LDR r1, [r0]
    LDR r2, =RES_ARRAY
    ADD r3, r2, r1, LSL #3
    VSTR d0, [r3]
    ADD r1, r1, #1
    STR r1, [r0]

    @ --- PROCESSANDO LINHA 14 ---
    LDR r0, =num_11
    VLDR d0, [r0]
    VPUSH {d0}
    VPOP {d0}            
    VCVT.S32.F64 s0, d0  
    VMOV r1, s0          
    LDR r0, =RES_COUNT
    LDR r2, [r0]
    CMP r1, r2
    BGE _out_of_bounds_12
    CMP r1, #0
    BLT _out_of_bounds_12
    LDR r0, =RES_ARRAY
    LSL r1, r1, #3       
    ADD r0, r0, r1
    VLDR d2, [r0]
    B _push_res_12
_out_of_bounds_12:
    LDR r0, =CONST_0     
    VLDR d2, [r0]
_push_res_12:
    VPUSH {d2}           
    LDR r0, =num_13
    VLDR d0, [r0]
    VPUSH {d0}
    VPOP {d1}
    VPOP {d0}
    VDIV.F64 d2, d0, d1
    VPUSH {d2}
    @ Salva o resultado no histórico
    VPOP {d0}
    LDR r0, =RES_COUNT
    LDR r1, [r0]
    LDR r2, =RES_ARRAY
    ADD r3, r2, r1, LSL #3
    VSTR d0, [r3]
    ADD r1, r1, #1
    STR r1, [r0]

    @ --- PROCESSANDO LINHA 17 ---
    LDR r0, =num_14
    VLDR d0, [r0]
    VPUSH {d0}
    VPOP {d0}            
    VCVT.S32.F64 s0, d0  
    VMOV r1, s0          
    LDR r0, =RES_COUNT
    LDR r2, [r0]
    CMP r1, r2
    BGE _out_of_bounds_15
    CMP r1, #0
    BLT _out_of_bounds_15
    LDR r0, =RES_ARRAY
    LSL r1, r1, #3       
    ADD r0, r0, r1
    VLDR d2, [r0]
    B _push_res_15
_out_of_bounds_15:
    LDR r0, =CONST_0     
    VLDR d2, [r0]
_push_res_15:
    VPUSH {d2}           
    LDR r0, =num_16
    VLDR d0, [r0]
    VPUSH {d0}
    VPOP {d1}
    VPOP {d0}
    VSUB.F64 d2, d0, d1
    VPUSH {d2}
    @ Salva o resultado no histórico
    VPOP {d0}
    LDR r0, =RES_COUNT
    LDR r1, [r0]
    LDR r2, =RES_ARRAY
    ADD r3, r2, r1, LSL #3
    VSTR d0, [r3]
    ADD r1, r1, #1
    STR r1, [r0]

    @ --- PROCESSANDO LINHA 20 ---
    LDR r0, =num_17
    VLDR d0, [r0]
    VPUSH {d0}
    VPOP {d0}            
    VCVT.S32.F64 s0, d0  
    VMOV r1, s0          
    LDR r0, =RES_COUNT
    LDR r2, [r0]
    CMP r1, r2
    BGE _out_of_bounds_18
    CMP r1, #0
    BLT _out_of_bounds_18
    LDR r0, =RES_ARRAY
    LSL r1, r1, #3       
    ADD r0, r0, r1
    VLDR d2, [r0]
    B _push_res_18
_out_of_bounds_18:
    LDR r0, =CONST_0     
    VLDR d2, [r0]
_push_res_18:
    VPUSH {d2}           
    LDR r0, =num_19
    VLDR d0, [r0]
    VPUSH {d0}
    VPOP {d1}
    VPOP {d0}
    VDIV.F64 d2, d0, d1
    VRINTM.F64 d2, d2
    VMUL.F64 d2, d2, d1
    VSUB.F64 d2, d0, d2
    VPUSH {d2}
    @ Salva o resultado no histórico
    VPOP {d0}
    LDR r0, =RES_COUNT
    LDR r1, [r0]
    LDR r2, =RES_ARRAY
    ADD r3, r2, r1, LSL #3
    VSTR d0, [r3]
    ADD r1, r1, #1
    STR r1, [r0]

    @ --- PROCESSANDO LINHA 23 ---
    LDR r0, =num_20
    VLDR d0, [r0]
    VPUSH {d0}
    VPOP {d0}            
    VCVT.S32.F64 s0, d0  
    VMOV r1, s0          
    LDR r0, =RES_COUNT
    LDR r2, [r0]
    CMP r1, r2
    BGE _out_of_bounds_21
    CMP r1, #0
    BLT _out_of_bounds_21
    LDR r0, =RES_ARRAY
    LSL r1, r1, #3       
    ADD r0, r0, r1
    VLDR d2, [r0]
    B _push_res_21
_out_of_bounds_21:
    LDR r0, =CONST_0     
    VLDR d2, [r0]
_push_res_21:
    VPUSH {d2}           
    LDR r0, =num_22
    VLDR d0, [r0]
    VPUSH {d0}
    VPOP {d1}
    VPOP {d0}
    BL _pow_int
    VPUSH {d2}
    @ Salva o resultado no histórico
    VPOP {d0}
    LDR r0, =RES_COUNT
    LDR r1, [r0]
    LDR r2, =RES_ARRAY
    ADD r3, r2, r1, LSL #3
    VSTR d0, [r3]
    ADD r1, r1, #1
    STR r1, [r0]

    @ --- PROCESSANDO LINHA 26 ---
    LDR r0, =num_23
    VLDR d0, [r0]
    VPUSH {d0}
    VPOP {d0}            
    VCVT.S32.F64 s0, d0  
    VMOV r1, s0          
    LDR r0, =RES_COUNT
    LDR r2, [r0]
    CMP r1, r2
    BGE _out_of_bounds_24
    CMP r1, #0
    BLT _out_of_bounds_24
    LDR r0, =RES_ARRAY
    LSL r1, r1, #3       
    ADD r0, r0, r1
    VLDR d2, [r0]
    B _push_res_24
_out_of_bounds_24:
    LDR r0, =CONST_0     
    VLDR d2, [r0]
_push_res_24:
    VPUSH {d2}           
    LDR r0, =num_25
    VLDR d0, [r0]
    VPUSH {d0}
    VPOP {d1}
    VPOP {d0}
    VADD.F64 d2, d0, d1
    VPUSH {d2}
    @ Salva o resultado no histórico
    VPOP {d0}
    LDR r0, =RES_COUNT
    LDR r1, [r0]
    LDR r2, =RES_ARRAY
    ADD r3, r2, r1, LSL #3
    VSTR d0, [r3]
    ADD r1, r1, #1
    STR r1, [r0]

    @ --- PROCESSANDO LINHA 29 ---
    LDR r0, =num_26
    VLDR d0, [r0]
    VPUSH {d0}
    VPOP {d0}            
    VCVT.S32.F64 s0, d0  
    VMOV r1, s0          
    LDR r0, =RES_COUNT
    LDR r2, [r0]
    CMP r1, r2
    BGE _out_of_bounds_27
    CMP r1, #0
    BLT _out_of_bounds_27
    LDR r0, =RES_ARRAY
    LSL r1, r1, #3       
    ADD r0, r0, r1
    VLDR d2, [r0]
    B _push_res_27
_out_of_bounds_27:
    LDR r0, =CONST_0     
    VLDR d2, [r0]
_push_res_27:
    VPUSH {d2}           
    LDR r0, =num_28
    VLDR d0, [r0]
    VPUSH {d0}
    VPOP {d1}
    VPOP {d0}
    VDIV.F64 d2, d0, d1
    VRINTM.F64 d2, d2
    VPUSH {d2}
    @ Salva o resultado no histórico
    VPOP {d0}
    LDR r0, =RES_COUNT
    LDR r1, [r0]
    LDR r2, =RES_ARRAY
    ADD r3, r2, r1, LSL #3
    VSTR d0, [r3]
    ADD r1, r1, #1
    STR r1, [r0]
    @ Fim
    MOV r7, #1
    SVC 0

    @ --- SUBROTINA DE POTENCIA NATIVA ---
_pow_int:
    VCVT.S32.F64 s2, d1
    VMOV r2, s2
    LDR r3, =CONST_1
    VLDR d2, [r3]
    CMP r2, #0
    BEQ _pow_end
    MOV r3, r2
    CMP r2, #0
    RSBLT r2, r2, #0
_pow_loop:
    VMUL.F64 d2, d2, d0
    SUBS r2, r2, #1
    BGT _pow_loop
    CMP r3, #0
    BGE _pow_end
    LDR r3, =CONST_1
    VLDR d3, [r3]
    VDIV.F64 d2, d3, d2
_pow_end:
    BX lr