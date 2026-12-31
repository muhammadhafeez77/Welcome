[org 0x0100]

    call clrscr 
    call printstr 

    ; wait for keypress 
    mov ah, 0x1       
    int 0x21 

    mov ax, 0x4c00 
    int 0x21 

; ------------ VARIABLES ------------

message:     db   '  Hello Github and I hope we become good friends '   
length:      dw   49

; ------------ FUNCTIONS ------------

clrscr:     

    mov  ax, 0xb800             
    mov  es, ax
    xor  di, di                 
    
    mov  ax, 0x0720             
    mov  cx, 2000               

    cld                         
    rep stosw                   

    ret

printstr:
   
    mov ax, 0xb800 
    mov es, ax 
    mov di, 0               

    mov si, message
    mov cx, [length]
    mov ah, 0x02

    nextchar: 
        mov al, [si]
        mov [es:di], ax 
        add di, 2 
        add si, 1 
        loop nextchar 

   ret  
