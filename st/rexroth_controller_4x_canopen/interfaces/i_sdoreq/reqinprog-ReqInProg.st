(* --- Interface --- *)
METHOD ReqInProg : BOOL
VAR_INPUT
	/// Handle of the SDO request to be checked.
	sdoReq_e : SdoReq_t;
	/// Indicates whether the SDO request's CANopen bus operation is currently in progress.
	inProg_l : BOOL;
	/// Number of scan cycles elapsed for the current SDO request.
	cyc_u16 : UINT;
END_VAR
