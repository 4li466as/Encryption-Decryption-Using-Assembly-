TITLE Cyber-Locker 4.0 (In-Place Encryption)

; --- FIXED PATHS ---
INCLUDE C:\Users\4li46\Downloads\Irvine32-master\Irvine32-master\Irvine32.inc
INCLUDELIB C:\Users\4li46\Downloads\Irvine32-master\Irvine32-master\Irvine32.lib

; --- CONSTANTS ---
; Max file size is 50KB for this simple version. 
; Increasing this allows larger files but uses more RAM.
MAX_BUFFER_SIZE = 50000 

.data
    ; --- Login Data ---
    sysPass         BYTE "secure123", 0
    inputPass       BYTE 50 DUP(0)
    msgLogin        BYTE "--- AUTHENTICATION REQUIRED ---", 0dh, 0ah, "Enter Admin Password: ", 0
    msgAccess       BYTE "Access Granted.", 0dh, 0ah, 0
    msgDenied       BYTE "WRONG PASSWORD.", 0dh, 0ah, 0
    
    ; --- Menu Data ---
    menuHeader      BYTE 0dh, 0ah, "=== CYBER-LOCKER v4.0 (IN-PLACE MODE) ===", 0dh, 0ah, 0
    menuOpts        BYTE "1. Encrypt File (Overwrite)", 0dh, 0ah
                    BYTE "2. Decrypt File (Overwrite)", 0dh, 0ah
                    BYTE "3. Exit", 0dh, 0ah
                    BYTE "Select Option > ", 0
    
    ; --- File Processing Data ---
    msgIn           BYTE 0dh, 0ah, "Enter target filename (e.g. ali.txt): ", 0
    msgReading      BYTE "Reading file into memory...", 0dh, 0ah, 0
    msgWriting      BYTE "Overwriting file with encrypted data...", 0dh, 0ah, 0
    msgDone         BYTE "Success! File has been modified.", 0dh, 0ah, 0
    msgErr          BYTE "ERROR: Could not open file!", 0dh, 0ah, 0
    
    filename        BYTE 100 DUP(0)
    buffer          BYTE MAX_BUFFER_SIZE DUP(?)
    fileHandle      DWORD ?
    bytesCount      DWORD ?
    
    ; --- Encryption Key ---
    keyBytes        BYTE 05Ah, 01Eh, 0C3h, 0FFh
    keyLen          DWORD 4

.code
main PROC
    ; =========================================================
    ; PART 1: LOGIN (Same as before)
    ; =========================================================
    call Clrscr
    mov edx, OFFSET msgLogin
    call WriteString
    mov edx, OFFSET inputPass
    mov ecx, SIZEOF inputPass
    call ReadString
    
    mov esi, OFFSET inputPass
    mov edi, OFFSET sysPass
    mov ecx, LENGTHOF sysPass
    cld
    repe cmpsb
    jne WrongPassword
    
    mov edx, OFFSET msgAccess
    call WriteString
    
    ; =========================================================
    ; PART 2: MAIN MENU
    ; =========================================================
MenuLoop:
    mov edx, OFFSET menuHeader
    call WriteString
    mov edx, OFFSET menuOpts
    call WriteString
    
    call ReadChar
    call WriteChar
    call Crlf
    
    cmp al, '1'
    je DoProcess
    cmp al, '2'
    je DoProcess    ; Encrypt/Decrypt is same math
    cmp al, '3'
    je Quit
    
    jmp MenuLoop

    ; =========================================================
    ; PART 3: IN-PLACE PROCESSING
    ; =========================================================
DoProcess:
    ; 1. Ask for ONE filename
    mov edx, OFFSET msgIn
    call WriteString
    mov edx, OFFSET filename
    mov ecx, SIZEOF filename
    call ReadString

    ; ---------------------------------------------------------
    ; STEP A: READ DATA INTO MEMORY
    ; ---------------------------------------------------------
    mov edx, OFFSET msgReading
    call WriteString

    mov edx, OFFSET filename
    call OpenInputFile
    cmp eax, INVALID_HANDLE_VALUE
    je ShowError
    mov fileHandle, eax
    
    ; Read the ENTIRE file at once
    mov edx, OFFSET buffer
    mov ecx, MAX_BUFFER_SIZE
    call ReadFromFile
    mov bytesCount, eax      ; Save exactly how many bytes we read
    
    ; Close the file immediately
    mov eax, fileHandle
    call CloseFile
    
    ; ---------------------------------------------------------
    ; STEP B: ENCRYPT DATA IN MEMORY
    ; ---------------------------------------------------------
    pushad
    mov ecx, bytesCount      ; Loop count = file size
    mov esi, OFFSET buffer   ; Point to data
    mov edi, 0               ; Key index
    
CryptLoop:
    mov al, [esi]            ; Get char
    
    ; Get Key Byte
    mov ebx, OFFSET keyBytes
    mov dl, [ebx + edi]
    
    xor al, dl               ; Encrypt/Decrypt
    mov [esi], al            ; Store back in memory
    
    inc esi
    inc edi
    cmp edi, keyLen
    jne NextByte
    mov edi, 0
NextByte:
    loop CryptLoop
    popad
    
    ; ---------------------------------------------------------
    ; STEP C: OVERWRITE THE FILE
    ; ---------------------------------------------------------
    mov edx, OFFSET msgWriting
    call WriteString

    ; CreateOutputFile truncates existing file to 0 length (Wipes it!)
    mov edx, OFFSET filename
    call CreateOutputFile
    mov fileHandle, eax
    
    ; Write the modified buffer back
    mov edx, OFFSET buffer
    mov ecx, bytesCount
    call WriteToFile
    
    ; Close
    mov eax, fileHandle
    call CloseFile
    
    mov edx, OFFSET msgDone
    call WriteString
    jmp MenuLoop

ShowError:
    mov edx, OFFSET msgErr
    call WriteString
    jmp MenuLoop

WrongPassword:
    mov edx, OFFSET msgDenied
    call WriteString
    exit

Quit:
    exit
main ENDP
END main
