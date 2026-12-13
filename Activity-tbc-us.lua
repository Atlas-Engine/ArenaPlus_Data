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
	built = 1797127116,
	builtText = "2026-12-12 08:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 10, 5, 33, 51 },
			["Ryanin|dreamscythe"] = { 10, 5, 4, 51 },
			["Kiyt|dreamscythe"] = { 5, 5, -12, 51 },
			["Xczv|dreamscythe"] = { 5, 5, -29, 51 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 10, 5, 33, 51 },
			["Ryanin|dreamscythe"] = { 10, 5, 4, 51 },
			["Kiyt|dreamscythe"] = { 5, 5, -12, 51 },
			["Xczv|dreamscythe"] = { 5, 5, -29, 51 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 10, 5, 33, 51 },
			["Ryanin|dreamscythe"] = { 10, 5, 4, 51 },
			["Kiyt|dreamscythe"] = { 5, 5, -12, 51 },
			["Xczv|dreamscythe"] = { 5, 5, -29, 51 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 10, 5, 33, 51 },
			["Ryanin|dreamscythe"] = { 10, 5, 4, 51 },
			["Kiyt|dreamscythe"] = { 5, 5, -12, 51 },
			["Xczv|dreamscythe"] = { 5, 5, -29, 51 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 12, 5, 37, 51 },
			["Ryanin|dreamscythe"] = { 11, 5, 14, 51 },
			["Kiyt|dreamscythe"] = { 5, 5, -12, 51 },
			["Xczv|dreamscythe"] = { 5, 5, -29, 51 },
			["Morepower|nightslayer"] = { 5, 2, -14, 1188 },
			["Yodead|nightslayer"] = { 5, 2, -14, 1188 },
			["Grazmelkan|dreamscythe"] = { 6, 0, 26, 1311 },
			["Neytïrï|dreamscythe"] = { 2, 4, -28, 1206 },
			["Quirkydomes|dreamscythe"] = { 6, 0, 26, 1320 },
			["Shigekazu|nightslayer"] = { 6, 0, 13, 1179 },
			["Wílleh|nightslayer"] = { 6, 0, 13, 1179 },
			["Zvn|dreamscythe"] = { 2, 0, 2, 1311 },
			["Couchman|dreamscythe"] = { 1, 0, 11, 1080 },
			["Smeld|dreamscythe"] = { 0, 1, -15, 951 },
		},
	},
}

