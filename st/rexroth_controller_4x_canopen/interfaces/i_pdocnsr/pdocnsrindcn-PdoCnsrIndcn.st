(* --- Interface --- *)
/// Reports an RPDO after the stack updates its mapped objects.
/// Synchronous RPDOs are processed after the next SYNC.
/// Return zero on success or a nonzero application status.
METHOD PdoCnsrIndcn : UINT
VAR_INPUT
	/// CANopen channel of the received PDO.
	chnl_e : bds_canopen_Chnl_te;
	/// Receive PDO number.
	pdoNum_u16 : UINT;
	/// State reported by the PDO consumer.
	pdoState_e : bds_canopen_pdoState_te;
END_VAR
