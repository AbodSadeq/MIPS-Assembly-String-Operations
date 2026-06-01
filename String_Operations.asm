.data

   myname: .asciiz "Abdelrahman Abdelmajid Sadeq   13 "
   text : .asciiz "Free Palestine"
   main_Task : .asciiz "Task 1 : Display the ASCII values of string characters: \n"
   second_Task: .asciiz "\nTask 2 : Print 1st char from each name part of full name: \n"
   colon : .asciiz " : "
   endl:.asciiz "\n"
.text
   
  la $t0 , text
  li $t2 , 32 
    
    la $a0 , main_Task   	    # print first banner
    li $v0 , 4
    syscall
      
    start_Loop:                    #start loop
      lb $t1 , 0($t0)
         
      beq $t1 , $zero ,stop_Loop   #check if char == "\0"   
       
      move $a0 , $t1		    #print value of char with index $t1
      li $v0 , 1
      syscall 
      
      la $a0 , colon	   	    #print space
      li $v0 , 4
      syscall

      addi $t0 , $t0 , 1	    #increment and jump  
      
      j start_Loop
      

    stop_Loop:    		    #stop loop          
      la $a0 , endl	   	    #endl
      li $v0 , 4
      syscall
      
     ########################################
      
    la $a0 , second_Task 	  #print Second Banner
    li $v0 , 4
    syscall    

   la $t0 ,myname
   la $t1 ,endl
     
     lb $a0 ,0($t0)      	   # A 1st name
     li $v0 , 11
     syscall  
     
     la $a0 , colon		   # " : " 
     li $v0 ,4
     syscall 
      
      lb $a0 , 0($t0)		  # A(int) 1st name
      li $v0 ,1
      syscall
  
      move $a0 , $t1 		  #endl
      li $v0, 4
      syscall
        
      lb $a0 ,12($t0) 		  # A 2ed name
      li $v0 , 11
      syscall 
  
      la $a0 , colon      	 # " : " 
      li $v0 ,4
      syscall  

      lb $a0 , 12($t0)           # A(int) 2ed name
      li $v0 ,1
      syscall  

      move $a0 , $t1      	  # endl
      li $v0, 4
      syscall  

      lb $a0 ,23($t0)            # S last name
      li $v0 , 11
      syscall   

      la $a0 , colon      		  # " : " 
      li $v0 ,4
      syscall   

      lb $a0 , 23($t0)      	  # S(int) last name
      li $v0 ,1
      syscall  

      move $a0 , $t1     	  #endl
      li $v0, 4
      syscall    
      
      li $v0 , 10
     syscall