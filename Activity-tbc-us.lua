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
	built = 1796108318,
	builtText = "2026-12-01 01:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 12, 6, -60, 12 },
			["Notwzbx|dreamscythe"] = { 11, 5, -20, 41 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 41 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 20 },
			["Gzlol|dreamscythe"] = { 1, 3, -22, 41 },
			["Ariiana|nightslayer"] = { 2, 0, 8, 41 },
			["Swåcked|nightslayer"] = { 2, 0, 28, 41 },
			["Cemog|nightslayer"] = { 0, 1, -10, 41 },
			["Vism|nightslayer"] = { 0, 1, -10, 41 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 12, 6, -60, 12 },
			["Notwzbx|dreamscythe"] = { 11, 5, -20, 41 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 41 },
			["Duudah|nightslayer"] = { 4, 3, -21, 161 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 20 },
			["Gzlol|dreamscythe"] = { 1, 3, -22, 41 },
			["Ariiana|nightslayer"] = { 2, 0, 8, 41 },
			["Swåcked|nightslayer"] = { 2, 0, 28, 41 },
			["Cemog|nightslayer"] = { 0, 1, -10, 41 },
			["Vism|nightslayer"] = { 0, 1, -10, 41 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 5, 1, 0, 173 },
			["Ärk|dreamscythe"] = { 5, 1, 6, 173 },
			["Healtheory|dreamscythe"] = { 5, 1, 1, 173 },
			["Nashraketh|dreamscythe"] = { 5, 1, 0, 92 },
			["Windprocs|dreamscythe"] = { 5, 1, 1, 169 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 20, 9, -72, 12 },
			["Notwzbx|dreamscythe"] = { 12, 6, -20, 41 },
			["Gzlol|dreamscythe"] = { 8, 5, -12, 41 },
			["Duudah|nightslayer"] = { 6, 4, -29, 161 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 41 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 205 },
			["Mopz|nightslayer"] = { 8, 2, 35, 195 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 20 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 342 },
			["Tycat|nightslayer"] = { 5, 0, 0, 342 },
			["Duranabolol|nightslayer"] = { 0, 3, -49, 303 },
			["Ariiana|nightslayer"] = { 2, 0, 8, 41 },
			["Ploh|nightslayer"] = { 1, 1, 13, 243 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 221 },
			["Swåcked|nightslayer"] = { 2, 0, 28, 41 },
			["Cemog|nightslayer"] = { 0, 1, -10, 41 },
			["Vism|nightslayer"] = { 0, 1, -10, 41 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 1, 27, 173 },
			["Ärk|dreamscythe"] = { 11, 1, 41, 173 },
			["Healtheory|dreamscythe"] = { 11, 1, 29, 173 },
			["Nashraketh|dreamscythe"] = { 11, 1, 26, 92 },
			["Windprocs|dreamscythe"] = { 11, 1, 29, 169 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 44, 11, -21, 12 },
			["Gzlol|dreamscythe"] = { 29, 9, 45, 41 },
			["Notwzbx|dreamscythe"] = { 18, 10, -47, 41 },
			["Duudah|nightslayer"] = { 6, 4, -29, 161 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 41 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 205 },
			["Mopz|nightslayer"] = { 8, 2, 35, 195 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 20 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 342 },
			["Tycat|nightslayer"] = { 5, 0, 0, 342 },
			["Duranabolol|nightslayer"] = { 0, 3, -49, 303 },
			["Ariiana|nightslayer"] = { 2, 0, 8, 41 },
			["Ploh|nightslayer"] = { 1, 1, 13, 243 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 221 },
			["Swåcked|nightslayer"] = { 2, 0, 28, 41 },
			["Cemog|nightslayer"] = { 0, 1, -10, 41 },
			["Johnn|nightslayer"] = { 1, 0, 6, 581 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 581 },
			["Vism|nightslayer"] = { 0, 1, -10, 41 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 1, 27, 173 },
			["Ärk|dreamscythe"] = { 11, 1, 41, 173 },
			["Healtheory|dreamscythe"] = { 11, 1, 29, 173 },
			["Nashraketh|dreamscythe"] = { 11, 1, 26, 92 },
			["Windprocs|dreamscythe"] = { 11, 1, 29, 169 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 44, 11, -21, 12 },
			["Gzlol|dreamscythe"] = { 29, 9, 45, 41 },
			["Notwzbx|dreamscythe"] = { 18, 10, -47, 41 },
			["Couchman|dreamscythe"] = { 2, 8, -29, 1373 },
			["Ðade|nightslayer"] = { 8, 2, 25, 1377 },
			["Duudah|nightslayer"] = { 6, 4, -29, 161 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 41 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 205 },
			["Mopz|nightslayer"] = { 8, 2, 35, 195 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 20 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 342 },
			["Floridaboi|nightslayer"] = { 5, 0, 20, 1392 },
			["Tycat|nightslayer"] = { 5, 0, 0, 342 },
			["Duranabolol|nightslayer"] = { 0, 3, -49, 303 },
			["Ariiana|nightslayer"] = { 2, 0, 8, 41 },
			["Ploh|nightslayer"] = { 1, 1, 13, 243 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 221 },
			["Swåcked|nightslayer"] = { 2, 0, 28, 41 },
			["Cemog|nightslayer"] = { 0, 1, -10, 41 },
			["Johnn|nightslayer"] = { 1, 0, 6, 581 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 581 },
			["Vism|nightslayer"] = { 0, 1, -10, 41 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 1, 27, 173 },
			["Ärk|dreamscythe"] = { 11, 1, 41, 173 },
			["Healtheory|dreamscythe"] = { 11, 1, 29, 173 },
			["Nashraketh|dreamscythe"] = { 11, 1, 26, 92 },
			["Windprocs|dreamscythe"] = { 11, 1, 29, 169 },
		},
	},
}

