(* --- Interface --- *)
/// Reports an NMT Reset Communication command.
/// Return zero on success or a nonzero application status.
METHOD ResetCommIndcn : UINT
VAR_INPUT
	chnl_e : bds_canopen_Chnl_te;
END_VAR
