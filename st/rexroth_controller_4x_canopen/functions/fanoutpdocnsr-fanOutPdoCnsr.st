(* --- Interface --- *)
/// Notifies all matching I_PdoCnsr handlers. Returns the first nonzero status, or zero.
/// Zero flags match all channels; otherwise bit chnl_e selects the channel.
FUNCTION fanOutPdoCnsr : UINT
VAR_INPUT
	chnl_e     : bds_canopen_Chnl_te;
	pdoNum_u16 : UINT;
	pdoState_e : bds_canopen_pdoState_te;
END_VAR
VAR
	opaque   : USINT := 0;
	itfHas   : __SYSTEM.IQueryInterface;
	flagsHas : BYTE;
	itf      : I_PdoCnsr;
	err_u16   : UINT;
END_VAR

(* --- Implementation --- *)
fanOutPdoCnsr := BDS_CANOPEN_NO_ERRORS_DU16;

WHILE RC4X.callbackFanoutHasNext(opaque, itf => itfHas, flags => flagsHas) DO
	IF __QUERYINTERFACE(itfHas, itf) AND (flagsHas = 0 OR ((flagsHas AND SHL(1, TO_USINT(chnl_e))) <> 0)) THEN
		err_u16 := itf.PdoCnsrIndcn(chnl_e, pdoNum_u16, pdoState_e);

		IF err_u16 <> BDS_CANOPEN_NO_ERRORS_DU16 THEN
			fanOutPdoCnsr := err_u16;
			EXIT;
		END_IF
	END_IF
END_WHILE
