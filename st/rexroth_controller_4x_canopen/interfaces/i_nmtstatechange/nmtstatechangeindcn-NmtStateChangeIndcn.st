(* --- Interface --- *)
/// Reports a requested local NMT state change.
/// Return FALSE to veto Operational; the return value is ignored for other states.
METHOD NmtStateChangeIndcn : BOOL
VAR_INPUT
	chnl_e     : bds_canopen_Chnl_te;
	newState_e : bds_canopen_nodeState_te;
END_VAR
