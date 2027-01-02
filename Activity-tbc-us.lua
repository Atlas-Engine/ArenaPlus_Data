-- Who has been playing, written by tools\UpdateActivity.ps1. Do not edit by hand.
--
-- Built from the activity log the ladder pass keeps, which records a row each
-- time a character's win or loss count moves between two polls. It costs no
-- requests: every figure here was already paid for by that pass.
--
-- Keyed by the display name exactly as the leaderboard carries it, joined to
-- the log on the generator's side. Do NOT lowercase a name to look it up:
-- Lua's :lower() folds only A-Z and would miss every accented character.
--
-- [hours][bracket]["Name|realm"] = { won, lost, rating moved, minutes ago }
--
-- "Minutes ago" counts back from `built` below, not from now, and it is when
-- the character was last SEEN to have played rather than when they played.
-- The ladder is polled on a timer, so a game is noticed at the next poll --
-- accurate to fifteen minutes on Mists and to the hour on Anniversary.
ArenaPlusData = ArenaPlusData or {}
local ns = ArenaPlusData

ns.ACTIVITY_BY_REGION = ns.ACTIVITY_BY_REGION or {}

ns.ACTIVITY_BY_REGION["tbc-us"] = {
	built = 1798894711,
	builtText = "2027-01-02 07:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 10, 11, -43, 278 },
			["Gzlol|dreamscythe"] = { 10, 11, -18, 220 },
			["Stupidhealer|nightslayer"] = { 14, 6, 37, 220 },
			["Lunytoon|nightslayer"] = { 13, 6, 16, 248 },
			["Psilocybé|nightslayer"] = { 13, 6, 23, 245 },
			["Grazmelkan|dreamscythe"] = { 6, 7, 9, 315 },
			["Quirkydomes|dreamscythe"] = { 6, 7, 9, 315 },
			["Xpectdeath|nightslayer"] = { 10, 2, 11, 220 },
			["Roachspray|nightslayer"] = { 4, 4, 19, 220 },
			["Chancesxd|nightslayer"] = { 4, 3, -7, 291 },
			["Jackodawackö|nightslayer"] = { 4, 3, 18, 292 },
			["Palapapa|nightslayer"] = { 3, 1, -12, 250 },
			["Rekzor|nightslayer"] = { 3, 1, -11, 248 },
			["Pridiceqt|nightslayer"] = { 1, 1, 2, 357 },
			["Visernx|nightslayer"] = { 1, 1, 2, 358 },
			["Yodead|nightslayer"] = { 1, 1, -7, 359 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lunytoon|nightslayer"] = { 33, 26, 1, 248 },
			["Psilocybé|nightslayer"] = { 33, 26, 44, 245 },
			["Gzlol|dreamscythe"] = { 23, 32, -39, 220 },
			["Shigekazu|nightslayer"] = { 22, 25, -65, 405 },
			["Wílleh|nightslayer"] = { 22, 25, -65, 408 },
			["Grazmelkan|dreamscythe"] = { 19, 19, -21, 315 },
			["Quirkydomes|dreamscythe"] = { 19, 19, -21, 315 },
			["Yodead|nightslayer"] = { 14, 19, -123, 359 },
			["Morepower|nightslayer"] = { 11, 18, -77, 425 },
			["Earpugsqt|nightslayer"] = { 13, 14, -31, 553 },
			["Palapapa|nightslayer"] = { 20, 7, 23, 250 },
			["Playtolose|nightslayer"] = { 13, 14, 122, 556 },
			["Swiftys|dreamscythe"] = { 12, 15, -10, 484 },
			["Badraztas|nightslayer"] = { 14, 12, -9, 635 },
			["Tomtwocox|nightslayer"] = { 14, 12, 47, 642 },
			["Couchman|dreamscythe"] = { 11, 13, -67, 278 },
			["Kohhan|nightslayer"] = { 11, 13, -45, 383 },
			["Niceguycanni|nightslayer"] = { 11, 13, -105, 383 },
			["Arpx|nightslayer"] = { 17, 6, 35, 392 },
			["Stupidhealer|nightslayer"] = { 14, 6, 37, 220 },
			["Swackedlol|nightslayer"] = { 12, 8, 27, 423 },
			["Cresyda|nightslayer"] = { 10, 6, 23, 423 },
			["Cultxo|nightslayer"] = { 7, 9, -55, 510 },
			["Snoozin|nightslayer"] = { 7, 9, -55, 514 },
			["Umådbrø|nightslayer"] = { 7, 8, 40, 400 },
			["Dógface|nightslayer"] = { 11, 3, 202, 515 },
			["Druudix|nightslayer"] = { 11, 3, 127, 513 },
			["Criptonx|nightslayer"] = { 9, 3, -60, 668 },
			["Dybo|nightslayer"] = { 9, 3, -4, 437 },
			["Hairforkids|nightslayer"] = { 9, 3, 11, 436 },
			["Ryybo|dreamscythe"] = { 3, 9, -8, 609 },
			["Spicyarmpits|dreamscythe"] = { 3, 9, -15, 580 },
			["Wetdreamlol|nightslayer"] = { 9, 3, -62, 669 },
			["Xpectdeath|nightslayer"] = { 10, 2, 11, 220 },
			["Fáylaxp|nightslayer"] = { 4, 6, -52, 486 },
			["Smallpipi|nightslayer"] = { 9, 1, 78, 558 },
			["Terpenstein|nightslayer"] = { 9, 1, 175, 557 },
			["Pridiceqt|nightslayer"] = { 4, 5, 7, 357 },
			["Visernx|nightslayer"] = { 4, 5, 7, 358 },
			["Zido|nightslayer"] = { 5, 4, -37, 400 },
			["Roachspray|nightslayer"] = { 4, 4, 19, 220 },
			["Chancesxd|nightslayer"] = { 4, 3, -7, 291 },
			["Jackodawackö|nightslayer"] = { 4, 3, 18, 292 },
			["Egotestical|nightslayer"] = { 3, 2, 3, 400 },
			["Ariiana|nightslayer"] = { 2, 2, -6, 510 },
			["Gnaw|nightslayer"] = { 3, 1, -8, 383 },
			["Rekzor|nightslayer"] = { 3, 1, -11, 248 },
			["Notwzbx|dreamscythe"] = { 1, 0, 11, 400 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 26, 37, -81, 220 },
			["Lunytoon|nightslayer"] = { 33, 26, 1, 248 },
			["Psilocybé|nightslayer"] = { 33, 26, 44, 245 },
			["Shigekazu|nightslayer"] = { 22, 25, -65, 405 },
			["Wílleh|nightslayer"] = { 22, 25, -65, 408 },
			["Grazmelkan|dreamscythe"] = { 19, 19, -21, 315 },
			["Quirkydomes|dreamscythe"] = { 19, 19, -21, 315 },
			["Badraztas|nightslayer"] = { 17, 19, -28, 635 },
			["Tomtwocox|nightslayer"] = { 17, 19, 48, 642 },
			["Yodead|nightslayer"] = { 14, 19, -123, 359 },
			["Morepower|nightslayer"] = { 11, 18, -77, 425 },
			["Earpugsqt|nightslayer"] = { 13, 14, -31, 553 },
			["Palapapa|nightslayer"] = { 20, 7, 23, 250 },
			["Playtolose|nightslayer"] = { 13, 14, 122, 556 },
			["Swiftys|dreamscythe"] = { 12, 15, -10, 484 },
			["Couchman|dreamscythe"] = { 11, 13, -67, 278 },
			["Kohhan|nightslayer"] = { 11, 13, -45, 383 },
			["Niceguycanni|nightslayer"] = { 11, 13, -105, 383 },
			["Arpx|nightslayer"] = { 17, 6, 35, 392 },
			["Stupidhealer|nightslayer"] = { 14, 6, 37, 220 },
			["Swackedlol|nightslayer"] = { 12, 8, 27, 423 },
			["Criptonx|nightslayer"] = { 16, 3, -39, 668 },
			["Wetdreamlol|nightslayer"] = { 16, 3, -47, 669 },
			["Ryybo|dreamscythe"] = { 5, 12, -44, 609 },
			["Cresyda|nightslayer"] = { 10, 6, 23, 423 },
			["Cultxo|nightslayer"] = { 7, 9, -55, 510 },
			["Snoozin|nightslayer"] = { 7, 9, -55, 514 },
			["Umådbrø|nightslayer"] = { 7, 8, 40, 400 },
			["Dógface|nightslayer"] = { 11, 3, 202, 515 },
			["Druudix|nightslayer"] = { 11, 3, 127, 513 },
			["Dybo|nightslayer"] = { 9, 3, -4, 437 },
			["Hairforkids|nightslayer"] = { 9, 3, 11, 436 },
			["Spicyarmpits|dreamscythe"] = { 3, 9, -15, 580 },
			["Xpectdeath|nightslayer"] = { 10, 2, 11, 220 },
			["Fáylaxp|nightslayer"] = { 4, 6, -52, 486 },
			["Smallpipi|nightslayer"] = { 9, 1, 78, 558 },
			["Terpenstein|nightslayer"] = { 9, 1, 175, 557 },
			["Pridiceqt|nightslayer"] = { 4, 5, 7, 357 },
			["Visernx|nightslayer"] = { 4, 5, 7, 358 },
			["Zido|nightslayer"] = { 5, 4, -37, 400 },
			["Roachspray|nightslayer"] = { 4, 4, 19, 220 },
			["Chancesxd|nightslayer"] = { 4, 3, -7, 291 },
			["Jackodawackö|nightslayer"] = { 4, 3, 18, 292 },
			["Egotestical|nightslayer"] = { 3, 2, 3, 400 },
			["Ariiana|nightslayer"] = { 2, 2, -6, 510 },
			["Gnaw|nightslayer"] = { 3, 1, -8, 383 },
			["Rekzor|nightslayer"] = { 3, 1, -11, 248 },
			["Notwzbx|dreamscythe"] = { 1, 0, 11, 400 },
		},
		[3] = {
			["Blokezz|nightslayer"] = { 10, 1, 65, 967 },
			["Blueskies|dreamscythe"] = { 0, 11, -118, 940 },
			["Fishoilpill|nightslayer"] = { 11, 0, 50, 940 },
			["Mastèrmind|nightslayer"] = { 11, 0, 50, 994 },
		},
	},
}

