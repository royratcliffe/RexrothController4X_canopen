(* --- Interface --- *)
/// Represents one CANopen node and provides the basic communication lifecycle.
///
/// Configure the node identifier during function-block initialisation, initialise
/// communication, then start the node. The CAN send callback must be registered
/// before communication initialisation.
///
/// CANopen protocol execution and timer incrementing are handled by the CANopen
/// library infrastructure and must not be called directly by application software.
FUNCTION_BLOCK CanNode
VAR_INPUT
END_VAR
VAR_OUTPUT
END_VAR
VAR
	/// CANopen channel used by this node.
	chnl_e : bds_canopen_Chnl_te;
	/// Node identifier configured for this channel.
	nodeId_u8 : USINT;
	/// Result code returned when setting the node identifier.
	setNodeId_err_u16 : UINT;
	/// Result code returned when initialising CANopen communication.
	initComm_err_u16 : UINT;
	/// Result code returned when starting CANopen communication.
	start_err_u16 : UINT;
END_VAR
