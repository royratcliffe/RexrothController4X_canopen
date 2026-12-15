(* --- Interface --- *)
METHOD FB_Init : BOOL
VAR_INPUT
	bInitRetains : BOOL;
	bInCopyCode  : BOOL;
	/// Indicates the CAN channel.
	chnl_e : bds_canopen_Chnl_te;
	/// Indicates the CANopen device's node identifier.
	/// Possible values: 1 to 27.
	nodeId_u8 : USINT;
END_VAR

(* --- Implementation --- *)
err_u16 := bds_canopen_setNodeId(chnl_e, nodeId_u8);
FB_Init := BDS_CANOPEN_NO_ERRORS_DU16 = err_u16;
