(* --- Interface --- *)
METHOD ReqInProg : BOOL
VAR_INPUT
	sdoReq_e : SdoReq_t;
	inProg_l : BOOL;
END_VAR
VAR
	shift_s32 : DINT;
END_VAR

(* --- Implementation --- *)
IF inProg_l THEN
	RETURN;
END_IF

(* Match the completed or active SDO request to its bank byte position. *)
FOR shift_s32 := 0 TO 3 DO
	IF sdoReqs_ae[shift_s32] = sdoReq_e THEN
		(* Ack the bank request for this byte position. *)
		loadBankMask_u32 := loadBankMask_u32 OR SHL(DWORD#16#FF, 8 * shift_s32);
		ReqInProg        := TRUE;
		EXIT;
	END_IF
END_FOR
