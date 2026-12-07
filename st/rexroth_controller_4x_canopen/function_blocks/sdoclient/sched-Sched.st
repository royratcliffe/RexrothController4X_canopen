(* --- Interface --- *)
METHOD Sched : BOOL
VAR_INPUT
	sdoReq_e : SdoReq_t;
END_VAR

(* --- Implementation --- *)
Sched := FALSE;

IF head = sdoReq_e THEN
	RETURN;
END_IF

IF SdoReq.g_heap.findp(head, sdoReq_e) <> RC4X.CANNY.CONS_NIL THEN
	RETURN;
END_IF

SdoReq.g_heap.append(head, sdoReq_e);
Sched := TRUE;
