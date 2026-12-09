(* --- Interface --- *)
FUNCTION writeSdoReqAtAdr : BOOL
VAR_INPUT
	sdoReq_ps : POINTER TO SdoReq_ts;
END_VAR

(* --- Implementation --- *)
IF sdoReq_ps = 0 THEN
	writeSdoReqAtAdr := FALSE;
	RETURN;
END_IF

sdoReq_ps^.status_e := bds_canopen_sdoWrite(sdoReq_ps^.chnl_e,
	                                        sdoReq_ps^.nodeId_u8,
	                                        sdoReq_ps^.index_u16,
	                                        sdoReq_ps^.subIndex_u8,
	                                        sdoReq_ps^.enable_l,
	                                        ADR(sdoReq_ps^.data_au8[0]),
	                                        sdoReq_ps^.dataLength_u32,
	                                        sdoReq_ps^.timeout_u32,
	                                        ADR(sdoReq_ps^.errInfo_u32),
	                                        sdoReq_ps^.objType_u8);

writeSdoReqAtAdr := TRUE;
