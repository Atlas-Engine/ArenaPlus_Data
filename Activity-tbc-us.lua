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
	built = 1796039915,
	builtText = "2026-11-30 06:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 4, 9, -31, 233 },
			["Ðade|nightslayer"] = { 11, 2, 39, 237 },
			["Floridachico|nightslayer"] = { 5, 2, 21, 311 },
			["Gzlol|dreamscythe"] = { 3, 4, -15, 341 },
			["Notwzbx|dreamscythe"] = { 6, 0, 33, 341 },
			["Ryanin|dreamscythe"] = { 6, 0, 33, 341 },
			["Floridaboi|nightslayer"] = { 5, 0, 20, 252 },
			["Floridaboy|nightslayer"] = { 1, 0, 10, 305 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 11, 5, -1, 341 },
			["Notwzbx|dreamscythe"] = { 11, 3, 52, 341 },
			["Couchman|dreamscythe"] = { 4, 9, -31, 233 },
			["Ðade|nightslayer"] = { 11, 2, 39, 237 },
			["Lizzygrey|nightslayer"] = { 8, 3, 40, 472 },
			["Mopz|nightslayer"] = { 8, 3, 36, 465 },
			["Gzlol|dreamscythe"] = { 5, 5, -7, 341 },
			["Floridachico|nightslayer"] = { 5, 2, 21, 311 },
			["Floridaboi|nightslayer"] = { 5, 0, 20, 252 },
			["Floridaboy|nightslayer"] = { 1, 0, 10, 305 },
			["Probear|nightslayer"] = { 0, 1, -6, 421 },
		},
		[3] = {
			["Nytyny|nightslayer"] = { 4, 0, 16, 422 },
			["Probear|nightslayer"] = { 4, 0, 7, 421 },
			["Showhan|nightslayer"] = { 4, 0, 8, 428 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 30, 17, -71, 341 },
			["Gzlol|dreamscythe"] = { 19, 16, -21, 341 },
			["Kiyt|dreamscythe"] = { 16, 14, 74, 794 },
			["Xczv|dreamscythe"] = { 16, 14, -36, 795 },
			["Notwzbx|dreamscythe"] = { 13, 7, 25, 341 },
			["Couchman|dreamscythe"] = { 4, 9, -31, 233 },
			["Ðade|nightslayer"] = { 11, 2, 39, 237 },
			["Lizzygrey|nightslayer"] = { 8, 3, 40, 472 },
			["Mopz|nightslayer"] = { 8, 3, 36, 465 },
			["Floridachico|nightslayer"] = { 5, 2, 21, 311 },
			["Floridaboi|nightslayer"] = { 5, 0, 20, 252 },
			["Floridaboy|nightslayer"] = { 1, 0, 10, 305 },
			["Probear|nightslayer"] = { 0, 1, -6, 421 },
		},
		[3] = {
			["Nytyny|nightslayer"] = { 4, 0, 16, 422 },
			["Probear|nightslayer"] = { 4, 0, 7, 421 },
			["Showhan|nightslayer"] = { 4, 0, 8, 428 },
		},
	},
}

