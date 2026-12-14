(* --- Interface --- *)
FUNCTION isSdoReqEnabled : BOOL
VAR_INPUT
	sdoReq_e : SdoReq_t;
END_VAR
VAR
	sdoReq_ps : POINTER TO SdoReq_ts;
END_VAR

(* --- Implementation --- *)
sdoReq_ps := adrOfSdoReq(sdoReq_e);

IF sdoReq_ps = 0 THEN
	isSdoReqEnabled := FALSE;
ELSE
	isSdoReqEnabled := sdoReq_ps^.enable_l;
END_IF
