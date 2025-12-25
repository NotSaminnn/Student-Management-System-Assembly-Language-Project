;Project Title: Student Management System (SLMS)
;Author: Modified from Bank Management System

.model small
.stack 100h
.data

    dmsg1 db '   _____ _      __  __ _____ $'                 
    dmsg2 db '  / ____| |    |  \/  |/ ____|$' 
    dmsg3 db ' | (___ | |    | \  / | (___  $'
    dmsg4 db '  \___ \| |    | |\/| |\___ \ $'
    dmsg5 db '  ____) | |____| |  | |____) |$' 
    dmsg6 db ' |_____/|______|_|  |_|_____/ $'

    op1mmsg1 db '   ______                    __$'      
    op1mmsg2 db '  / ____/_____ ___   ____ _ / /_ ___$' 
    op1mmsg3 db ' / /    / ___// _ \ / __ `// __// _ \$'
    op1mmsg4 db '/ /___ / /   /  __// /_/ // /_ /  __/$'
    op1mmsg5 db '\____//_/    \___/ \__,_/ \__/ \___/$'  

    op2mmsg1 db  '  ____         __          _  __$'     
    op2mmsg2 db '  / __ \ ___   / /_ ____ _ (_)/ /_____$'
    op2mmsg3 db ' / / / // _ \ / __// __ `// // // ___/$'
    op2mmsg4 db '/ /_/ //  __// /_ / /_/ // // /(__  )$' 
    op2mmsg5 db '/_____/ \___/ \__/ \__,_//_//_//____/$'

    op4mmsg1 db '    ____                             _  __ $'
    op4mmsg2 db '   / __ \ ___   ____   ____   _____ (_)/ /_$'
    op4mmsg3 db '  / / / // _ \ / __ \ / __ \ / ___// // __/$'
    op4mmsg4 db ' / /_/ //  __// /_/ // /_/ /(__  )/ // /_$'  
    op4mmsg5 db '/_____/ \___// .___/ \____//____//_/ \__/$'  
    op4mmsg6 db '            /_/$'                                                               

    op5mmsg1 db '    __  ___            __ _  ____$'      
    op5mmsg2 db '   /  |/  /____   ____/ /(_)/ __/__  __$'
    op5mmsg3 db '  / /|_/ // __ \ / __  // // /_ / / / /$'
    op5mmsg4 db ' / /  / // /_/ // /_/ // // __// /_/ /$' 
    op5mmsg5 db '/_/  /_/ \____/ \__,_//_//_/   \__, /$'  
    op5mmsg6 db '                              /____/$'

    op0mmsg1 db '   ____   __   __U _____ u$' 
    op0mmsg2 db 'U | __\")u \\ \\ / /\\| ___\"|/$' 
    op0mmsg3 db ' \\|  _ \\/  \\ V /  |  _|\"$'   
    op0mmsg4 db '  | |_) | U_|\"|_u | |___$'   
    op0mmsg5 db '  |____/    |_|   |_____|$'  
    op0mmsg6 db ' _|| \\\\_.-,//|(_  <<   >>$'  
    op0mmsg7 db '(__) (__)\") (__)(__) (__)$'   

    opmsg1 db '1. Create Student Account$'
    opmsg2 db '2. Print Student Details$'
    opmsg3 db '3. Pay Semester Fees $'
    opmsg4 db '4. Reset Account $'
    opmsg5 db '5. Modify Account Details$'
    opmsg6 db '6. Manage Grades$'
    opmsg7 db '7. Calculate CGPA$'
    opmsg8 db '8. Add Course$'
    opmsg8b db 'Press Enter To Return to Main Menu $'

    imsg db 'What Do You Want To Do ? : $'
    inputCode db ? 

    ;Student details  
    studentName db 100 dup('$')
    studentID db 100 dup('$')
    studentIDcount dw 0
    totalFees dw 0
    inputAmountOption db ?    

    ;Course grades
    gradeEMB10 db 0
    gradeBNG101 db 0
    gradeHUM101 db 0
    gradeENG103 db 0

    ; Course management
    maxCourses db 5
    courseCount db 0
    courseNames db 5 dup(30 dup('$')) ; 5 courses, 30 chars each
    courseCodes db 5 dup(10 dup('$')) ; 5 courses, 10 chars each
    addCourseMsg1 db 'Enter Course Name: $'
    addCourseMsg2 db 'Enter Course Code: $'
    addCourseMsg3 db 'Course added successfully!$'
    addCourseMsg4 db 'Maximum number of courses reached!$'
    courseListLabel db 'Course List:', 13, 10, '$'
    courseNoMsg db 'No courses added yet!$'

    ;Intermediate calculation variables
    totalGrades dw 0
    finalCGPA db 0

    ;Grade management messages
    gradeMsg1 db 'Enter GPA for EMB10 (1-4): $'
    gradeMsg2 db 'Enter GPA for BNG101 (1-4): $'
    gradeMsg3 db 'Enter GPA for HUM101 (1-4): $'
    gradeMsg4 db 'Enter GPA for ENG103 (1-4): $'
    gradeSuccess db 'Grades updated successfully!$'

    ;CGPA calculation messages
    cgpaMsg1 db 'Current CGPA: $'
    cgpaMsg2 db 'No grades entered yet!$'

    ;Option 1 (Create Account) Messages
    op1msg1 db '1. Enter Student Name: $'
    op1msg2 db '2. Enter Student ID: $'    
    op1msg3 db 'Successfully Created Student Account ! $'

    ;Option 2 <Print details> Messages
    op2msg1 db 'Student Name: $' 
    op2msg2 db 'Student ID: $'
    op2msg3 db 'No Student Account Currently Saved !$'   
    op2msg4 db 'Total Fees Paid: $'
    op2msg5 db 'No Fees Paid Yet $'
    op2msg6 db 'Current CGPA: $'
    op2msg7 db 'Course Grades:$'
    op2msg8 db 'EMB10: $'
    op2msg9 db 'BNG101: $'
    op2msg10 db 'HUM101: $'
    op2msg11 db 'ENG103: $'

    ;Option 3 <Fees> Messages
    op4msg1 db '1. Php 10000 (1st Semester)$'
    op4msg2 db '2. Php 20000 (2nd Semester)$'
    op4msg3 db '3. Php 30000 (3rd Semester)$'
    op4msg4 db '4. Php 40000 (4th Semester)$'
    op4msg5 db 'Enter Code: $'  
    op4msg6 db 'Invalid Payment Amount !$'

    ;Option 5 <Reset> Messages
    op5msg1 db 'Student Account Has been reset successfully$'

    ;Option 6 <Modify Account> Messages  
    op6msg0   db 'Student Details Successfully Changed !$'
    op6msg1_1 db '1. New Student Name ( old: $'
    op6msg1_2 db ' ) : $' 
    op6msg2_1 db '2. New Student ID ( old: $'
    op6msg2_2 db ' ) : $'

    ;ID Protection
    pinop_msg1 db 'Enter Student ID: $' 
    pinop_msg2 db 'Student Account NOT created ... $'

.code

; ========== UTILS ==========

proc etc
   etcin:
      mov ah,1
      int 21h
      cmp al,13
      je mainloop
      jmp etcin
   ret 
etc endp

checkAccountCreated proc
  cmp studentIDcount,0
  je accountNotCreated
  ret
  accountNotCreated:
    call clearScreen
    printString pinop_msg2
    call etc
checkAccountCreated endp

printNumber PROC                  
    mov cx,0 
    mov dx,0 
    label1: 
        cmp ax,0 
        je print1       
        mov bx,10         
        div bx                   
        push dx               
        inc cx               
        xor dx,dx 
        jmp label1
    print1: 
        cmp cx,0 
        je exitprint
        pop dx 
        add dx,48 
        mov ah,02h 
        int 21h 
        dec cx 
        jmp print1 
exitprint: 
ret 
printNumber ENDP

clearScreen proc near
    call newLine
    call newLine
    ret    
clearScreen endp
                                     
newLine proc near   
    mov ah,2
    mov dl,10
    int 21h
    mov dl,13
    int 21h    
    ret
newLine endp

macro printString str   
  mov ah,9
  lea dx,str
  int 21h
endm

getPinInput proc
  call clearScreen
  printString pinop_msg1
  mov si,offset studentID
  mov cx,studentIDcount
  getinput:
    mov ah,7
    int 21h
    cmp al,[si]
    mov dl,'*'
    mov ah,2
    int 21h
    jne mainloop
    inc si    
  loop getinput
  ret        
getPinInput endp

; ========== MENU SYSTEM ==========

DisplayMenu proc near   
    printString dmsg1
    call newLine
    printString dmsg2
    call newLine
    printString dmsg3
    call newLine     
    printString dmsg4
    call newLine
    printString dmsg5
    call newLine
    printString dmsg6
    call newLine     
    call newLine 
    printString opmsg1
    call newLine
    printString opmsg2
    call newLine
    printString opmsg3
    call newLine
    printString opmsg4
    call newLine
    printString opmsg5
    call newLine
    printString opmsg6
    call newLine
    printString opmsg7
    call newLine
    printString opmsg8
    call newLine
    ret        
DisplayMenu endp       

GetInputMenuSystem proc near 
    call newLine
    printString imsg
    mov ah,1
    int 21h
    mov inputCode,al
    ret        
GetInputMenuSystem endp 

; ========== OPTION 1: CREATE ACCOUNT ==========

proc etcop1
   call newLine
   printString opmsg8b
   etcop1in:
      mov ah,1
      int 21h
      cmp al,13
      je mainloop
      jmp etcop1in
etcop1 endp

op1 proc
    call clearScreen
    printString op1mmsg1
    call newLine
    printString op1mmsg2
    call newLine
    printString op1mmsg3
    call newLine
    printString op1mmsg4
    call newLine       
    printString op1mmsg5
    call newLine
    call newLine
    call newLine
    printString op1msg1
    mov si, offset studentName
    inputName: 
        mov ah, 1
        int 21h
        cmp al, 13
        je labelop1_1
        mov [si], al
        inc si
        jmp inputName
    labelop1_1:
        call newLine 
        printString op1msg2
        mov si, offset studentID
        mov studentIDcount, 0
    inputID: 
        mov ah, 1
        int 21h
        cmp al, 13
        je labelop1_2
        inc studentIDcount
        mov [si], al
        inc si
        jmp inputID
    labelop1_2:
        call newLine
        printString op1msg3
        call etcop1
        ret
op1 endp

; ========== OPTION 2: PRINT DETAILS ==========

proc etcop2
   call newLine
   printString opmsg8b
   etcop2in:
      mov ah,1
      int 21h
      cmp al,13
      je mainloop
      jmp etcop2in
   ret 
etcop2 endp 

op2 proc
    call checkAccountCreated
    call getPinInput
    call clearScreen
    printString op2mmsg1
    call newLine
    printString op2mmsg2
    call newLine
    printString op2mmsg3
    call newLine
    printString op2mmsg4
    call newLine       
    printString op2mmsg5
    call newLine
    call newLine
    call newLine
    printString op2msg1
    printString studentName  
    call newLine
    printString op2msg2
    printString studentID 
    call newLine   
    printString op2msg7
    call newLine
    printString op2msg8
    mov dl,gradeEMB10
    add dl,30h
    mov ah,2
    int 21h
    call newLine
    printString op2msg9
    mov dl,gradeBNG101
    add dl,30h
    mov ah,2
    int 21h
    call newLine
    printString op2msg10
    mov dl,gradeHUM101
    add dl,30h
    mov ah,2
    int 21h
    call newLine
    printString op2msg11
    mov dl,gradeENG103
    add dl,30h
    mov ah,2
    int 21h
    call newLine

    ; Display added courses (fixed, numbered, labeled)
    printString courseListLabel
    mov cl, courseCount
    cmp cl, 0
    je noCoursesToShow
    mov si, offset courseNames
    mov di, offset courseCodes
    mov bl, 1 ; course number

printCoursesLoop:
    cmp cl, 0
    je endPrintCourses

    ; Print course number
    mov ah, 2
    mov dl, bl
    add dl, '0'
    int 21h
    mov dl, '.'
    int 21h
    mov dl, ' '
    int 21h

    ; Print course name
    printString si
    mov dl, ' '
    int 21h
    mov dl, '('
    int 21h

    ; Print course code
    printString di
    mov dl, ')'
    int 21h

    ; Newline
    call newLine

    add si, 30
    add di, 10
    inc bl
    dec cl
    jmp printCoursesLoop

noCoursesToShow:
    printString courseNoMsg
    call newLine

endPrintCourses:

    printString op2msg6
    mov al,gradeEMB10
    add al,gradeBNG101
    add al,gradeHUM101
    add al,gradeENG103
    cmp al,0
    je noGradesDisplay
    xor ax,ax
    mov al,gradeEMB10
    add al,gradeBNG101
    add al,gradeHUM101
    add al,gradeENG103
    mov totalGrades,ax
    mov ax,totalGrades
    mov bl,4
    div bl
    mov finalCGPA,al
    mov dl,finalCGPA
    add dl,30h
    mov ah,2
    int 21h
    call newLine
    jmp continueDisplay
noGradesDisplay:
    printString cgpaMsg2
    call newLine
continueDisplay:
    printString op2msg4
    mov ax, totalFees
    cmp ax, 0
    je noMoneyError
    call printNumber 
    call newLine
    call etcop2    
    ret
noMoneyError:
    printString op2msg5
    call newLine
    call etcop2
    ret
op2 endp

; ========== OPTION 3: PAY FEES ==========

op3 proc
    call checkAccountCreated
    call getPinInput
    call clearScreen
    printString op4msg1
    call newLine
    printString op4msg2
    call newLine
    printString op4msg3
    call newLine
    printString op4msg4
    call newLine
    call newLine
    printString op4msg5
    mov ah,1
    int 21h
    mov inputAmountOption,al
    mov ax,totalFees
    cmp inputAmountOption,'1'
    je wcop1
    cmp inputAmountOption,'2'
    je wcop2 
    cmp inputAmountOption,'3'
    je wcop3
    cmp inputAmountOption,'4'
    je wcop4
    jmp mainloop
    wcop1:    
        add ax,10000
        jmp saveFees
    wcop2:
        add ax,20000
        jmp saveFees
    wcop3:
        add ax,30000
        jmp saveFees
    wcop4:
        add ax,40000
        jmp saveFees
    saveFees:
        mov totalFees,ax
        jmp mainloop
    ret  
op3 endp

; ========== OPTION 4: RESET ACCOUNT ==========

proc etcop5
   call newLine
   etcop5in:
      mov ah,1
      int 21h
      cmp al,13
      je mainloop
      jmp etcop5in
   ret 
etcop5 endp

op5 proc
    call checkAccountCreated
    call getPinInput
    call clearScreen
    mov si,offset studentName
    mov cx,30
    l1:
        mov [si],' '
        inc si
    loop l1
    mov cx,30
    mov si,offset studentID
    l2:
        mov [si],' '
        inc si
    loop l2  
    mov totalFees,0
    mov studentIDcount,0
    mov gradeEMB10,0
    mov gradeBNG101,0
    mov gradeHUM101,0
    mov gradeENG103,0
    mov courseCount,0
    printString op5msg1
    call etcop5   
    ret  
op5 endp

; ========== OPTION 5: MODIFY ACCOUNT ==========

proc etcop6
   call newLine
   etcop6in:
      mov ah,1
      int 21h
      cmp al,13
      je mainloop
      jmp etcop6in
   ret 
etcop6 endp

op6 proc
    call checkAccountCreated
    call getPinInput
    call clearScreen
    printString op5mmsg1
    call newLine
    printString op5mmsg2
    call newLine
    printString op5mmsg3
    call newLine
    printString op5mmsg4
    call newLine       
    printString op5mmsg5
    call newLine
    printString op5mmsg6
    call newLine
    call newLine
    call newLine
    printString op6msg1_1
    printString studentName
    printString op6msg1_2
    mov si,offset studentName
    inputName2: 
        mov ah,1
        int 21h
        cmp al,13
        je labelop6_1
        mov [si],al
        inc si
        jmp inputName2
    labelop6_1:
        call newLine
        printString op6msg2_1
        printString studentID
        printString op6msg2_2
        mov si,offset studentID
        mov studentIDcount,0
        inputID2: 
            mov ah,1
            int 21h
            cmp al,13
            je labelop6_2
            inc studentIDcount
            mov [si],al
            inc si
            jmp inputID2
    labelop6_2:
        call newLine
        call newLine
        printString op6msg0
        call etcop6
    ret  
op6 endp

; ========== OPTION 6: MANAGE GRADES ==========

proc etcop7
   call newLine
   etcop7in:
      mov ah,1
      int 21h
      cmp al,13
      je mainloop
      jmp etcop7in
   ret 
etcop7 endp

op7 proc
    call checkAccountCreated
    call getPinInput
    call clearScreen
    printString gradeMsg1
    mov ah,1
    int 21h
    sub al,30h
    mov gradeEMB10,al
    call newLine
    printString gradeMsg2
    mov ah,1
    int 21h
    sub al,30h
    mov gradeBNG101,al
    call newLine
    printString gradeMsg3
    mov ah,1
    int 21h
    sub al,30h
    mov gradeHUM101,al
    call newLine
    printString gradeMsg4
    mov ah,1
    int 21h
    sub al,30h
    mov gradeENG103,al
    call newLine
    xor ax,ax
    mov al,gradeEMB10
    add al,gradeBNG101
    add al,gradeHUM101
    add al,gradeENG103
    mov totalGrades,ax
    mov ax,totalGrades
    mov bl,4
    div bl
    mov finalCGPA,al
    printString gradeSuccess
    call newLine
    printString cgpaMsg1
    mov dl,finalCGPA
    add dl,30h
    mov ah,2
    int 21h
    call newLine
    call etcop7
    ret
op7 endp

; ========== OPTION 7: CALCULATE CGPA ==========

op8 proc
    call checkAccountCreated
    call getPinInput
    call clearScreen
    mov al,gradeEMB10
    add al,gradeBNG101
    add al,gradeHUM101
    add al,gradeENG103
    cmp al,0
    je noGrades
    xor ax,ax
    mov al,gradeEMB10
    add al,gradeBNG101
    add al,gradeHUM101
    add al,gradeENG103
    mov totalGrades,ax
    mov ax,totalGrades
    mov bl,4
    div bl
    mov finalCGPA,al
    printString cgpaMsg1
    mov dl,finalCGPA
    add dl,30h
    mov ah,2
    int 21h
    call newLine
    call etcop7
    ret
noGrades:
    printString cgpaMsg2
    call newLine
    call etcop7
    ret
op8 endp

; ========== OPTION 8: ADD COURSE ==========

op9 proc
    call checkAccountCreated
    call getPinInput
    call clearScreen
    mov al, courseCount
    mov bl, maxCourses
    cmp al, bl
    jae maxReached
    printString addCourseMsg1
    mov si, offset courseNames
    mov al, courseCount
    mov bl, 30
    mul bl
    add si, ax
    mov cx, 0
inputCourseName:
    mov ah, 1
    int 21h
    cmp al, 13
    je doneCourseName
    mov [si], al
    inc si
    inc cx
    cmp cx, 30
    je doneCourseName
    jmp inputCourseName
doneCourseName:
    mov [si], '$'
    printString addCourseMsg2
    mov si, offset courseCodes
    mov al, courseCount
    mov bl, 10
    mul bl
    add si, ax
    mov cx, 0
inputCourseCode:
    mov ah, 1
    int 21h
    cmp al, 13
    je doneCourseCode
    mov [si], al
    inc si
    inc cx
    cmp cx, 10
    je doneCourseCode
    jmp inputCourseCode
doneCourseCode:
    mov [si], '$'
    inc courseCount
    printString addCourseMsg3
    call newLine
    call etcop7
    ret
maxReached:
    printString addCourseMsg4
    call newLine
    call etcop7
    ret
op9 endp

; ========== ENTRY POINT ==========

Main proc
    mov ax,@data
    mov ds,ax
    mainloop:
        call clearScreen
        call DisplayMenu
        call GetInputMenuSystem
        cmp inputCode,'0'
        je exit
        cmp inputCode,'2'
        je op2
        cmp inputCode,'3'
        je op3
        cmp inputCode,'4'
        je op5
        cmp inputCode,'5'
        je op6
        cmp inputCode,'6'
        je op7
        cmp inputCode,'7'
        je op8
        cmp inputCode,'1'
        je op1  
        cmp inputCode,'8'
        je op9
        jmp mainloop
    exit:
        call newLine
        call newLine
        printString op0mmsg1
        call newLine
        printString op0mmsg2
        call newLine
        printString op0mmsg3
        call newLine
        printString op0mmsg4
        call newLine       
        printString op0mmsg5
        call newLine
        printString op0mmsg6
        call newLine
        printString op0mmsg7
        call newLine
        call newLine
        mov ah,4ch
        int 21h
    main endp
end main