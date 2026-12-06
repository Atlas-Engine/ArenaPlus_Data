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
	built = 1796536713,
	builtText = "2026-12-06 12:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Shigekazu|nightslayer"] = { 3, 0, 3, 25 },
			["Wílleh|nightslayer"] = { 3, 0, 3, 25 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 12, 0, 42, 160 },
			["Shigekazu|nightslayer"] = { 3, 0, 3, 25 },
			["Wílleh|nightslayer"] = { 3, 0, 3, 25 },
			["Kohhan|nightslayer"] = { 2, 0, 4, 160 },
			["Swkslee|nightslayer"] = { 1, 0, 0, 76 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 2, 3, 160 },
			["Dillytree|dreamscythe"] = { 6, 0, 32, 225 },
			["Ryanin|dreamscythe"] = { 6, 0, 12, 297 },
			["Shigekazu|nightslayer"] = { 3, 0, 3, 25 },
			["Wílleh|nightslayer"] = { 3, 0, 3, 25 },
			["Kohhan|nightslayer"] = { 2, 0, 4, 160 },
			["Triyl|nightslayer"] = { 2, 0, 4, 274 },
			["Swkslee|nightslayer"] = { 1, 0, 0, 76 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 7, -14, 160 },
			["Dillytree|dreamscythe"] = { 6, 0, 32, 225 },
			["Ryanin|dreamscythe"] = { 6, 0, 12, 297 },
			["Allbirds|nightslayer"] = { 5, 0, 5, 590 },
			["Shigekazu|nightslayer"] = { 3, 0, 3, 25 },
			["Wílleh|nightslayer"] = { 3, 0, 3, 25 },
			["Kohhan|nightslayer"] = { 2, 0, 4, 160 },
			["Triyl|nightslayer"] = { 2, 0, 4, 274 },
			["Swkslee|nightslayer"] = { 1, 0, 0, 76 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 18, 2, 68, 1411 },
			["Gzlol|dreamscythe"] = { 13, 7, -14, 160 },
			["Quirkydomes|dreamscythe"] = { 18, 2, 66, 1407 },
			["Dillytree|dreamscythe"] = { 6, 0, 32, 225 },
			["Ryanin|dreamscythe"] = { 6, 0, 12, 297 },
			["Allbirds|nightslayer"] = { 5, 0, 5, 590 },
			["Shigekazu|nightslayer"] = { 3, 0, 3, 25 },
			["Wílleh|nightslayer"] = { 3, 0, 3, 25 },
			["Kohhan|nightslayer"] = { 2, 0, 4, 160 },
			["Triyl|nightslayer"] = { 2, 0, 4, 274 },
			["Dembootys|nightslayer"] = { 0, 1, -13, 1414 },
			["Swkslee|nightslayer"] = { 1, 0, 0, 76 },
		},
	},
}

