(* --- Interface --- *)
METHOD CfgSdo : BOOL
VAR_INPUT
	(* Byte offset in the 32-bit bank, from 0 to 3. *)
	shift_s32 : DINT;
	(* CANopen channel number, from 1 to 4. *)
	channel_u8 : USINT;
	(* CANopen node identifier. *)
	nodeId_u8 : USINT;
	(* Object dictionary index. *)
	index_u16 : UINT;
	(* Object dictionary sub-index. *)
	subIndex_u8 : USINT;
END_VAR
VAR
	sdoReq_e  : SdoReq_t;
	sdoReq_ps : POINTER TO SdoReq_ts;
END_VAR

(* --- Implementation --- *)
CfgSdo := FALSE;

(* A bank byte position must be within the four-byte 32-bit bank. *)
IF 0 > shift_s32 OR shift_s32 > 3 THEN
	RETURN;
END_IF

(* Validate the channel number. It must be between 1 and 4.
   Do this *before* lazy reservation of the SDO request. *)
IF 1 > channel_u8 OR channel_u8 > 4 THEN
	RETURN;
END_IF

sdoReq_e := sdoReqs_ae[shift_s32];

(* Lazy reservation of the SDO request. Only reserve if it hasn't been
   allocated yet. *)
IF sdoReq_e = SdoReq_te.NIL_E THEN
	sdoReq_e := reserveSdoReq();

	IF sdoReq_e = SdoReq_te.NIL_E THEN
		RETURN;
	END_IF

	sdoReqs_ae[shift_s32] := sdoReq_e;
END_IF

sdoReq_ps := adrOfSdoReq(sdoReq_e);

(* A reserved request must have a valid request structure. *)
IF sdoReq_ps = 0 THEN
	RETURN;
END_IF

(* Map the public 1-to-4 channel number onto the CAN channel enum. *)
CASE channel_u8 OF
1:
	sdoReq_ps^.chnl_e := bds_canopen_Chnl_te.BDS_CAN_1_D;
2:
	sdoReq_ps^.chnl_e := bds_canopen_Chnl_te.BDS_CAN_2_D;
3:
	sdoReq_ps^.chnl_e := bds_canopen_Chnl_te.BDS_CAN_3_D;
4:
	sdoReq_ps^.chnl_e := bds_canopen_Chnl_te.BDS_CAN_4_D;
ELSE
	RETURN;
END_CASE

(* Configure a one-byte SDO write for this bank position. *)
sdoReq_ps^.nodeId_u8      := nodeId_u8;
sdoReq_ps^.index_u16      := index_u16;
sdoReq_ps^.subIndex_u8    := subIndex_u8;
sdoReq_ps^.dataLength_u32 := 1;
CfgSdo                    := TRUE;
