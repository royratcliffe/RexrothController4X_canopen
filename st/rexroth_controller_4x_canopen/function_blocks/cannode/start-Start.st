(* --- Interface --- *)
/// Starts CANopen communication on the configured channel.
///
/// This method sends the CANopen boot-up message and makes the node ready for
/// communication. Communication must be initialised with see InitComm first.
/// The result is stored in start_err_u16.
METHOD Start : BOOL
VAR_INPUT
END_VAR

(* --- Implementation --- *)
start_err_u16 := bds_canopen_start(chnl_e);
Start         := BDS_CANOPEN_NO_ERRORS_DU16 = start_err_u16;
