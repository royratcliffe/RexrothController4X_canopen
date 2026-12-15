(* --- Interface --- *)
METHOD Start : BOOL
VAR_INPUT
END_VAR

(* --- Implementation --- *)
startErr_u16 := bds_canopen_start(chnl_e);
Start        := BDS_CANOPEN_NO_ERRORS_DU16 = startErr_u16;
