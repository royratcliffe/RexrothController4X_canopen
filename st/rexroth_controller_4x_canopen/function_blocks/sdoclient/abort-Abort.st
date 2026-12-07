(* --- Interface --- *)
METHOD Abort : BOOL
VAR_INPUT
	sdoReq_e : SdoReq_t;
END_VAR

(* --- Implementation --- *)
Abort := FALSE;

IF head = sdoReq_e THEN
	RETURN;
END_IF

Abort := SdoReq.g_heap.remove(head, sdoReq_e);
