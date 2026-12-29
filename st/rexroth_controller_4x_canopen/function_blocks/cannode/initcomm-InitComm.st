(* --- Interface --- *)
METHOD InitComm : BOOL
VAR_INPUT
	/// Maximum run time as percentage of a cycle.
	/// Possible values:
	/// - 1 to 99
	maxTime_u8 : USINT;
END_VAR

(* --- Implementation --- *)
InitComm := FALSE;

IF NOT regSendCanCbk() THEN
	RETURN;
END_IF

initComm_err_u16 := bds_canopen_initComm(chnl_e, maxTime_u8);
InitComm         := BDS_CANOPEN_NO_ERRORS_DU16 = initComm_err_u16;
