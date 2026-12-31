(* --- Interface --- *)
{attribute 'analysis' := '-19'}
/// Registers the optional callback for a requested local NMT state change from a trusted partition.
/// Register I_NmtStateChange handlers with RC4X.registerCallback before receiving NMT commands.
/// On failure returns FALSE; Variables.g_regNmtStateChangeIndcn_err_u16 holds the stack error.
FUNCTION regNmtStateChangeIndcn : BOOL

(* --- Implementation --- *)
IF NOT g_regNmtStateChangeIndcn_l THEN
	g_regNmtStateChangeIndcn_err_u16 := bds_canopen_regNmtStateChangeIndcn(ADR(trampolineNmtStateChange));
	g_regNmtStateChangeIndcn_l       := BDS_CANOPEN_NO_ERRORS_DU16 = g_regNmtStateChangeIndcn_err_u16;
END_IF

regNmtStateChangeIndcn := g_regNmtStateChangeIndcn_l;
