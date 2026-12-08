(* --- Interface --- *)
METHOD FB_Init : BOOL
VAR_INPUT
	bInitRetains : BOOL;
	bInCopyCode  : BOOL;
END_VAR

(* --- Implementation --- *)
(* Register this function block with RC4X callback fan-out. *)
FB_Init := RC4X.registerCallback(THIS^);
