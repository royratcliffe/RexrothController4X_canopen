(* --- Interface --- *)
FUNCTION cfgSdoReqChnl
VAR_INPUT
	sdoReq_e : SdoReq_t;
	chnl_e   : bds_canopen_Chnl_te;
END_VAR
VAR
	sdoReq_ps : POINTER TO SdoReq_ts;
END_VAR

(* --- Implementation --- *)
sdoReq_ps := adrOfSdoReq(sdoReq_e);

IF sdoReq_ps <> 0 THEN
	sdoReq_ps^.chnl_e := chnl_e;
END_IF
