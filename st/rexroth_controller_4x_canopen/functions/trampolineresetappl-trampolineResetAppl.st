(* --- Interface --- *)
/// Stack callback registered by regResetApplIndcn for all CANopen channels.
{attribute 'analysis' := '-140'}
FUNCTION trampolineResetAppl : UINT
VAR_INPUT
	chnl_e : bds_canopen_Chnl_te;
END_VAR

(* --- Implementation --- *)
trampolineResetAppl := fanOutResetAppl(chnl_e);
