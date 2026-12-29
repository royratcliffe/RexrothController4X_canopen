(* --- Interface --- *)
/// Validates the value after the stack writes it to the local object dictionary.
/// Return BDS_CANOPEN_OK_E to accept or an error to abort the transfer.
/// Rexroth documents rollback for numeric values of up to four bytes.
/// On BDS_CANOPEN_SDO_IND_BUSY_E, finish later with bds_canopen_finishSdoWrite
/// using the same channel and SDO number.
METHOD SdoWriteIndcn : bds_canopen_ret_te
VAR_INPUT
	chnl_e      : bds_canopen_Chnl_te;
	index_u16   : UINT;
	subIndex_u8 : USINT;
	sdoNum_u8   : USINT;
END_VAR
