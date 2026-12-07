(* --- Interface --- *)
TYPE SdoReq_ts : STRUCT
		/// SDO request status.
		status_e : bds_canopen_sdoClientReqStatus_te;
		/// SDO function to apply.
		fun_e : SdoFun_te;
		/// CAN channel.
		/// Possible values: 
		/// - BDS_CAN_1_D(0)
		/// - BDS_CAN_2_D(1)
		/// - BDS_CAN_3_D(2)
		canChnl_e : bds_canopen_Chnl_te;
		/// Node-ID of the node whose object dictionary entry is to be accessed.
		/// For local objects, use the own node ID.
		/// Range: 1 to 127.
		nodeId_u8 : USINT;
		/// Main object dictionary index.
		index_u16 : UINT;
		/// Object dictionary sub-index.
		subIndex_u8 : USINT;
		/// Enables the query after parameter access has concluded.
		/// Set to FALSE after completion to release internal resources.
		/// Possible values: TRUE or FALSE.
		enable_l : BOOL;
		/// Zero-based data buffer.
		data_au8 : ARRAY[0..7] OF USINT;
		/// Number of bytes to read or write.
		datalength_u32 : UDINT;
		/// SDO request timeout.
		timeout_u32 : UDINT;
		/// SDO abort code. On completion of a remote request, this field is updated
		/// according to the CiA-301 specification.
		errInfo_u32 : UDINT;
		/// Object data type (numeric or non-numeric/string).
		/// Possible values:
		/// - BDS_CANOPEN_SDO_NUM_OBJ (0x80)
		/// - BDS_CANOPEN_SDO_NONNUM_OBJ (0x7F)
		objType_u8 : USINT;
	END_STRUCT
END_TYPE
