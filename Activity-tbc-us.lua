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
	built = 1798725511,
	builtText = "2026-12-31 08:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 15, 11, -37, 294 },
			["Lsj|nightslayer"] = { 12, 11, 66, 280 },
			["Zido|nightslayer"] = { 12, 11, -28, 348 },
			["Lunyxd|nightslayer"] = { 11, 5, 39, 344 },
			["Psilocybé|nightslayer"] = { 11, 5, 29, 334 },
			["Möxie|dreamscythe"] = { 8, 6, 11, 280 },
			["Gzlol|dreamscythe"] = { 7, 6, 10, 280 },
			["Rekzor|nightslayer"] = { 5, 3, -5, 360 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 42, 34, 51, 294 },
			["Gzlol|dreamscythe"] = { 34, 30, 191, 280 },
			["Lunyxd|nightslayer"] = { 28, 21, 49, 344 },
			["Psilocybé|nightslayer"] = { 28, 21, -9, 334 },
			["Morepower|nightslayer"] = { 28, 19, 54, 397 },
			["Xpectdeath|nightslayer"] = { 27, 19, 76, 396 },
			["Peacemanx|nightslayer"] = { 26, 12, 60, 490 },
			["Rmbrain|nightslayer"] = { 26, 12, 73, 486 },
			["Faeriejane|nightslayer"] = { 19, 9, 115, 460 },
			["Doobmaxtwo|nightslayer"] = { 15, 12, -17, 382 },
			["Triylz|nightslayer"] = { 13, 12, -23, 382 },
			["Lsj|nightslayer"] = { 12, 11, 66, 280 },
			["Zido|nightslayer"] = { 12, 11, -28, 348 },
			["Castercorner|nightslayer"] = { 16, 5, 194, 489 },
			["Hillarybankz|nightslayer"] = { 6, 12, -27, 581 },
			["Palapapa|nightslayer"] = { 12, 4, 53, 360 },
			["Ariiana|nightslayer"] = { 9, 6, 7, 460 },
			["Mosquieto|nightslayer"] = { 8, 7, -11, 445 },
			["Reefey|nightslayer"] = { 8, 7, -97, 444 },
			["Swackedlol|nightslayer"] = { 9, 6, 11, 493 },
			["Möxie|dreamscythe"] = { 8, 6, 11, 280 },
			["Shigekazu|nightslayer"] = { 5, 9, -56, 544 },
			["Wílleh|nightslayer"] = { 5, 9, -56, 545 },
			["Woodbugz|nightslayer"] = { 5, 7, 15, 583 },
			["Pridiceqt|nightslayer"] = { 8, 3, 56, 518 },
			["Visernx|nightslayer"] = { 8, 3, 56, 534 },
			["Fáylaxp|nightslayer"] = { 6, 4, -19, 640 },
			["Ariiana|dreamscythe"] = { 5, 4, -34, 444 },
			["Ikzmaj|nightslayer"] = { 1, 8, -95, 460 },
			["Scratchie|nightslayer"] = { 1, 8, -93, 460 },
			["Swackedx|dreamscythe"] = { 5, 4, 17, 446 },
			["Wzbx|dreamscythe"] = { 2, 7, -43, 460 },
			["Badzor|nightslayer"] = { 7, 1, 41, 435 },
			["Pae|nightslayer"] = { 2, 6, -26, 455 },
			["Pz|nightslayer"] = { 2, 6, -28, 456 },
			["Rekzor|nightslayer"] = { 5, 3, -5, 360 },
			["Woodbugs|nightslayer"] = { 1, 5, -58, 640 },
			["Quirkymoans|dreamscythe"] = { 2, 3, -3, 460 },
			["Pizzaghetti|nightslayer"] = { 3, 1, 17, 460 },
			["Slimefeldx|nightslayer"] = { 1, 3, -19, 640 },
			["Zonixx|nightslayer"] = { 1, 3, -43, 640 },
			["Grandview|nightslayer"] = { 0, 2, -36, 530 },
			["Jackodawackö|nightslayer"] = { 2, 0, 22, 640 },
			["Onfarm|nightslayer"] = { 0, 2, -19, 640 },
			["Sneakysean|nightslayer"] = { 0, 2, -19, 460 },
			["Swiftys|dreamscythe"] = { 0, 2, -15, 456 },
			["Willinek|nightslayer"] = { 0, 2, -2, 709 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 42, 34, 51, 294 },
			["Gzlol|dreamscythe"] = { 34, 30, 191, 280 },
			["Morepower|nightslayer"] = { 35, 19, 95, 397 },
			["Xpectdeath|nightslayer"] = { 33, 19, 119, 396 },
			["Lunyxd|nightslayer"] = { 28, 21, 49, 344 },
			["Psilocybé|nightslayer"] = { 28, 21, -9, 334 },
			["Peacemanx|nightslayer"] = { 26, 12, 60, 490 },
			["Rmbrain|nightslayer"] = { 26, 12, 73, 486 },
			["Faeriejane|nightslayer"] = { 19, 9, 115, 460 },
			["Doobmaxtwo|nightslayer"] = { 15, 12, -17, 382 },
			["Triylz|nightslayer"] = { 15, 12, -17, 382 },
			["Lsj|nightslayer"] = { 12, 11, 66, 280 },
			["Zido|nightslayer"] = { 12, 11, -28, 348 },
			["Castercorner|nightslayer"] = { 16, 5, 194, 489 },
			["Hillarybankz|nightslayer"] = { 6, 12, -27, 581 },
			["Palapapa|nightslayer"] = { 12, 4, 53, 360 },
			["Ariiana|nightslayer"] = { 9, 6, 7, 460 },
			["Mosquieto|nightslayer"] = { 8, 7, -11, 445 },
			["Reefey|nightslayer"] = { 8, 7, -97, 444 },
			["Swackedlol|nightslayer"] = { 9, 6, 11, 493 },
			["Möxie|dreamscythe"] = { 8, 6, 11, 280 },
			["Shigekazu|nightslayer"] = { 5, 9, -56, 544 },
			["Wílleh|nightslayer"] = { 5, 9, -56, 545 },
			["Woodbugz|nightslayer"] = { 5, 7, 15, 583 },
			["Pridiceqt|nightslayer"] = { 8, 3, 56, 518 },
			["Visernx|nightslayer"] = { 8, 3, 56, 534 },
			["Fáylaxp|nightslayer"] = { 6, 4, -19, 640 },
			["Ariiana|dreamscythe"] = { 5, 4, -34, 444 },
			["Ikzmaj|nightslayer"] = { 1, 8, -95, 460 },
			["Scratchie|nightslayer"] = { 1, 8, -93, 460 },
			["Swackedx|dreamscythe"] = { 5, 4, 17, 446 },
			["Wzbx|dreamscythe"] = { 2, 7, -43, 460 },
			["Badzor|nightslayer"] = { 7, 1, 41, 435 },
			["Pae|nightslayer"] = { 2, 6, -26, 455 },
			["Pz|nightslayer"] = { 2, 6, -28, 456 },
			["Rekzor|nightslayer"] = { 5, 3, -5, 360 },
			["Albophd|nightslayer"] = { 1, 6, -60, 820 },
			["Tehexd|nightslayer"] = { 1, 6, -39, 820 },
			["Woodbugs|nightslayer"] = { 1, 5, -58, 640 },
			["Quirkymoans|dreamscythe"] = { 2, 3, -3, 460 },
			["Pizzaghetti|nightslayer"] = { 3, 1, 17, 460 },
			["Slimefeldx|nightslayer"] = { 1, 3, -19, 640 },
			["Zonixx|nightslayer"] = { 1, 3, -43, 640 },
			["Chancesxd|nightslayer"] = { 2, 0, 15, 738 },
			["Grandview|nightslayer"] = { 0, 2, -36, 530 },
			["Jackodawackö|nightslayer"] = { 2, 0, 22, 640 },
			["Kamí|nightslayer"] = { 2, 0, 2, 815 },
			["Onfarm|nightslayer"] = { 0, 2, -19, 640 },
			["Sneakysean|nightslayer"] = { 0, 2, -19, 460 },
			["Swiftys|dreamscythe"] = { 0, 2, -15, 456 },
			["Willinek|nightslayer"] = { 0, 2, -2, 709 },
		},
	},
}

