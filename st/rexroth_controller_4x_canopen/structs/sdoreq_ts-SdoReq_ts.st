(* --- Interface --- *)
TYPE SdoReq_ts : STRUCT
		// Indicates the CAN channel.
		// Possible values: 
		// - BDS_CAN_1_D(0)
		// - BDS_CAN_2_D(1)
		// - BDS_CAN_3_D(2)
		canChnl_e : bds_canopen_Chnl_te;
		// Indicates the Node-ID from which object data of object dictionary of that node is to be read.
		// For Accessing local object, use Own Node ID in NodeID_u8.
		// Possible values 1 to 127.
		nodeId_u8 : USINT;
		// Main Index of object to be accessed.
		index_u16 : UINT;
		// SubIndex of Object to be accessed.
		subIndex_u8 : USINT;
		// Enable or Disable of Query After a parameter access has concluded.This parameter must absolutely be set to FALSE to release the internal resources.
		// Possible values:
		// TRUE or FALSE
		enable_l : BOOL;
		// Pointer to Buffer to which Read data to be copied.
		data_pu8 : POINTER TO USINT;
		// Size of Data to be read.
		datalength_u32 : UDINT;
		// Timeout for SDO request.
		timeout_u32 : UDINT;
		// remote access,on sdo request completion of request Abort codes are updated in errInfo_u32 as per CiA-301 specification.
		errInfo_u32 : POINTER TO UDINT;
		// Type of Object data (Numeric or String).
		// Possible values
		// - BDS_CANOPEN_SDO_NUM_OBJ (0x80F)
		// - BDS_CANOPEN_SDO_NONNUM_OBJ (0x7F)
		objType_u8 : USINT;
	END_STRUCT
END_TYPE
