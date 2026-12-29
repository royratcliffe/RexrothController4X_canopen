(* --- Interface --- *)
/// Reports an NMT Reset Application command.
/// Return zero on success or a nonzero application status.
METHOD ResetApplIndcn : UINT
VAR_INPUT
	chnl_e : bds_canopen_Chnl_te;
END_VAR
