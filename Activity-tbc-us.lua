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
	built = 1795917514,
	builtText = "2026-11-28 08:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 1, 6, -22, 38 },
			["Belgas|nightslayer"] = { 6, 0, 27, 38 },
			["Nesq|nightslayer"] = { 6, 0, 26, 40 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 16, 10, -5, 38 },
			["Notwzbx|dreamscythe"] = { 15, 4, 94, 101 },
			["Gzlol|dreamscythe"] = { 4, 12, -95, 101 },
			["Xczv|dreamscythe"] = { 4, 6, -51, 155 },
			["Belgas|nightslayer"] = { 6, 0, 27, 38 },
			["Nesq|nightslayer"] = { 6, 0, 26, 40 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 16, 10, -5, 38 },
			["Notwzbx|dreamscythe"] = { 15, 4, 94, 101 },
			["Gzlol|dreamscythe"] = { 4, 12, -95, 101 },
			["Xczv|dreamscythe"] = { 4, 6, -51, 155 },
			["Belgas|nightslayer"] = { 6, 0, 27, 38 },
			["Nesq|nightslayer"] = { 6, 0, 26, 40 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 16, 10, -5, 38 },
			["Notwzbx|dreamscythe"] = { 15, 4, 94, 101 },
			["Gzlol|dreamscythe"] = { 4, 12, -95, 101 },
			["Xczv|dreamscythe"] = { 4, 6, -51, 155 },
			["Belgas|nightslayer"] = { 6, 0, 27, 38 },
			["Nesq|nightslayer"] = { 6, 0, 26, 40 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 35, 21, -3, 38 },
			["Gzlol|dreamscythe"] = { 18, 22, -48, 101 },
			["Xczv|dreamscythe"] = { 15, 9, -27, 155 },
			["Shigekazu|nightslayer"] = { 14, 8, -17, 1181 },
			["Wílleh|nightslayer"] = { 14, 8, -17, 1181 },
			["Notwzbx|dreamscythe"] = { 15, 4, 94, 101 },
			["Floridachico|nightslayer"] = { 3, 6, -1, 1132 },
			["Belgas|nightslayer"] = { 6, 0, 27, 38 },
			["Nesq|nightslayer"] = { 6, 0, 26, 40 },
			["Jgwentwertj|dreamscythe"] = { 0, 5, -22, 1001 },
			["Pwnsaur|dreamscythe"] = { 0, 5, -25, 1001 },
			["Coneily|nightslayer"] = { 0, 3, -18, 1325 },
			["Thundersháft|nightslayer"] = { 0, 3, -21, 1317 },
			["Bbangzz|dreamscythe"] = { 2, 0, 19, 1041 },
			["Clothfaté|nightslayer"] = { 2, 0, 14, 1087 },
			["Kasupi|nightslayer"] = { 2, 0, 9, 1075 },
			["Shikumunss|dreamscythe"] = { 2, 0, 19, 1043 },
		},
	},
}

