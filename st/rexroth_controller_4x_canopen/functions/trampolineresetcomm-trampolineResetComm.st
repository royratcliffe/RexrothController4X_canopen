(* --- Interface --- *)
/// Stack callback registered by regResetCommIndcn for all CANopen channels.
{attribute 'analysis' := '-140'}
FUNCTION trampolineResetComm : UINT
VAR_INPUT
	chnl_e : bds_canopen_Chnl_te;
END_VAR

(* --- Implementation --- *)
trampolineResetComm := fanOutResetComm(chnl_e);
