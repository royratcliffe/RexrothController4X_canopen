(* --- Interface --- *)
/// Returns TRUE if this handler owns reads of the object on the specified channel.
/// This check must have no side effects; more than one handler may be queried.
METHOD OwnsSdoRead : BOOL
VAR_INPUT
	chnl_e      : bds_canopen_Chnl_te;
	index_u16   : UINT;
	subIndex_u8 : USINT;
END_VAR
