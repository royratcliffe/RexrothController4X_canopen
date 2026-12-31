(* --- Interface --- *)
{attribute 'analysis' := '-19'}
/// Registers the optional RPDO consumer callback from a trusted partition.
/// Configure RPDO communication and mapping objects and register I_PdoCnsr
/// handlers with RC4X.registerCallback before receiving PDOs.
/// On failure returns FALSE; Variables.g_regPdoCnsrIndcn_err_u16 holds the stack error.
FUNCTION regPdoCnsrIndcn : BOOL

(* --- Implementation --- *)
IF NOT g_regPdoCnsrIndcn_l THEN
	g_regPdoCnsrIndcn_err_u16 := bds_canopen_regPdoCnsrIndcn(ADR(trampolinePdoCnsr));
	g_regPdoCnsrIndcn_l       := BDS_CANOPEN_NO_ERRORS_DU16 = g_regPdoCnsrIndcn_err_u16;
END_IF

regPdoCnsrIndcn := g_regPdoCnsrIndcn_l;
