(* --- Interface --- *)
{attribute 'analysis' := '-19'}
/// Registers the optional callback for an NMT Reset Communication command from a trusted partition.
/// Register I_ResetComm handlers with RC4X.registerCallback before receiving NMT commands.
/// On failure returns FALSE; Variables.g_regResetCommIndcn_err_u16 holds the stack error.
FUNCTION regResetCommIndcn : BOOL

(* --- Implementation --- *)
IF NOT g_regResetCommIndcn_l THEN
	g_regResetCommIndcn_err_u16 := bds_canopen_regResetCommIndcn(ADR(trampolineResetComm));
	g_regResetCommIndcn_l       := BDS_CANOPEN_NO_ERRORS_DU16 = g_regResetCommIndcn_err_u16;
END_IF

regResetCommIndcn := g_regResetCommIndcn_l;
