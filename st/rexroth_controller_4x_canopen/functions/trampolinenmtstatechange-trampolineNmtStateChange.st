(* --- Interface --- *)
/// Stack callback registered by regNmtStateChangeIndcn for all CANopen channels.
{attribute 'analysis' := '-140'}
FUNCTION trampolineNmtStateChange : BOOL
VAR_INPUT
	chnl_e     : bds_canopen_Chnl_te;
	newState_e : bds_canopen_nodeState_te;
END_VAR
VAR
	nmtStateChange_l : BOOL;
END_VAR

(* --- Implementation --- *)
trampolineNmtStateChange := fanOutNmtStateChange(chnl_e, newState_e);

IF newState_e = bds_canopen_nodeState_te.BDS_CANOPEN_OPERATIONAL_E THEN
	trampolineNmtStateChange := bds_canopen_CallbackStatus(nmtStateChange_l);
END_IF
