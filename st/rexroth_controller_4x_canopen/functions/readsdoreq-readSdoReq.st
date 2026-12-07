(* --- Interface --- *)
FUNCTION readSdoReq : BOOL
VAR_INPUT
	sdoReq : POINTER TO SdoReq_ts;
END_VAR

(* --- Implementation --- *)
IF sdoReq = 0 THEN
	readSdoReq := FALSE;
	RETURN;
END_IF

sdoReq^.status_e := bds_canopen_sdoWrite(sdoReq^.canChnl_e,
	                                     sdoReq^.nodeId_u8,
	                                     sdoReq^.index_u16,
	                                     sdoReq^.subIndex_u8,
	                                     sdoReq^.enable_l,
	                                     ADR(sdoReq^.data_au8[0]),
	                                     sdoReq^.datalength_u32,
	                                     sdoReq^.timeout_u32,
	                                     ADR(sdoReq^.errInfo_u32),
	                                     sdoReq^.objType_u8);

readSdoReq := TRUE;
