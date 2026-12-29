(* --- Interface --- *)
/// Notifies all matching I_HeartbeatErr handlers.
/// Zero flags match all channels; otherwise bit chnl_e selects the channel.
FUNCTION fanOutHeartbeatErr
VAR_INPUT
	chnl_e    : bds_canopen_Chnl_te;
	nodeId_u8 : USINT;
	error_e   : bds_canopen_errorspec_te;
END_VAR
VAR
	opaque   : USINT := 0;
	itfHas   : __SYSTEM.IQueryInterface;
	flagsHas : BYTE;
	itf      : I_HeartbeatErr;
END_VAR

(* --- Implementation --- *)
WHILE RC4X.callbackFanoutHasNext(opaque, itf => itfHas, flags => flagsHas) DO
	IF __QUERYINTERFACE(itfHas, itf) AND (flagsHas = 0 OR ((flagsHas AND SHL(1, TO_USINT(chnl_e))) <> 0)) THEN
		itf.HeartbeatErrCbk(chnl_e, nodeId_u8, error_e);
	END_IF
END_WHILE
