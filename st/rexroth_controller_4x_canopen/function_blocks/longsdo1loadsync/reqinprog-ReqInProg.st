(* --- Interface --- *)
METHOD ReqInProg : BOOL
VAR_INPUT
	/// SDO request reported by the SDO client.
	sdoReq_e : SdoReq_t;
	/// Whether the SDO request is still in progress.
	inProg_l : BOOL;
	/// In-progress cycle counter.
	cyc_u16 : UINT;
END_VAR
VAR
	shift_s32 : DINT;
END_VAR

(* --- Implementation --- *)
(* Commit the request only when in progress and only on the initial cycle.
   This is the point at which the load bank has committed to the load configuration. *)
IF NOT inProg_l THEN
	RETURN;
END_IF

(* Only cycle 1 commits. *)
IF cyc_u16 <> 1 THEN
	RETURN;
END_IF

(* Find the bank byte position associated with this completed request. *)
FOR shift_s32 := 0 TO 3 DO
	IF sdoReqs_ae[shift_s32] = sdoReq_e THEN
		(* Acknowledge the corresponding byte in the load-bank mask. *)
		loadBankMask_u32 := loadBankMask_u32 OR SHL(DWORD#16#FF, 8 * shift_s32);
		ReqInProg        := TRUE;
		EXIT;
	END_IF
END_FOR
