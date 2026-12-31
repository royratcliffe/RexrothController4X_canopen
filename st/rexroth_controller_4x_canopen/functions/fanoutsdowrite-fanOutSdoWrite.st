(* --- Interface --- *)
/// Dispatches an SDO write to the sole I_SdoWrite owner of the object.
/// Zero flags match all channels; otherwise bit chnl_e selects the channel.
/// No owner leaves normal stack handling in place. Multiple owners return
/// BDS_CANOPEN_INTERNAL_INCOMP_E without invoking any indication.
FUNCTION fanOutSdoWrite : bds_canopen_ret_te
VAR_INPUT
	chnl_e      : bds_canopen_Chnl_te;
	index_u16   : UINT;
	subIndex_u8 : USINT;
	sdoNum_u8   : USINT;
END_VAR
VAR
	opaque   : USINT := 0;
	itfHas   : __SYSTEM.IQueryInterface;
	flagsHas : BYTE;
	itf      : I_SdoWrite;
	owner    : I_SdoWrite;
END_VAR

(* --- Implementation --- *)
WHILE RC4X.callbackFanoutHasNext(opaque, itf => itfHas, flags => flagsHas) DO
	IF __QUERYINTERFACE(itfHas, itf) AND (flagsHas = 0 OR ((flagsHas AND SHL(1, TO_USINT(chnl_e))) <> 0)) THEN
		IF itf.OwnsSdoWrite(chnl_e, index_u16, subIndex_u8) THEN
			IF owner <> 0 THEN
				fanOutSdoWrite := bds_canopen_ret_te.BDS_CANOPEN_INTERNAL_INCOMP_E;
				RETURN;
			END_IF

			owner := itf;
		END_IF
	END_IF
END_WHILE

IF owner = 0 THEN
	fanOutSdoWrite := bds_canopen_ret_te.BDS_CANOPEN_OK_E;
ELSE
	fanOutSdoWrite := owner.SdoWriteIndcn(chnl_e, index_u16, subIndex_u8, sdoNum_u8);
END_IF
