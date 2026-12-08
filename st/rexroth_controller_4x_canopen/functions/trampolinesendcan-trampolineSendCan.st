(* --- Interface --- *)
/// Common CANopen send callback for all channels, forwarding to fan-out.
/// Register with bds_canopen_regSendCanCbk before bds_canopen_initComm.
/// The registration API is restricted to trusted partitions.
///
/// Example, during initialisation, after registering an I_SendCan handler
/// with RC4X.registerCallback (result_u16 is a UINT):
///
/// result_u16 := bds_canopen_regSendCanCbk(ADR(trampolineSendCan));
/// IF result_u16 = BDS_CANOPEN_NO_ERRORS_DU16 THEN
///     (* Initialise CANopen with bds_canopen_initComm. *)
/// ELSE
///     (* Report the registration error; do not initialise CANopen. *)
/// END_IF
{attribute 'analysis' := '-140'}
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
