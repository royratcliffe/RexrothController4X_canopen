(* --- Interface --- *)
/// Notifies registered I_NmtStateChange handlers before the local NMT state changes.
/// A handler with zero registration flags matches every channel. Otherwise, the
/// bit at position chnl_e (zero-based) must be set in the handler's flags.
///
/// For an Operational request, returns FALSE if any matching handler returns
/// FALSE. All matching handlers are notified even after a veto. Returns TRUE
/// if no handler matches, or for any other target state regardless of handler results.
/// The trampoline passes the Operational decision to bds_canopen_CallbackStatus.
FUNCTION fanOutNmtStateChange : BOOL
VAR_INPUT
	/// CANopen channel of the local node.
	chnl_e : bds_canopen_Chnl_te;
	/// Requested NMT state, not the current state.
	newState_e : bds_canopen_nodeState_te;
END_VAR
VAR
	opaque   : USINT := 0;
	itfHas   : __SYSTEM.IQueryInterface;
	flagsHas : BYTE;
	itf      : I_NmtStateChange;
	err_l    : BOOL;
END_VAR

(* --- Implementation --- *)
fanOutNmtStateChange := TRUE;

WHILE RC4X.callbackFanoutHasNext(opaque, itf => itfHas, flags => flagsHas) DO
	IF __QUERYINTERFACE(itfHas, itf) AND (flagsHas = 0 OR ((flagsHas AND SHL(1, TO_USINT(chnl_e))) <> 0)) THEN
		err_l := itf.NmtStateChangeIndcn(chnl_e, newState_e);

		IF newState_e = bds_canopen_nodeState_te.BDS_CANOPEN_OPERATIONAL_E AND NOT err_l THEN
			fanOutNmtStateChange := FALSE;
			EXIT;
		END_IF
	END_IF
END_WHILE
