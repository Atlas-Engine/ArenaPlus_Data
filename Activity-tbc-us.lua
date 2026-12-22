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
	built = 1797911914,
	builtText = "2026-12-21 10:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 14, 7, 44, 40 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 15 },
			["Nlory|nightslayer"] = { 6, 11, 46, 16 },
			["Doobmaxtwo|nightslayer"] = { 9, 3, 44, 40 },
			["Oppose|nightslayer"] = { 6, 6, -2, 40 },
			["Triylz|nightslayer"] = { 9, 3, 36, 40 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 40 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 40 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 19 },
			["Zofì|nightslayer"] = { 8, 2, 59, 40 },
			["Siusi|nightslayer"] = { 5, 2, 33, 40 },
			["Swiftys|dreamscythe"] = { 5, 2, 22, 40 },
			["Blitzzkìn|nightslayer"] = { 3, 2, 17, 40 },
			["Druudix|nightslayer"] = { 4, 1, 23, 40 },
			["Macestunloto|nightslayer"] = { 3, 2, 4, 40 },
			["Warex|nightslayer"] = { 4, 1, 23, 40 },
			["Wzbx|dreamscythe"] = { 2, 3, -6, 40 },
			["Cakæter|dreamscythe"] = { 0, 1, -9, 40 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 23, 40 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 14, 7, 44, 40 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 15 },
			["Nlory|nightslayer"] = { 6, 11, 46, 16 },
			["Doobmaxtwo|nightslayer"] = { 9, 3, 44, 40 },
			["Oppose|nightslayer"] = { 6, 6, -2, 40 },
			["Triylz|nightslayer"] = { 9, 3, 36, 40 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 40 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 40 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 19 },
			["Willinek|nightslayer"] = { 6, 4, 6, 113 },
			["Zofì|nightslayer"] = { 8, 2, 59, 40 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 99 },
			["Siusi|nightslayer"] = { 5, 2, 33, 40 },
			["Swiftys|dreamscythe"] = { 5, 2, 22, 40 },
			["Blitzzkìn|nightslayer"] = { 3, 2, 17, 40 },
			["Druudix|nightslayer"] = { 4, 1, 23, 40 },
			["Macestunloto|nightslayer"] = { 3, 2, 4, 40 },
			["Varedis|dreamscythe"] = { 3, 2, -11, 163 },
			["Warex|nightslayer"] = { 4, 1, 23, 40 },
			["Wzbx|dreamscythe"] = { 2, 3, -6, 40 },
			["Cakæter|dreamscythe"] = { 1, 3, -18, 40 },
			["Methie|nightslayer"] = { 1, 1, -14, 168 },
			["Morepower|nightslayer"] = { 1, 0, 5, 100 },
			["Yodead|nightslayer"] = { 1, 0, 5, 100 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 23, 40 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 19, 7, 64, 40 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 15 },
			["Nlory|nightslayer"] = { 6, 11, 46, 16 },
			["Doobmaxtwo|nightslayer"] = { 9, 3, 44, 40 },
			["Oppose|nightslayer"] = { 6, 6, -2, 40 },
			["Triylz|nightslayer"] = { 9, 3, 36, 40 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 40 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 40 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 19 },
			["Varedis|dreamscythe"] = { 8, 2, -1, 163 },
			["Willinek|nightslayer"] = { 6, 4, 6, 113 },
			["Zofì|nightslayer"] = { 8, 2, 59, 40 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 99 },
			["Siusi|nightslayer"] = { 5, 2, 33, 40 },
			["Swiftys|dreamscythe"] = { 5, 2, 22, 40 },
			["Blitzzkìn|nightslayer"] = { 3, 2, 17, 40 },
			["Druudix|nightslayer"] = { 4, 1, 23, 40 },
			["Macestunloto|nightslayer"] = { 3, 2, 4, 40 },
			["Warex|nightslayer"] = { 4, 1, 23, 40 },
			["Wzbx|dreamscythe"] = { 2, 3, -6, 40 },
			["Cakæter|dreamscythe"] = { 1, 3, -18, 40 },
			["Methie|nightslayer"] = { 1, 1, -14, 168 },
			["Morepower|nightslayer"] = { 1, 0, 5, 100 },
			["Yodead|nightslayer"] = { 1, 0, 5, 100 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 23, 40 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 19, 7, 64, 40 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 15 },
			["Nlory|nightslayer"] = { 6, 11, 46, 16 },
			["Doobmaxtwo|nightslayer"] = { 9, 3, 44, 40 },
			["Oppose|nightslayer"] = { 6, 6, -2, 40 },
			["Triylz|nightslayer"] = { 9, 3, 36, 40 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 40 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 40 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 19 },
			["Varedis|dreamscythe"] = { 8, 2, -1, 163 },
			["Willinek|nightslayer"] = { 6, 4, 6, 113 },
			["Zofì|nightslayer"] = { 8, 2, 59, 40 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 99 },
			["Siusi|nightslayer"] = { 5, 2, 33, 40 },
			["Swiftys|dreamscythe"] = { 5, 2, 22, 40 },
			["Blitzzkìn|nightslayer"] = { 3, 2, 17, 40 },
			["Druudix|nightslayer"] = { 4, 1, 23, 40 },
			["Macestunloto|nightslayer"] = { 3, 2, 4, 40 },
			["Warex|nightslayer"] = { 4, 1, 23, 40 },
			["Wzbx|dreamscythe"] = { 2, 3, -6, 40 },
			["Cakæter|dreamscythe"] = { 1, 3, -18, 40 },
			["Methie|nightslayer"] = { 1, 1, -14, 168 },
			["Morepower|nightslayer"] = { 1, 0, 5, 100 },
			["Yodead|nightslayer"] = { 1, 0, 5, 100 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 23, 40 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 13, 23, -106, 1206 },
			["Quirkydomes|dreamscythe"] = { 13, 23, -104, 1205 },
			["Gzlol|dreamscythe"] = { 19, 7, 64, 40 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 15 },
			["Nlory|nightslayer"] = { 6, 11, 46, 16 },
			["Magechamp|nightslayer"] = { 11, 4, 71, 1281 },
			["Morepower|nightslayer"] = { 13, 2, 16, 100 },
			["Ryybo|dreamscythe"] = { 7, 8, -94, 19 },
			["Xandxr|nightslayer"] = { 11, 4, 114, 1281 },
			["Yodead|nightslayer"] = { 13, 2, 12, 100 },
			["Doobmaxtwo|nightslayer"] = { 9, 3, 44, 40 },
			["Oppose|nightslayer"] = { 6, 6, -2, 40 },
			["Triylz|nightslayer"] = { 9, 3, 36, 40 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 40 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 40 },
			["Varedis|dreamscythe"] = { 8, 2, -1, 163 },
			["Willinek|nightslayer"] = { 6, 4, 6, 113 },
			["Zofì|nightslayer"] = { 8, 2, 59, 40 },
			["Coneily|nightslayer"] = { 4, 4, 11, 1386 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 99 },
			["Thundersháft|nightslayer"] = { 4, 4, 6, 1425 },
			["Siusi|nightslayer"] = { 5, 2, 33, 40 },
			["Swiftys|dreamscythe"] = { 5, 2, 22, 40 },
			["Blitzzkìn|nightslayer"] = { 3, 2, 17, 40 },
			["Druudix|nightslayer"] = { 4, 1, 23, 40 },
			["Macestunloto|nightslayer"] = { 3, 2, 4, 40 },
			["Warex|nightslayer"] = { 4, 1, 23, 40 },
			["Wzbx|dreamscythe"] = { 2, 3, -6, 40 },
			["Cakæter|dreamscythe"] = { 1, 3, -18, 40 },
			["Methie|nightslayer"] = { 1, 1, -14, 168 },
			["Shigekazu|nightslayer"] = { 1, 0, 0, 1413 },
			["Wílleh|nightslayer"] = { 1, 0, 0, 1413 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 23, 40 },
		},
	},
}

