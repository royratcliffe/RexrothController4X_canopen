(* --- Interface --- *)
FUNCTION isSdoReqEnabled : BOOL
VAR_INPUT
	(* Handle of the SDO request to check. *)
	sdoReq_e : SdoReq_t;
END_VAR
VAR
	sdoReq_ps : POINTER TO SdoReq_ts;
END_VAR

(* --- Implementation --- *)
(* Resolve the request handle; NIL_E produces a null pointer. *)
sdoReq_ps := adrOfSdoReq(sdoReq_e);

IF sdoReq_ps = 0 THEN
	(* A nil request handle cannot refer to an enabled request. *)
	isSdoReqEnabled := FALSE;
ELSE
	(* Report the request's enable flag. *)
	isSdoReqEnabled := sdoReq_ps^.enable_l;
END_IF
