(* --- Interface --- *)
/// Dispatches a CANopen send request to matching I_SendCan handlers.
/// Zero flags match all channels; otherwise bit chnl_e selects the channel.
/// Dispatch stops when a handler returns TRUE.
FUNCTION fanOutSendCan
VAR_INPUT
	/// CANopen channel requesting transmission.
	chnl_e      : bds_canopen_Chnl_te;
	/// CAN identifier.
	id_u32      : UDINT;
	/// Number of data bytes.
	numBytes_u8 : USINT;
	/// Pointer to the frame data.
	data_pau8   : POINTER TO USINT;
END_VAR
VAR
	opaque   : USINT := 0;
	itfHas   : __SYSTEM.IQueryInterface;
	flagsHas : BYTE;
	itf      : I_SendCan;
END_VAR

(* --- Implementation --- *)
WHILE RC4X.callbackFanoutHasNext(opaque, itf => itfHas, flags => flagsHas) DO
	IF __QUERYINTERFACE(itfHas, itf) AND (flagsHas = 0 OR ((flagsHas AND SHL(1, TO_USINT(chnl_e))) <> 0)) THEN
		IF itf.SendCanCallback(chnl_e, id_u32, numBytes_u8, data_pau8) THEN
			EXIT;
		END_IF
	END_IF
END_WHILE
