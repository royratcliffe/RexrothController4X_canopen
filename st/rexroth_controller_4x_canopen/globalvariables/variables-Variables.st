(* --- Interface --- *)
/// Internal registration state for the CANopen stack callbacks, shared across channels.
/// The corresponding reg... helper owns each pair. The _l flag latches on
/// successful registration; while FALSE, a later call retries registration.
/// The _err_u16 field records the last stack registration result, not a handler result.
/// A zero status alone does not prove that registration has been attempted.
/// Register application handlers separately with RC4X.registerCallback.
{attribute 'analysis' := '-43'}
{attribute 'conditionalshow'}
{attribute 'conditionalshow' := 'DevMode'}
{attribute 'hide'}
VAR_GLOBAL
	/// CAN frame transmission callback. Registered by CanNode.InitComm.
	g_regSendCanCbk_l       : BOOL;
	g_regSendCanCbk_err_u16 : UINT;
	/// Heartbeat monitor callback for remote node events.
	g_regHeartbeatErrCbk_l       : BOOL;
	g_regHeartbeatErrCbk_err_u16 : UINT;
	/// Emergency (EMCY) consumer indication.
	g_regCnsrEmcyIndcn_l       : BOOL;
	g_regCnsrEmcyIndcn_err_u16 : UINT;
	/// Local NMT state change indication, including requests to enter Operational.
	g_regNmtStateChangeIndcn_l       : BOOL;
	g_regNmtStateChangeIndcn_err_u16 : UINT;
	/// NMT Reset Application indication.
	g_regResetApplIndcn_l       : BOOL;
	g_regResetApplIndcn_err_u16 : UINT;
	/// NMT Reset Communication indication.
	g_regResetCommIndcn_l       : BOOL;
	g_regResetCommIndcn_err_u16 : UINT;
	/// Receive PDO indication after the mapped objects have been updated.
	g_regPdoCnsrIndcn_l       : BOOL;
	g_regPdoCnsrIndcn_err_u16 : UINT;
	/// Local SDO server read indication, before the value is sent.
	g_regSdoReadIndcn_l       : BOOL;
	g_regSdoReadIndcn_err_u16 : UINT;
	/// Local SDO server write indication, after the new value is written.
	g_regSdoWriteIndcn_l       : BOOL;
	g_regSdoWriteIndcn_err_u16 : UINT;
END_VAR
