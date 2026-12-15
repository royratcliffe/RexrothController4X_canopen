(* --- Interface --- *)
{attribute 'analysis' := '-19'}
FUNCTION regSendCanCbk : BOOL
VAR_INPUT
END_VAR
VAR
END_VAR

(* --- Implementation --- *)
IF NOT g_regSendCanCbk_l THEN
	g_regSendCanCbkErr_u16 := bds_canopen_regSendCanCbk(ADR(trampolineSendCan));
	g_regSendCanCbk_l      := BDS_CANOPEN_NO_ERRORS_DU16 = g_regSendCanCbkErr_u16;
END_IF

regSendCanCbk := g_regSendCanCbk_l;
