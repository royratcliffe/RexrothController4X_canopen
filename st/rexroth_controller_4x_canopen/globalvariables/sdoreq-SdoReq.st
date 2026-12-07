(* --- Interface --- *)
{attribute 'qualified_only'}
{attribute 'conditionalshow'}
{attribute 'conditionalshow' := 'DevMode'}
{attribute 'hide'}
VAR_GLOBAL
	g_heap : RC4X.CANNY.ConsHeap;
	g_as   : ARRAY[1..RC4X.CANNY.CONS_MAX] OF SdoReq_ts;
END_VAR
