; ===========================================================================
; ---------------------------------------------------------------------------
; Object 0F - "PRESS START BUTTON", "TM", and masking sprites on title screen
; ---------------------------------------------------------------------------

PSBTM:
		moveq	#0,d0
		move.b	obRoutine(a0),d0
		move.w	PSB_Index(pc,d0.w),d1
		jsr	PSB_Index(pc,d1.w)
		bra.w	DisplaySprite
; ===========================================================================
PSB_Index:	dc.w PSB_Main-PSB_Index
		dc.w PSB_PrsStart-PSB_Index
		dc.w PSB_Exit-PSB_Index
; ===========================================================================

PSB_Main:	; Routine 0

		; This code handles three different variations of title screen objects,
		; all depending on what the frame ID was when the object was loaded
		; (see the code around ".isjap" in "GM_Title").

		addq.b	#2,obRoutine(a0)			; advance to PSB_PrsStart (animate)
	if FixBugs
		; Fix horizontal title screen position
		move.w	#$80+$58,obX(a0)			; +8px
	else
		move.w	#$80+$50,obX(a0)			; original X-position
	endif
		move.w	#$80+$B0,obScreenY(a0)			; set Y-position
		move.l	#Map_PSB,obMap(a0)			; set mappings
		move.w	#ArtTile_Title_Foreground,obGfx(a0)	; set art tile (PSB tiles are inside the foreground emblem's graphics)

		cmpi.b	#2,obFrame(a0)				; is object "PRESS START"?
		blo.s	PSB_PrsStart				; if yes, branch

		; Object is either TM or masking sprites
		addq.b	#2,obRoutine(a0)			; advance to PSB_Exit (static)
		cmpi.b	#3,obFrame(a0)				; is the object "TM"?
		bne.s	PSB_Exit				; if not, branch (object is masking sprites)

		move.w	#ArtTile_Title_Trademark|Tile_Pal2,obGfx(a0) ; "TM" specific art tile
	if FixBugs
		; Fix horizontal title screen position
		move.w	#$80+$F8,obX(a0)			; +8px
	else
		move.w	#$80+$F0,obX(a0)			; original X-position
	endif
		move.w	#$80+$78,obScreenY(a0)			; set Y-position for TM
; ---------------------------------------------------------------------------

PSB_Exit:	; Routine 4
		rts						; return to display sprite
; ===========================================================================

PSB_PrsStart:	; Routine 2
		lea	(Ani_PSBTM).l,a1			; "PRESS START" is animated
		bra.w	AnimateSprite				; flash PSB object

; ===========================================================================