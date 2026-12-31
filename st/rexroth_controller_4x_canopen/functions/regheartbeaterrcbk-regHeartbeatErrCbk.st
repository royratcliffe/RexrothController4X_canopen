(* --- Interface --- *)
{attribute 'analysis' := '-19'}
/// Registers the optional heartbeat monitor callback from a trusted partition.
/// Register I_HeartbeatErr handlers with RC4X.registerCallback before monitoring starts.
/// On failure returns FALSE; Variables.g_regHeartbeatErrCbk_err_u16 holds the stack error.
FUNCTION regHeartbeatErrCbk : BOOL

(* --- Implementation --- *)
IF NOT g_regHeartbeatErrCbk_l THEN
	g_regHeartbeatErrCbk_err_u16 := bds_canopen_regHeartbeatErrCbk(ADR(trampolineHeartbeatErr));
	g_regHeartbeatErrCbk_l       := BDS_CANOPEN_NO_ERRORS_DU16 = g_regHeartbeatErrCbk_err_u16;
END_IF

regHeartbeatErrCbk := g_regHeartbeatErrCbk_l;
