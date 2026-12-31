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
	built = 1798678713,
	builtText = "2026-12-30 07:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Albophd|nightslayer"] = { 1, 6, -60, 40 },
			["Morepower|nightslayer"] = { 7, 0, 41, 40 },
			["Tehexd|nightslayer"] = { 1, 6, -39, 40 },
			["Kamí|nightslayer"] = { 2, 0, 2, 35 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Albophd|nightslayer"] = { 1, 6, -60, 40 },
			["Morepower|nightslayer"] = { 7, 0, 41, 40 },
			["Tehexd|nightslayer"] = { 1, 6, -39, 40 },
			["Xpectdeath|nightslayer"] = { 6, 0, 43, 68 },
			["Kamí|nightslayer"] = { 2, 0, 2, 35 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Albophd|nightslayer"] = { 1, 6, -60, 40 },
			["Morepower|nightslayer"] = { 7, 0, 41, 40 },
			["Tehexd|nightslayer"] = { 1, 6, -39, 40 },
			["Xpectdeath|nightslayer"] = { 6, 0, 43, 68 },
			["Kamí|nightslayer"] = { 2, 0, 2, 35 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Albophd|nightslayer"] = { 1, 6, -60, 40 },
			["Morepower|nightslayer"] = { 7, 0, 41, 40 },
			["Tehexd|nightslayer"] = { 1, 6, -39, 40 },
			["Xpectdeath|nightslayer"] = { 6, 0, 43, 68 },
			["Kamí|nightslayer"] = { 2, 0, 2, 35 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 22, 11, 940 },
			["Möxie|dreamscythe"] = { 13, 12, 8, 1101 },
			["Shigekazu|nightslayer"] = { 16, 6, 40, 1133 },
			["Wílleh|nightslayer"] = { 16, 6, 40, 1129 },
			["Doobmaxtwo|nightslayer"] = { 15, 3, 25, 1333 },
			["Triylz|nightslayer"] = { 15, 3, 25, 1333 },
			["Kipesh|nightslayer"] = { 5, 7, -30, 955 },
			["Peachnut|nightslayer"] = { 5, 7, -30, 940 },
			["Tortapwndr|nightslayer"] = { 5, 7, -1, 1120 },
			["Zofì|nightslayer"] = { 5, 7, 1, 1120 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 1300 },
			["Quirkymoans|dreamscythe"] = { 8, 2, 57, 1070 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 1362 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 1362 },
			["Willinek|nightslayer"] = { 6, 4, 66, 1300 },
			["Wzbx|dreamscythe"] = { 8, 2, 45, 940 },
			["Fannypacker|nightslayer"] = { 2, 6, -83, 1363 },
			["Myo|nightslayer"] = { 4, 4, -22, 1255 },
			["Smeld|dreamscythe"] = { 6, 2, 29, 1120 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 1255 },
			["Tycat|nightslayer"] = { 2, 6, -83, 1363 },
			["Zvn|dreamscythe"] = { 6, 2, 35, 1120 },
			["Albophd|nightslayer"] = { 1, 6, -60, 40 },
			["Morepower|nightslayer"] = { 7, 0, 41, 40 },
			["Tehexd|nightslayer"] = { 1, 6, -39, 40 },
			["Xpectdeath|nightslayer"] = { 6, 0, 43, 68 },
			["Pae|nightslayer"] = { 3, 0, 44, 1300 },
			["Pz|nightslayer"] = { 3, 0, 44, 1432 },
			["Kamí|nightslayer"] = { 2, 0, 2, 35 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 1300 },
			["Visernx|nightslayer"] = { 2, 0, 4, 1300 },
		},
	},
}

