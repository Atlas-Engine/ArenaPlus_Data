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
	built = 1798685915,
	builtText = "2026-12-30 09:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Willinek|nightslayer"] = { 0, 2, -2, 49 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Albophd|nightslayer"] = { 1, 6, -60, 160 },
			["Morepower|nightslayer"] = { 7, 0, 41, 160 },
			["Tehexd|nightslayer"] = { 1, 6, -39, 160 },
			["Chancesxd|nightslayer"] = { 2, 0, 15, 78 },
			["Kamí|nightslayer"] = { 2, 0, 2, 155 },
			["Triylz|nightslayer"] = { 2, 0, 6, 76 },
			["Willinek|nightslayer"] = { 0, 2, -2, 49 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Albophd|nightslayer"] = { 1, 6, -60, 160 },
			["Morepower|nightslayer"] = { 7, 0, 41, 160 },
			["Tehexd|nightslayer"] = { 1, 6, -39, 160 },
			["Xpectdeath|nightslayer"] = { 6, 0, 43, 188 },
			["Chancesxd|nightslayer"] = { 2, 0, 15, 78 },
			["Kamí|nightslayer"] = { 2, 0, 2, 155 },
			["Triylz|nightslayer"] = { 2, 0, 6, 76 },
			["Willinek|nightslayer"] = { 0, 2, -2, 49 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Albophd|nightslayer"] = { 1, 6, -60, 160 },
			["Morepower|nightslayer"] = { 7, 0, 41, 160 },
			["Tehexd|nightslayer"] = { 1, 6, -39, 160 },
			["Xpectdeath|nightslayer"] = { 6, 0, 43, 188 },
			["Chancesxd|nightslayer"] = { 2, 0, 15, 78 },
			["Kamí|nightslayer"] = { 2, 0, 2, 155 },
			["Triylz|nightslayer"] = { 2, 0, 6, 76 },
			["Willinek|nightslayer"] = { 0, 2, -2, 49 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 22, 11, 1060 },
			["Möxie|dreamscythe"] = { 13, 8, 18, 1221 },
			["Kipesh|nightslayer"] = { 5, 7, -30, 1075 },
			["Peachnut|nightslayer"] = { 5, 7, -30, 1060 },
			["Tortapwndr|nightslayer"] = { 5, 7, -1, 1240 },
			["Willinek|nightslayer"] = { 6, 6, 64, 49 },
			["Zofì|nightslayer"] = { 5, 7, 1, 1240 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 1420 },
			["Quirkymoans|dreamscythe"] = { 8, 2, 57, 1190 },
			["Wzbx|dreamscythe"] = { 8, 2, 45, 1060 },
			["Shigekazu|nightslayer"] = { 8, 1, 34, 1253 },
			["Wílleh|nightslayer"] = { 8, 1, 34, 1249 },
			["Myo|nightslayer"] = { 4, 4, -22, 1375 },
			["Smeld|dreamscythe"] = { 6, 2, 29, 1240 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 1375 },
			["Zvn|dreamscythe"] = { 6, 2, 35, 1240 },
			["Albophd|nightslayer"] = { 1, 6, -60, 160 },
			["Morepower|nightslayer"] = { 7, 0, 41, 160 },
			["Tehexd|nightslayer"] = { 1, 6, -39, 160 },
			["Xpectdeath|nightslayer"] = { 6, 0, 43, 188 },
			["Pae|nightslayer"] = { 3, 0, 44, 1420 },
			["Chancesxd|nightslayer"] = { 2, 0, 15, 78 },
			["Kamí|nightslayer"] = { 2, 0, 2, 155 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 1420 },
			["Triylz|nightslayer"] = { 2, 0, 6, 76 },
			["Visernx|nightslayer"] = { 2, 0, 4, 1420 },
		},
	},
}

