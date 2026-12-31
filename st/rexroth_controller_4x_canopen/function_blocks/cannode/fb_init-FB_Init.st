(* --- Interface --- *)
/// Sets the CANopen node identifier for the specified CAN channel.
/// This call is mandatory before bds_canopen_initComm. For multiple
/// CAN channels, set the node identifier for every channel before
/// initialising CANopen communication for the first time.
///
/// Without LSS (Layer Setting Service), the node identifier may be
/// statically configured or exposed through a manufacturer-specific
/// object for SDO configuration. When LSS is used, the LSS master
/// assigns the node identifier.
///
/// The CANopen library does not store the node identifier. Application
/// software is responsible for storing it in non-volatile memory. Pass
/// the final identifier that the CANopen library instance shall use.
/// An identifier assigned through LSS is reported to application
/// software by bds_canopen_regLssIndcn. Calling this API after LSS
/// assignment overrides the identifier assigned by LSS; use it with
/// care. Do not use this API with the easy-to-use APIs, where node
/// identifier configuration is handled internally and cannot be
/// overridden.
METHOD FB_Init : BOOL
VAR_INPUT
	bInitRetains : BOOL;
	bInCopyCode  : BOOL;
	/// Indicates the CAN channel.
	chnl_e : bds_canopen_Chnl_te;
	/// Indicates the CANopen device's node identifier.
	nodeId_u8 : USINT;
END_VAR

(* --- Implementation --- *)
THIS^.chnl_e      := chnl_e;
THIS^.nodeId_u8   := nodeId_u8;
setNodeId_err_u16 := bds_canopen_setNodeId(chnl_e, nodeId_u8);
FB_Init           := BDS_CANOPEN_NO_ERRORS_DU16 = setNodeId_err_u16;
