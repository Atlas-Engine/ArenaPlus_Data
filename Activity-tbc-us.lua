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
	built = 1797152314,
	builtText = "2026-12-13 03:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Dillytree|dreamscythe"] = { 8, 2, 41, 47 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Dillytree|dreamscythe"] = { 21, 5, 90, 47 },
			["Gzlol|dreamscythe"] = { 13, 3, 24, 111 },
			["Stunlockshot|nightslayer"] = { 6, 3, 37, 111 },
			["Shigekazu|nightslayer"] = { 2, 1, -17, 118 },
			["Wílleh|nightslayer"] = { 2, 1, -17, 118 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Dillytree|dreamscythe"] = { 21, 5, 90, 47 },
			["Gzlol|dreamscythe"] = { 21, 3, 54, 111 },
			["Stunlockshot|nightslayer"] = { 6, 3, 37, 111 },
			["Shigekazu|nightslayer"] = { 2, 1, -17, 118 },
			["Wílleh|nightslayer"] = { 2, 1, -17, 118 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 31, 8, 87, 111 },
			["Dillytree|dreamscythe"] = { 21, 5, 90, 47 },
			["Ryanin|dreamscythe"] = { 18, 5, 26, 369 },
			["Kiyt|dreamscythe"] = { 5, 5, -12, 471 },
			["Xczv|dreamscythe"] = { 5, 5, -29, 471 },
			["Stunlockshot|nightslayer"] = { 6, 3, 37, 111 },
			["Shigekazu|nightslayer"] = { 2, 1, -17, 118 },
			["Wílleh|nightslayer"] = { 2, 1, -17, 118 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 31, 8, 87, 111 },
			["Dillytree|dreamscythe"] = { 21, 5, 90, 47 },
			["Ryanin|dreamscythe"] = { 18, 5, 26, 369 },
			["Kiyt|dreamscythe"] = { 5, 5, -12, 471 },
			["Xczv|dreamscythe"] = { 5, 5, -29, 471 },
			["Stunlockshot|nightslayer"] = { 6, 3, 37, 111 },
			["Shigekazu|nightslayer"] = { 2, 1, -17, 118 },
			["Wílleh|nightslayer"] = { 2, 1, -17, 118 },
			["Smeld|dreamscythe"] = { 0, 1, -15, 1371 },
		},
	},
}

