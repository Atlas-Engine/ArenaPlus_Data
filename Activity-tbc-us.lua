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
	built = 1796720313,
	builtText = "2026-12-08 03:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 8, 5, 67, 40 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Faeriejane|nightslayer"] = { 17, 19, -91, 76 },
			["Grazmelkan|dreamscythe"] = { 16, 15, -65, 78 },
			["Quirkydomes|dreamscythe"] = { 16, 15, -67, 78 },
			["Ryanin|dreamscythe"] = { 14, 1, 60, 118 },
			["Couchman|dreamscythe"] = { 8, 5, 67, 40 },
			["Ðade|nightslayer"] = { 5, 5, -27, 99 },
			["Gzlol|dreamscythe"] = { 10, 0, 110, 160 },
			["Thundersháft|nightslayer"] = { 5, 5, 4, 110 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 145 },
			["Floridachico|nightslayer"] = { 3, 2, 15, 92 },
		},
		[3] = {
			["Wzb|dreamscythe"] = { 4, 0, 0, 160 },
			["Quirkydomes|dreamscythe"] = { 3, 0, 10, 160 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Faeriejane|nightslayer"] = { 17, 19, -91, 76 },
			["Grazmelkan|dreamscythe"] = { 16, 15, -65, 78 },
			["Quirkydomes|dreamscythe"] = { 16, 15, -67, 78 },
			["Ryanin|dreamscythe"] = { 14, 1, 60, 118 },
			["Couchman|dreamscythe"] = { 8, 5, 67, 40 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 217 },
			["Yodead|nightslayer"] = { 10, 3, 77, 218 },
			["Gzlol|dreamscythe"] = { 12, 0, 123, 160 },
			["Ðade|nightslayer"] = { 5, 5, -27, 99 },
			["Thundersháft|nightslayer"] = { 5, 5, 4, 110 },
			["Kohhan|nightslayer"] = { 5, 3, 0, 277 },
			["Triyl|nightslayer"] = { 5, 3, 0, 283 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 321 },
			["Mopz|nightslayer"] = { 5, 2, 14, 315 },
			["Duranabolol|nightslayer"] = { 5, 1, -7, 306 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 145 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 223 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 224 },
			["Willinek|nightslayer"] = { 5, 1, 36, 286 },
			["Floridachico|nightslayer"] = { 3, 2, 15, 92 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 10, 0, 52, 295 },
			["Quirkydomes|dreamscythe"] = { 10, 0, 52, 160 },
			["Spicyarmpits|dreamscythe"] = { 9, 1, 28, 296 },
			["Wzb|dreamscythe"] = { 10, 0, 0, 160 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Faeriejane|nightslayer"] = { 17, 19, -91, 76 },
			["Gzlol|dreamscythe"] = { 22, 10, 60, 160 },
			["Grazmelkan|dreamscythe"] = { 16, 15, -65, 78 },
			["Quirkydomes|dreamscythe"] = { 16, 15, -67, 78 },
			["Ryanin|dreamscythe"] = { 24, 1, 88, 118 },
			["Yodead|nightslayer"] = { 12, 3, 83, 218 },
			["Couchman|dreamscythe"] = { 8, 5, 67, 40 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 217 },
			["Ðade|nightslayer"] = { 5, 5, -27, 99 },
			["Thundersháft|nightslayer"] = { 5, 5, 4, 110 },
			["Kohhan|nightslayer"] = { 6, 3, 2, 277 },
			["Triyl|nightslayer"] = { 6, 3, 2, 283 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 321 },
			["Mopz|nightslayer"] = { 5, 2, 14, 315 },
			["Duranabolol|nightslayer"] = { 5, 1, -7, 306 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 145 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 223 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 224 },
			["Willinek|nightslayer"] = { 5, 1, 36, 286 },
			["Floridachico|nightslayer"] = { 3, 2, 15, 92 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 387 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 10, 0, 52, 295 },
			["Quirkydomes|dreamscythe"] = { 10, 0, 52, 160 },
			["Spicyarmpits|dreamscythe"] = { 9, 1, 28, 296 },
			["Wzb|dreamscythe"] = { 10, 0, 0, 160 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Faeriejane|nightslayer"] = { 17, 19, -91, 76 },
			["Gzlol|dreamscythe"] = { 22, 10, 60, 160 },
			["Grazmelkan|dreamscythe"] = { 16, 15, -65, 78 },
			["Quirkydomes|dreamscythe"] = { 16, 15, -67, 78 },
			["Ryanin|dreamscythe"] = { 24, 1, 88, 118 },
			["Yodead|nightslayer"] = { 12, 3, 83, 218 },
			["Couchman|dreamscythe"] = { 8, 5, 67, 40 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 217 },
			["Ðade|nightslayer"] = { 5, 5, -27, 99 },
			["Thundersháft|nightslayer"] = { 5, 5, 4, 110 },
			["Kohhan|nightslayer"] = { 6, 3, 2, 277 },
			["Triyl|nightslayer"] = { 6, 3, 2, 283 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 321 },
			["Mopz|nightslayer"] = { 5, 2, 14, 315 },
			["Duranabolol|nightslayer"] = { 5, 1, -7, 306 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 145 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 223 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 224 },
			["Willinek|nightslayer"] = { 5, 1, 36, 286 },
			["Floridachico|nightslayer"] = { 3, 2, 15, 92 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 387 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 10, 0, 52, 295 },
			["Quirkydomes|dreamscythe"] = { 10, 0, 52, 160 },
			["Spicyarmpits|dreamscythe"] = { 9, 1, 28, 296 },
			["Wzb|dreamscythe"] = { 10, 0, 0, 160 },
		},
	},
}

