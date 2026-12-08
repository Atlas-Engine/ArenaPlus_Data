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
	built = 1796705918,
	builtText = "2026-12-07 11:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Kohhan|nightslayer"] = { 5, 3, 0, 37 },
			["Triyl|nightslayer"] = { 5, 3, 0, 43 },
			["Willinek|nightslayer"] = { 5, 1, 36, 46 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 3, 0, 10, 55 },
			["Spicyarmpits|dreamscythe"] = { 2, 1, 4, 56 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Bananapwn|nightslayer"] = { 9, 7, -7, 87 },
			["Kohhan|nightslayer"] = { 6, 3, 2, 37 },
			["Triyl|nightslayer"] = { 5, 3, 0, 43 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 81 },
			["Mopz|nightslayer"] = { 5, 2, 14, 75 },
			["Duranabolol|nightslayer"] = { 5, 1, -7, 66 },
			["Willinek|nightslayer"] = { 5, 1, 36, 46 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 147 },
			["Gzlol|dreamscythe"] = { 2, 0, 13, 100 },
			["Yodead|nightslayer"] = { 2, 0, 6, 145 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 10, 0, 52, 55 },
			["Spicyarmpits|dreamscythe"] = { 9, 1, 28, 56 },
			["Quirkydomes|dreamscythe"] = { 7, 0, 42, 99 },
			["Wzb|dreamscythe"] = { 6, 0, 0, 100 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 12, 10, -50, 100 },
			["Bananapwn|nightslayer"] = { 9, 7, -7, 87 },
			["Kohhan|nightslayer"] = { 6, 3, 2, 37 },
			["Triyl|nightslayer"] = { 6, 3, 2, 43 },
			["Ryanin|dreamscythe"] = { 8, 0, 19, 251 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 81 },
			["Mopz|nightslayer"] = { 5, 2, 14, 75 },
			["Duranabolol|nightslayer"] = { 5, 1, -7, 66 },
			["Willinek|nightslayer"] = { 5, 1, 36, 46 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 147 },
			["Yodead|nightslayer"] = { 2, 0, 6, 145 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 10, 0, 52, 55 },
			["Spicyarmpits|dreamscythe"] = { 9, 1, 28, 56 },
			["Quirkydomes|dreamscythe"] = { 7, 0, 42, 99 },
			["Wzb|dreamscythe"] = { 6, 0, 0, 100 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 12, 10, -50, 100 },
			["Bananapwn|nightslayer"] = { 9, 7, -7, 87 },
			["Ryanin|dreamscythe"] = { 10, 0, 28, 251 },
			["Kohhan|nightslayer"] = { 6, 3, 2, 37 },
			["Triyl|nightslayer"] = { 6, 3, 2, 43 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 81 },
			["Mopz|nightslayer"] = { 5, 2, 14, 75 },
			["Duranabolol|nightslayer"] = { 5, 1, -7, 66 },
			["Willinek|nightslayer"] = { 5, 1, 36, 46 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 147 },
			["Yodead|nightslayer"] = { 2, 0, 6, 145 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 10, 0, 52, 55 },
			["Spicyarmpits|dreamscythe"] = { 9, 1, 28, 56 },
			["Quirkydomes|dreamscythe"] = { 7, 0, 42, 99 },
			["Wzb|dreamscythe"] = { 6, 0, 0, 100 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 18, 13, -33, 100 },
			["Ryanin|dreamscythe"] = { 18, 6, 13, 251 },
			["Bananapwn|nightslayer"] = { 9, 7, -7, 87 },
			["Kohhan|nightslayer"] = { 6, 3, 2, 37 },
			["Triyl|nightslayer"] = { 6, 3, 2, 43 },
			["Notwzbx|dreamscythe"] = { 3, 5, -23, 1360 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 81 },
			["Mopz|nightslayer"] = { 5, 2, 14, 75 },
			["Duranabolol|nightslayer"] = { 5, 1, -7, 66 },
			["Willinek|nightslayer"] = { 5, 1, 36, 46 },
			["Wzbx|dreamscythe"] = { 3, 2, -12, 1360 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 147 },
			["Yodead|nightslayer"] = { 2, 0, 6, 145 },
			["Lilburrxo|nightslayer"] = { 1, 0, 13, 1360 },
			["Mewandya|nightslayer"] = { 1, 0, 17, 1360 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 10, 0, 52, 55 },
			["Spicyarmpits|dreamscythe"] = { 9, 1, 28, 56 },
			["Quirkydomes|dreamscythe"] = { 7, 0, 42, 99 },
			["Wzb|dreamscythe"] = { 6, 0, 0, 100 },
		},
	},
}

