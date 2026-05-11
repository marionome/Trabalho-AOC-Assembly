.data
    msg1: .asciiz"\nInsira um valor: "
    msg2: .asciiz"\nO valor do termo inserido e: "
.text
main: 
    li $v0,4
    la $a0,msg1
    syscall
    li $v0,5
    syscall
    add $t0,$v0,0
    ble $t0,0,main
    
    li $t1,1
    li $t2,2
while:
    add $s0, $s0,1

    mul $s1, $t1,4 #X*4
    sub $s1, $s1, $t2 #X-Y
    add $s2, $s2,$s1 #H = H + X

    add $t1,$t1,2
    add $t2,$t2,2
    
    beq $s0, $t0, fim
    j while
fim:
    li $v0,4
    la $a0,msg2
    syscall
    li $v0,1
    add $a0,$s2,0
    syscall