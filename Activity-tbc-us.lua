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
	built = 1796702317,
	builtText = "2026-12-07 10:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Bananapwn|nightslayer"] = { 9, 7, -7, 27 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 21 },
			["Mopz|nightslayer"] = { 5, 2, 14, 15 },
			["Gzlol|dreamscythe"] = { 2, 0, 13, 40 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 7, 0, 42, 40 },
			["Quirkydomes|dreamscythe"] = { 7, 0, 42, 39 },
			["Spicyarmpits|dreamscythe"] = { 7, 0, 24, 40 },
			["Wzb|dreamscythe"] = { 6, 0, 0, 40 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Bananapwn|nightslayer"] = { 9, 7, -7, 27 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 21 },
			["Mopz|nightslayer"] = { 5, 2, 14, 15 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 87 },
			["Gzlol|dreamscythe"] = { 2, 0, 13, 40 },
			["Yodead|nightslayer"] = { 2, 0, 6, 85 },
			["Kohhan|nightslayer"] = { 1, 0, 2, 95 },
			["Triyl|nightslayer"] = { 1, 0, 2, 137 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 7, 0, 42, 40 },
			["Quirkydomes|dreamscythe"] = { 7, 0, 42, 39 },
			["Spicyarmpits|dreamscythe"] = { 7, 0, 24, 40 },
			["Wzb|dreamscythe"] = { 6, 0, 0, 40 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 12, 10, -50, 40 },
			["Bananapwn|nightslayer"] = { 9, 7, -7, 27 },
			["Ryanin|dreamscythe"] = { 10, 0, 28, 191 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 21 },
			["Mopz|nightslayer"] = { 5, 2, 14, 15 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 87 },
			["Yodead|nightslayer"] = { 2, 0, 6, 85 },
			["Kohhan|nightslayer"] = { 1, 0, 2, 95 },
			["Triyl|nightslayer"] = { 1, 0, 2, 137 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 7, 0, 42, 40 },
			["Quirkydomes|dreamscythe"] = { 7, 0, 42, 39 },
			["Spicyarmpits|dreamscythe"] = { 7, 0, 24, 40 },
			["Wzb|dreamscythe"] = { 6, 0, 0, 40 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 12, 10, -50, 40 },
			["Bananapwn|nightslayer"] = { 9, 7, -7, 27 },
			["Ryanin|dreamscythe"] = { 10, 0, 28, 191 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 21 },
			["Mopz|nightslayer"] = { 5, 2, 14, 15 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 87 },
			["Yodead|nightslayer"] = { 2, 0, 6, 85 },
			["Kohhan|nightslayer"] = { 1, 0, 2, 95 },
			["Triyl|nightslayer"] = { 1, 0, 2, 137 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 7, 0, 42, 40 },
			["Quirkydomes|dreamscythe"] = { 7, 0, 42, 39 },
			["Spicyarmpits|dreamscythe"] = { 7, 0, 24, 40 },
			["Wzb|dreamscythe"] = { 6, 0, 0, 40 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 18, 13, -33, 40 },
			["Ryanin|dreamscythe"] = { 18, 6, 13, 191 },
			["Bananapwn|nightslayer"] = { 9, 7, -7, 27 },
			["Ariiana|nightslayer"] = { 7, 2, -18, 1406 },
			["Swåcked|nightslayer"] = { 7, 2, 50, 1407 },
			["Notwzbx|dreamscythe"] = { 3, 5, -23, 1300 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 21 },
			["Mopz|nightslayer"] = { 5, 2, 14, 15 },
			["Shigekazu|nightslayer"] = { 5, 1, -2, 1381 },
			["Wílleh|nightslayer"] = { 5, 1, -2, 1381 },
			["Wzbx|dreamscythe"] = { 3, 2, -12, 1300 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 87 },
			["Yodead|nightslayer"] = { 2, 0, 6, 85 },
			["Kohhan|nightslayer"] = { 1, 0, 2, 95 },
			["Lilburrxo|nightslayer"] = { 1, 0, 13, 1300 },
			["Mewandya|nightslayer"] = { 1, 0, 17, 1300 },
			["Triyl|nightslayer"] = { 1, 0, 2, 137 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 7, 0, 42, 40 },
			["Quirkydomes|dreamscythe"] = { 7, 0, 42, 39 },
			["Spicyarmpits|dreamscythe"] = { 7, 0, 24, 40 },
			["Wzb|dreamscythe"] = { 6, 0, 0, 40 },
		},
	},
}

