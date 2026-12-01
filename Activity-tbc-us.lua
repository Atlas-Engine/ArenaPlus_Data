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
	built = 1796093913,
	builtText = "2026-11-30 09:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 6, 0, 19, 55 },
			["Ploh|nightslayer"] = { 1, 1, 13, 3 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 8, 3, -2, 161 },
			["Notwzbx|dreamscythe"] = { 6, 4, -27, 161 },
			["Ryanin|dreamscythe"] = { 6, 0, 19, 55 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 102 },
			["Tycat|nightslayer"] = { 5, 0, 0, 102 },
			["Duranabolol|nightslayer"] = { 0, 3, -49, 63 },
			["Ploh|nightslayer"] = { 1, 1, 13, 3 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 30, 2, 70, 55 },
			["Gzlol|dreamscythe"] = { 21, 4, 57, 161 },
			["Notwzbx|dreamscythe"] = { 6, 4, -27, 161 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 102 },
			["Tycat|nightslayer"] = { 5, 0, 0, 102 },
			["Duranabolol|nightslayer"] = { 0, 3, -49, 63 },
			["Ploh|nightslayer"] = { 1, 1, 13, 3 },
			["Johnn|nightslayer"] = { 1, 0, 6, 341 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 341 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 30, 2, 70, 55 },
			["Gzlol|dreamscythe"] = { 21, 4, 57, 161 },
			["Notwzbx|dreamscythe"] = { 6, 4, -27, 161 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 102 },
			["Tycat|nightslayer"] = { 5, 0, 0, 102 },
			["Duranabolol|nightslayer"] = { 0, 3, -49, 63 },
			["Ploh|nightslayer"] = { 1, 1, 13, 3 },
			["Johnn|nightslayer"] = { 1, 0, 6, 341 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 341 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 41, 7, 69, 55 },
			["Gzlol|dreamscythe"] = { 26, 9, 50, 161 },
			["Notwzbx|dreamscythe"] = { 12, 4, 6, 161 },
			["Couchman|dreamscythe"] = { 4, 9, -31, 1133 },
			["Ðade|nightslayer"] = { 11, 2, 39, 1136 },
			["Lizzygrey|nightslayer"] = { 8, 3, 40, 1372 },
			["Mopz|nightslayer"] = { 8, 3, 36, 1365 },
			["Floridachico|nightslayer"] = { 5, 2, 21, 1211 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 102 },
			["Floridaboi|nightslayer"] = { 5, 0, 20, 1152 },
			["Tycat|nightslayer"] = { 5, 0, 0, 102 },
			["Duranabolol|nightslayer"] = { 0, 3, -49, 63 },
			["Ploh|nightslayer"] = { 1, 1, 13, 3 },
			["Floridaboy|nightslayer"] = { 1, 0, 10, 1205 },
			["Johnn|nightslayer"] = { 1, 0, 6, 341 },
			["Probear|nightslayer"] = { 0, 1, -6, 1321 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 341 },
		},
		[3] = {
			["Nytyny|nightslayer"] = { 4, 0, 16, 1322 },
			["Probear|nightslayer"] = { 4, 0, 7, 1321 },
			["Showhan|nightslayer"] = { 4, 0, 8, 1328 },
		},
	},
}

