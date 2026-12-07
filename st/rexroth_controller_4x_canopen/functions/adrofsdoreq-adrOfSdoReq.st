(* --- Interface --- *)
FUNCTION adrOfSdoReq : POINTER TO SdoReq_ts
VAR_INPUT
	sdoReq_e : SdoReq_t;
END_VAR

(* --- Implementation --- *)
IF sdoReq_e = SdoReq_te.NIL_E THEN
	adrOfSdoReq := 0;
ELSE
	adrOfSdoReq := ADR(SdoReq.g_as[sdoReq_e AND RC4X.CANNY.CONS_MAX]);
END_IF
