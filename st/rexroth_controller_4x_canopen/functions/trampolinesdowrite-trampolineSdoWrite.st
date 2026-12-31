(* --- Interface --- *)
/// Stack callback registered by regSdoWriteIndcn for all CANopen channels.
{attribute 'analysis' := '-140'}
FUNCTION trampolineSdoWrite : bds_canopen_ret_te
VAR_INPUT
	chnl_e      : bds_canopen_Chnl_te;
	index_u16   : UINT;
	subIndex_u8 : USINT;
	sdoNum_u8   : USINT;
END_VAR

(* --- Implementation --- *)
trampolineSdoWrite := fanOutSdoWrite(chnl_e, index_u16, subIndex_u8, sdoNum_u8);
