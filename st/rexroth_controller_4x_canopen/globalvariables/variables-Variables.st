(* --- Interface --- *)
{attribute 'analysis' := '-43'}
{attribute 'conditionalshow'}
{attribute 'conditionalshow' := 'DevMode'}
{attribute 'hide'}
VAR_GLOBAL
	g_regSendCanCbk_l                : BOOL;
	g_regSendCanCbk_err_u16          : UINT;
	g_regHeartbeatErrCbk_l           : BOOL;
	g_regHeartbeatErrCbk_err_u16     : UINT;
	g_regCnsrEmcyIndcn_l             : BOOL;
	g_regCnsrEmcyIndcn_err_u16       : UINT;
	g_regNmtStateChangeIndcn_l       : BOOL;
	g_regNmtStateChangeIndcn_err_u16 : UINT;
	g_regResetApplIndcn_l            : BOOL;
	g_regResetApplIndcn_err_u16      : UINT;
	g_regResetCommIndcn_l            : BOOL;
	g_regResetCommIndcn_err_u16      : UINT;
	g_regPdoCnsrIndcn_l              : BOOL;
	g_regPdoCnsrIndcn_err_u16        : UINT;
END_VAR
