(* --- Interface --- *)
FUNCTION_BLOCK CanNode
VAR_INPUT
END_VAR
VAR_OUTPUT
END_VAR
VAR
	/// CANopen channel used by this node.
	chnl_e : bds_canopen_Chnl_te;
	/// Node identifier configured for this channel.
	nodeId_u8       : USINT;
	/// Result code returned when setting the node identifier.
	setNodeErr_u16  : UINT;
	/// Result code returned when initialising CANopen communication.
	initCommErr_u16 : UINT;
	/// Result code returned when starting CANopen communication.
	startErr_u16 : UINT;
END_VAR
