(* --- Interface --- *)
/// Common CANopen send callback for all channels, forwarding to fan-out.
/// Register with bds_canopen_regSendCanCbk before bds_canopen_initComm.
/// The registration API is restricted to trusted partitions.
FUNCTION trampolineSendCan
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

(* --- Implementation --- *)
fanOutSendCan(chnl_e, id_u32, numBytes_u8, data_pau8);
