
SECTION .data
    MAX_QUEUE       equ 5
    MAX_WEIGHT      equ 500
    PENTHOUSE_FLOOR equ 10
    ACCESS_CODE     equ 1234
    MIN_FLOOR       equ 1
    MAX_FLOOR       equ 10

    SYS_EXIT        equ 1
    SYS_READ        equ 3
    SYS_WRITE       equ 4
    STDIN           equ 0
    STDOUT          equ 1

    msg_banner      db 10, "╔══════════════════════════════════════════╗", 10
                    db "║           ELEVATOR  SIMULATOR            ║", 10
                    db "╠══════════════════════════════════════════╣", 10
                    db "║   [1]  Request Floor                     ║", 10
                    db "║   [2]  View Pending Requests             ║", 10
                    db "║   [3]  Process Queue (Move Elevator)     ║", 10
                    db "║   [4]  Toggle Maintenance Mode           ║", 10
                    db "║   [5]  Trip Report                       ║", 10
                    db "║   [6]  Exit                              ║", 10
                    db "╚══════════════════════════════════════════╝", 10
                    db "  Select an option [1-6] : "
    msg_banner_len  equ $ - msg_banner

    msg_stat_hdr    db 10, "┌─ ELEVATOR STATUS ────────────────────────┐", 10
    msg_stat_hdr_len equ $ - msg_stat_hdr
    msg_stat_floor  db "│ Current floor : "
    msg_stat_floor_len equ $ - msg_stat_floor
    msg_stat_pend   db "│ Pending       : "
    msg_stat_pend_len equ $ - msg_stat_pend
    msg_stat_of     db " of 5 requests"
    msg_stat_of_len  equ $ - msg_stat_of
    msg_stat_state  db "│ Elevator      : "
    msg_stat_state_len equ $ - msg_stat_state
    msg_stat_in     db "IN SERVICE               │", 10
    msg_stat_in_len  equ $ - msg_stat_in
    msg_stat_out    db "OFFLINE (maintenance)    │", 10
    msg_stat_out_len equ $ - msg_stat_out

    msg_maint_block db "  [ERROR] Elevator is under maintenance. No requests accepted.", 10
    msg_maint_block_len equ $ - msg_maint_block

    msg_queue_full  db "  [ERROR] Queue is full (max 5 pending requests).", 10
    msg_queue_full_len equ $ - msg_queue_full

    msg_ask_floor   db "  Destination floor (1-10) : "
    msg_ask_floor_len equ $ - msg_ask_floor

    msg_bad_input   db "  [ERROR] Invalid input. Please enter digits only.", 10
    msg_bad_input_len equ $ - msg_bad_input

    msg_bad_floor   db "  [ERROR] Invalid floor! Must be between 1 and 10.", 10
    msg_bad_floor_len equ $ - msg_bad_floor

    msg_ask_code    db "  Penthouse access code    : "
    msg_ask_code_len equ $ - msg_ask_code

    msg_denied      db "  [DENIED] Access denied. Incorrect code.", 10
    msg_denied_len   equ $ - msg_denied

    msg_ask_weight  db "  Passenger weight (kg)    : "
    msg_ask_weight_len equ $ - msg_ask_weight

    msg_overweight  db "  [ERROR] Request rejected: exceeds maximum capacity (500kg).", 10
    msg_overweight_len equ $ - msg_overweight

    msg_added1      db "  [ OK ] Floor "
    msg_added1_len   equ $ - msg_added1

    msg_added2      db " added to the queue.", 10
    msg_added2_len   equ $ - msg_added2

    msg_empty_queue db "  [INFO] No pending requests.", 10
    msg_empty_queue_len equ $ - msg_empty_queue

    msg_queue_hdr   db 10, "┌─ PENDING REQUESTS ───────────────────────┐", 10
    msg_queue_hdr_len equ $ - msg_queue_hdr

    msg_floor_lbl   db "│  Floor "
    msg_floor_lbl_len equ $ - msg_floor_lbl

    msg_weight_lbl  db " (weight "
    msg_weight_lbl_len equ $ - msg_weight_lbl

    msg_kg          db " kg)"
    msg_kg_len       equ $ - msg_kg

    msg_panel_end   db "└──────────────────────────────────────────┘", 10
    msg_panel_end_len equ $ - msg_panel_end

    msg_no_process  db "  [INFO] No requests to process.", 10
    msg_no_process_len equ $ - msg_no_process

    msg_proc_hdr    db 10, "┌─ PROCESSING QUEUE ───────────────────────┐", 10
    msg_proc_hdr_len equ $ - msg_proc_hdr

    msg_next_stop   db "│ Next stop : floor "
    msg_next_stop_len equ $ - msg_next_stop

    msg_moving_up   db "│    ▲ Moving up   ... floor "
    msg_moving_up_len equ $ - msg_moving_up

    msg_moving_dn   db "│    ▼ Moving down ... floor "
    msg_moving_dn_len equ $ - msg_moving_dn

    msg_arrived     db "│ >> Arrived at floor "
    msg_arrived_len  equ $ - msg_arrived

    msg_proc_done   db "└─ ALL REQUESTS COMPLETED ─────────────────┘", 10
    msg_proc_done_len equ $ - msg_proc_done

    msg_maint_on    db "  [ OK ] Maintenance mode ON. Elevator offline.", 10
    msg_maint_on_len equ $ - msg_maint_on

    msg_maint_off   db "  [ OK ] Maintenance mode OFF. Elevator back in service.", 10
    msg_maint_off_len equ $ - msg_maint_off

    msg_report_hdr  db 10, "┌─ TRIP REPORT ────────────────────────────┐", 10
    msg_report_hdr_len equ $ - msg_report_hdr

    msg_total_floors db "│ Total floors travelled   : "
    msg_total_floors_len equ $ - msg_total_floors

    msg_total_trips db "│ Total requests completed : "
    msg_total_trips_len equ $ - msg_total_trips

    pad_spaces      times 43 db " "
    msg_close       db "│", 10
    msg_close_len    equ $ - msg_close

    msg_bye         db 10, "  Shutting down elevator. Goodbye!", 10
    msg_bye_len      equ $ - msg_bye

    msg_invalid_opt db "  [ERROR] Invalid menu option.", 10
    msg_invalid_opt_len equ $ - msg_invalid_opt

    newline         db 10

SECTION .bss
    input_buf       resb 16
    num_buf         resb 24

    queue_floors    resd MAX_QUEUE
    queue_weights   resd MAX_QUEUE
    queue_count     resd 1

    maintenance     resb 1

    total_floors    resd 1
    total_trips     resd 1

    req_floor       resd 1
    req_weight      resd 1
    best_idx        resd 1
    best_diff       resd 1
    target_floor    resd 1
    valid_flag      resb 1

SECTION .text
    global _start

_start:
    mov dword [queue_count], 0
    mov byte  [maintenance], 0
    mov dword [total_floors], 0
    mov dword [total_trips], 0
    mov ebx, 1

main_menu:
    call print_status
    mov esi, msg_banner
    mov edx, msg_banner_len
    call print_str

    call read_line
    mov edx, eax
    mov esi, input_buf
    call parse_int

    cmp al, 0
    je invalid_option

    cmp ecx, 1
    je opt_request_floor
    cmp ecx, 2
    je opt_view_queue
    cmp ecx, 3
    je opt_process_queue
    cmp ecx, 4
    je opt_toggle_maintenance
    cmp ecx, 5
    je opt_trip_report
    cmp ecx, 6
    je exit_program

invalid_option:
    mov esi, msg_invalid_opt
    mov edx, msg_invalid_opt_len
    call print_str
    jmp main_menu

opt_request_floor:
    cmp byte [maintenance], 1
    jne .not_in_maint
    mov esi, msg_maint_block
    mov edx, msg_maint_block_len
    call print_str
    jmp main_menu
.not_in_maint:
    mov eax, [queue_count]
    cmp eax, MAX_QUEUE
    jl .queue_has_space
    mov esi, msg_queue_full
    mov edx, msg_queue_full_len
    call print_str
    jmp main_menu
.queue_has_space:

    mov esi, msg_ask_floor
    mov edx, msg_ask_floor_len
    call print_str
    call read_line
    mov edx, eax
    mov esi, input_buf
    call parse_int
    cmp al, 0
    je .req_bad_input
    mov [req_floor], ecx

    cmp ecx, MIN_FLOOR
    jl .req_bad_floor
    cmp ecx, MAX_FLOOR
    jg .req_bad_floor

    cmp ecx, PENTHOUSE_FLOOR
    jne .no_code_needed

    mov esi, msg_ask_code
    mov edx, msg_ask_code_len
    call print_str
    call read_line
    mov edx, eax
    mov esi, input_buf
    call parse_int
    cmp al, 0
    je .req_denied
    cmp ecx, ACCESS_CODE
    jne .req_denied
    jmp .no_code_needed

.req_denied:
    mov esi, msg_denied
    mov edx, msg_denied_len
    call print_str
    jmp main_menu

.no_code_needed:
    mov esi, msg_ask_weight
    mov edx, msg_ask_weight_len
    call print_str
    call read_line
    mov edx, eax
    mov esi, input_buf
    call parse_int
    cmp al, 0
    je .req_bad_input
    mov [req_weight], ecx

    xor edi, edi
    mov ecx, [queue_count]
    xor eax, eax
.sum_loop:
    cmp eax, ecx
    jge .sum_done
    add edi, [queue_weights + eax*4]
    inc eax
    jmp .sum_loop
.sum_done:
    add edi, [req_weight]
    cmp edi, MAX_WEIGHT
    jg .req_overweight

    mov eax, [queue_count]
    mov edx, [req_floor]
    mov [queue_floors + eax*4], edx
    mov edx, [req_weight]
    mov [queue_weights + eax*4], edx
    inc eax
    mov [queue_count], eax

    mov esi, msg_added1
    mov edx, msg_added1_len
    call print_str
    push ebx
    mov ebx, [req_floor]
    call print_int
    pop ebx
    mov esi, msg_added2
    mov edx, msg_added2_len
    call print_str
    jmp .restore_floor_and_return

.req_bad_input:
    mov esi, msg_bad_input
    mov edx, msg_bad_input_len
    call print_str
    jmp .restore_floor_and_return

.req_bad_floor:
    mov esi, msg_bad_floor
    mov edx, msg_bad_floor_len
    call print_str
    jmp .restore_floor_and_return

.req_overweight:
    mov esi, msg_overweight
    mov edx, msg_overweight_len
    call print_str

.restore_floor_and_return:
    jmp main_menu

opt_view_queue:
    mov eax, [queue_count]
    cmp eax, 0
    jne .has_items
    mov esi, msg_empty_queue
    mov edx, msg_empty_queue_len
    call print_str
    jmp main_menu
.has_items:
    mov esi, msg_queue_hdr
    mov edx, msg_queue_hdr_len
    call print_str

    xor edi, edi
.view_loop:
    cmp edi, [queue_count]
    jge .view_done

    mov esi, msg_floor_lbl
    mov edx, msg_floor_lbl_len
    call print_str
    push ebx
    mov ebx, [queue_floors + edi*4]
    call print_int
    pop ebx

    mov esi, msg_weight_lbl
    mov edx, msg_weight_lbl_len
    call print_str
    push ebx
    mov ebx, [queue_weights + edi*4]
    call print_int
    pop ebx

    mov esi, msg_kg
    mov edx, msg_kg_len
    call print_str
    push ebx
    mov ebx, [queue_floors + edi*4]
    call count_digits
    lea ecx, [eax + 22]
    mov ebx, [queue_weights + edi*4]
    call end_line
    pop ebx

    inc edi
    jmp .view_loop
.view_done:
    mov esi, msg_panel_end
    mov edx, msg_panel_end_len
    call print_str
    jmp main_menu

opt_process_queue:
    cmp byte [maintenance], 1
    jne .ok_to_process
    mov esi, msg_maint_block
    mov edx, msg_maint_block_len
    call print_str
    jmp main_menu
.ok_to_process:
    mov eax, [queue_count]
    cmp eax, 0
    jne .has_requests
    mov esi, msg_no_process
    mov edx, msg_no_process_len
    call print_str
    jmp main_menu
.has_requests:
    mov esi, msg_proc_hdr
    mov edx, msg_proc_hdr_len
    call print_str

.process_loop:
    mov eax, [queue_count]
    cmp eax, 0
    jle .process_done

    xor edi, edi
    mov dword [best_idx], 0
    mov dword [best_diff], 9999
.nearest_loop:
    cmp edi, [queue_count]
    jge .nearest_done
    mov eax, [queue_floors + edi*4]
    sub eax, ebx
    cmp eax, 0
    jge .no_negate
    neg eax
.no_negate:
    cmp eax, [best_diff]
    jge .not_better
    mov [best_diff], eax
    mov [best_idx], edi
.not_better:
    inc edi
    jmp .nearest_loop
.nearest_done:

    mov eax, [best_idx]
    mov eax, [queue_floors + eax*4]
    mov [target_floor], eax

    mov esi, msg_next_stop
    mov edx, msg_next_stop_len
    call print_str
    push ebx
    mov ebx, [target_floor]
    call print_int
    mov ecx, 20
    call end_line
    pop ebx

    mov eax, [target_floor]
    cmp eax, ebx
    je .already_there
    jg .go_up

.go_down:
    dec ebx
    inc dword [total_floors]
    mov esi, msg_moving_dn
    mov edx, msg_moving_dn_len
    call print_str
    call print_int
    mov ecx, 29
    call end_line
    mov eax, [target_floor]
    cmp ebx, eax
    jg .go_down
    jmp .arrived

.go_up:
    inc ebx
    inc dword [total_floors]
    mov esi, msg_moving_up
    mov edx, msg_moving_up_len
    call print_str
    call print_int
    mov ecx, 29
    call end_line
    mov eax, [target_floor]
    cmp ebx, eax
    jl .go_up
    jmp .arrived

.already_there:

.arrived:
    mov esi, msg_arrived
    mov edx, msg_arrived_len
    call print_str
    call print_int
    mov ecx, 22
    call end_line

    inc dword [total_trips]

    mov ecx, [queue_count]
    dec ecx
    mov edi, [best_idx]
.shift_loop:
    cmp edi, ecx
    jge .shift_done
    mov eax, edi
    inc eax
    mov edx, [queue_floors + eax*4]
    mov [queue_floors + edi*4], edx
    mov edx, [queue_weights + eax*4]
    mov [queue_weights + edi*4], edx
    inc edi
    jmp .shift_loop
.shift_done:
    dec dword [queue_count]

    jmp .process_loop

.process_done:
    mov esi, msg_proc_done
    mov edx, msg_proc_done_len
    call print_str
    jmp main_menu

opt_toggle_maintenance:
    mov al, [maintenance]
    xor al, 1
    mov [maintenance], al
    cmp al, 1
    je .now_on
    mov esi, msg_maint_off
    mov edx, msg_maint_off_len
    call print_str
    jmp main_menu
.now_on:
    mov esi, msg_maint_on
    mov edx, msg_maint_on_len
    call print_str
    jmp main_menu

opt_trip_report:
    mov esi, msg_report_hdr
    mov edx, msg_report_hdr_len
    call print_str

    mov esi, msg_total_floors
    mov edx, msg_total_floors_len
    call print_str
    push ebx
    mov ebx, [total_floors]
    call print_int
    mov ecx, 29
    call end_line
    pop ebx

    mov esi, msg_total_trips
    mov edx, msg_total_trips_len
    call print_str
    push ebx
    mov ebx, [total_trips]
    call print_int
    mov ecx, 29
    call end_line
    pop ebx

    mov esi, msg_panel_end
    mov edx, msg_panel_end_len
    call print_str
    jmp main_menu

exit_program:
    mov esi, msg_bye
    mov edx, msg_bye_len
    call print_str

    mov eax, SYS_EXIT
    xor ebx, ebx
    int 0x80

print_str:
    push eax
    push ebx
    push ecx
    push edx
    push esi
    mov ecx, esi
    mov ebx, STDOUT
    mov eax, SYS_WRITE
    int 0x80
    pop esi
    pop edx
    pop ecx
    pop ebx
    pop eax
    ret

print_newline:
    push eax
    push ebx
    push ecx
    push edx
    push esi
    mov esi, newline
    mov ecx, esi
    mov ebx, STDOUT
    mov edx, 1
    mov eax, SYS_WRITE
    int 0x80
    pop esi
    pop edx
    pop ecx
    pop ebx
    pop eax
    ret

read_line:
    push ebx
    push ecx
    push edx
    push esi
    push edi

    xor edi, edi
.read_byte:
    cmp edi, 15
    jge .line_done

    mov eax, SYS_READ
    mov ebx, STDIN
    lea ecx, [input_buf + edi]
    mov edx, 1
    int 0x80

    cmp eax, 1
    je .got_byte

    cmp edi, 0
    jne .line_done
    mov esi, msg_bye
    mov edx, msg_bye_len
    call print_str
    mov eax, SYS_EXIT
    xor ebx, ebx
    int 0x80

.got_byte:
    inc edi
    cmp byte [input_buf + edi - 1], 10
    je .line_done
    jmp .read_byte

.line_done:
    mov eax, edi

    pop edi
    pop esi
    pop edx
    pop ecx
    pop ebx
    ret

print_int:
    push eax
    push ebx
    push ecx
    push edx
    push esi
    push edi

    mov eax, ebx
    mov ebx, 10
    lea esi, [num_buf + 23]
    xor edi, edi

    cmp eax, 0
    jne .convert_loop
    mov byte [esi], '0'
    dec esi
    inc edi
    jmp .print_result

.convert_loop:
    cmp eax, 0
    je .print_result
    xor edx, edx
    div ebx
    add edx, '0'
    mov [esi], dl
    dec esi
    inc edi
    jmp .convert_loop

.print_result:
    inc esi
    mov ecx, esi
    mov edx, edi
    mov ebx, STDOUT
    mov eax, SYS_WRITE
    int 0x80

    pop edi
    pop esi
    pop edx
    pop ecx
    pop ebx
    pop eax
    ret

parse_int:
    push ebx
    push edx
    push esi
    push edi

    xor ecx, ecx
    xor edi, edi
    xor ebx, ebx
    mov byte [valid_flag], 1

.parse_loop:
    cmp ebx, edx
    jge .parse_end
    movzx eax, byte [esi + ebx]
    cmp eax, 10
    je .parse_end
    cmp eax, 13
    je .parse_end
    cmp eax, '0'
    jl .parse_invalid
    cmp eax, '9'
    jg .parse_invalid

    sub eax, '0'
    imul ecx, ecx, 10
    add ecx, eax
    inc edi
    inc ebx
    jmp .parse_loop

.parse_invalid:
    mov byte [valid_flag], 0
    jmp .parse_end

.parse_end:
    cmp edi, 0
    jne .parse_checkflag
    mov byte [valid_flag], 0
.parse_checkflag:
    mov al, [valid_flag]

    pop edi
    pop esi
    pop edx
    pop ebx
    ret

print_status:
    push esi
    push edx

    mov esi, msg_stat_hdr
    mov edx, msg_stat_hdr_len
    call print_str

    mov esi, msg_stat_floor
    mov edx, msg_stat_floor_len
    call print_str
    call print_int
    mov ecx, 18
    call end_line

    mov esi, msg_stat_pend
    mov edx, msg_stat_pend_len
    call print_str
    push ebx
    mov ebx, [queue_count]
    call print_int
    mov esi, msg_stat_of
    mov edx, msg_stat_of_len
    call print_str
    mov ecx, 32
    call end_line
    pop ebx

    mov esi, msg_stat_state
    mov edx, msg_stat_state_len
    call print_str
    cmp byte [maintenance], 1
    je .offline
    mov esi, msg_stat_in
    mov edx, msg_stat_in_len
    call print_str
    jmp .status_done
.offline:
    mov esi, msg_stat_out
    mov edx, msg_stat_out_len
    call print_str
.status_done:
    mov esi, msg_panel_end
    mov edx, msg_panel_end_len
    call print_str

    pop edx
    pop esi
    ret

count_digits:
    push ebx
    push ecx
    push edx
    mov eax, ebx
    mov ecx, 10
    mov ebx, 1
.cd_loop:
    cmp eax, 10
    jb .cd_done
    xor edx, edx
    div ecx
    inc ebx
    jmp .cd_loop
.cd_done:
    mov eax, ebx
    pop edx
    pop ecx
    pop ebx
    ret

end_line:
    push eax
    push edx
    push esi
    call count_digits
    mov edx, 43
    sub edx, ecx
    sub edx, eax
    jle .no_pad
    mov esi, pad_spaces
    call print_str
.no_pad:
    mov esi, msg_close
    mov edx, msg_close_len
    call print_str
    pop esi
    pop edx
    pop eax
    ret
