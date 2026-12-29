(* --- Interface --- *)
/// Reports a received CANopen emergency message.
METHOD CnsrEmcyIndcn
VAR_INPUT
	/// CANopen channel receiving the emergency message.
	chnl_e : bds_canopen_Chnl_te;
	/// EMCY consumer number, not the sender's node ID.
	emcyNum_u8 : USINT;
	/// Error register received in the emergency message.
	errorReg_u8 : USINT;
	/// Pointer to the EMCY payload; treat as read-only and copy it if needed after the callback returns.
	emcy_ps : POINTER TO bds_canopen_emcy_ts;
END_VAR
