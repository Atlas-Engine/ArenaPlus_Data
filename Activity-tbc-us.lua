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
	built = 1796525913,
	builtText = "2026-12-05 09:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Dillytree|dreamscythe"] = { 6, 0, 32, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Dillytree|dreamscythe"] = { 6, 0, 32, 45 },
			["Ryanin|dreamscythe"] = { 6, 0, 12, 117 },
			["Gzlol|dreamscythe"] = { 1, 2, -39, 160 },
			["Triyl|nightslayer"] = { 2, 0, 4, 94 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 1, 7, -56, 160 },
			["Dillytree|dreamscythe"] = { 6, 0, 32, 45 },
			["Ryanin|dreamscythe"] = { 6, 0, 12, 117 },
			["Triyl|nightslayer"] = { 2, 0, 4, 94 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 1, 7, -56, 160 },
			["Dillytree|dreamscythe"] = { 6, 0, 32, 45 },
			["Ryanin|dreamscythe"] = { 6, 0, 12, 117 },
			["Allbirds|nightslayer"] = { 5, 0, 5, 410 },
			["Triyl|nightslayer"] = { 2, 0, 4, 94 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 22, 5, 91, 1231 },
			["Quirkydomes|dreamscythe"] = { 22, 5, 89, 1227 },
			["Gzlol|dreamscythe"] = { 3, 11, -63, 160 },
			["Fanthom|nightslayer"] = { 5, 5, -1, 1420 },
			["Redubbed|nightslayer"] = { 5, 5, -1, 1420 },
			["Allbirds|nightslayer"] = { 9, 0, 9, 410 },
			["Dillytree|dreamscythe"] = { 6, 0, 32, 45 },
			["Ryanin|dreamscythe"] = { 6, 0, 12, 117 },
			["Pays|nightslayer"] = { 4, 0, 57, 1433 },
			["Abreez|nightslayer"] = { 2, 1, -10, 1420 },
			["Creationw|nightslayer"] = { 3, 0, 15, 1420 },
			["Hotrae|nightslayer"] = { 2, 1, -10, 1420 },
			["Shigekazu|nightslayer"] = { 2, 0, 3, 1310 },
			["Triyl|nightslayer"] = { 2, 0, 4, 94 },
			["Wílleh|nightslayer"] = { 2, 0, 3, 1311 },
			["Dembootys|nightslayer"] = { 0, 1, -13, 1234 },
		},
	},
}

