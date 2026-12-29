(* --- Interface --- *)
/// Reports CANopen boot-up, heartbeat start or heartbeat loss for a monitored node.
METHOD HeartbeatErrCbk
VAR_INPUT
	/// CANopen channel monitoring the node.
	chnl_e : bds_canopen_Chnl_te;
	/// Node ID of the monitored device.
	nodeId_u8 : USINT;
	/// Heartbeat monitor event.
	error_e : bds_canopen_errorspec_te;
END_VAR
