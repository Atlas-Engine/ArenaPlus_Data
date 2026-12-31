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
	built = 1798757912,
	builtText = "2026-12-31 05:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 0, 6, -24, 11 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 0, 6, -24, 11 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 0, 6, -24, 11 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 0, 6, -24, 11 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 42, 34, 51, 834 },
			["Gzlol|dreamscythe"] = { 34, 30, 191, 820 },
			["Morepower|nightslayer"] = { 35, 25, 71, 11 },
			["Xpectdeath|nightslayer"] = { 33, 19, 119, 936 },
			["Lunyxd|nightslayer"] = { 28, 21, 49, 884 },
			["Psilocybé|nightslayer"] = { 28, 21, -9, 874 },
			["Peacemanx|nightslayer"] = { 26, 12, 60, 1030 },
			["Rmbrain|nightslayer"] = { 26, 12, 73, 1026 },
			["Faeriejane|nightslayer"] = { 19, 9, 115, 1000 },
			["Doobmaxtwo|nightslayer"] = { 15, 12, -17, 922 },
			["Triylz|nightslayer"] = { 15, 12, -17, 922 },
			["Lsj|nightslayer"] = { 12, 11, 66, 820 },
			["Zido|nightslayer"] = { 12, 11, -28, 888 },
			["Castercorner|nightslayer"] = { 16, 5, 194, 1029 },
			["Hillarybankz|nightslayer"] = { 6, 12, -27, 1121 },
			["Palapapa|nightslayer"] = { 12, 4, 53, 900 },
			["Ariiana|nightslayer"] = { 9, 6, 7, 1000 },
			["Mosquieto|nightslayer"] = { 8, 7, -11, 985 },
			["Reefey|nightslayer"] = { 8, 7, -97, 984 },
			["Swackedlol|nightslayer"] = { 9, 6, 11, 1033 },
			["Möxie|dreamscythe"] = { 8, 6, 11, 820 },
			["Shigekazu|nightslayer"] = { 5, 9, -56, 1084 },
			["Wílleh|nightslayer"] = { 5, 9, -56, 1085 },
			["Woodbugz|nightslayer"] = { 5, 7, 15, 1123 },
			["Pridiceqt|nightslayer"] = { 8, 3, 56, 1058 },
			["Visernx|nightslayer"] = { 8, 3, 56, 1074 },
			["Fáylaxp|nightslayer"] = { 6, 4, -19, 1180 },
			["Ariiana|dreamscythe"] = { 5, 4, -34, 984 },
			["Ikzmaj|nightslayer"] = { 1, 8, -95, 1000 },
			["Scratchie|nightslayer"] = { 1, 8, -93, 1000 },
			["Swackedx|dreamscythe"] = { 5, 4, 17, 986 },
			["Wzbx|dreamscythe"] = { 2, 7, -43, 1000 },
			["Badzor|nightslayer"] = { 7, 1, 41, 975 },
			["Pae|nightslayer"] = { 2, 6, -26, 995 },
			["Pz|nightslayer"] = { 2, 6, -28, 996 },
			["Rekzor|nightslayer"] = { 5, 3, -5, 900 },
			["Albophd|nightslayer"] = { 1, 6, -60, 1360 },
			["Tehexd|nightslayer"] = { 1, 6, -39, 1360 },
			["Woodbugs|nightslayer"] = { 1, 5, -58, 1180 },
			["Quirkymoans|dreamscythe"] = { 2, 3, -3, 1000 },
			["Pizzaghetti|nightslayer"] = { 3, 1, 17, 1000 },
			["Slimefeldx|nightslayer"] = { 1, 3, -19, 1180 },
			["Zonixx|nightslayer"] = { 1, 3, -43, 1180 },
			["Chancesxd|nightslayer"] = { 2, 0, 15, 1278 },
			["Grandview|nightslayer"] = { 0, 2, -36, 1070 },
			["Jackodawackö|nightslayer"] = { 2, 0, 22, 1180 },
			["Kamí|nightslayer"] = { 2, 0, 2, 1355 },
			["Onfarm|nightslayer"] = { 0, 2, -19, 1180 },
			["Sneakysean|nightslayer"] = { 0, 2, -19, 1000 },
			["Swiftys|dreamscythe"] = { 0, 2, -15, 996 },
			["Willinek|nightslayer"] = { 0, 2, -2, 1249 },
		},
	},
}

