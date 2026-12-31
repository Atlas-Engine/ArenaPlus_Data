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
	built = 1798729112,
	builtText = "2026-12-31 09:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 15, 11, -37, 354 },
			["Lsj|nightslayer"] = { 12, 11, 66, 340 },
			["Möxie|dreamscythe"] = { 8, 6, 11, 340 },
			["Gzlol|dreamscythe"] = { 7, 6, 10, 340 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 42, 34, 51, 354 },
			["Gzlol|dreamscythe"] = { 34, 30, 191, 340 },
			["Lunyxd|nightslayer"] = { 28, 21, 49, 404 },
			["Psilocybé|nightslayer"] = { 28, 21, -9, 394 },
			["Morepower|nightslayer"] = { 28, 19, 54, 457 },
			["Xpectdeath|nightslayer"] = { 27, 19, 76, 456 },
			["Peacemanx|nightslayer"] = { 26, 12, 60, 550 },
			["Rmbrain|nightslayer"] = { 26, 12, 73, 546 },
			["Faeriejane|nightslayer"] = { 19, 9, 115, 520 },
			["Doobmaxtwo|nightslayer"] = { 15, 12, -17, 442 },
			["Triylz|nightslayer"] = { 13, 12, -23, 442 },
			["Lsj|nightslayer"] = { 12, 11, 66, 340 },
			["Zido|nightslayer"] = { 12, 11, -28, 408 },
			["Castercorner|nightslayer"] = { 16, 5, 194, 549 },
			["Hillarybankz|nightslayer"] = { 6, 12, -27, 641 },
			["Palapapa|nightslayer"] = { 12, 4, 53, 420 },
			["Ariiana|nightslayer"] = { 9, 6, 7, 520 },
			["Mosquieto|nightslayer"] = { 8, 7, -11, 505 },
			["Reefey|nightslayer"] = { 8, 7, -97, 504 },
			["Swackedlol|nightslayer"] = { 9, 6, 11, 553 },
			["Möxie|dreamscythe"] = { 8, 6, 11, 340 },
			["Shigekazu|nightslayer"] = { 5, 9, -56, 604 },
			["Wílleh|nightslayer"] = { 5, 9, -56, 605 },
			["Woodbugz|nightslayer"] = { 5, 7, 15, 643 },
			["Pridiceqt|nightslayer"] = { 8, 3, 56, 578 },
			["Visernx|nightslayer"] = { 8, 3, 56, 594 },
			["Fáylaxp|nightslayer"] = { 6, 4, -19, 700 },
			["Ariiana|dreamscythe"] = { 5, 4, -34, 504 },
			["Ikzmaj|nightslayer"] = { 1, 8, -95, 520 },
			["Scratchie|nightslayer"] = { 1, 8, -93, 520 },
			["Swackedx|dreamscythe"] = { 5, 4, 17, 506 },
			["Wzbx|dreamscythe"] = { 2, 7, -43, 520 },
			["Badzor|nightslayer"] = { 7, 1, 41, 495 },
			["Pae|nightslayer"] = { 2, 6, -26, 515 },
			["Pz|nightslayer"] = { 2, 6, -28, 516 },
			["Rekzor|nightslayer"] = { 5, 3, -5, 420 },
			["Woodbugs|nightslayer"] = { 1, 5, -58, 700 },
			["Quirkymoans|dreamscythe"] = { 2, 3, -3, 520 },
			["Pizzaghetti|nightslayer"] = { 3, 1, 17, 520 },
			["Slimefeldx|nightslayer"] = { 1, 3, -19, 700 },
			["Zonixx|nightslayer"] = { 1, 3, -43, 700 },
			["Grandview|nightslayer"] = { 0, 2, -36, 590 },
			["Jackodawackö|nightslayer"] = { 2, 0, 22, 700 },
			["Onfarm|nightslayer"] = { 0, 2, -19, 700 },
			["Sneakysean|nightslayer"] = { 0, 2, -19, 520 },
			["Swiftys|dreamscythe"] = { 0, 2, -15, 516 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 42, 34, 51, 354 },
			["Gzlol|dreamscythe"] = { 34, 30, 191, 340 },
			["Morepower|nightslayer"] = { 35, 19, 95, 457 },
			["Xpectdeath|nightslayer"] = { 33, 19, 119, 456 },
			["Lunyxd|nightslayer"] = { 28, 21, 49, 404 },
			["Psilocybé|nightslayer"] = { 28, 21, -9, 394 },
			["Peacemanx|nightslayer"] = { 26, 12, 60, 550 },
			["Rmbrain|nightslayer"] = { 26, 12, 73, 546 },
			["Faeriejane|nightslayer"] = { 19, 9, 115, 520 },
			["Doobmaxtwo|nightslayer"] = { 15, 12, -17, 442 },
			["Triylz|nightslayer"] = { 15, 12, -17, 442 },
			["Lsj|nightslayer"] = { 12, 11, 66, 340 },
			["Zido|nightslayer"] = { 12, 11, -28, 408 },
			["Castercorner|nightslayer"] = { 16, 5, 194, 549 },
			["Hillarybankz|nightslayer"] = { 6, 12, -27, 641 },
			["Palapapa|nightslayer"] = { 12, 4, 53, 420 },
			["Ariiana|nightslayer"] = { 9, 6, 7, 520 },
			["Mosquieto|nightslayer"] = { 8, 7, -11, 505 },
			["Reefey|nightslayer"] = { 8, 7, -97, 504 },
			["Swackedlol|nightslayer"] = { 9, 6, 11, 553 },
			["Möxie|dreamscythe"] = { 8, 6, 11, 340 },
			["Shigekazu|nightslayer"] = { 5, 9, -56, 604 },
			["Wílleh|nightslayer"] = { 5, 9, -56, 605 },
			["Woodbugz|nightslayer"] = { 5, 7, 15, 643 },
			["Pridiceqt|nightslayer"] = { 8, 3, 56, 578 },
			["Visernx|nightslayer"] = { 8, 3, 56, 594 },
			["Fáylaxp|nightslayer"] = { 6, 4, -19, 700 },
			["Ariiana|dreamscythe"] = { 5, 4, -34, 504 },
			["Ikzmaj|nightslayer"] = { 1, 8, -95, 520 },
			["Scratchie|nightslayer"] = { 1, 8, -93, 520 },
			["Swackedx|dreamscythe"] = { 5, 4, 17, 506 },
			["Wzbx|dreamscythe"] = { 2, 7, -43, 520 },
			["Badzor|nightslayer"] = { 7, 1, 41, 495 },
			["Pae|nightslayer"] = { 2, 6, -26, 515 },
			["Pz|nightslayer"] = { 2, 6, -28, 516 },
			["Rekzor|nightslayer"] = { 5, 3, -5, 420 },
			["Albophd|nightslayer"] = { 1, 6, -60, 880 },
			["Tehexd|nightslayer"] = { 1, 6, -39, 880 },
			["Woodbugs|nightslayer"] = { 1, 5, -58, 700 },
			["Quirkymoans|dreamscythe"] = { 2, 3, -3, 520 },
			["Pizzaghetti|nightslayer"] = { 3, 1, 17, 520 },
			["Slimefeldx|nightslayer"] = { 1, 3, -19, 700 },
			["Zonixx|nightslayer"] = { 1, 3, -43, 700 },
			["Chancesxd|nightslayer"] = { 2, 0, 15, 798 },
			["Grandview|nightslayer"] = { 0, 2, -36, 590 },
			["Jackodawackö|nightslayer"] = { 2, 0, 22, 700 },
			["Kamí|nightslayer"] = { 2, 0, 2, 875 },
			["Onfarm|nightslayer"] = { 0, 2, -19, 700 },
			["Sneakysean|nightslayer"] = { 0, 2, -19, 520 },
			["Swiftys|dreamscythe"] = { 0, 2, -15, 516 },
			["Willinek|nightslayer"] = { 0, 2, -2, 769 },
		},
	},
}

