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
	built = 1798898315,
	builtText = "2027-01-02 08:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 10, 11, -43, 338 },
			["Gzlol|dreamscythe"] = { 10, 11, -18, 280 },
			["Stupidhealer|nightslayer"] = { 14, 6, 37, 280 },
			["Lunytoon|nightslayer"] = { 13, 6, 16, 308 },
			["Psilocybé|nightslayer"] = { 13, 6, 23, 305 },
			["Xpectdeath|nightslayer"] = { 10, 2, 11, 280 },
			["Roachspray|nightslayer"] = { 4, 4, 19, 280 },
			["Chancesxd|nightslayer"] = { 4, 3, -7, 351 },
			["Jackodawackö|nightslayer"] = { 4, 3, 18, 352 },
			["Palapapa|nightslayer"] = { 3, 1, -12, 310 },
			["Rekzor|nightslayer"] = { 3, 1, -11, 308 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lunytoon|nightslayer"] = { 33, 26, 1, 308 },
			["Psilocybé|nightslayer"] = { 33, 26, 44, 305 },
			["Gzlol|dreamscythe"] = { 23, 32, -39, 280 },
			["Shigekazu|nightslayer"] = { 22, 25, -65, 465 },
			["Wílleh|nightslayer"] = { 22, 25, -65, 468 },
			["Grazmelkan|dreamscythe"] = { 19, 19, -21, 375 },
			["Quirkydomes|dreamscythe"] = { 19, 19, -21, 375 },
			["Yodead|nightslayer"] = { 14, 19, -123, 419 },
			["Morepower|nightslayer"] = { 11, 18, -77, 485 },
			["Earpugsqt|nightslayer"] = { 13, 14, -31, 613 },
			["Palapapa|nightslayer"] = { 20, 7, 23, 310 },
			["Playtolose|nightslayer"] = { 13, 14, 122, 616 },
			["Swiftys|dreamscythe"] = { 12, 15, -10, 544 },
			["Badraztas|nightslayer"] = { 14, 12, -9, 695 },
			["Tomtwocox|nightslayer"] = { 14, 12, 47, 702 },
			["Couchman|dreamscythe"] = { 11, 13, -67, 338 },
			["Kohhan|nightslayer"] = { 11, 13, -45, 443 },
			["Niceguycanni|nightslayer"] = { 11, 13, -105, 443 },
			["Arpx|nightslayer"] = { 17, 6, 35, 452 },
			["Stupidhealer|nightslayer"] = { 14, 6, 37, 280 },
			["Swackedlol|nightslayer"] = { 12, 8, 27, 483 },
			["Cresyda|nightslayer"] = { 10, 6, 23, 483 },
			["Cultxo|nightslayer"] = { 7, 9, -55, 571 },
			["Snoozin|nightslayer"] = { 7, 9, -55, 574 },
			["Umådbrø|nightslayer"] = { 7, 8, 40, 460 },
			["Dógface|nightslayer"] = { 11, 3, 202, 575 },
			["Druudix|nightslayer"] = { 11, 3, 127, 573 },
			["Dybo|nightslayer"] = { 9, 3, -4, 497 },
			["Hairforkids|nightslayer"] = { 9, 3, 11, 497 },
			["Ryybo|dreamscythe"] = { 3, 9, -8, 669 },
			["Spicyarmpits|dreamscythe"] = { 3, 9, -15, 640 },
			["Xpectdeath|nightslayer"] = { 10, 2, 11, 280 },
			["Fáylaxp|nightslayer"] = { 4, 6, -52, 546 },
			["Smallpipi|nightslayer"] = { 9, 1, 78, 618 },
			["Terpenstein|nightslayer"] = { 9, 1, 175, 617 },
			["Pridiceqt|nightslayer"] = { 4, 5, 7, 417 },
			["Visernx|nightslayer"] = { 4, 5, 7, 418 },
			["Zido|nightslayer"] = { 5, 4, -37, 460 },
			["Roachspray|nightslayer"] = { 4, 4, 19, 280 },
			["Chancesxd|nightslayer"] = { 4, 3, -7, 351 },
			["Jackodawackö|nightslayer"] = { 4, 3, 18, 352 },
			["Egotestical|nightslayer"] = { 3, 2, 3, 460 },
			["Ariiana|nightslayer"] = { 2, 2, -6, 570 },
			["Gnaw|nightslayer"] = { 3, 1, -8, 443 },
			["Rekzor|nightslayer"] = { 3, 1, -11, 308 },
			["Notwzbx|dreamscythe"] = { 1, 0, 11, 460 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 26, 37, -81, 280 },
			["Lunytoon|nightslayer"] = { 33, 26, 1, 308 },
			["Psilocybé|nightslayer"] = { 33, 26, 44, 305 },
			["Shigekazu|nightslayer"] = { 22, 25, -65, 465 },
			["Wílleh|nightslayer"] = { 22, 25, -65, 468 },
			["Grazmelkan|dreamscythe"] = { 19, 19, -21, 375 },
			["Quirkydomes|dreamscythe"] = { 19, 19, -21, 375 },
			["Badraztas|nightslayer"] = { 17, 19, -28, 695 },
			["Tomtwocox|nightslayer"] = { 17, 19, 48, 702 },
			["Yodead|nightslayer"] = { 14, 19, -123, 419 },
			["Morepower|nightslayer"] = { 11, 18, -77, 485 },
			["Earpugsqt|nightslayer"] = { 13, 14, -31, 613 },
			["Palapapa|nightslayer"] = { 20, 7, 23, 310 },
			["Playtolose|nightslayer"] = { 13, 14, 122, 616 },
			["Swiftys|dreamscythe"] = { 12, 15, -10, 544 },
			["Couchman|dreamscythe"] = { 11, 13, -67, 338 },
			["Kohhan|nightslayer"] = { 11, 13, -45, 443 },
			["Niceguycanni|nightslayer"] = { 11, 13, -105, 443 },
			["Arpx|nightslayer"] = { 17, 6, 35, 452 },
			["Stupidhealer|nightslayer"] = { 14, 6, 37, 280 },
			["Swackedlol|nightslayer"] = { 12, 8, 27, 483 },
			["Criptonx|nightslayer"] = { 16, 3, -39, 728 },
			["Wetdreamlol|nightslayer"] = { 16, 3, -47, 729 },
			["Ryybo|dreamscythe"] = { 5, 12, -44, 669 },
			["Cresyda|nightslayer"] = { 10, 6, 23, 483 },
			["Cultxo|nightslayer"] = { 7, 9, -55, 571 },
			["Snoozin|nightslayer"] = { 7, 9, -55, 574 },
			["Umådbrø|nightslayer"] = { 7, 8, 40, 460 },
			["Dógface|nightslayer"] = { 11, 3, 202, 575 },
			["Druudix|nightslayer"] = { 11, 3, 127, 573 },
			["Dybo|nightslayer"] = { 9, 3, -4, 497 },
			["Hairforkids|nightslayer"] = { 9, 3, 11, 497 },
			["Spicyarmpits|dreamscythe"] = { 3, 9, -15, 640 },
			["Xpectdeath|nightslayer"] = { 10, 2, 11, 280 },
			["Fáylaxp|nightslayer"] = { 4, 6, -52, 546 },
			["Smallpipi|nightslayer"] = { 9, 1, 78, 618 },
			["Terpenstein|nightslayer"] = { 9, 1, 175, 617 },
			["Pridiceqt|nightslayer"] = { 4, 5, 7, 417 },
			["Visernx|nightslayer"] = { 4, 5, 7, 418 },
			["Zido|nightslayer"] = { 5, 4, -37, 460 },
			["Roachspray|nightslayer"] = { 4, 4, 19, 280 },
			["Chancesxd|nightslayer"] = { 4, 3, -7, 351 },
			["Jackodawackö|nightslayer"] = { 4, 3, 18, 352 },
			["Egotestical|nightslayer"] = { 3, 2, 3, 460 },
			["Ariiana|nightslayer"] = { 2, 2, -6, 570 },
			["Gnaw|nightslayer"] = { 3, 1, -8, 443 },
			["Rekzor|nightslayer"] = { 3, 1, -11, 308 },
			["Notwzbx|dreamscythe"] = { 1, 0, 11, 460 },
		},
		[3] = {
			["Blokezz|nightslayer"] = { 10, 1, 65, 1028 },
			["Blueskies|dreamscythe"] = { 0, 11, -118, 1000 },
			["Fishoilpill|nightslayer"] = { 11, 0, 50, 1000 },
			["Mastèrmind|nightslayer"] = { 11, 0, 50, 1054 },
		},
	},
}

