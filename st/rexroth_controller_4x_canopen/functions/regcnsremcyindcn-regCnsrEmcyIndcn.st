(* --- Interface --- *)
{attribute 'analysis' := '-19'}
/// Registers the optional EMCY consumer callback from a trusted partition.
/// Register I_CnsrEmcy handlers with RC4X.registerCallback before reception starts.
/// On failure returns FALSE; Variables.g_regCnsrEmcyIndcn_err_u16 holds the stack error.
FUNCTION regCnsrEmcyIndcn : BOOL

(* --- Implementation --- *)
IF NOT g_regCnsrEmcyIndcn_l THEN
	g_regCnsrEmcyIndcn_err_u16 := bds_canopen_regCnsrEmcyIndcn(ADR(trampolineCnsrEmcy));
	g_regCnsrEmcyIndcn_l       := BDS_CANOPEN_NO_ERRORS_DU16 = g_regCnsrEmcyIndcn_err_u16;
END_IF

regCnsrEmcyIndcn := g_regCnsrEmcyIndcn_l;
