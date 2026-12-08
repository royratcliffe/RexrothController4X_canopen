(* --- Interface --- *)
/// Sends a CANopen frame on the indicated channel.
/// Return TRUE to stop fan-out to further handlers, or FALSE to continue.
METHOD SendCanCallback : BOOL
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
