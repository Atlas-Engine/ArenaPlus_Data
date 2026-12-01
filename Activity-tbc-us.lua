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
	built = 1796137111,
	builtText = "2026-12-01 09:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 3, 0, 0, 299 },
			["Notwzbx|dreamscythe"] = { 1, 1, -15, 341 },
			["Gzlol|dreamscythe"] = { 1, 0, 10, 341 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 17, 9, -91, 299 },
			["Notwzbx|dreamscythe"] = { 13, 7, -35, 341 },
			["Gzlol|dreamscythe"] = { 9, 5, -2, 341 },
			["Ariiana|nightslayer"] = { 10, 0, 17, 393 },
			["Duudah|nightslayer"] = { 6, 4, -29, 641 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 521 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 685 },
			["Mopz|nightslayer"] = { 8, 2, 35, 675 },
			["Swåcked|nightslayer"] = { 10, 0, 78, 394 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 383 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 500 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 701 },
			["Cemog|nightslayer"] = { 0, 1, -10, 521 },
			["Vism|nightslayer"] = { 0, 1, -10, 521 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 1, 27, 653 },
			["Ärk|dreamscythe"] = { 11, 1, 41, 652 },
			["Healtheory|dreamscythe"] = { 11, 1, 29, 652 },
			["Nashraketh|dreamscythe"] = { 11, 1, 26, 572 },
			["Windprocs|dreamscythe"] = { 11, 1, 29, 649 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 47, 11, -21, 299 },
			["Gzlol|dreamscythe"] = { 30, 9, 55, 341 },
			["Notwzbx|dreamscythe"] = { 19, 11, -62, 341 },
			["Ariiana|nightslayer"] = { 10, 0, 17, 393 },
			["Duudah|nightslayer"] = { 6, 4, -29, 641 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 521 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 685 },
			["Mopz|nightslayer"] = { 8, 2, 35, 675 },
			["Swåcked|nightslayer"] = { 10, 0, 78, 394 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 383 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 500 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 822 },
			["Tycat|nightslayer"] = { 5, 0, 0, 822 },
			["Duranabolol|nightslayer"] = { 0, 3, -49, 783 },
			["Ploh|nightslayer"] = { 1, 1, 13, 723 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 701 },
			["Cemog|nightslayer"] = { 0, 1, -10, 521 },
			["Johnn|nightslayer"] = { 1, 0, 6, 1061 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 1061 },
			["Vism|nightslayer"] = { 0, 1, -10, 521 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 1, 27, 653 },
			["Ärk|dreamscythe"] = { 11, 1, 41, 652 },
			["Healtheory|dreamscythe"] = { 11, 1, 29, 652 },
			["Nashraketh|dreamscythe"] = { 11, 1, 26, 572 },
			["Windprocs|dreamscythe"] = { 11, 1, 29, 649 },
		},
	},
}

