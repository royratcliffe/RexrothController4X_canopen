(* --- Interface --- *)
METHOD FB_Init : BOOL
VAR_INPUT
	bInitRetains : BOOL;
	bInCopyCode  : BOOL;
	chnl_e       : bds_canopen_Chnl_te;
END_VAR

(* --- Implementation --- *)
THIS^.chnl_e := chnl_e;
FB_Init      := RC4X.registerCallback(THIS^);
