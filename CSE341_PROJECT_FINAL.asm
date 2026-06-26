.MODEL SMALL
 
.STACK 100H

.DATA

; declare variables here 
enternum db 10,13, 'Enter your choce number: $' 
sum dw 0
sum1 dw 0
store dw 0 
quantity db 10,13,'Quantity/g/kg: $'
taka db 10,13,'Total Taka $' 
M1 DB 10,13,10,13,'                 Welcome to Our Grocery shop$',10,13 
M2 DB 10,13,10,13,'Enter your Choise $' 
mainmenu db 10,13,'                           8.Back to main menu$'
msgpin db 10,13,'Enter your pin: $'
invalid db 10,13,'Your Pin is Invalid. Try again$' 
prev_price_msg db 10,13,'Current price: $'
priceupdate db 10,13,'Press the product number which one you want to update the price: $'
priceenter db 10,13,'Enter New Price: $' 
itemno dw 0

pin dw 1234
inputpin dw 0

price DW 215,180, 200, 40, 50,120,135,150,50,40,80,350,180,120,70,60,200,215,180, 40, 150, 50,120,135,120,70,60,200,100,120   ; array of 5 bytes


update db 10,13, '1.Rice 2.Lentil 3.Flour 4.Sugar 5.Salt 6.Soyabin Oil 7.Turmeric 8.Chili 9.Cumin 10.Coriander 11.Mustard 12.Mixed Masala 13.Chicken Egg 14.Milk Powder 15.Yogurt 16.Cheese 17.Chicken 18.Beef 19.Fish  20.Roti  21.Polao  22.Chia seeds  23.Almond  24.Chocolate  25.  26. 27. 28. 29. 30.  $'
 
updatedprice dw 0 
 
M3 DB 10,13,'                   1.Staple Foods / Essentials         $' 
M4 DB 10,13,'                   2.Spices & Condiments             $'
M5 DB 10,13,'                   3.Dairy Products            $' 
M15 DB 10,13,'                   4.Dry Snacks & Packaged Foods         $' 
M18 DB 10,13,'                   5.Checkout            $'
M19 DB 10,13,'                   6.Admin login for price update            $'

Mcheck DB 10,13,'                           7.CHECKOUT                  $'

M6 DB 10,13,'             1.Rice                             tk/=     $' ;staple
M7 DB 10,13,'             2.Lentil                           tk/=     $'
M8 DB 10,13,'             3.Flour                            tk/=     $' 
M20 DB 10,13,'             4.Sugar                            tk/=     $'
M21 DB 10,13,'             5.Salt                             tk/=     $'
M22 DB 10,13,'             6.Soyabin Oil                      tk/=     $' 

M9 DB 10,13,'             1.Turmeric Powder (100g)          tk/=     $' ;spice
M10 DB 10,13,'             2.Chili Powder (100g)             tk/=     $'
M11 DB 10,13,'             3.Cumin (Jeera) (50g)             tk/=     $'
M23 DB 10,13,'             4.Coriander Powder (100g)         tk/=     $' 
M24 DB 10,13,'             5.Mustard Seeds (50g)             tk/=     $'
M25 DB 10,13,'             6.Mixed Masala (100g)             tk/=     $'  

M12 DB 10,13,'             1.Chicken Egg (per piece)         tk/=     $' ;dairy
M13 DB 10,13,'             2.Milk Powder (500g)              tk/=     $'
M14 DB 10,13,'             3.Yogurt (Sweet, 250g)            tk/=     $' 
M26 DB 10,13,'             4.Cheese (200g)                   tk/=     $' ;
M27 DB 10,13,'             5.Chicken Meat (1kg)              tk/=     $'
M28 DB 10,13,'             6.Beef (1kg)                      tk/=     $' 

M29 DB 10,13,'             1.Polao                           tk/=     $' 
M30 DB 10,13,'             2.Roti                            tk/=     $'
M31 DB 10,13,'             3.Fish                            tk/=     $' 
M32 DB 10,13,'             4.Chia seeds                      tk/=     $' ;dry food
M33 DB 10,13,'             5.Almond                          tk/=     $'
M34 DB 10,13,'             6.Chocolate                       tk/=     $'





NC DW 10, 13, 10, 13,"Sorry! No coupons available  :'( $" 
    
C DW 10, 13, 10, 13,"You've a coupon available!$"  

C1 DW 10, 13, 10, 13,"Congratulations! You got 100 tk/= off  :D$"

C2 DW 10, 13, 10, 13,"Congratulations! You got 220 tk/= off  :D$" 

C3 DW 10, 13, 10, 13,"Congratulations! You got 350 tk/= off  :D$" 

B1 DW 10, 13, 10, 13,"Your total bill is: $"

B2 DW 10, 13, 10, 13,"Cash received: $" 

B3 DW 10, 13, 10, 13,"Cash returned: $"  

PAID DW 0

PAY DW 10, 13, 10, 13,"Please pay the bill$"  

PAYING DW 10, 13, 10, 13,"Cash in (Taka) : $"

RETURNED DW 10, 13, 10, 13,"Here's the return (Taka) : $" 

SUM2 DW 0    

CASH_FLAG DB 0

COD_FLAG DB 0 

METHOD DW 10, 13. 10, 13,"Please enter your desired payment method: $" 

POPTION DW 10, 13. 10, 13,"Payment options: $"
 
c1METHOD DW 10, 13,"   1. Cash$"

c2METHOD DW 10, 13,"   2. COD $" 

THY DW 10, 13, 10, 13,"Thank you for being with us :D $"  

CM DW 10, 13, 10, 13,"Your coupon code is : $"

AM DW 10, 13, 10, 13,"TO avail the coupon please enter the coupon correctly : $"

CF DW 0

CF2 DB 0

IM DW 10, 13, 10, 13,"Sorry! The code is INVALID  :'( . Please, try again. $"

DISCOUNT DW 0

INVF DW 0 

WRONGMSG DW 10, 13, 10, 13,"Unfortunately all your attempts were wrong. You couldn't avail the coupon this time  :'($" 

WRONGF DB 0  

DIVISOR DW 0  

RETURNS DW 0  


;voucher_code db 'GROCERY15$'  ;15% discount 
;voucher_ask  DW 10, 13, 10, 13,'Apply Voucher? (1=Yes, 0=No): $' 
;voucher_valid   DW 10, 13, 10, 13,'15% discount applied!!!$' 
;voucher_invalid  DW 10, 13, 10, 13,'Invalid code$'  
;voucher_min_msg   DW 10, 13, 10, 13,'Sorry, minimum purchase amount has to be 1200 tk$'
;code_ask  DW 10, 13, 10, 13,'Enter voucher code: $'
;new_bill DW 10,13,10,13, 'Your new bill is: $'



Mremove DW 10, 13,'                          9.Remove previous item$'  

previous_item DW 0

empty DW 10, 13, 10, 13, 'There is nothing to remove$'

remove_successful DW 10, 13, 10, 13, 'Last added item successfully removed$'

no_prev DW 10, 13, 10, 13, 'No new item added after removal$'


 
 
.CODE 


MAIN PROC

; initialize DS

MOV AX,@DATA
MOV DS,AX
 
; enter your code here  



firstloop: 
lea dx, M1
mov ah,9
int 21h 

lea dx, M2
mov ah,9
int 21h

lea dx, M3
mov ah,9
int 21h

lea dx, M4
mov ah,9
int 21h

lea dx, M5
mov ah,9
int 21h 

lea dx, M15
mov ah,9
int 21h 



lea dx, M18
mov ah,9
int 21h

lea dx, M19
mov ah,9
int 21h

;lea dx, Mcheck
;mov ah,9
;int 21h

lea dx,enternum
mov ah,9
int 21h 

mov ah,1
int 21h

mov cx,10; loop suru

sub al,30h
cmp al, 1
je staple

cmp al,5
je checkout 

cmp al,6
je admin                         ;genre te bhag hoye gelo

cmp al, 2
je spices

cmp al,3 
je dairy

cmp al,4
je dry




staple_start:



staple:

;1st price showing
mov store,0
lea dx, M6
mov ah, 9
int 21h

mov si,0
mov ax,price[si]
mov store,ax 

mov cx,2
mov bx,100




loop1:  
mov dx,0
mov ax,store
div bx
mov store,dx
mov dl,al 

add dl,30h
mov ah,2
int 21h

mov ax,bx
mov bl,10
div bl
mov bh,0
mov bx,ax
loop loop1

mov dx,store
add dx,30h
mov ah,2
int 21h


 ;2nd price showing
mov store,0
lea dx, M7
mov ah, 9
int 21h

mov si,2
mov ax,price[si]
mov store,ax 

mov cx,2
mov bx,100




loop2:  
mov dx,0
mov ax,store
div bx
mov store,dx
mov dl,al 

add dl,30h
mov ah,2
int 21h
                            ;2nd price showing
mov ax,bx
mov bl,10
div bl
mov bh,0
mov bx,ax
loop loop2

mov dx,store
add dx,30h
mov ah,2
int 21h

;3rd price showing
mov store,0
lea dx, M8
mov ah, 9
int 21h

mov si,4
mov ax,price[si]
mov store,ax 

mov cx,2
mov bx,100




loop3:  
mov dx,0
mov ax,store
div bx
mov store,dx
mov dl,al 

add dl,30h
mov ah,2
int 21h

mov ax,bx
mov bl,10
div bl
mov bh,0
mov bx,ax
loop loop3

mov dx,store
add dx,30h
mov ah,2
int 21h

;4th price showing
mov store,0
lea dx, M20
mov ah, 9
int 21h

mov si,6
mov ax,price[si]
mov store,ax 

mov cx,2
mov bx,100




loop4:  
mov dx,0
mov ax,store
div bx
mov store,dx
mov dl,al 

add dl,30h
mov ah,2
int 21h

mov ax,bx
mov bl,10
div bl
mov bh,0
mov bx,ax
loop loop4

mov dx,store
add dx,30h
mov ah,2
int 21h 

;5th price showing
mov store,0
lea dx, M21
mov ah, 9
int 21h

mov si,8
mov ax,price[si]
mov store,ax 

mov cx,2
mov bx,100




loop5:  
mov dx,0
mov ax,store
div bx
mov store,dx
mov dl,al 

add dl,30h
mov ah,2
int 21h

mov ax,bx
mov bl,10
div bl
mov bh,0
mov bx,ax
loop loop5

mov dx,store
add dx,30h
mov ah,2
int 21h

;6th price showing
mov store,10
lea dx, M22
mov ah, 9
int 21h

mov si,10
mov ax,price[si]
mov store,ax 

mov cx,2
mov bx,100




loop6:  
mov dx,0
mov ax,store
div bx
mov store,dx
mov dl,al 

add dl,30h
mov ah,2
int 21h

mov ax,bx
mov bl,10
div bl
mov bh,0
mov bx,ax
loop loop6

mov dx,store
add dx,30h
mov ah,2
int 21h

lea dx,Mcheck
mov ah,9
int 21h 

lea dx, mainmenu
mov ah,9
int 21h

lea dx, Mremove
mov ah,9
int 21h

lea dx,enternum
mov ah,9
int 21h 

mov ah,1
int 21h
sub al,30h

cmp al,7
je checkout

cmp al,1
je rice

cmp al,2
je lentil 

cmp al,3
je flour

cmp al,4
je sugar 

cmp al,5
je salt

cmp al,6 
je soya 

cmp al, 9
je remove_last_item

cmp al,8
jmp firstloopblock   ;back to main menu




rice:
mov si,0
mov bx,price[si] 

lea dx, quantity
mov ah,9
int 21h

mov ah,1
int 21h
sub al,30h
mov ah,0
mul bx
add sum,ax 

;mov ax,sum
mov previous_item, ax

jmp next  


lentil:
mov si,2
mov bx,price[si] 

lea dx, quantity
mov ah,9
int 21h

mov ah,1
int 21h
sub al,30h
mov ah,0
mul bx
add sum,ax

;mov ax,sum
mov previous_item, ax

jmp next


 

flour:

mov si,4
mov bx,price[si] 

lea dx, quantity
mov ah,9
int 21h

mov ah,1
int 21h
sub al,30h
mov ah,0
mul bx
add sum,ax 

;mov ax,sum
mov previous_item, ax

jmp next

sugar:
mov si,6
mov bx,price[si] 

lea dx, quantity
mov ah,9
int 21h

mov ah,1
int 21h
sub al,30h
mov ah,0
mul bx
add sum,ax

;mov ax,sum
mov previous_item, ax

jmp next 

salt:
mov si,8
mov bx,price[si] 

lea dx, quantity
mov ah,9
int 21h

mov ah,1
int 21h
sub al,30h
mov ah,0
mul bx
add sum,ax 

;mov ax,sum
mov previous_item, ax

jmp next

soya:
mov si,10
mov bx,price[si] 

lea dx, quantity
mov ah,9
int 21h

mov ah,1
int 21h
sub al,30h
mov ah,0
mul bx
add sum,ax 

;mov ax,sum
mov previous_item, ax

jmp next

   
   

;===== Dairy products menu === 

dairy_start:     


dairy:
    ;Chicken egg
    mov store,0
    lea dx, M12    ;"1.Chicken Egg (per piece) tk/= "
    mov ah,9
    int 21h
    mov si,24     ;price[24]= chicken egg as 2*12 = 24
    mov ax, price[si]
    mov store,ax
      

    mov cx,2
    mov bx,100
dairy_loop1:  
    mov dx,0
    mov ax,store
    div bx
    mov store,dx
    mov dl,al  
    add dl,30h
    mov ah,2
    int 21h
    mov ax,bx
    mov bl,10
    div bl
    mov bh,0
    mov bx,ax
    loop dairy_loop1
    mov dx,store
    add dx,30h
    mov ah,2
    int 21h

    ;Milk powder
    mov store,0
    lea dx, M13    
    mov ah, 9
    int 21h
    mov si,26     ;price[26]= Milk powder, 13*2 =26
    mov ax, price[si]
    mov store,ax  

    mov cx,2
    mov bx,100
dairy_loop2:  
    mov dx,0
    mov ax,store
    div bx
    mov store,dx
    mov dl,al  
    add dl,30h
    mov ah,2
    int 21h
    mov ax,bx
    mov bl,10
    div bl
    mov bh,0
    mov bx,ax
    loop dairy_loop2
    mov dx,store
    add dx,30h
    mov ah,2
    int 21h

    ;Yogurt price display
    mov store,0
    lea dx, M14  
    mov ah,9
    int 21h
    mov si,28     ;12*2 =28
    mov ax, price[si]
    mov store,ax  

    mov cx,2
    mov bx,100
dairy_loop3:  
    mov dx,0
    mov ax,store
    div bx
    mov store,dx
    mov dl,al  
    add dl,30h
    mov ah,2
    int 21h
    mov ax,bx
    mov bl,10
    div bl
    mov bh,0
    mov bx,ax
    loop dairy_loop3
    mov dx,store
    add dx,30h
    mov ah,2
    int 21h

    ;Cheese
    mov store,0
    lea dx, M26    
    mov ah, 9
    int 21h
    mov si, 30     ;15*2=30
    mov ax, price[si]
    mov store,ax  

    mov cx,2
    mov bx,100
dairy_loop4:  
    mov dx,0
    mov ax,store
    div bx
    mov store,dx
    mov dl,al  
    add dl,30h
    mov ah,2
    int 21h
    mov ax,bx
    mov bl,10
    div bl
    mov bh,0
    mov bx,ax
    loop dairy_loop4
    mov dx,store
    add dx,30h
    mov ah,2
    int 21h

    ;Chicken Meat
    mov store,0
    lea dx, M27   
    mov ah, 9
    int 21h
    mov si, 32     ;16*2=32
    mov ax, price[si]
    mov store,ax  

    mov cx,2
    mov bx,100
dairy_loop5:  
    mov dx,0
    mov ax,store
    div bx
    mov store,dx
    mov dl,al  
    add dl,30h
    mov ah,2
    int 21h
    mov ax,bx
    mov bl,10
    div bl
    mov bh,0
    mov bx,ax
    loop dairy_loop5
    mov dx,store
    add dx,30h
    mov ah,2
    int 21h

    ;Beef
    mov store,0
    lea dx, M28    
    mov ah, 9
    int 21h
    mov si, 34     ;17*2 = 34
    mov ax, price[si]
    mov store,ax  

    mov cx,2
    mov bx,100
dairy_loop6:  
    mov dx,0
    mov ax,store
    div bx
    mov store,dx
    mov dl,al  
    add dl,30h
    mov ah,2
    int 21h
    mov ax,bx
    mov bl,10
    div bl
    mov bh,0
    mov bx,ax
    loop dairy_loop6
    mov dx,store
    add dx,30h
    mov ah,2
    int 21h

    ;====== Dairy item menu ===
    lea dx,Mcheck
    mov ah,9
    int 21h   
    
    lea dx, mainmenu
    mov ah,9
    int 21h
    
    lea dx, Mremove
    mov ah,9
    int 21h   
    
    lea dx, enternum
    mov ah,9
    int 21h  
    
    mov ah,1
    int 21h
    sub al,30h  
    
    
    
    cmp al,7
    je checkout 
    
    cmp al,1
    je egg   
    
    cmp al,2
    je milk   
    
    cmp al,3
    je yogurt  
    
    cmp al,4
    je cheese 
    
    cmp al,5
    je chicken 
    
    cmp al,6
    je beef 
    
    cmp al,9
    je remove_last_item  
    
    cmp al,8
    jmp firstloopblock   ;back to main menu


;=== Dairy purchase handlers======
egg:
 mov si,24      ;chicken egg (price[12]=180)
 mov bx, price[si]
 lea dx, quantity
 mov ah,9
 int 21h
 mov ah,1      
 int 21h
 sub al,30h     ;ascii ->digit
 mov ah,0
 mul bx          
 add sum,ax
    
 ;mov ax,sum
 mov previous_item, ax
     
 jmp next_dairy

milk:
 mov si,26      
 mov bx, price[si]
 lea dx, quantity
 mov ah,9
 int 21h
 mov ah,1
 int 21h
 sub al,30h
 mov ah,0
 mul bx       ;AX= p * q
 add sum,ax
    
 ;mov ax,sum
 mov previous_item, ax
    
 jmp next_dairy

yogurt:
 mov si, 28      
 mov bx, price[si]
 lea dx, quantity
 mov ah, 9
 int 21h
 mov ah, 1
 int 21h
 sub al, 30h
 mov ah, 0
 mul bx
 add sum, ax     ;update total 
    
 ;mov ax,sum
 mov previous_item, ax
    
 jmp next_dairy

cheese:
    mov si, 30      
    mov bx, price[si]
    lea dx, quantity
    mov ah, 9
    int 21h
    mov ah, 1
    int 21h
    sub al, 30h
    mov ah, 0
    mul bx
    add sum, ax  
    
    ;mov ax,sum
    mov previous_item, ax
    
    jmp next_dairy 
    

chicken:
    mov si,32     
    mov bx, price[si]
    lea dx, quantity
    mov ah,9
    int 21h
    mov ah,1
    int 21h
    sub al,30h
    mov ah,0
    mul bx
    add sum, ax
    
    ;mov ax,sum
    mov previous_item, ax
    
    jmp next_dairy

beef:
mov si,34      
mov bx, price[si]
lea dx, quantity
mov ah,9
int 21h
mov ah,1
int 21h
sub al,30h
mov ah,0
mul bx
add sum,ax

;mov ax,sum
mov previous_item, ax
    
jmp next_dairy  
    
    

;===== Dry foods menu ====
 
dry_start:  


dry:

;1.Polao  (price[20] =200)
  lea dx, M29 
  mov ah,9
  int 21h
  mov si,40     ; 20*2=40 (dw=2 bytes)
  call show_price

;2.Roti
  lea dx, M30    
  mov ah,9
  int 21h
  mov si,38     ; 19*2=38
  call show_price

;3.Fish
  lea dx, M31    ;"3.Fish tk/= "
  mov ah,9
  int 21h
  mov si,36   
  call show_price

;4.Chia seeds
  lea dx, M32   
  mov ah,9
  int 21h
  mov si,42     ;21*2=42
  call show_price

;5.Almonds
 lea dx, M33
 mov ah,9
 int 21h
 mov si,44    ;22*2=44
 call show_price

;6.Chocolate
  lea dx,M34 
  mov ah,9
  int 21h
  mov si,46      ;23*2=46
  call show_price   
  

;===== Dry selection menu ===
  lea dx, Mcheck
  mov ah,9
  int 21h  
  lea dx, mainmenu
  mov ah,9
  int 21h
  
  lea dx, Mremove
  mov ah,9
  int 21h
  
  lea dx, enternum
  mov ah,9
  int 21h  
  mov ah,1
  int 21h
  sub al,30h
    
  cmp al,7
  je checkout 
    
  cmp al,1
  je polao  
    
  cmp al,2
  je roti  
    
  cmp al,3
  je fish  
    
  cmp al,4
  je chia_seeds
    
  cmp al,5
  je almond  
    
  cmp al,6
  je chocolate
  
  cmp al,9
  je remove_last_item  
    
  cmp al,8
  jmp firstloopblock   ;back to main menu  
    
    

;==== Dry purchase handlers ===
polao:
 mov si, 40      
 call get_quantity
 jmp next_dry

roti:
 mov si, 38      
 call get_quantity
 
 
 jmp next_dry

fish:
 mov si, 36      ;Fish(price[18] =215)
 call get_quantity
 jmp next_dry

chia_seeds:
 mov si, 42       
 call get_quantity
 jmp next_dry

almond:
 mov si, 44       
 call get_quantity
 jmp next_dry

chocolate:
 mov si,46      
 call get_quantity
 jmp next_dry    


   

;===== Spices products menu ===   

spices:
  ;Turmeric
  lea dx, M9     
  mov ah,9
  int 21h
  mov si,12     ;6*2=12 (DW=2 bytes)
  call show_price

  ;Chili
  lea dx,M10    
  mov ah,9
  int 21h
  mov si,14     
  call show_price

  ;Cumin
  lea dx,M11 
  mov ah,9
  int 21h
  mov si,16     ;8*2=16
  call show_price

  ;Coriander
  lea dx, M23    ;"4.Coriander Powder (100g) tk/= "
  mov ah,9
  int 21h
  mov si, 18     
  call show_price

  ;Mustard seeds(price[10]=80)
  lea dx,M24    
  mov ah,9
  int 21h
  mov si,20     
  call show_price

  ;Mixed masala
  lea dx,M25    
  mov ah,9
  int 21h
  mov si,22   ;11*2=22
  call show_price
                       
                       
                       
  ;===== Spices item menu ===
  lea dx,Mcheck
  mov ah, 9 
  int 21h 
     
  lea dx,mainmenu
  mov ah, 9
  int 21h
  
  lea dx, Mremove
  mov ah,9
  int 21h 
    
  lea dx,enternum
  mov ah,9
  int 21h 
   
  mov ah,1
  int 21h
  sub al,30h
    
  cmp al,7
  je checkout 
    
  cmp al,1
  je turmeric 
    
  cmp al,2
  je chili  
  
  cmp al,3
  je cumin   
  
  cmp al,4
  je coriander 
    
  cmp al,5
  je mustard   
    
  cmp al, 6
  je masala 
  
  cmp al,9
  je remove_last_item   
    
  cmp al,8
  jmp firstloopblock   ;back to home pg     
    
    
;===== Spices Purchase Handlers === 

turmeric:
mov si,12     
call get_quantity
jmp next_spice

chili:
mov si,14      ; Chili (price[7]=150)
call get_quantity
jmp next_spice

cumin:
mov si,16   
call get_quantity
jmp next_spice

coriander:
mov si,18   
call get_quantity
jmp next_spice

mustard:
mov si,20     
call get_quantity
jmp next_spice

masala:
mov si,22      
call get_quantity
jmp next_spice
    
   
next:
loop staple_start

next_dairy:
loop dairy_start 

next_dry:
loop dry_start  

next_spice:
jmp spices


remove_last_item: 

cmp sum, 0
je not_removed1

cmp previous_item, 0
je not_removed2

mov ax,sum  
sub ax,previous_item
mov sum,ax

mov previous_item, 0  
lea dx, remove_successful
mov ah,9
int 21h

jmp firstloopblock
 
 
not_removed1:
lea dx, empty
mov ah,9
int 21h

jmp firstloopblock

not_removed2:
lea dx, no_prev
mov ah,9
int 21h

jmp firstloopblock




checkout:
mov ax,sum
mov sum1,ax     ; storing the total price for next coupon

lea dx,taka
mov ah,9
int 21h                                 ;checkout

mov cx,3
mov bx,1000



checkoutloop:  
mov dx,0
mov ax,sum
div bx
mov sum,dx
mov dl,al  

add dl,30h
mov ah,2
int 21h                            ;4 digit output to show total price

mov ax,bx
mov bl,10
div bl
mov bh,0
mov bx,ax
loop checkoutloop

mov dx,sum ;(as 'sum' has the reminder)- the only thing i changed from ur code
add dx,30h
mov ah,2
int 21h 

JMP COUPONS                                                                                             ;DONE BY ANIRBAN

jmp firstloopblock     ; ekhan theke coupon er kaj suru hbe, jmp diye may be onno kono loop e dhuka lagbe


;===== Admin login for updates ++++++

admin:
lea dx, msgpin
mov ah,9
int 21h

mov inputpin,0
MOV CX, 4
MOV BX, 1000     

input:
    MOV AH, 1        
    INT 21H
    SUB AL, 30H    

    MOV AH, 0       
    MUL BX           
    ADD inputpin, AX 

    
    MOV AX, BX
    MOV DX, 0       
    MOV DL, 10      
    DIV DL          
    MOV BX, AX  

    LOOP input 

mov bx, pin
cmp bx, inputpin 
je update1 

lea dx,invalid
mov ah,9
int 21h
jmp firstloopblock

update1:
lea dx, update    ;show product list
mov ah,9
int 21h

lea dx,priceupdate     ;which product to update?
mov ah,9
int 21h 

;mov cx, 1
mov bl, 10
mov itemno,0  


itemno1:
mov ah,1  ;1st digit
int 21h
sub al,30h
mov ah,0
mul bl                 
add itemno,ax

mov ax,bx
mov bx,10
div bl
mov bx,ax

mov ah,1   ;2 digit input
int 21h
sub al,30h
mov ah,0
add itemno,ax

    

;calculating price array offset
mov ax, itemno
mov bl,2 ;x 2 (DW=2 bytes)
mov bh,0
mul bl     
sub ax,2 ;adjust for 1-based index---- so if cheese in in index 15 we enter 16 and the price is fetched from 16*2 - 2 =30 which is same as 15*2=30   

mov si,ax  ;si =offset in price array  


;========showing current price======  


lea dx, prev_price_msg  ;current price
mov ah, 9
int 21h  
call show_price  

;========enter new price======

lea dx, priceenter
mov ah,9
int 21h

mov cx, 2
mov bl, 100  
mov updatedprice,0   

update2:
mov ah,1
int 21h
sub al,30h

mul bl
add updatedprice,ax

mov ax,bx
mov bx,10
div bl
mov bx,ax

loop update2  

mov ah,1
int 21h
sub al,30h
mov ah,0
add updatedprice,ax  

mov ax, updatedprice

mov price[si], ax
 
firstloopblock:
;loop firstloop   
jmp firstloop
  
  
                                
COUPONS:
                               ;COUPONS CHECKER BY ANIRABN 
MOV AX, SUM1

CMP SUM1, 1000
JGE COUPON1
LEA DX, NC
MOV AH,9
INT 21h  
JMP BILL

COUPON1:

LEA DX, C
MOV AH,9
INT 21h 

CMP SUM1, 2000
JGE COUPON2

LEA DX, C1
MOV AH,9
INT 21h

MOV DISCOUNT, 100
MOV CF, 105 
JMP COUPON_CODE

COUPON2:
CMP SUM1, 3000
JGE COUPON3

LEA DX, C2
MOV AH,9
INT 21h

MOV DISCOUNT, 220
MOV CF, 202 
JMP COUPON_CODE 

COUPON3:
LEA DX, C3
MOV AH,9
INT 21h

MOV DISCOUNT, 350
MOV CF, 350 
JMP COUPON_CODE


                          ;SHOWING COUPON CODE BY ANIRBAN
COUPON_CODE:

LEA DX, CM
MOV AH, 9
INT 21H


MOV AX, 0
MOV AX, CF 
MOV BX, 100
MOV CX, 3
       
       
CODE_SHOW:
DIV BL

MOV CF2, AH
MOV DL, AL 
ADD DL, 30H

MOV AH, 2 
INT 21H

MOV AX, 0
MOV DX, 0
MOV AX, BX                           

MOV DX, 10
DIV DL

MOV BX, AX
MOV AX, 0
MOV AL, CF2

LOOP CODE_SHOW

                           ;COUPON CODE INPUT ANIRBAN
CODE_INPUT_MSG:

CMP INVF, 2
JG WRONG_CODE

LEA DX, AM
MOV AH, 9
INT 21H 

MOV CF2, 0
MOV DL, 100
MOV CX, 3

CODE_INPUT:
MOV AH, 1
INT 21H

MOV AH, 0
SUB AL, 30H
MUL DL 

ADD CF2, AL
MOV AX, 0
MOV AL, DL
MOV DL, 10
DIV DL

MOV DL, AL
LOOP CODE_INPUT
                                 ;CODE CHECKER BY ANIRBAN
MOV AX, 0
MOV AX, CF
CMP CF2, AL
JE BILL
JNE INVALID_:

INVALID_:

LEA DX, IM
MOV AH, 9
INT 21H

INC INVF
JMP CODE_INPUT_MSG


WRONG_CODE:

LEA DX, WRONGMSG
MOV AH, 9
INT 21H

MOV WRONGF, 1
MOV DISCOUNT, 0

 
BILL:

LEA DX, B1
MOV AH,9
INT 21h


MOV DX, 0
MOV DX, DISCOUNT
SUB SUM1, DX

MOV BX, 0
MOV BX, SUM1
MOV SUM2, BX   






MOV CX,3
MOV BX,1000


FINAL_BILL:                ;FINAL BILL BY ANIRBAN
MOV DX,0
MOV AX,SUM1
DIV BX
MOV SUM1,DX
MOV DL,AL  

ADD DL,30H
MOV AH,2
INT 21H                           

MOV AX,BX
MOV BL,10
DIV BL
MOV BH,0
MOV BX,AX
LOOP FINAL_BILL

MOV DX, SUM1 ; store to sum1 as sum1 has the reminder (only thing i changed from ur code)
ADD DX,30H
MOV AH,2
INT 21h
    
    

;;=================================
;voucher_section:
;lea dx, voucher_ask
;mov ah, 9
;int 21h 
;
;mov ah, 1              ;get user choice
;int 21h
;cmp al, '1'   
;jne PAY_NOW 
;
;cmp SUM2, 1200        
;jl voucher_not_applicable
;    
;lea dx, code_ask      
;mov ah, 9
;int 21h
;
;mov cx, 9              ; (9 chars)
;mov si, offset voucher_code
;
;code_verify_loop:
;    mov ah, 1              
;    int 21h
;    cmp al, [si]           ;compare
;    jne invalid_voucher
;    inc si                 ;next char
;    loop code_verify_loop
;
;    ; --- Valid Voucher ---
;    mov ax, SUM2
;    mov bx, 15             ;15% discount
;    mul bx                 ;ax = SUM1*15
;    mov bx, 100
;    div bx                 ;ax/100
;    sub SUM2, ax           ;apply
;
;    lea dx, voucher_valid
;    mov ah, 9
;    int 21h
;    jmp BILL_AFTER_VOUCHER
;
;invalid_voucher:
;lea dx, voucher_invalid
;mov ah, 9
;int 21h
;jmp PAY_NOW
;
;voucher_not_applicable: 
;lea dx, voucher_min_msg
;mov ah, 9
;int 21h
;jmp PAY_NOW  
;;===========================
;
;
;BILL_AFTER_VOUCHER: 
;
;lea dx,new_bill
;mov ah,9
;int 21h
;
;MOV CX,3
;MOV BX,1000  
;MOV AX, SUM2
;MOV STORE,AX
;
;final_loop: 
;       
;MOV DX,0
;MOV AX,STORE
;DIV BX         ;AX= quotient, DX=remainder
;MOV STORE,DX
;
;MOV DL,AL  
;ADD DL,30H
;MOV AH,2
;INT 21H                           
;
;MOV AX,BX
;MOV BL,10
;DIV BL
;MOV BH,0
;MOV BX,AX
;LOOP final_loop:
;
;MOV DX, STORE
;ADD DX,30H
;MOV AH,2
;INT 21h 


PAY_NOW:
                                      ;PAYMENT OPTIONS
LEA DX, POPTION
MOV AH, 9
INT 21H

LEA DX, C1METHOD
MOV AH, 9
INT 21H
                                   
LEA DX, C2METHOD
MOV AH, 9
INT 21H

LEA DX, METHOD
MOV AH, 9
INT 21H
       
MOV AH,1
INT 21H

sub AL, 30H
CMP AL, 2
JE TY


LEA DX, PAY
MOV AH, 9
INT 21H

LEA DX, PAYING
MOV AH, 9
INT 21H

MOV CX, 4
MOV DX, 1000

PAYMENT:               ;CASH PAYMENT BY ANIRBAN
MOV AX, 0
MOV AH, 1
INT 21H 

MOV AH, 0
SUB AL, 30H
MOV DIVISOR, DX
MUL DX

ADD PAID, AX

MOV AX, 0
MOV AX, DIVISOR
MOV DX, 0
MOV DL, 10
DIV DL
MOV DX, 0
MOV DL, AL

LOOP PAYMENT


MOV BX, 0
MOV BX, SUM2
SUB PAID, BX


MOV CX, 4
MOV BX, 1000

LEA DX, RETURNED
MOV AH, 9
INT 21H

MOV AX, PAID

RETURN:                        ;CASH RETURN BY ANIRBAN
MOV DX, 0
DIV BX

MOV RETURNS, DX

MOV DL, AL  
ADD DL, 30H
MOV AH, 2
INT 21H                            

MOV AX, BX
MOV BL, 10
DIV BL

MOV BH, 0
MOV BX, AX
MOV AX, RETURNS
LOOP RETURN



TY:
LEA DX, THY
MOV AH, 9
INT 21H

 

;exit to DOS
exit:
               
MOV AX,4C00H
INT 21H
        
        
        
        
MAIN ENDP 


;======= SUBROUTINES =======
show_price PROC  
    mov ax, price[si] 
    mov store, ax      
    mov cx, 2          
    mov bx, 100      
    
price_loop:  
    mov dx, 0
    mov ax, store
    div bx         ;AX= quotient, DX=remainder
    mov store, dx 
    mov dl, al     
    add dl, 30h     
    mov ah, 2         
    int 21h
    
    
    mov ax, bx
    mov bl, 10
    div bl             ;BX=BX/10
    mov bh, 0
    mov bx, ax
    loop price_loop
    
    ; Print last digit
    mov dx, store
    add dx, 30h
    mov ah, 2
    int 21h
    ret             ;returns to caller
show_price ENDP


get_quantity PROC  
    mov bx, price[si]  
    lea dx, quantity   
    mov ah, 9
    int 21h
    mov ah, 1         
    int 21h
    sub al, 30h  
    mov ah, 0
    mul bx          ;ax= p* q
    add sum, ax
    
    ;mov ax,sum
    mov previous_item, ax
 
    ret           ;returns to caller (very impt)
get_quantity ENDP


    END MAIN
