(* --- Interface --- *)
/// Processes CANopen SDO requests scheduled in a FIFO queue.
/// Each execution services the request at the head of the queue. The request
/// remains in place while its operation is in progress and is removed once
/// the operation has completed.
FUNCTION_BLOCK SdoClient
VAR_INPUT
	/// Enable processing of scheduled SDO requests.
	EN : BOOL;
END_VAR
VAR_OUTPUT
	/// TRUE while the current SDO request is still in progress.
	ENO : BOOL;
END_VAR
VAR
	/// First request in the SDO scheduling queue.
	head : SdoReq_t;
	/// Number of execution cycles elapsed for the current queue head.
	cyc_u16 : UINT := 0;
END_VAR
VAR_TEMP
	/// Local copy of the request identifier used for queue lookup.
	sdoReq_e : SdoReq_t := head;
	/// Pointer to the data for the current SDO request.
	sdoReq_ps : POINTER TO SdoReq_ts;
	/// TRUE when the operation requires fan-out notification.
	fanOut_l : BOOL;
	/// TRUE when the current SDO operation is in progress.
	inProg_l : BOOL;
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
SdoFun_te.write_E:
	fanOut_l := writeSdoReqAtAdr(sdoReq_ps);
SdoFun_te.read_E:
	fanOut_l := readSdoReqAtAdr(sdoReq_ps);
END_CASE

(* Count execution cycles for the current queue head, saturating at UINT maximum value. *)
IF cyc_u16 < 16#FFFF THEN
	cyc_u16 := cyc_u16 + 1;
END_IF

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
	(* Reset the cycle counter for the next request in the queue.
	   This reports zero cycles for this fan-out notification.
	   Zero cycles indicate that the request has just been removed. *)
	cyc_u16 := 0;
END_IF

IF fanOut_l THEN
	FanOutReqInProg(inProg_l, Cyc, sdoReq_e);
END_IF
