(* --- Interface --- *)
{attribute 'analysis' := '-19'}
/// Registers the optional SDO server write callback from a trusted partition.
/// Register I_SdoWrite handlers with RC4X.registerCallback before serving requests.
/// On failure returns FALSE; Variables.g_regSdoWriteIndcn_err_u16 holds the stack error.
FUNCTION regSdoWriteIndcn : BOOL

(* --- Implementation --- *)
IF NOT g_regSdoWriteIndcn_l THEN
	g_regSdoWriteIndcn_err_u16 := bds_canopen_regSdoWriteIndcn(ADR(trampolineSdoWrite));
	g_regSdoWriteIndcn_l       := BDS_CANOPEN_NO_ERRORS_DU16 = g_regSdoWriteIndcn_err_u16;
END_IF

regSdoWriteIndcn := g_regSdoWriteIndcn_l;
