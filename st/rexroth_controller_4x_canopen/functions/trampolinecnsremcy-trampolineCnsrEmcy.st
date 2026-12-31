(* --- Interface --- *)
/// Stack callback registered by regCnsrEmcyIndcn for all CANopen channels.
{attribute 'analysis' := '-140'}
FUNCTION trampolineCnsrEmcy
VAR_INPUT
	chnl_e      : bds_canopen_Chnl_te;
	emcyNum_u8  : USINT;
	errorReg_u8 : USINT;
	emcy_ps     : POINTER TO bds_canopen_emcy_ts;
END_VAR

(* --- Implementation --- *)
fanOutCnsrEmcy(chnl_e, emcyNum_u8, errorReg_u8, emcy_ps);
