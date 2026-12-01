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
	built = 1796144314,
	builtText = "2026-12-01 11:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 15, 6, -60, 419 },
			["Notwzbx|dreamscythe"] = { 12, 6, -35, 461 },
			["Ariiana|nightslayer"] = { 10, 0, 17, 513 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 641 },
			["Swåcked|nightslayer"] = { 10, 0, 78, 514 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 503 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 620 },
			["Gzlol|dreamscythe"] = { 2, 3, -12, 461 },
			["Cemog|nightslayer"] = { 0, 1, -10, 641 },
			["Vism|nightslayer"] = { 0, 1, -10, 641 },
		},
		[3] = {
			["Nashraketh|dreamscythe"] = { 5, 1, 0, 692 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 47, 11, -21, 419 },
			["Gzlol|dreamscythe"] = { 30, 9, 55, 461 },
			["Notwzbx|dreamscythe"] = { 19, 11, -62, 461 },
			["Ariiana|nightslayer"] = { 10, 0, 17, 513 },
			["Duudah|nightslayer"] = { 6, 4, -29, 761 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 641 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 805 },
			["Mopz|nightslayer"] = { 8, 2, 35, 795 },
			["Swåcked|nightslayer"] = { 10, 0, 78, 514 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 503 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 620 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 942 },
			["Tycat|nightslayer"] = { 5, 0, 0, 942 },
			["Duranabolol|nightslayer"] = { 0, 3, -49, 903 },
			["Ploh|nightslayer"] = { 1, 1, 13, 843 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 821 },
			["Cemog|nightslayer"] = { 0, 1, -10, 641 },
			["Johnn|nightslayer"] = { 1, 0, 6, 1181 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 1181 },
			["Vism|nightslayer"] = { 0, 1, -10, 641 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 1, 27, 773 },
			["Ärk|dreamscythe"] = { 11, 1, 41, 773 },
			["Healtheory|dreamscythe"] = { 11, 1, 29, 772 },
			["Nashraketh|dreamscythe"] = { 11, 1, 26, 692 },
			["Windprocs|dreamscythe"] = { 11, 1, 29, 769 },
		},
	},
}

