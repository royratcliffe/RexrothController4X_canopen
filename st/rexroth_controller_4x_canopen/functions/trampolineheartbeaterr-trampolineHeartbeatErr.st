(* --- Interface --- *)
/// Stack callback registered by regHeartbeatErrCbk for all CANopen channels.
{attribute 'analysis' := '-140'}
FUNCTION trampolineHeartbeatErr
VAR_INPUT
	chnl_e    : bds_canopen_Chnl_te;
	nodeId_u8 : USINT;
	error_e   : bds_canopen_errorspec_te;
END_VAR

(* --- Implementation --- *)
fanOutHeartbeatErr(chnl_e, nodeId_u8, error_e);
