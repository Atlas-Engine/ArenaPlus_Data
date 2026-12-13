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
	built = 1797159514,
	builtText = "2026-12-13 05:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 8, 2, 26, 51 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Stunlockshot|nightslayer"] = { 10, 8, -15, 100 },
			["Dillytree|dreamscythe"] = { 8, 2, 41, 167 },
			["Gzlol|dreamscythe"] = { 8, 2, 26, 51 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Stunlockshot|nightslayer"] = { 16, 11, 22, 100 },
			["Dillytree|dreamscythe"] = { 21, 5, 90, 167 },
			["Gzlol|dreamscythe"] = { 21, 5, 50, 51 },
			["Shigekazu|nightslayer"] = { 2, 1, -17, 238 },
			["Wílleh|nightslayer"] = { 2, 1, -17, 238 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 39, 10, 113, 51 },
			["Stunlockshot|nightslayer"] = { 16, 11, 22, 100 },
			["Dillytree|dreamscythe"] = { 21, 5, 90, 167 },
			["Ryanin|dreamscythe"] = { 18, 5, 26, 489 },
			["Kiyt|dreamscythe"] = { 5, 5, -12, 591 },
			["Xczv|dreamscythe"] = { 5, 5, -29, 591 },
			["Shigekazu|nightslayer"] = { 2, 1, -17, 238 },
			["Wílleh|nightslayer"] = { 2, 1, -17, 238 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 39, 10, 113, 51 },
			["Stunlockshot|nightslayer"] = { 16, 11, 22, 100 },
			["Dillytree|dreamscythe"] = { 21, 5, 90, 167 },
			["Ryanin|dreamscythe"] = { 18, 5, 26, 489 },
			["Kiyt|dreamscythe"] = { 5, 5, -12, 591 },
			["Xczv|dreamscythe"] = { 5, 5, -29, 591 },
			["Shigekazu|nightslayer"] = { 2, 1, -17, 238 },
			["Wílleh|nightslayer"] = { 2, 1, -17, 238 },
		},
	},
}

