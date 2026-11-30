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
	built = 1796021916,
	builtText = "2026-11-30 01:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Floridachico|nightslayer"] = { 5, 2, 21, 11 },
			["Gzlol|dreamscythe"] = { 3, 4, -15, 41 },
			["Notwzbx|dreamscythe"] = { 6, 0, 33, 41 },
			["Ryanin|dreamscythe"] = { 6, 0, 33, 41 },
			["Couchman|dreamscythe"] = { 2, 1, -2, 41 },
			["Ðade|nightslayer"] = { 3, 0, 14, 41 },
			["Möxie|dreamscythe"] = { 2, 1, 0, 41 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 9, 4, -1, 41 },
			["Lizzygrey|nightslayer"] = { 6, 2, 37, 172 },
			["Mopz|nightslayer"] = { 6, 2, 35, 165 },
			["Floridachico|nightslayer"] = { 5, 2, 21, 11 },
			["Gzlol|dreamscythe"] = { 3, 4, -15, 41 },
			["Notwzbx|dreamscythe"] = { 6, 0, 33, 41 },
			["Couchman|dreamscythe"] = { 2, 1, -2, 41 },
			["Ðade|nightslayer"] = { 3, 0, 14, 41 },
			["Möxie|dreamscythe"] = { 2, 1, 0, 41 },
			["Probear|nightslayer"] = { 0, 1, -6, 121 },
		},
		[3] = {
			["Nytyny|nightslayer"] = { 4, 0, 16, 122 },
			["Probear|nightslayer"] = { 4, 0, 7, 121 },
			["Showhan|nightslayer"] = { 4, 0, 8, 128 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 11, 5, -1, 41 },
			["Lizzygrey|nightslayer"] = { 8, 3, 40, 172 },
			["Mopz|nightslayer"] = { 8, 3, 36, 165 },
			["Gzlol|dreamscythe"] = { 5, 5, -7, 41 },
			["Floridachico|nightslayer"] = { 5, 2, 21, 11 },
			["Notwzbx|dreamscythe"] = { 6, 0, 33, 41 },
			["Couchman|dreamscythe"] = { 2, 1, -2, 41 },
			["Ðade|nightslayer"] = { 3, 0, 14, 41 },
			["Möxie|dreamscythe"] = { 2, 1, 0, 41 },
			["Probear|nightslayer"] = { 0, 1, -6, 121 },
		},
		[3] = {
			["Nytyny|nightslayer"] = { 4, 0, 16, 122 },
			["Probear|nightslayer"] = { 4, 0, 7, 121 },
			["Showhan|nightslayer"] = { 4, 0, 8, 128 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 30, 17, -71, 41 },
			["Gzlol|dreamscythe"] = { 19, 16, -21, 41 },
			["Kiyt|dreamscythe"] = { 16, 14, 74, 494 },
			["Xczv|dreamscythe"] = { 16, 14, -36, 495 },
			["Notwzbx|dreamscythe"] = { 13, 7, 25, 41 },
			["Lizzygrey|nightslayer"] = { 8, 3, 40, 172 },
			["Mopz|nightslayer"] = { 8, 3, 36, 165 },
			["Floridachico|nightslayer"] = { 5, 2, 21, 11 },
			["Möxie|dreamscythe"] = { 2, 4, -25, 41 },
			["Couchman|dreamscythe"] = { 2, 1, -2, 41 },
			["Ðade|nightslayer"] = { 3, 0, 14, 41 },
			["Probear|nightslayer"] = { 0, 1, -6, 121 },
		},
		[3] = {
			["Nytyny|nightslayer"] = { 4, 0, 16, 122 },
			["Probear|nightslayer"] = { 4, 0, 7, 121 },
			["Showhan|nightslayer"] = { 4, 0, 8, 128 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 30, 17, -71, 41 },
			["Gzlol|dreamscythe"] = { 19, 16, -21, 41 },
			["Kiyt|dreamscythe"] = { 16, 14, 74, 494 },
			["Xczv|dreamscythe"] = { 16, 14, -36, 495 },
			["Notwzbx|dreamscythe"] = { 13, 7, 25, 41 },
			["Möxie|dreamscythe"] = { 11, 5, 9, 41 },
			["Pays|nightslayer"] = { 11, 1, 0, 1438 },
			["Lizzygrey|nightslayer"] = { 8, 3, 40, 172 },
			["Mopz|nightslayer"] = { 8, 3, 36, 165 },
			["Floridachico|nightslayer"] = { 5, 2, 21, 11 },
			["Shigekazu|nightslayer"] = { 2, 5, -23, 1432 },
			["Wílleh|nightslayer"] = { 2, 5, -23, 1432 },
			["Allbirds|nightslayer"] = { 5, 1, 7, 1435 },
			["Couchman|dreamscythe"] = { 2, 1, -2, 41 },
			["Ðade|nightslayer"] = { 3, 0, 14, 41 },
			["Chankus|nightslayer"] = { 0, 1, -14, 1301 },
			["Probear|nightslayer"] = { 0, 1, -6, 121 },
		},
		[3] = {
			["Nytyny|nightslayer"] = { 4, 0, 16, 122 },
			["Probear|nightslayer"] = { 4, 0, 7, 121 },
			["Showhan|nightslayer"] = { 4, 0, 8, 128 },
		},
	},
}

