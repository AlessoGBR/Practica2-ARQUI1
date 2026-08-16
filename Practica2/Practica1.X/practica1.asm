list p=16f628a
    #include <p16f628a.inc>

    __CONFIG _FOSC_INTOSCIO & _WDTE_OFF & _PWRTE_ON & _MCLRE_OFF & _BODEN_OFF & _LVP_OFF & _CPD_OFF & _CP_OFF

    ORG 0x00       
    GOTO INICIO

INICIO:
    ;Confiugracion del microcontrolador
    BCF STATUS, RP1
    BSF STATUS, RP0    

    ;Configurar entradas RB0, RB1, RB2, RB3 y salidas RB4, RB5, RB6
    MOVLW b'00001111'  
    MOVWF TRISB         

    BCF STATUS, RP0     
    CLRF PORTB         

MAIN_LOOP:
    ; 1. Activacion manual 
    BTFSC PORTB, 0     
    GOTO ESTADO_ALARMA  

    ; 2. Evaluar Sensores (Humo y Temperatura)
    BTFSS PORTB, 1      
    GOTO ESTADO_NORMAL  
    
    BTFSS PORTB, 2      
    GOTO ESTADO_NORMAL  

    ; Si el codigo llega a esta linea, es porque Humo = 1 y Temp = 1.
    ; 3. Evaluar Estado de Silencio[cite: 2]
    BTFSC PORTB, 3      
    GOTO ESTADO_SILENCIO 

    GOTO ESTADO_ALARMA  

; Rutinas de salida
ESTADO_NORMAL:
    BSF PORTB, 4       
    BCF PORTB, 5       
    BCF PORTB, 6       
    GOTO MAIN_LOOP      

ESTADO_ALARMA:
    BCF PORTB, 4        
    BSF PORTB, 5        
    BSF PORTB, 6        
    GOTO MAIN_LOOP     

ESTADO_SILENCIO:
    BCF PORTB, 4        
    BSF PORTB, 5        
    BCF PORTB, 6       
    GOTO MAIN_LOOP      

    END