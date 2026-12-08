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
	built = 1796709516,
	builtText = "2026-12-08 12:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Palapapa|nightslayer"] = { 10, 3, 32, 38 },
			["Yodead|nightslayer"] = { 10, 3, 77, 38 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 43 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 44 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Bananapwn|nightslayer"] = { 9, 7, -7, 147 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 38 },
			["Yodead|nightslayer"] = { 10, 3, 77, 38 },
			["Kohhan|nightslayer"] = { 5, 3, 0, 97 },
			["Triyl|nightslayer"] = { 5, 3, 0, 103 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 141 },
			["Mopz|nightslayer"] = { 5, 2, 14, 135 },
			["Duranabolol|nightslayer"] = { 5, 1, -7, 126 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 43 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 44 },
			["Willinek|nightslayer"] = { 5, 1, 36, 106 },
			["Gzlol|dreamscythe"] = { 2, 0, 13, 160 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 10, 0, 52, 115 },
			["Spicyarmpits|dreamscythe"] = { 9, 1, 28, 116 },
			["Quirkydomes|dreamscythe"] = { 7, 0, 42, 159 },
			["Wzb|dreamscythe"] = { 6, 0, 0, 160 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 12, 10, -50, 160 },
			["Bananapwn|nightslayer"] = { 9, 7, -7, 147 },
			["Yodead|nightslayer"] = { 12, 3, 83, 38 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 38 },
			["Kohhan|nightslayer"] = { 6, 3, 2, 97 },
			["Triyl|nightslayer"] = { 6, 3, 2, 103 },
			["Ryanin|dreamscythe"] = { 8, 0, 19, 311 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 141 },
			["Mopz|nightslayer"] = { 5, 2, 14, 135 },
			["Duranabolol|nightslayer"] = { 5, 1, -7, 126 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 43 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 44 },
			["Willinek|nightslayer"] = { 5, 1, 36, 106 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 207 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 10, 0, 52, 115 },
			["Spicyarmpits|dreamscythe"] = { 9, 1, 28, 116 },
			["Quirkydomes|dreamscythe"] = { 7, 0, 42, 159 },
			["Wzb|dreamscythe"] = { 6, 0, 0, 160 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 12, 10, -50, 160 },
			["Bananapwn|nightslayer"] = { 9, 7, -7, 147 },
			["Yodead|nightslayer"] = { 12, 3, 83, 38 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 38 },
			["Ryanin|dreamscythe"] = { 10, 0, 28, 311 },
			["Kohhan|nightslayer"] = { 6, 3, 2, 97 },
			["Triyl|nightslayer"] = { 6, 3, 2, 103 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 141 },
			["Mopz|nightslayer"] = { 5, 2, 14, 135 },
			["Duranabolol|nightslayer"] = { 5, 1, -7, 126 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 43 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 44 },
			["Willinek|nightslayer"] = { 5, 1, 36, 106 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 207 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 10, 0, 52, 115 },
			["Spicyarmpits|dreamscythe"] = { 9, 1, 28, 116 },
			["Quirkydomes|dreamscythe"] = { 7, 0, 42, 159 },
			["Wzb|dreamscythe"] = { 6, 0, 0, 160 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 18, 13, -33, 160 },
			["Bananapwn|nightslayer"] = { 9, 7, -7, 147 },
			["Yodead|nightslayer"] = { 12, 3, 83, 38 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 38 },
			["Ryanin|dreamscythe"] = { 10, 0, 28, 311 },
			["Kohhan|nightslayer"] = { 6, 3, 2, 97 },
			["Triyl|nightslayer"] = { 6, 3, 2, 103 },
			["Notwzbx|dreamscythe"] = { 3, 5, -23, 1420 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 141 },
			["Mopz|nightslayer"] = { 5, 2, 14, 135 },
			["Duranabolol|nightslayer"] = { 5, 1, -7, 126 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 43 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 44 },
			["Willinek|nightslayer"] = { 5, 1, 36, 106 },
			["Wzbx|dreamscythe"] = { 3, 2, -12, 1420 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 207 },
			["Lilburrxo|nightslayer"] = { 1, 0, 13, 1420 },
			["Mewandya|nightslayer"] = { 1, 0, 17, 1420 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 10, 0, 52, 115 },
			["Spicyarmpits|dreamscythe"] = { 9, 1, 28, 116 },
			["Quirkydomes|dreamscythe"] = { 7, 0, 42, 159 },
			["Wzb|dreamscythe"] = { 6, 0, 0, 160 },
		},
	},
}

