(* --- Interface --- *)
{attribute 'analysis' := '-19'}
FUNCTION regSendCanCbk : BOOL
VAR_INPUT
END_VAR
VAR
END_VAR

(* --- Implementation --- *)
IF NOT g_regSendCanCbk_l THEN
	g_regSendCanCbk_err_u16 := bds_canopen_regSendCanCbk(ADR(trampolineSendCan));
	g_regSendCanCbk_l       := bds_canopen_ret_te.BDS_CANOPEN_OK_E = g_regSendCanCbk_err_u16;
END_IF

regSendCanCbk := g_regSendCanCbk_l;
