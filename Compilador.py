import sys

# ==========================================
# 1. ANALISADOR LÉXICO (DFA / AFD PURO)
# ==========================================
class LexerDFA:
    def __init__(self):
        self.tokens = []
        self.buffer = ""
        self.state = self.state_initial

    def state_initial(self, char):
        if char.isspace():
            return self.state_initial
        elif char.isdigit():
            self.buffer += char
            return self.state_integer
        elif char.isalpha():
            self.buffer += char
            return self.state_word
        # PARÊNTESES REMOVIDOS PARA GARANTIR RPN PURA
        elif char in "+-*%^":
            self.tokens.append(('OP', char))
            return self.state_initial
        elif char == '/':
            return self.state_slash
        raise ValueError(f"Erro Léxico: Caractere não reconhecido ou inválido (ex: parênteses): '{char}'")

    def state_slash(self, char):
        if char == '/':
            self.tokens.append(('OP', '//'))
            return self.state_initial
        else:
            self.tokens.append(('OP', '/'))
            return self.state_initial(char)

    def state_integer(self, char):
        if char.isdigit():
            self.buffer += char
            return self.state_integer
        elif char == '.':
            self.buffer += char
            return self.state_decimal
        else:
            self.tokens.append(('NUM', float(self.buffer)))
            self.buffer = ""
            return self.state_initial(char)

    def state_decimal(self, char):
        if char.isdigit():
            self.buffer += char
            return self.state_decimal
        else:
            self.tokens.append(('NUM', float(self.buffer)))
            self.buffer = ""
            return self.state_initial(char)

    def state_word(self, char):
        if char.isalpha():
            self.buffer += char
            return self.state_word
        else:
            word = self.buffer.upper()
            # ADICIONADO 'STO' PARA GRAVAÇÃO NA MEMÓRIA
            if word in ["RES", "MEM", "STO"]:
                self.tokens.append((word, word))
            else:
                raise ValueError(f"Erro Léxico: Palavra reservada inválida: '{word}'")
            self.buffer = ""
            return self.state_initial(char)

    def tokenize(self, text):
        self.tokens = []
        self.buffer = ""
        self.state = self.state_initial
        for char in text:
            self.state = self.state(char)
        self.state(' ') # Descarrega o buffer final
        return self.tokens

# ==========================================
# 2. GERADOR DE ASSEMBLY (ARMv7 64-bit IEEE 754)
# ==========================================
class ARMv7Generator:
    def __init__(self):
        self.data_section = [
            ".data",
            "    .align 3",
            "RES_ARRAY: .space 800      @ Memória para 100 resultados double",
            "RES_COUNT: .word 0         @ Contador de resultados",
            "MEM_VAR:   .double 0.0     @ Espaço real na RAM para a memória (MEM/STO)",
            "CONST_1:   .double 1.0     ",
            "CONST_0:   .double 0.0     "
        ]
        self.text_section = [
            ".text",
            ".global _start",
            "_start:",
            "    LDR fp, =0xFFFFFFFF"
        ]
        self.double_count = 0

    def generate_expression(self, tokens, line_num):
        stack_depth = 0
        self.text_section.append(f"\n    @ --- PROCESSANDO LINHA {line_num} ---")

        for token_type, value in tokens:
            if token_type == 'NUM':
                label = f"num_{self.double_count}"
                self.data_section.append(f"{label}: .double {value}")
                self.double_count += 1
                self.text_section.extend([
                    f"    LDR r0, ={label}",
                    f"    VLDR d0, [r0]",
                    f"    VPUSH {{d0}}"
                ])
                stack_depth += 1 

            elif token_type == 'MEM':
                # APENAS LÊ DA MEMÓRIA
                self.text_section.extend([
                    "    LDR r0, =MEM_VAR",
                    "    VLDR d0, [r0]",
                    "    VPUSH {d0}"
                ])
                stack_depth += 1

            elif token_type == 'STO':
                # VALIDAÇÃO: Exige valor na pilha para gravar
                if stack_depth < 1:
                    raise SyntaxError(f"Erro Semântico (Linha {line_num}): O operador 'STO' exige um valor na pilha para salvar.")
                self.text_section.extend([
                    "    VPOP {d0}            @ Pega o valor topo da pilha",
                    "    LDR r0, =MEM_VAR     @ Carrega endereço da RAM",
                    "    VSTR d0, [r0]        @ Salva o valor definitivamente",
                    "    VPUSH {d0}           @ Retorna uma cópia para a pilha para manter consistência"
                ])
                # stack_depth permanece igual: -1 pelo POP, +1 pelo PUSH.

            elif token_type == 'RES':
                if stack_depth < 1:
                    raise SyntaxError(f"Erro Semântico (Linha {line_num}): 'RES' exige índice N na pilha.")
                
                self.text_section.extend([
                    "    VPOP {d0}            ",
                    "    VCVT.S32.F64 s0, d0  ",
                    "    VMOV r1, s0          ",
                    "    LDR r0, =RES_COUNT",
                    "    LDR r2, [r0]",
                    "    CMP r1, r2",
                    "    BGE _out_of_bounds_{0}".format(self.double_count),
                    "    CMP r1, #0",
                    "    BLT _out_of_bounds_{0}".format(self.double_count),
                    "    LDR r0, =RES_ARRAY",
                    "    LSL r1, r1, #3       ",
                    "    ADD r0, r0, r1",
                    "    VLDR d2, [r0]",
                    "    B _push_res_{0}".format(self.double_count),
                    f"_out_of_bounds_{self.double_count}:",
                    "    LDR r0, =CONST_0     ",
                    "    VLDR d2, [r0]",
                    f"_push_res_{self.double_count}:",
                    "    VPUSH {d2}           "
                ])
                self.double_count += 1

            elif token_type == 'OP':
                if stack_depth < 2:
                    raise SyntaxError(f"Erro Semântico (Linha {line_num}): Faltam operandos para '{value}'.")
                
                stack_depth -= 1
                self.text_section.extend([
                    f"    VPOP {{d1}}",
                    f"    VPOP {{d0}}"
                ])
                
                if value == '+':   self.text_section.append("    VADD.F64 d2, d0, d1")
                elif value == '-': self.text_section.append("    VSUB.F64 d2, d0, d1")
                elif value == '*': self.text_section.append("    VMUL.F64 d2, d0, d1")
                elif value == '/': self.text_section.append("    VDIV.F64 d2, d0, d1")
                elif value == '//':
                    self.text_section.extend([
                        "    VDIV.F64 d2, d0, d1",
                        "    VRINTM.F64 d2, d2"
                    ])
                elif value == '%':
                    self.text_section.extend([
                        "    VDIV.F64 d2, d0, d1",
                        "    VRINTM.F64 d2, d2",
                        "    VMUL.F64 d2, d2, d1",
                        "    VSUB.F64 d2, d0, d2"
                    ])
                elif value == '^':
                    self.text_section.append("    BL _pow_int")
                    
                self.text_section.append("    VPUSH {d2}")

        if stack_depth != 1:
            raise SyntaxError(f"Erro Semântico (Linha {line_num}): Expressão inválida. Pilha não convergiu para 1 resultado.")

        self.text_section.extend([
            "    @ Salva o resultado no histórico",
            "    VPOP {d0}",
            "    LDR r0, =RES_COUNT",
            "    LDR r1, [r0]",
            "    LDR r2, =RES_ARRAY",
            "    ADD r3, r2, r1, LSL #3",
            "    VSTR d0, [r3]",
            "    ADD r1, r1, #1",
            "    STR r1, [r0]"
        ])

    def generate_footer(self):
        self.text_section.extend([
            "    @ Fim",
            "    MOV r7, #1",
            "    SVC 0",
            "",
            "    @ --- SUBROTINA DE POTENCIA NATIVA ---",
            "_pow_int:",
            "    VCVT.S32.F64 s2, d1",
            "    VMOV r2, s2",
            "    LDR r3, =CONST_1",
            "    VLDR d2, [r3]",
            "    CMP r2, #0",
            "    BEQ _pow_end",
            "    MOV r3, r2",
            "    CMP r2, #0",
            "    RSBLT r2, r2, #0",
            "_pow_loop:",
            "    VMUL.F64 d2, d2, d0",
            "    SUBS r2, r2, #1",
            "    BGT _pow_loop",
            "    CMP r3, #0",
            "    BGE _pow_end",
            "    LDR r3, =CONST_1",
            "    VLDR d3, [r3]",
            "    VDIV.F64 d2, d3, d2",
            "_pow_end:",
            "    BX lr"
        ])
        return "\n".join(self.data_section) + "\n\n" + "\n".join(self.text_section)

# ==========================================
# 3. ROTINA PRINCIPAL
# ==========================================
def main():
    if len(sys.argv) < 2:
        print("Uso: python compilador.py <arquivo.txt>")
        sys.exit(1)

    arquivo_entrada = sys.argv[1]

    try:
        with open(arquivo_entrada, 'r') as file:
            linhas = file.readlines()
            
        print("--- COMPILANDO ---")
        lexer = LexerDFA()
        generator = ARMv7Generator()
        
        for num, linha in enumerate(linhas, 1):
            linha = linha.strip()
            # Tratamento de linhas em branco ou comentários
            if not linha or linha.startswith('#'): continue
            
            # Controle extra: Evitar estouro de memória no histórico (Limite 100)
            if generator.double_count >= 100:
                raise MemoryError("Limite do Histórico RES atingido (Max: 100).")

            tokens = lexer.tokenize(linha)
            generator.generate_expression(tokens, num)
            print(f"Linha {num} OK: {tokens}")
            
        assembly_code = generator.generate_footer()
        arquivo_saida = arquivo_entrada.replace('.txt', '.s')
        
        with open(arquivo_saida, 'w') as out_file:
            out_file.write(assembly_code)
            
        print(f"\n[SUCESSO] Código assembly gerado em: {arquivo_saida}")

    except SyntaxError as e:
        print(f"\n[FALHA SEMÂNTICA] {e}")
    except ValueError as e:
        print(f"\n[FALHA LÉXICA] {e}")
    except Exception as e:
        print(f"\n[ERRO CRÍTICO] {e}")

if __name__ == "__main__":
    main()