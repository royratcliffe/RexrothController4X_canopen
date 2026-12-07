(* --- Interface --- *)
FUNCTION_BLOCK RxMsgProcess IMPLEMENTS RC4X.I_CanRx
VAR_INPUT
END_VAR
VAR_OUTPUT
END_VAR
VAR
	chnl_e  : bds_canopen_Chnl_te;
	err_u16 : UINT;
END_VAR
