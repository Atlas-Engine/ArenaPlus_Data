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
	built = 1798901912,
	builtText = "2027-01-02 09:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 10, 11, -18, 340 },
			["Stupidhealer|nightslayer"] = { 14, 6, 37, 340 },
			["Xpectdeath|nightslayer"] = { 10, 2, 11, 340 },
			["Roachspray|nightslayer"] = { 4, 4, 19, 340 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lunytoon|nightslayer"] = { 33, 26, 1, 368 },
			["Psilocybé|nightslayer"] = { 33, 26, 44, 365 },
			["Gzlol|dreamscythe"] = { 23, 32, -39, 340 },
			["Shigekazu|nightslayer"] = { 22, 25, -65, 525 },
			["Wílleh|nightslayer"] = { 22, 25, -65, 528 },
			["Grazmelkan|dreamscythe"] = { 19, 19, -21, 435 },
			["Quirkydomes|dreamscythe"] = { 19, 19, -21, 435 },
			["Yodead|nightslayer"] = { 14, 19, -123, 479 },
			["Morepower|nightslayer"] = { 11, 18, -77, 545 },
			["Earpugsqt|nightslayer"] = { 13, 14, -31, 673 },
			["Playtolose|nightslayer"] = { 13, 14, 122, 676 },
			["Swiftys|dreamscythe"] = { 12, 15, -10, 604 },
			["Couchman|dreamscythe"] = { 11, 13, -67, 398 },
			["Kohhan|nightslayer"] = { 11, 13, -45, 503 },
			["Niceguycanni|nightslayer"] = { 11, 13, -105, 503 },
			["Stupidhealer|nightslayer"] = { 14, 6, 37, 340 },
			["Swackedlol|nightslayer"] = { 12, 8, 27, 543 },
			["Palapapa|nightslayer"] = { 15, 4, 50, 370 },
			["Cresyda|nightslayer"] = { 10, 6, 23, 543 },
			["Cultxo|nightslayer"] = { 7, 9, -55, 630 },
			["Snoozin|nightslayer"] = { 7, 9, -55, 634 },
			["Arpx|nightslayer"] = { 12, 3, 75, 512 },
			["Umådbrø|nightslayer"] = { 7, 8, 40, 520 },
			["Dógface|nightslayer"] = { 11, 3, 202, 635 },
			["Druudix|nightslayer"] = { 11, 3, 127, 633 },
			["Dybo|nightslayer"] = { 9, 3, -4, 557 },
			["Hairforkids|nightslayer"] = { 9, 3, 11, 557 },
			["Spicyarmpits|dreamscythe"] = { 3, 9, -15, 700 },
			["Xpectdeath|nightslayer"] = { 10, 2, 11, 340 },
			["Fáylaxp|nightslayer"] = { 4, 6, -52, 606 },
			["Smallpipi|nightslayer"] = { 9, 1, 78, 678 },
			["Terpenstein|nightslayer"] = { 9, 1, 175, 677 },
			["Pridiceqt|nightslayer"] = { 4, 5, 7, 477 },
			["Visernx|nightslayer"] = { 4, 5, 7, 478 },
			["Zido|nightslayer"] = { 5, 4, -37, 520 },
			["Roachspray|nightslayer"] = { 4, 4, 19, 340 },
			["Chancesxd|nightslayer"] = { 4, 3, -7, 411 },
			["Jackodawackö|nightslayer"] = { 4, 3, 18, 412 },
			["Egotestical|nightslayer"] = { 3, 2, 3, 520 },
			["Ariiana|nightslayer"] = { 2, 2, -6, 630 },
			["Gnaw|nightslayer"] = { 3, 1, -8, 503 },
			["Rekzor|nightslayer"] = { 3, 1, -11, 368 },
			["Notwzbx|dreamscythe"] = { 1, 0, 11, 520 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 26, 37, -81, 340 },
			["Lunytoon|nightslayer"] = { 33, 26, 1, 368 },
			["Psilocybé|nightslayer"] = { 33, 26, 44, 365 },
			["Shigekazu|nightslayer"] = { 22, 25, -65, 525 },
			["Wílleh|nightslayer"] = { 22, 25, -65, 528 },
			["Grazmelkan|dreamscythe"] = { 19, 19, -21, 435 },
			["Quirkydomes|dreamscythe"] = { 19, 19, -21, 435 },
			["Badraztas|nightslayer"] = { 17, 19, -28, 755 },
			["Tomtwocox|nightslayer"] = { 17, 19, 48, 762 },
			["Yodead|nightslayer"] = { 14, 19, -123, 479 },
			["Morepower|nightslayer"] = { 11, 18, -77, 545 },
			["Earpugsqt|nightslayer"] = { 13, 14, -31, 673 },
			["Palapapa|nightslayer"] = { 20, 7, 23, 370 },
			["Playtolose|nightslayer"] = { 13, 14, 122, 676 },
			["Swiftys|dreamscythe"] = { 12, 15, -10, 604 },
			["Couchman|dreamscythe"] = { 11, 13, -67, 398 },
			["Kohhan|nightslayer"] = { 11, 13, -45, 503 },
			["Niceguycanni|nightslayer"] = { 11, 13, -105, 503 },
			["Arpx|nightslayer"] = { 17, 6, 35, 512 },
			["Stupidhealer|nightslayer"] = { 14, 6, 37, 340 },
			["Swackedlol|nightslayer"] = { 12, 8, 27, 543 },
			["Criptonx|nightslayer"] = { 16, 3, -39, 788 },
			["Wetdreamlol|nightslayer"] = { 16, 3, -47, 789 },
			["Ryybo|dreamscythe"] = { 5, 12, -44, 729 },
			["Cresyda|nightslayer"] = { 10, 6, 23, 543 },
			["Cultxo|nightslayer"] = { 7, 9, -55, 630 },
			["Snoozin|nightslayer"] = { 7, 9, -55, 634 },
			["Umådbrø|nightslayer"] = { 7, 8, 40, 520 },
			["Dógface|nightslayer"] = { 11, 3, 202, 635 },
			["Druudix|nightslayer"] = { 11, 3, 127, 633 },
			["Dybo|nightslayer"] = { 9, 3, -4, 557 },
			["Hairforkids|nightslayer"] = { 9, 3, 11, 557 },
			["Spicyarmpits|dreamscythe"] = { 3, 9, -15, 700 },
			["Xpectdeath|nightslayer"] = { 10, 2, 11, 340 },
			["Fáylaxp|nightslayer"] = { 4, 6, -52, 606 },
			["Smallpipi|nightslayer"] = { 9, 1, 78, 678 },
			["Terpenstein|nightslayer"] = { 9, 1, 175, 677 },
			["Pridiceqt|nightslayer"] = { 4, 5, 7, 477 },
			["Visernx|nightslayer"] = { 4, 5, 7, 478 },
			["Zido|nightslayer"] = { 5, 4, -37, 520 },
			["Roachspray|nightslayer"] = { 4, 4, 19, 340 },
			["Chancesxd|nightslayer"] = { 4, 3, -7, 411 },
			["Jackodawackö|nightslayer"] = { 4, 3, 18, 412 },
			["Egotestical|nightslayer"] = { 3, 2, 3, 520 },
			["Ariiana|nightslayer"] = { 2, 2, -6, 630 },
			["Gnaw|nightslayer"] = { 3, 1, -8, 503 },
			["Rekzor|nightslayer"] = { 3, 1, -11, 368 },
			["Notwzbx|dreamscythe"] = { 1, 0, 11, 520 },
		},
		[3] = {
			["Blokezz|nightslayer"] = { 10, 1, 65, 1087 },
			["Blueskies|dreamscythe"] = { 0, 11, -118, 1060 },
			["Fishoilpill|nightslayer"] = { 11, 0, 50, 1060 },
			["Mastèrmind|nightslayer"] = { 11, 0, 50, 1114 },
		},
	},
}

