(* --- Interface --- *)
FUNCTION_BLOCK LongSdo1LoadBank IMPLEMENTS I_SdoReq
VAR_INPUT
	EN : BOOL := TRUE;
END_VAR
VAR_IN_OUT
	(* The 32-bit bank whose energised state is written through SDO. *)
	loadBank_fb : RC4X.CANNY.LongLoadBank;
	(* SDO client used to schedule bank state changes. *)
	sdoClient_fb : SdoClient;
END_VAR
VAR_OUTPUT
END_VAR
VAR
	loadBankMask_u32 : DWORD;
	(* Each array element drives one byte of the 32-bit bank to the CANopen network. *)
	sdoReqs_ae : ARRAY[0..3] OF SdoReq_t;
END_VAR
VAR_TEMP
	(* Mask of the bank channels that are currently energising. *)
	energising_u32 : DWORD;
	(* Byte offset within the 32-bit bank. *)
	shift_s32 : DINT;
	count_s32 : DINT := 0;
	sdoReq_ps : POINTER TO SdoReq_ts;
END_VAR

(* --- Implementation --- *)
IF NOT EN THEN
	RETURN;
END_IF

(* Ack the bank request for this byte position. *)
loadBank_fb(EN := TRUE, Mask_u32 := loadBankMask_u32);
loadBankMask_u32 := 16#0000_0000;
(* Read the energising mask once for this execution cycle. *)
energising_u32 := loadBank_fb.Energising;

(* There is nothing to schedule when nothing is being energised. *)
IF energising_u32 = 0 THEN
	RETURN;
END_IF

FOR shift_s32 := 0 TO 3 DO
	(* Check if the current request exists and its corresponding byte
	   shift is energising. If so, prepare and schedule the request. *)
	IF sdoReqs_ae[shift_s32] <> 0 AND (energising_u32 AND SHL(DWORD#16#0000_00FF, 8 * shift_s32)) <> 0 THEN
		(* Do not replace or re-schedule a request that is already active. *)
		IF sdoClient_fb.ReqInProg <> sdoReqs_ae[shift_s32] THEN
			sdoReq_ps := adrOfSdoReq(sdoReqs_ae[shift_s32]);

			IF sdoReq_ps <> 0 THEN
				(* XOR isolates the changed bits between the energised and energising states;
				   shifting by the byte offset selects the data byte for this SDO request. *)
				sdoReq_ps^.data_au8[0] := TO_BYTE(SHR(loadBank_fb.Energised XOR loadBank_fb.Energising, 8 * shift_s32));
				sdoReq_ps^.enable_l    := TRUE;

				IF sdoClient_fb.Sched(sdoReqs_ae[shift_s32]) THEN
					count_s32 := count_s32 + 1;
				END_IF
			END_IF
		END_IF
	END_IF
END_FOR
