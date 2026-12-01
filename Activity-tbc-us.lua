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
	built = 1796133513,
	builtText = "2026-12-01 08:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ariiana|nightslayer"] = { 8, 0, 9, 333 },
			["Swåcked|nightslayer"] = { 8, 0, 50, 334 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 323 },
			["Ryanin|dreamscythe"] = { 3, 0, 0, 239 },
			["Notwzbx|dreamscythe"] = { 1, 1, -15, 281 },
			["Gzlol|dreamscythe"] = { 1, 0, 10, 281 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 23, 9, -72, 239 },
			["Notwzbx|dreamscythe"] = { 13, 7, -35, 281 },
			["Gzlol|dreamscythe"] = { 9, 5, -2, 281 },
			["Ariiana|nightslayer"] = { 10, 0, 17, 333 },
			["Duudah|nightslayer"] = { 6, 4, -29, 581 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 461 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 625 },
			["Mopz|nightslayer"] = { 8, 2, 35, 615 },
			["Swåcked|nightslayer"] = { 10, 0, 78, 334 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 323 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 440 },
			["Ploh|nightslayer"] = { 1, 1, 13, 663 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 641 },
			["Cemog|nightslayer"] = { 0, 1, -10, 461 },
			["Vism|nightslayer"] = { 0, 1, -10, 461 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 1, 27, 593 },
			["Ärk|dreamscythe"] = { 11, 1, 41, 593 },
			["Healtheory|dreamscythe"] = { 11, 1, 29, 592 },
			["Nashraketh|dreamscythe"] = { 11, 1, 26, 512 },
			["Windprocs|dreamscythe"] = { 11, 1, 29, 589 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 47, 11, -21, 239 },
			["Gzlol|dreamscythe"] = { 30, 9, 55, 281 },
			["Notwzbx|dreamscythe"] = { 19, 11, -62, 281 },
			["Ariiana|nightslayer"] = { 10, 0, 17, 333 },
			["Duudah|nightslayer"] = { 6, 4, -29, 581 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 461 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 625 },
			["Mopz|nightslayer"] = { 8, 2, 35, 615 },
			["Swåcked|nightslayer"] = { 10, 0, 78, 334 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 323 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 440 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 762 },
			["Tycat|nightslayer"] = { 5, 0, 0, 762 },
			["Duranabolol|nightslayer"] = { 0, 3, -49, 723 },
			["Ploh|nightslayer"] = { 1, 1, 13, 663 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 641 },
			["Cemog|nightslayer"] = { 0, 1, -10, 461 },
			["Johnn|nightslayer"] = { 1, 0, 6, 1001 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 1001 },
			["Vism|nightslayer"] = { 0, 1, -10, 461 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 1, 27, 593 },
			["Ärk|dreamscythe"] = { 11, 1, 41, 593 },
			["Healtheory|dreamscythe"] = { 11, 1, 29, 592 },
			["Nashraketh|dreamscythe"] = { 11, 1, 26, 512 },
			["Windprocs|dreamscythe"] = { 11, 1, 29, 589 },
		},
	},
}

