(* --- Interface --- *)
{attribute 'analysis' := '-19'}
/// Registers the optional SDO server read callback from a trusted partition.
/// Register I_SdoRead handlers with RC4X.registerCallback before serving requests.
/// On failure returns FALSE; Variables.g_regSdoReadIndcn_err_u16 holds the stack error.
FUNCTION regSdoReadIndcn : BOOL

(* --- Implementation --- *)
IF NOT g_regSdoReadIndcn_l THEN
	g_regSdoReadIndcn_err_u16 := bds_canopen_regSdoReadIndcn(ADR(trampolineSdoRead));
	g_regSdoReadIndcn_l       := BDS_CANOPEN_NO_ERRORS_DU16 = g_regSdoReadIndcn_err_u16;
END_IF

regSdoReadIndcn := g_regSdoReadIndcn_l;
