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
	built = 1796126311,
	builtText = "2026-12-01 06:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 3, 0, 0, 119 },
			["Notwzbx|dreamscythe"] = { 1, 1, -15, 161 },
			["Gzlol|dreamscythe"] = { 1, 0, 10, 161 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 15, 6, -60, 119 },
			["Notwzbx|dreamscythe"] = { 12, 6, -35, 161 },
			["Ariiana|nightslayer"] = { 10, 0, 17, 213 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 341 },
			["Swåcked|nightslayer"] = { 10, 0, 78, 214 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 203 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 320 },
			["Gzlol|dreamscythe"] = { 2, 3, -12, 161 },
			["Cemog|nightslayer"] = { 0, 1, -10, 341 },
			["Vism|nightslayer"] = { 0, 1, -10, 341 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 23, 9, -72, 119 },
			["Notwzbx|dreamscythe"] = { 19, 11, -62, 161 },
			["Gzlol|dreamscythe"] = { 17, 8, -4, 161 },
			["Ariiana|nightslayer"] = { 10, 0, 17, 213 },
			["Duudah|nightslayer"] = { 6, 4, -29, 461 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 341 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 505 },
			["Mopz|nightslayer"] = { 8, 2, 35, 495 },
			["Swåcked|nightslayer"] = { 10, 0, 78, 214 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 203 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 320 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 642 },
			["Tycat|nightslayer"] = { 5, 0, 0, 642 },
			["Duranabolol|nightslayer"] = { 0, 3, -49, 603 },
			["Ploh|nightslayer"] = { 1, 1, 13, 543 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 521 },
			["Cemog|nightslayer"] = { 0, 1, -10, 341 },
			["Vism|nightslayer"] = { 0, 1, -10, 341 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 1, 27, 473 },
			["Ärk|dreamscythe"] = { 11, 1, 41, 472 },
			["Healtheory|dreamscythe"] = { 11, 1, 29, 472 },
			["Nashraketh|dreamscythe"] = { 11, 1, 26, 392 },
			["Windprocs|dreamscythe"] = { 11, 1, 29, 469 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 47, 11, -21, 119 },
			["Gzlol|dreamscythe"] = { 30, 9, 55, 161 },
			["Notwzbx|dreamscythe"] = { 19, 11, -62, 161 },
			["Ariiana|nightslayer"] = { 10, 0, 17, 213 },
			["Duudah|nightslayer"] = { 6, 4, -29, 461 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 341 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 505 },
			["Mopz|nightslayer"] = { 8, 2, 35, 495 },
			["Swåcked|nightslayer"] = { 10, 0, 78, 214 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 203 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 320 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 642 },
			["Tycat|nightslayer"] = { 5, 0, 0, 642 },
			["Duranabolol|nightslayer"] = { 0, 3, -49, 603 },
			["Ploh|nightslayer"] = { 1, 1, 13, 543 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 521 },
			["Cemog|nightslayer"] = { 0, 1, -10, 341 },
			["Johnn|nightslayer"] = { 1, 0, 6, 881 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 881 },
			["Vism|nightslayer"] = { 0, 1, -10, 341 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 1, 27, 473 },
			["Ärk|dreamscythe"] = { 11, 1, 41, 472 },
			["Healtheory|dreamscythe"] = { 11, 1, 29, 472 },
			["Nashraketh|dreamscythe"] = { 11, 1, 26, 392 },
			["Windprocs|dreamscythe"] = { 11, 1, 29, 469 },
		},
	},
}

