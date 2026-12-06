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
	built = 1796529513,
	builtText = "2026-12-05 10:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 12, 0, 42, 40 },
			["Kohhan|nightslayer"] = { 2, 0, 4, 40 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 12, 0, 42, 40 },
			["Dillytree|dreamscythe"] = { 6, 0, 32, 105 },
			["Ryanin|dreamscythe"] = { 6, 0, 12, 177 },
			["Kohhan|nightslayer"] = { 2, 0, 4, 40 },
			["Triyl|nightslayer"] = { 2, 0, 4, 154 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 2, 3, 40 },
			["Dillytree|dreamscythe"] = { 6, 0, 32, 105 },
			["Ryanin|dreamscythe"] = { 6, 0, 12, 177 },
			["Kohhan|nightslayer"] = { 2, 0, 4, 40 },
			["Triyl|nightslayer"] = { 2, 0, 4, 154 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 7, -14, 40 },
			["Dillytree|dreamscythe"] = { 6, 0, 32, 105 },
			["Ryanin|dreamscythe"] = { 6, 0, 12, 177 },
			["Allbirds|nightslayer"] = { 5, 0, 5, 470 },
			["Kohhan|nightslayer"] = { 2, 0, 4, 40 },
			["Triyl|nightslayer"] = { 2, 0, 4, 154 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 18, 2, 68, 1291 },
			["Gzlol|dreamscythe"] = { 13, 7, -14, 40 },
			["Quirkydomes|dreamscythe"] = { 18, 2, 66, 1287 },
			["Dillytree|dreamscythe"] = { 6, 0, 32, 105 },
			["Ryanin|dreamscythe"] = { 6, 0, 12, 177 },
			["Allbirds|nightslayer"] = { 5, 0, 5, 470 },
			["Kohhan|nightslayer"] = { 2, 0, 4, 40 },
			["Shigekazu|nightslayer"] = { 2, 0, 3, 1370 },
			["Triyl|nightslayer"] = { 2, 0, 4, 154 },
			["Wílleh|nightslayer"] = { 2, 0, 3, 1371 },
			["Dembootys|nightslayer"] = { 0, 1, -13, 1294 },
		},
	},
}

