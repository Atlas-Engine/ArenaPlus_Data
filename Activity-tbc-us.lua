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
	built = 1796151514,
	builtText = "2026-12-01 01:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Duudah|nightslayer"] = { 10, 0, 16, 72 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Duudah|nightslayer"] = { 10, 0, 16, 72 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Duudah|nightslayer"] = { 10, 0, 16, 72 },
			["Ariiana|nightslayer"] = { 8, 0, 9, 633 },
			["Swåcked|nightslayer"] = { 8, 0, 50, 634 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 623 },
			["Ryanin|dreamscythe"] = { 3, 0, 0, 539 },
			["Notwzbx|dreamscythe"] = { 1, 1, -15, 581 },
			["Gzlol|dreamscythe"] = { 1, 0, 10, 581 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 47, 11, -21, 539 },
			["Gzlol|dreamscythe"] = { 30, 9, 55, 581 },
			["Notwzbx|dreamscythe"] = { 19, 11, -62, 581 },
			["Duudah|nightslayer"] = { 16, 4, -13, 72 },
			["Ariiana|nightslayer"] = { 10, 0, 17, 633 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 761 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 925 },
			["Mopz|nightslayer"] = { 8, 2, 35, 915 },
			["Swåcked|nightslayer"] = { 10, 0, 78, 634 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 623 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 740 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 1062 },
			["Tycat|nightslayer"] = { 5, 0, 0, 1062 },
			["Duranabolol|nightslayer"] = { 0, 3, -49, 1023 },
			["Ploh|nightslayer"] = { 1, 1, 13, 963 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 941 },
			["Cemog|nightslayer"] = { 0, 1, -10, 761 },
			["Johnn|nightslayer"] = { 1, 0, 6, 1301 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 1301 },
			["Vism|nightslayer"] = { 0, 1, -10, 761 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 1, 27, 893 },
			["Ärk|dreamscythe"] = { 11, 1, 41, 893 },
			["Healtheory|dreamscythe"] = { 11, 1, 29, 892 },
			["Nashraketh|dreamscythe"] = { 11, 1, 26, 812 },
			["Windprocs|dreamscythe"] = { 11, 1, 29, 889 },
		},
	},
}

