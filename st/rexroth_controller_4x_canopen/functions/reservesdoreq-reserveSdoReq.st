(* --- Interface --- *)
FUNCTION reserveSdoReq : SdoReq_t
VAR_INPUT
END_VAR
VAR
	tail : RC4X.CANNY.CONS_REG;
END_VAR

(* --- Implementation --- *)
tail := SdoReq.g_heap.collect();

IF tail <> RC4X.CANNY.CONS_NIL THEN
	SdoReq.g_as[tail AND RC4X.CANNY.CONS_MAX].status_e       := bds_canopen_sdoClientReqStatus_te.BDS_CANOPEN_SDO_NO_REQUEST_E;
	SdoReq.g_as[tail AND RC4X.CANNY.CONS_MAX].chnl_e         := bds_canopen_Chnl_te.BDS_CAN_NBR_E;
	SdoReq.g_as[tail AND RC4X.CANNY.CONS_MAX].nodeId_u8      := 16#00;
	SdoReq.g_as[tail AND RC4X.CANNY.CONS_MAX].index_u16      := 16#0000;
	SdoReq.g_as[tail AND RC4X.CANNY.CONS_MAX].subIndex_u8    := 16#00;
	SdoReq.g_as[tail AND RC4X.CANNY.CONS_MAX].enable_l       := FALSE;
	SdoReq.g_as[tail AND RC4X.CANNY.CONS_MAX].data_au8[0]    := 16#00;
	SdoReq.g_as[tail AND RC4X.CANNY.CONS_MAX].data_au8[1]    := 16#00;
	SdoReq.g_as[tail AND RC4X.CANNY.CONS_MAX].data_au8[2]    := 16#00;
	SdoReq.g_as[tail AND RC4X.CANNY.CONS_MAX].data_au8[3]    := 16#00;
	SdoReq.g_as[tail AND RC4X.CANNY.CONS_MAX].data_au8[4]    := 16#00;
	SdoReq.g_as[tail AND RC4X.CANNY.CONS_MAX].data_au8[5]    := 16#00;
	SdoReq.g_as[tail AND RC4X.CANNY.CONS_MAX].data_au8[6]    := 16#00;
	SdoReq.g_as[tail AND RC4X.CANNY.CONS_MAX].data_au8[7]    := 16#00;
	SdoReq.g_as[tail AND RC4X.CANNY.CONS_MAX].dataLength_u32 := 0;
	SdoReq.g_as[tail AND RC4X.CANNY.CONS_MAX].timeout_u32    := 0;
	SdoReq.g_as[tail AND RC4X.CANNY.CONS_MAX].errInfo_u32    := 0;
	SdoReq.g_as[tail AND RC4X.CANNY.CONS_MAX].objType_u8     := BDS_CANOPEN_SDO_NUM_OBJ;
END_IF

reserveSdoReq := tail;
