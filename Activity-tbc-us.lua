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
	built = 1796129912,
	builtText = "2026-12-01 07:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 3, 0, 0, 179 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ariiana|nightslayer"] = { 8, 0, 9, 273 },
			["Swåcked|nightslayer"] = { 8, 0, 50, 274 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 263 },
			["Ryanin|dreamscythe"] = { 3, 0, 0, 179 },
			["Notwzbx|dreamscythe"] = { 1, 1, -15, 221 },
			["Gzlol|dreamscythe"] = { 1, 0, 10, 221 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 23, 9, -72, 179 },
			["Notwzbx|dreamscythe"] = { 13, 7, -35, 221 },
			["Gzlol|dreamscythe"] = { 9, 5, -2, 221 },
			["Ariiana|nightslayer"] = { 10, 0, 17, 273 },
			["Duudah|nightslayer"] = { 6, 4, -29, 521 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 401 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 565 },
			["Mopz|nightslayer"] = { 8, 2, 35, 555 },
			["Swåcked|nightslayer"] = { 10, 0, 78, 274 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 263 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 380 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 702 },
			["Tycat|nightslayer"] = { 5, 0, 0, 702 },
			["Duranabolol|nightslayer"] = { 0, 3, -49, 663 },
			["Ploh|nightslayer"] = { 1, 1, 13, 603 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 581 },
			["Cemog|nightslayer"] = { 0, 1, -10, 401 },
			["Vism|nightslayer"] = { 0, 1, -10, 401 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 1, 27, 533 },
			["Ärk|dreamscythe"] = { 11, 1, 41, 532 },
			["Healtheory|dreamscythe"] = { 11, 1, 29, 532 },
			["Nashraketh|dreamscythe"] = { 11, 1, 26, 452 },
			["Windprocs|dreamscythe"] = { 11, 1, 29, 529 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 47, 11, -21, 179 },
			["Gzlol|dreamscythe"] = { 30, 9, 55, 221 },
			["Notwzbx|dreamscythe"] = { 19, 11, -62, 221 },
			["Ariiana|nightslayer"] = { 10, 0, 17, 273 },
			["Duudah|nightslayer"] = { 6, 4, -29, 521 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 401 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 565 },
			["Mopz|nightslayer"] = { 8, 2, 35, 555 },
			["Swåcked|nightslayer"] = { 10, 0, 78, 274 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 263 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 380 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 702 },
			["Tycat|nightslayer"] = { 5, 0, 0, 702 },
			["Duranabolol|nightslayer"] = { 0, 3, -49, 663 },
			["Ploh|nightslayer"] = { 1, 1, 13, 603 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 581 },
			["Cemog|nightslayer"] = { 0, 1, -10, 401 },
			["Johnn|nightslayer"] = { 1, 0, 6, 941 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 941 },
			["Vism|nightslayer"] = { 0, 1, -10, 401 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 1, 27, 533 },
			["Ärk|dreamscythe"] = { 11, 1, 41, 532 },
			["Healtheory|dreamscythe"] = { 11, 1, 29, 532 },
			["Nashraketh|dreamscythe"] = { 11, 1, 26, 452 },
			["Windprocs|dreamscythe"] = { 11, 1, 29, 529 },
		},
	},
}

