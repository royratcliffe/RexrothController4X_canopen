(* --- Interface --- *)
/// Stack callback registered by regPdoCnsrIndcn for all CANopen channels.
{attribute 'analysis' := '-140'}
FUNCTION trampolinePdoCnsr : UINT
VAR_INPUT
	chnl_e     : bds_canopen_Chnl_te;
	pdoNum_u16 : UINT;
	pdoState_e : bds_canopen_pdoState_te;
END_VAR

(* --- Implementation --- *)
trampolinePdoCnsr := fanOutPdoCnsr(chnl_e, pdoNum_u16, pdoState_e);
