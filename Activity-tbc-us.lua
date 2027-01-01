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
	built = 1798772310,
	builtText = "2026-12-31 09:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Varedis|dreamscythe"] = { 3, 6, 0, 45 },
			["Shigekazu|nightslayer"] = { 2, 1, 0, 17 },
			["Wílleh|nightslayer"] = { 2, 1, 0, 18 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 8, 5, 9, 80 },
			["Yodead|nightslayer"] = { 8, 2, 23, 80 },
			["Varedis|dreamscythe"] = { 3, 6, 0, 45 },
			["Indoorcow|nightslayer"] = { 6, 2, -11, 142 },
			["Onfarm|nightslayer"] = { 6, 2, 56, 143 },
			["Swiftys|dreamscythe"] = { 2, 4, 16, 135 },
			["Gzlol|dreamscythe"] = { 2, 2, 20, 160 },
			["Shigekazu|nightslayer"] = { 2, 1, 0, 17 },
			["Wílleh|nightslayer"] = { 2, 1, 0, 18 },
			["Xpectdeath|nightslayer"] = { 0, 3, -38, 172 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 8, 11, -15, 80 },
			["Yodead|nightslayer"] = { 8, 2, 23, 80 },
			["Varedis|dreamscythe"] = { 3, 6, 0, 45 },
			["Xpectdeath|nightslayer"] = { 0, 9, -62, 172 },
			["Indoorcow|nightslayer"] = { 6, 2, -11, 142 },
			["Onfarm|nightslayer"] = { 6, 2, 56, 143 },
			["Criptonx|nightslayer"] = { 6, 0, 32, 253 },
			["Swiftys|dreamscythe"] = { 2, 4, 16, 135 },
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 209 },
			["Gzlol|dreamscythe"] = { 2, 2, 20, 160 },
			["Shigekazu|nightslayer"] = { 2, 1, 0, 17 },
			["Wílleh|nightslayer"] = { 2, 1, 0, 18 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 8, 11, -15, 80 },
			["Yodead|nightslayer"] = { 8, 2, 23, 80 },
			["Varedis|dreamscythe"] = { 3, 6, 0, 45 },
			["Xpectdeath|nightslayer"] = { 0, 9, -62, 172 },
			["Indoorcow|nightslayer"] = { 6, 2, -11, 142 },
			["Onfarm|nightslayer"] = { 6, 2, 56, 143 },
			["Criptonx|nightslayer"] = { 6, 0, 32, 253 },
			["Swiftys|dreamscythe"] = { 2, 4, 16, 135 },
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 209 },
			["Gzlol|dreamscythe"] = { 2, 2, 20, 160 },
			["Shigekazu|nightslayer"] = { 2, 1, 0, 17 },
			["Wílleh|nightslayer"] = { 2, 1, 0, 18 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 42, 34, 51, 1074 },
			["Gzlol|dreamscythe"] = { 36, 32, 211, 160 },
			["Morepower|nightslayer"] = { 36, 30, 39, 80 },
			["Xpectdeath|nightslayer"] = { 27, 28, 14, 172 },
			["Lunyxd|nightslayer"] = { 28, 21, 49, 1124 },
			["Psilocybé|nightslayer"] = { 28, 21, -9, 1114 },
			["Peacemanx|nightslayer"] = { 26, 12, 60, 1270 },
			["Rmbrain|nightslayer"] = { 26, 12, 73, 1266 },
			["Faeriejane|nightslayer"] = { 19, 9, 115, 1240 },
			["Doobmaxtwo|nightslayer"] = { 15, 12, -17, 1162 },
			["Triylz|nightslayer"] = { 13, 12, -23, 1162 },
			["Lsj|nightslayer"] = { 12, 11, 66, 1060 },
			["Zido|nightslayer"] = { 12, 11, -28, 1128 },
			["Castercorner|nightslayer"] = { 16, 5, 194, 1269 },
			["Hillarybankz|nightslayer"] = { 6, 12, -27, 1361 },
			["Shigekazu|nightslayer"] = { 7, 10, -56, 17 },
			["Wílleh|nightslayer"] = { 7, 10, -56, 18 },
			["Palapapa|nightslayer"] = { 12, 4, 53, 1140 },
			["Ariiana|nightslayer"] = { 9, 6, 7, 1240 },
			["Mosquieto|nightslayer"] = { 8, 7, -11, 1225 },
			["Reefey|nightslayer"] = { 8, 7, -97, 1224 },
			["Swackedlol|nightslayer"] = { 9, 6, 11, 1273 },
			["Möxie|dreamscythe"] = { 8, 6, 11, 1060 },
			["Woodbugz|nightslayer"] = { 5, 7, 15, 1363 },
			["Pridiceqt|nightslayer"] = { 8, 3, 56, 1298 },
			["Visernx|nightslayer"] = { 8, 3, 56, 1314 },
			["Fáylaxp|nightslayer"] = { 6, 4, -19, 1420 },
			["Onfarm|nightslayer"] = { 6, 4, 37, 143 },
			["Yodead|nightslayer"] = { 8, 2, 23, 80 },
			["Ariiana|dreamscythe"] = { 5, 4, -34, 1224 },
			["Ikzmaj|nightslayer"] = { 1, 8, -95, 1240 },
			["Scratchie|nightslayer"] = { 1, 8, -93, 1240 },
			["Swackedx|dreamscythe"] = { 5, 4, 17, 1226 },
			["Varedis|dreamscythe"] = { 3, 6, 0, 45 },
			["Wzbx|dreamscythe"] = { 2, 7, -43, 1240 },
			["Badzor|nightslayer"] = { 7, 1, 41, 1215 },
			["Indoorcow|nightslayer"] = { 6, 2, -11, 142 },
			["Pae|nightslayer"] = { 2, 6, -26, 1235 },
			["Pz|nightslayer"] = { 2, 6, -28, 1236 },
			["Rekzor|nightslayer"] = { 5, 3, -5, 1140 },
			["Swiftys|dreamscythe"] = { 2, 6, 1, 135 },
			["Criptonx|nightslayer"] = { 6, 0, 32, 253 },
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 209 },
			["Woodbugs|nightslayer"] = { 1, 5, -58, 1420 },
			["Quirkymoans|dreamscythe"] = { 2, 3, -3, 1240 },
			["Pizzaghetti|nightslayer"] = { 3, 1, 17, 1240 },
			["Slimefeldx|nightslayer"] = { 1, 3, -19, 1420 },
			["Zonixx|nightslayer"] = { 1, 3, -43, 1420 },
			["Grandview|nightslayer"] = { 0, 2, -36, 1310 },
			["Jackodawackö|nightslayer"] = { 2, 0, 22, 1420 },
			["Sneakysean|nightslayer"] = { 0, 2, -19, 1240 },
		},
	},
}

