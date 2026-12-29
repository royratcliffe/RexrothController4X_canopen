(* --- Interface --- *)
/// Notifies all matching I_CnsrEmcy handlers.
/// Zero flags match all channels; otherwise bit chnl_e selects the channel.
FUNCTION fanOutCnsrEmcy
VAR_INPUT
	chnl_e      : bds_canopen_Chnl_te;
	emcyNum_u8  : USINT;
	errorReg_u8 : USINT;
	emcy_ps     : POINTER TO bds_canopen_emcy_ts;
END_VAR
VAR
	opaque   : USINT := 0;
	itfHas   : __SYSTEM.IQueryInterface;
	flagsHas : BYTE;
	itf      : I_CnsrEmcy;
END_VAR

(* --- Implementation --- *)
WHILE RC4X.callbackFanoutHasNext(opaque, itf => itfHas, flags => flagsHas) DO
	IF __QUERYINTERFACE(itfHas, itf) AND (flagsHas = 0 OR ((flagsHas AND SHL(1, TO_USINT(chnl_e))) <> 0)) THEN
		itf.CnsrEmcyIndcn(chnl_e, emcyNum_u8, errorReg_u8, emcy_ps);
	END_IF
END_WHILE
