#################################################################################################
###  Região de Dados
################################################################################################
## LUCAS GOETTERT LOPES ##
.data
matricula: .word 23102500
dig_verif: .word 8
size: .word 49
encrypted: .word 0x67, 0x6b, 0x75, 0x68, 0x79, 0x71, 0x67, 0x6b, 0x75, 0x71, 0x6c, 0x79, 0x74, 0x71, 0x76, 0x65, 0x69, 0x69, 0x75, 0x6a, 0x71, 0x65, 0x66, 0x68, 0x75, 0x6c, 0x79, 0x69, 0x79, 0x6c, 0x75, 0x62, 0x67, 0x6b, 0x71, 0x64, 0x6a, 0x65, 0x6b, 0x63, 0x71, 0x66, 0x65, 0x68, 0x6a, 0x71, 0x64, 0x65, 0x6a

#################################################################################################
###  Região do Código em Text
################################################################################################

.text .globl main

main: 
      la $t3 matricula   #$t0 = &matricula (Endereço da matricula)
      lw $t3 0($t3)   #$t0 = *t0
      la $t4,dig_verif   #$t1 = &dig_verif (Endereço do Digito)
      lw $t4,0($t4)      #$t1 = *$t1
      addi $t5,$zero,26 #$t2 = 0 + 26
      addi $t4, $t4, 1 #$t1 = $t1 + 1
      
      xor $a0, $a0, $a0 #Zera $a0
      xor $a1, $a1, $a1 #Zera $a1
      
      add $a1,$a1,$t3 #Dividendo = $t0
      add $a0,$a0,$t4 #Divisor = $t1
      jal division   #Division($a1 / $a0)
      
      add $t3, $zero, $v1 # $t3 = Divisão($t3 / $t4)
      
      add $a0, $zero, $t5 
      add $a1, $zero, $t3
      
      jal division
      
      add $t3, $zero, $v0  #$t3 = $t3 modulo 26
      
    
decrypt:
      #----------------------------
      #Apartir daqui, é o processo de decrypt
      la $t4, encrypted
      
      la $t6, size    # $t6 = &size (Endereço do size)
      lw $t6, 0($t6)  # $t6 = *$t6
      
      addi $t0, $zero, 97 # $t0 = 'a'

loop:
     beq $t6, $zero, end # "While (size != 0) roda
     lw $t1, 0($t4)     # $t1 = *$t6
     sub $t1, $t1, $t3  # $t1 = $t1 - $t3 (Deslocamento)
     beq $t1, $t0, loop2
     ble $t1, $t0, adicionaA
     
loop2:
     sw $t1, 0($t4)    # $t4 = $t1
     addi $t4, $t4, 4 # $t4 = $t4 + 4
     addi $t6, $t6, -1 # size = size - 1
     j loop            # Repete loop
    
adicionaA:
	add $t1, $t1, $t5 # $t1 = $t1 + 26
	j loop2
	
#################################################################################################
###  Divisão serial  $a1/ $a0 -->   $v0--> resto    $v1 --> divisão
################################################################################################
division:
          lui   $t0, 0x8000       # máscara para isolar bit mais significativo
          li    $t1, 32           # contador de iterações

          xor   $v0, $v0, $v0     # registrador P($v0)-A($v1) com  0 e o dividendo ($a1)
          add   $v1, $a1, $0

dloop:    and   $t2, $v1, $t0     # isola em t2 o bit mais significativo do registador 'A' ($v1)
          sll   $v0, $v0, 1       # desloca para a esquerda o registrado P-A
          sll   $v1, $v1, 1 

          beq   $t2, $0, di1    
          ori   $v0, $v0, 1       # coloca 1 no bit menos significativo do registador 'P'($v0)

di1:      sub   $t2, $v0, $a0     # subtrai 'P'($v0) do divisor ($a0)
          blt   $t2, $0, di2
          add   $v0, $t2, $0      # se a subtração deu positiva, 'P'($v0) recebe o valor da subtração
          ori   $v1, $v1, 1       # e 'A'($v1) recebe 1 no bit menos significativo

di2:      addi  $t1, $t1, -1      # decrementa o número de iterações 
          bne   $t1, $0, dloop 
          
          jr    $ra  
################################################################################################
          
end: j end
