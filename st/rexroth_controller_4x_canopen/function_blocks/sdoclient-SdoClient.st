(* --- Interface --- *)
FUNCTION_BLOCK SdoClient
VAR_INPUT
	EN : BOOL;
END_VAR
VAR_OUTPUT
	ENO : BOOL;
END_VAR
VAR
	head : SdoReq_t;
END_VAR
VAR_TEMP
	sdoReq_e  : SdoReq_t := head;
	sdoReq_ps : POINTER TO SdoReq_ts;
	fanOut_l  : BOOL;
	inProg_l  : BOOL;
END_VAR

(* --- Implementation --- *)
ENO := FALSE;

(* Do nothing if not enabled by the EN input. *)
IF NOT EN THEN
	RETURN;
END_IF

sdoReq_ps := adrOfSdoReq(sdoReq_e);

(* Do nothing if there is no request in the schedule. *)
IF sdoReq_ps = 0 THEN
	RETURN;
END_IF

(* Cycle the current SDO operation. Typically, the operation starts with
   "enable" as TRUE. It becomes FALSE *after* the request is no longer
   in-progress. *)
CASE sdoReq_ps^.fun_e OF
SdoFun_te.write_E: fanOut_l      := writeSdoReqAtAdr(sdoReq_ps);
SdoFun_te.read_E: fanOut_l       := readSdoReqAtAdr(sdoReq_ps);
SdoFun_te.writeLocal_E: fanOut_l := writeSdoReqAtAdr(sdoReq_ps);
SdoFun_te.readLocal_E: fanOut_l  := readSdoReqAtAdr(sdoReq_ps);
END_CASE

inProg_l := sdoReq_ps^.status_e = bds_canopen_sdoClientReqStatus_te.BDS_CANOPEN_SDO_REQ_IN_PROG_E;

(* Update the ENO output based on the current status of the SDO request.
   ENO means that the current SDO request is still in progress. Disable
   the request if it is no longer in progress. Let the next cycle see
   the completed request as disabled, and only then move on to the next
   request in the queue.

   +----------+-----------+-----------------------------------------+
   | inProg_l | enable_l  | Action                                  |
   +----------+-----------+-----------------------------------------+
   | TRUE     | TRUE      | Set ENO; keep the request enabled.      |
   | FALSE    | TRUE      | Disable the request for the next cycle. |
   | TRUE     | FALSE     | Remove the request from the queue.      |
   | FALSE    | FALSE     | Remove the request from the queue.      |
   +----------+-----------+-----------------------------------------+ *)
IF sdoReq_ps^.enable_l THEN
	IF inProg_l THEN
		ENO := TRUE;
	ELSE
		sdoReq_ps^.enable_l := FALSE;
	END_IF
ELSE
	head := SdoReq.g_heap.cdr(head);
END_IF

IF fanOut_l THEN
	FanOutReqInProg(inProg_l := inProg_l, sdoReq_e);
END_IF
