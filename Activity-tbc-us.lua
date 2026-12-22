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
	built = 1797915513,
	builtText = "2026-12-21 11:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Blitzzkìn|nightslayer"] = { 2, 3, -24, 56 },
			["Macestunloto|nightslayer"] = { 2, 3, -33, 55 },
			["Yodead|nightslayer"] = { 2, 1, 15, 39 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 14, 7, 44, 100 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 75 },
			["Nlory|nightslayer"] = { 6, 11, 46, 76 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 62 },
			["Triylz|nightslayer"] = { 12, 4, 47, 61 },
			["Oppose|nightslayer"] = { 6, 6, -2, 100 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 56 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 100 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 55 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 100 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 79 },
			["Willinek|nightslayer"] = { 6, 4, 6, 173 },
			["Zofì|nightslayer"] = { 8, 2, 59, 100 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 60 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 159 },
			["Siusi|nightslayer"] = { 5, 2, 33, 100 },
			["Druudix|nightslayer"] = { 4, 1, 23, 100 },
			["Warex|nightslayer"] = { 4, 1, 23, 100 },
			["Wzbx|dreamscythe"] = { 2, 3, -6, 100 },
			["Cakæter|dreamscythe"] = { 1, 3, -18, 100 },
			["Yodead|nightslayer"] = { 3, 1, 20, 39 },
			["Morepower|nightslayer"] = { 1, 0, 5, 160 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 23, 100 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 19, 7, 64, 100 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 75 },
			["Nlory|nightslayer"] = { 6, 11, 46, 76 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 62 },
			["Triylz|nightslayer"] = { 12, 4, 47, 61 },
			["Oppose|nightslayer"] = { 6, 6, -2, 100 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 56 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 100 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 55 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 100 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 79 },
			["Varedis|dreamscythe"] = { 8, 2, -1, 223 },
			["Willinek|nightslayer"] = { 6, 4, 6, 173 },
			["Zofì|nightslayer"] = { 8, 2, 59, 100 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 60 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 159 },
			["Siusi|nightslayer"] = { 5, 2, 33, 100 },
			["Druudix|nightslayer"] = { 4, 1, 23, 100 },
			["Warex|nightslayer"] = { 4, 1, 23, 100 },
			["Wzbx|dreamscythe"] = { 2, 3, -6, 100 },
			["Cakæter|dreamscythe"] = { 1, 3, -18, 100 },
			["Yodead|nightslayer"] = { 3, 1, 20, 39 },
			["Methie|nightslayer"] = { 1, 1, -14, 228 },
			["Morepower|nightslayer"] = { 1, 0, 5, 160 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 23, 100 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 19, 7, 64, 100 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 75 },
			["Nlory|nightslayer"] = { 6, 11, 46, 76 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 62 },
			["Triylz|nightslayer"] = { 12, 4, 47, 61 },
			["Oppose|nightslayer"] = { 6, 6, -2, 100 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 56 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 100 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 55 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 100 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 79 },
			["Varedis|dreamscythe"] = { 8, 2, -1, 223 },
			["Willinek|nightslayer"] = { 6, 4, 6, 173 },
			["Zofì|nightslayer"] = { 8, 2, 59, 100 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 60 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 159 },
			["Siusi|nightslayer"] = { 5, 2, 33, 100 },
			["Druudix|nightslayer"] = { 4, 1, 23, 100 },
			["Warex|nightslayer"] = { 4, 1, 23, 100 },
			["Wzbx|dreamscythe"] = { 2, 3, -6, 100 },
			["Cakæter|dreamscythe"] = { 1, 3, -18, 100 },
			["Yodead|nightslayer"] = { 3, 1, 20, 39 },
			["Methie|nightslayer"] = { 1, 1, -14, 228 },
			["Morepower|nightslayer"] = { 1, 0, 5, 160 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 23, 100 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 13, 23, -106, 1266 },
			["Quirkydomes|dreamscythe"] = { 13, 23, -104, 1265 },
			["Gzlol|dreamscythe"] = { 19, 7, 64, 100 },
			["Yodead|nightslayer"] = { 15, 3, 27, 39 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 75 },
			["Nlory|nightslayer"] = { 6, 11, 46, 76 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 62 },
			["Triylz|nightslayer"] = { 12, 4, 47, 61 },
			["Magechamp|nightslayer"] = { 11, 4, 71, 1341 },
			["Morepower|nightslayer"] = { 13, 2, 16, 160 },
			["Ryybo|dreamscythe"] = { 7, 8, -94, 79 },
			["Xandxr|nightslayer"] = { 11, 4, 114, 1341 },
			["Oppose|nightslayer"] = { 6, 6, -2, 100 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 56 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 100 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 55 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 100 },
			["Varedis|dreamscythe"] = { 8, 2, -1, 223 },
			["Willinek|nightslayer"] = { 6, 4, 6, 173 },
			["Zofì|nightslayer"] = { 8, 2, 59, 100 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 60 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 159 },
			["Siusi|nightslayer"] = { 5, 2, 33, 100 },
			["Druudix|nightslayer"] = { 4, 1, 23, 100 },
			["Warex|nightslayer"] = { 4, 1, 23, 100 },
			["Wzbx|dreamscythe"] = { 2, 3, -6, 100 },
			["Cakæter|dreamscythe"] = { 1, 3, -18, 100 },
			["Methie|nightslayer"] = { 1, 1, -14, 228 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 23, 100 },
		},
	},
}

