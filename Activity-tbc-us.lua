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
	built = 1798721911,
	builtText = "2026-12-31 07:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 15, 11, -37, 234 },
			["Lsj|nightslayer"] = { 12, 11, 66, 220 },
			["Zido|nightslayer"] = { 12, 11, -28, 288 },
			["Lunyxd|nightslayer"] = { 11, 5, 39, 284 },
			["Psilocybé|nightslayer"] = { 11, 5, 29, 274 },
			["Möxie|dreamscythe"] = { 8, 6, 11, 220 },
			["Gzlol|dreamscythe"] = { 7, 6, 10, 220 },
			["Palapapa|nightslayer"] = { 7, 4, -4, 300 },
			["Doobmaxtwo|nightslayer"] = { 6, 4, 10, 322 },
			["Triylz|nightslayer"] = { 6, 4, 10, 322 },
			["Rekzor|nightslayer"] = { 5, 3, -5, 300 },
			["Morepower|nightslayer"] = { 4, 2, 46, 337 },
			["Xpectdeath|nightslayer"] = { 4, 2, 49, 336 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 42, 34, 51, 234 },
			["Gzlol|dreamscythe"] = { 34, 30, 191, 220 },
			["Lunyxd|nightslayer"] = { 28, 21, 49, 284 },
			["Psilocybé|nightslayer"] = { 28, 21, -9, 274 },
			["Morepower|nightslayer"] = { 28, 19, 54, 337 },
			["Xpectdeath|nightslayer"] = { 27, 19, 76, 336 },
			["Peacemanx|nightslayer"] = { 26, 12, 60, 430 },
			["Rmbrain|nightslayer"] = { 26, 12, 73, 426 },
			["Faeriejane|nightslayer"] = { 19, 9, 115, 400 },
			["Doobmaxtwo|nightslayer"] = { 15, 12, -17, 322 },
			["Triylz|nightslayer"] = { 15, 12, -17, 322 },
			["Lsj|nightslayer"] = { 12, 11, 66, 220 },
			["Zido|nightslayer"] = { 12, 11, -28, 288 },
			["Castercorner|nightslayer"] = { 16, 5, 194, 429 },
			["Hillarybankz|nightslayer"] = { 6, 12, -27, 521 },
			["Palapapa|nightslayer"] = { 12, 4, 53, 300 },
			["Ariiana|nightslayer"] = { 9, 6, 7, 400 },
			["Mosquieto|nightslayer"] = { 8, 7, -11, 385 },
			["Reefey|nightslayer"] = { 8, 7, -97, 384 },
			["Swackedlol|nightslayer"] = { 9, 6, 11, 433 },
			["Möxie|dreamscythe"] = { 8, 6, 11, 220 },
			["Shigekazu|nightslayer"] = { 5, 9, -56, 484 },
			["Wílleh|nightslayer"] = { 5, 9, -56, 485 },
			["Woodbugz|nightslayer"] = { 5, 7, 15, 523 },
			["Pridiceqt|nightslayer"] = { 8, 3, 56, 458 },
			["Visernx|nightslayer"] = { 8, 3, 56, 474 },
			["Fáylaxp|nightslayer"] = { 6, 4, -19, 580 },
			["Ariiana|dreamscythe"] = { 5, 4, -34, 384 },
			["Ikzmaj|nightslayer"] = { 1, 8, -95, 400 },
			["Scratchie|nightslayer"] = { 1, 8, -93, 400 },
			["Swackedx|dreamscythe"] = { 5, 4, 17, 386 },
			["Wzbx|dreamscythe"] = { 2, 7, -43, 400 },
			["Badzor|nightslayer"] = { 7, 1, 41, 375 },
			["Pae|nightslayer"] = { 2, 6, -26, 395 },
			["Pz|nightslayer"] = { 2, 6, -28, 396 },
			["Rekzor|nightslayer"] = { 5, 3, -5, 300 },
			["Woodbugs|nightslayer"] = { 1, 5, -58, 580 },
			["Quirkymoans|dreamscythe"] = { 2, 3, -3, 400 },
			["Pizzaghetti|nightslayer"] = { 3, 1, 17, 400 },
			["Slimefeldx|nightslayer"] = { 1, 3, -19, 580 },
			["Zonixx|nightslayer"] = { 1, 3, -43, 580 },
			["Chancesxd|nightslayer"] = { 2, 0, 15, 678 },
			["Grandview|nightslayer"] = { 0, 2, -36, 470 },
			["Jackodawackö|nightslayer"] = { 2, 0, 22, 580 },
			["Onfarm|nightslayer"] = { 0, 2, -19, 580 },
			["Sneakysean|nightslayer"] = { 0, 2, -19, 400 },
			["Swiftys|dreamscythe"] = { 0, 2, -15, 396 },
			["Willinek|nightslayer"] = { 0, 2, -2, 649 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 42, 34, 51, 234 },
			["Gzlol|dreamscythe"] = { 34, 30, 191, 220 },
			["Morepower|nightslayer"] = { 35, 19, 95, 337 },
			["Xpectdeath|nightslayer"] = { 33, 19, 119, 336 },
			["Lunyxd|nightslayer"] = { 28, 21, 49, 284 },
			["Psilocybé|nightslayer"] = { 28, 21, -9, 274 },
			["Peacemanx|nightslayer"] = { 26, 12, 60, 430 },
			["Rmbrain|nightslayer"] = { 26, 12, 73, 426 },
			["Faeriejane|nightslayer"] = { 19, 9, 115, 400 },
			["Doobmaxtwo|nightslayer"] = { 15, 12, -17, 322 },
			["Triylz|nightslayer"] = { 15, 12, -17, 322 },
			["Lsj|nightslayer"] = { 12, 11, 66, 220 },
			["Zido|nightslayer"] = { 12, 11, -28, 288 },
			["Castercorner|nightslayer"] = { 16, 5, 194, 429 },
			["Hillarybankz|nightslayer"] = { 6, 12, -27, 521 },
			["Palapapa|nightslayer"] = { 12, 4, 53, 300 },
			["Ariiana|nightslayer"] = { 9, 6, 7, 400 },
			["Mosquieto|nightslayer"] = { 8, 7, -11, 385 },
			["Reefey|nightslayer"] = { 8, 7, -97, 384 },
			["Swackedlol|nightslayer"] = { 9, 6, 11, 433 },
			["Möxie|dreamscythe"] = { 8, 6, 11, 220 },
			["Shigekazu|nightslayer"] = { 5, 9, -56, 484 },
			["Wílleh|nightslayer"] = { 5, 9, -56, 485 },
			["Woodbugz|nightslayer"] = { 5, 7, 15, 523 },
			["Pridiceqt|nightslayer"] = { 8, 3, 56, 458 },
			["Visernx|nightslayer"] = { 8, 3, 56, 474 },
			["Fáylaxp|nightslayer"] = { 6, 4, -19, 580 },
			["Ariiana|dreamscythe"] = { 5, 4, -34, 384 },
			["Ikzmaj|nightslayer"] = { 1, 8, -95, 400 },
			["Scratchie|nightslayer"] = { 1, 8, -93, 400 },
			["Swackedx|dreamscythe"] = { 5, 4, 17, 386 },
			["Wzbx|dreamscythe"] = { 2, 7, -43, 400 },
			["Badzor|nightslayer"] = { 7, 1, 41, 375 },
			["Pae|nightslayer"] = { 2, 6, -26, 395 },
			["Pz|nightslayer"] = { 2, 6, -28, 396 },
			["Rekzor|nightslayer"] = { 5, 3, -5, 300 },
			["Albophd|nightslayer"] = { 1, 6, -60, 760 },
			["Tehexd|nightslayer"] = { 1, 6, -39, 760 },
			["Woodbugs|nightslayer"] = { 1, 5, -58, 580 },
			["Quirkymoans|dreamscythe"] = { 2, 3, -3, 400 },
			["Pizzaghetti|nightslayer"] = { 3, 1, 17, 400 },
			["Slimefeldx|nightslayer"] = { 1, 3, -19, 580 },
			["Zonixx|nightslayer"] = { 1, 3, -43, 580 },
			["Chancesxd|nightslayer"] = { 2, 0, 15, 678 },
			["Grandview|nightslayer"] = { 0, 2, -36, 470 },
			["Jackodawackö|nightslayer"] = { 2, 0, 22, 580 },
			["Kamí|nightslayer"] = { 2, 0, 2, 755 },
			["Onfarm|nightslayer"] = { 0, 2, -19, 580 },
			["Sneakysean|nightslayer"] = { 0, 2, -19, 400 },
			["Swiftys|dreamscythe"] = { 0, 2, -15, 396 },
			["Willinek|nightslayer"] = { 0, 2, -2, 649 },
		},
	},
}

