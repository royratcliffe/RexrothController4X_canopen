(* --- Interface --- *)
FUNCTION releaseSdoReq : BOOL
VAR_INPUT
	req_e : SdoReq_t;
END_VAR
VAR
	release_l : BOOL;
END_VAR

(* --- Implementation --- *)
release_l := req_e = SdoReq_te.NIL_E;

IF release_l THEN
	SdoReq.g_heap.garbage(req_e);
END_IF

releaseSdoReq := release_l;
