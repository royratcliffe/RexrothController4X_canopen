(* --- Interface --- *)
/// Runs before the server sends the object value. The handler may refresh the value.
/// Return BDS_CANOPEN_OK_E to proceed or an error to abort the transfer.
/// On BDS_CANOPEN_SDO_IND_BUSY_E, finish later with bds_canopen_finishSdoRead
/// using the same channel and SDO number.
METHOD SdoReadIndcn : bds_canopen_ret_te
VAR_INPUT
	chnl_e      : bds_canopen_Chnl_te;
	index_u16   : UINT;
	subIndex_u8 : USINT;
	sdoNum_u8   : USINT;
END_VAR
