(* --- Interface --- *)
{attribute 'analysis' := '-19'}
/// Registers the optional callback for an NMT Reset Application command from a trusted partition.
/// Register I_ResetAppl handlers with RC4X.registerCallback before receiving NMT commands.
/// On failure returns FALSE; Variables.g_regResetApplIndcn_err_u16 holds the stack error.
FUNCTION regResetApplIndcn : BOOL

(* --- Implementation --- *)
IF NOT g_regResetApplIndcn_l THEN
	g_regResetApplIndcn_err_u16 := bds_canopen_regResetApplIndcn(ADR(trampolineResetAppl));
	g_regResetApplIndcn_l       := BDS_CANOPEN_NO_ERRORS_DU16 = g_regResetApplIndcn_err_u16;
END_IF

regResetApplIndcn := g_regResetApplIndcn_l;
