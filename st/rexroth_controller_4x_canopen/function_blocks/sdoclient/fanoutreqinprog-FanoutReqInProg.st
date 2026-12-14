(* --- Interface --- *)
METHOD PROTECTED FanOutReqInProg
VAR_INPUT
	inProg_l : BOOL;
	cyc_u16  : UINT;
	flags_u8 : USINT;
END_VAR
VAR
	opaque   : USINT := 0;
	itfHas   : __SYSTEM.IQueryInterface;
	flagsHas : BYTE;
	itf      : I_SdoReq;
END_VAR

(* --- Implementation --- *)
WHILE RC4X.callbackFanoutHasNext(opaque, itf => itfHas, flags => flagsHas) DO
	IF __QUERYINTERFACE(itfHas, itf) AND (flagsHas = 0 OR (flagsHas = flags_u8)) THEN
		IF itf.ReqInProg(flags_u8, inProg_l, cyc_u16) THEN
			EXIT;
		END_IF
	END_IF
END_WHILE
