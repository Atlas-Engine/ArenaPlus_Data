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
	built = 1796147912,
	builtText = "2026-12-01 12:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 15, 6, -60, 479 },
			["Notwzbx|dreamscythe"] = { 12, 6, -35, 521 },
			["Ariiana|nightslayer"] = { 10, 0, 17, 573 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 701 },
			["Swåcked|nightslayer"] = { 10, 0, 78, 574 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 563 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 680 },
			["Gzlol|dreamscythe"] = { 2, 3, -12, 521 },
			["Cemog|nightslayer"] = { 0, 1, -10, 701 },
			["Vism|nightslayer"] = { 0, 1, -10, 701 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 47, 11, -21, 479 },
			["Gzlol|dreamscythe"] = { 30, 9, 55, 521 },
			["Notwzbx|dreamscythe"] = { 19, 11, -62, 521 },
			["Ariiana|nightslayer"] = { 10, 0, 17, 573 },
			["Duudah|nightslayer"] = { 6, 4, -29, 821 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 701 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 865 },
			["Mopz|nightslayer"] = { 8, 2, 35, 855 },
			["Swåcked|nightslayer"] = { 10, 0, 78, 574 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 563 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 680 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 1002 },
			["Tycat|nightslayer"] = { 5, 0, 0, 1002 },
			["Duranabolol|nightslayer"] = { 0, 3, -49, 963 },
			["Ploh|nightslayer"] = { 1, 1, 13, 903 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 881 },
			["Cemog|nightslayer"] = { 0, 1, -10, 701 },
			["Johnn|nightslayer"] = { 1, 0, 6, 1241 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 1241 },
			["Vism|nightslayer"] = { 0, 1, -10, 701 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 1, 27, 833 },
			["Ärk|dreamscythe"] = { 11, 1, 41, 832 },
			["Healtheory|dreamscythe"] = { 11, 1, 29, 832 },
			["Nashraketh|dreamscythe"] = { 11, 1, 26, 752 },
			["Windprocs|dreamscythe"] = { 11, 1, 29, 829 },
		},
	},
}

