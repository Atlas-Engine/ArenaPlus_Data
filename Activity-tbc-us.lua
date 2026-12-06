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
	built = 1796522316,
	builtText = "2026-12-05 08:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 6, 0, 12, 57 },
			["Triyl|nightslayer"] = { 2, 0, 4, 34 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 6, 0, 12, 57 },
			["Gzlol|dreamscythe"] = { 1, 2, -39, 100 },
			["Triyl|nightslayer"] = { 2, 0, 4, 34 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 1, 7, -56, 100 },
			["Ryanin|dreamscythe"] = { 6, 0, 12, 57 },
			["Allbirds|nightslayer"] = { 5, 0, 5, 350 },
			["Triyl|nightslayer"] = { 2, 0, 4, 34 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 1, 7, -56, 100 },
			["Ryanin|dreamscythe"] = { 6, 0, 12, 57 },
			["Allbirds|nightslayer"] = { 5, 0, 5, 350 },
			["Triyl|nightslayer"] = { 2, 0, 4, 34 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 22, 5, 91, 1171 },
			["Quirkydomes|dreamscythe"] = { 22, 5, 89, 1167 },
			["Gzlol|dreamscythe"] = { 3, 11, -63, 100 },
			["Fanthom|nightslayer"] = { 5, 5, -1, 1360 },
			["Redubbed|nightslayer"] = { 5, 5, -1, 1360 },
			["Allbirds|nightslayer"] = { 9, 0, 9, 350 },
			["Ryanin|dreamscythe"] = { 6, 0, 12, 57 },
			["Pays|nightslayer"] = { 4, 0, 57, 1374 },
			["Abreez|nightslayer"] = { 2, 1, -10, 1360 },
			["Creationw|nightslayer"] = { 3, 0, 15, 1360 },
			["Hotrae|nightslayer"] = { 2, 1, -10, 1360 },
			["Shigekazu|nightslayer"] = { 2, 0, 3, 1250 },
			["Triyl|nightslayer"] = { 2, 0, 4, 34 },
			["Wílleh|nightslayer"] = { 2, 0, 3, 1251 },
			["Dembootys|nightslayer"] = { 0, 1, -13, 1174 },
		},
	},
}

