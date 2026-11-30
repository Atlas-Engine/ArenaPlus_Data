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
	built = 1796036314,
	builtText = "2026-11-30 05:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 2, 8, -29, 173 },
			["Ðade|nightslayer"] = { 8, 2, 25, 176 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 4, 9, -31, 173 },
			["Ðade|nightslayer"] = { 11, 2, 39, 176 },
			["Floridachico|nightslayer"] = { 5, 2, 21, 251 },
			["Gzlol|dreamscythe"] = { 3, 4, -15, 281 },
			["Notwzbx|dreamscythe"] = { 6, 0, 33, 281 },
			["Ryanin|dreamscythe"] = { 6, 0, 33, 281 },
			["Floridaboi|nightslayer"] = { 5, 0, 20, 192 },
			["Floridaboy|nightslayer"] = { 1, 0, 10, 245 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 11, 5, -1, 281 },
			["Notwzbx|dreamscythe"] = { 11, 3, 52, 281 },
			["Couchman|dreamscythe"] = { 4, 9, -31, 173 },
			["Ðade|nightslayer"] = { 11, 2, 39, 176 },
			["Lizzygrey|nightslayer"] = { 8, 3, 40, 412 },
			["Mopz|nightslayer"] = { 8, 3, 36, 405 },
			["Gzlol|dreamscythe"] = { 5, 5, -7, 281 },
			["Floridachico|nightslayer"] = { 5, 2, 21, 251 },
			["Floridaboi|nightslayer"] = { 5, 0, 20, 192 },
			["Floridaboy|nightslayer"] = { 1, 0, 10, 245 },
			["Probear|nightslayer"] = { 0, 1, -6, 361 },
		},
		[3] = {
			["Nytyny|nightslayer"] = { 4, 0, 16, 362 },
			["Probear|nightslayer"] = { 4, 0, 7, 361 },
			["Showhan|nightslayer"] = { 4, 0, 8, 368 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 30, 17, -71, 281 },
			["Gzlol|dreamscythe"] = { 19, 16, -21, 281 },
			["Kiyt|dreamscythe"] = { 16, 14, 74, 734 },
			["Xczv|dreamscythe"] = { 16, 14, -36, 735 },
			["Notwzbx|dreamscythe"] = { 13, 7, 25, 281 },
			["Couchman|dreamscythe"] = { 4, 9, -31, 173 },
			["Ðade|nightslayer"] = { 11, 2, 39, 176 },
			["Lizzygrey|nightslayer"] = { 8, 3, 40, 412 },
			["Mopz|nightslayer"] = { 8, 3, 36, 405 },
			["Floridachico|nightslayer"] = { 5, 2, 21, 251 },
			["Floridaboi|nightslayer"] = { 5, 0, 20, 192 },
			["Floridaboy|nightslayer"] = { 1, 0, 10, 245 },
			["Probear|nightslayer"] = { 0, 1, -6, 361 },
		},
		[3] = {
			["Nytyny|nightslayer"] = { 4, 0, 16, 362 },
			["Probear|nightslayer"] = { 4, 0, 7, 361 },
			["Showhan|nightslayer"] = { 4, 0, 8, 368 },
		},
	},
}

