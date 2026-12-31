(* --- Interface --- *)
METHOD CanRxCallback
VAR_INPUT
	(* BDS CAN channel that received the frame.*)
	chnl_e : RC4X.bds_can_Chnl_te;
	(* Frame format value supplied by BDS.*)
	format_u8 : USINT;
	(* CAN identifier supplied by BDS.*)
	id_u32 : UDINT;
	(* Number of data bytes in the frame.*)
	numBytes_u8 : USINT;
	(* Pointer to the frame data bytes.*)
	data_pau8 : POINTER TO USINT;
END_VAR

(* --- Implementation --- *)
CASE chnl_e OF
RC4X.bds_can_Chnl_te.BDS_CAN_1_D:
	IF THIS^.chnl_e = bds_canopen_Chnl_te.BDS_CAN_1_D THEN
		err_u16 := bds_canopen_rxMsgProcess(bds_canopen_Chnl_te.BDS_CAN_1_D, format_u8, id_u32, numBytes_u8, data_pau8);
	END_IF
RC4X.bds_can_Chnl_te.BDS_CAN_2_D:
	IF THIS^.chnl_e = bds_canopen_Chnl_te.BDS_CAN_2_D THEN
		err_u16 := bds_canopen_rxMsgProcess(bds_canopen_Chnl_te.BDS_CAN_2_D, format_u8, id_u32, numBytes_u8, data_pau8);
	END_IF
RC4X.bds_can_Chnl_te.BDS_CAN_3_D:
	IF THIS^.chnl_e = bds_canopen_Chnl_te.BDS_CAN_3_D THEN
		err_u16 := bds_canopen_rxMsgProcess(bds_canopen_Chnl_te.BDS_CAN_3_D, format_u8, id_u32, numBytes_u8, data_pau8);
	END_IF
RC4X.bds_can_Chnl_te.BDS_CAN_4_D:
	IF THIS^.chnl_e = bds_canopen_Chnl_te.BDS_CAN_4_D THEN
		err_u16 := bds_canopen_rxMsgProcess(bds_canopen_Chnl_te.BDS_CAN_4_D, format_u8, id_u32, numBytes_u8, data_pau8);
	END_IF
RC4X.bds_can_Chnl_te.BDS_CAN_NBR_E:
	RETURN;
END_CASE
