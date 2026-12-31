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
	built = 1798682312,
	builtText = "2026-12-30 08:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Chancesxd|nightslayer"] = { 2, 0, 15, 18 },
			["Triylz|nightslayer"] = { 2, 0, 6, 16 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Albophd|nightslayer"] = { 1, 6, -60, 100 },
			["Morepower|nightslayer"] = { 7, 0, 41, 100 },
			["Tehexd|nightslayer"] = { 1, 6, -39, 100 },
			["Xpectdeath|nightslayer"] = { 6, 0, 43, 128 },
			["Chancesxd|nightslayer"] = { 2, 0, 15, 18 },
			["Kamí|nightslayer"] = { 2, 0, 2, 95 },
			["Triylz|nightslayer"] = { 2, 0, 6, 16 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Albophd|nightslayer"] = { 1, 6, -60, 100 },
			["Morepower|nightslayer"] = { 7, 0, 41, 100 },
			["Tehexd|nightslayer"] = { 1, 6, -39, 100 },
			["Xpectdeath|nightslayer"] = { 6, 0, 43, 128 },
			["Chancesxd|nightslayer"] = { 2, 0, 15, 18 },
			["Kamí|nightslayer"] = { 2, 0, 2, 95 },
			["Triylz|nightslayer"] = { 2, 0, 6, 16 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Albophd|nightslayer"] = { 1, 6, -60, 100 },
			["Morepower|nightslayer"] = { 7, 0, 41, 100 },
			["Tehexd|nightslayer"] = { 1, 6, -39, 100 },
			["Xpectdeath|nightslayer"] = { 6, 0, 43, 128 },
			["Chancesxd|nightslayer"] = { 2, 0, 15, 18 },
			["Kamí|nightslayer"] = { 2, 0, 2, 95 },
			["Triylz|nightslayer"] = { 2, 0, 6, 16 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 22, 11, 1000 },
			["Shigekazu|nightslayer"] = { 16, 6, 40, 1193 },
			["Wílleh|nightslayer"] = { 16, 6, 40, 1189 },
			["Möxie|dreamscythe"] = { 13, 8, 18, 1161 },
			["Triylz|nightslayer"] = { 17, 3, 31, 16 },
			["Doobmaxtwo|nightslayer"] = { 15, 3, 25, 1393 },
			["Kipesh|nightslayer"] = { 5, 7, -30, 1015 },
			["Peachnut|nightslayer"] = { 5, 7, -30, 1000 },
			["Tortapwndr|nightslayer"] = { 5, 7, -1, 1180 },
			["Zofì|nightslayer"] = { 5, 7, 1, 1180 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 1360 },
			["Quirkymoans|dreamscythe"] = { 8, 2, 57, 1130 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 1422 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 1422 },
			["Willinek|nightslayer"] = { 6, 4, 66, 1360 },
			["Wzbx|dreamscythe"] = { 8, 2, 45, 1000 },
			["Fannypacker|nightslayer"] = { 2, 6, -83, 1423 },
			["Myo|nightslayer"] = { 4, 4, -22, 1315 },
			["Smeld|dreamscythe"] = { 6, 2, 29, 1180 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 1315 },
			["Tycat|nightslayer"] = { 2, 6, -83, 1423 },
			["Zvn|dreamscythe"] = { 6, 2, 35, 1180 },
			["Albophd|nightslayer"] = { 1, 6, -60, 100 },
			["Morepower|nightslayer"] = { 7, 0, 41, 100 },
			["Tehexd|nightslayer"] = { 1, 6, -39, 100 },
			["Xpectdeath|nightslayer"] = { 6, 0, 43, 128 },
			["Pae|nightslayer"] = { 3, 0, 44, 1360 },
			["Chancesxd|nightslayer"] = { 2, 0, 15, 18 },
			["Kamí|nightslayer"] = { 2, 0, 2, 95 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 1360 },
			["Visernx|nightslayer"] = { 2, 0, 4, 1360 },
		},
	},
}

