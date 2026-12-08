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
	built = 1796716714,
	builtText = "2026-12-08 02:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 6, 7, -32, 18 },
			["Quirkydomes|dreamscythe"] = { 6, 7, -33, 18 },
			["Faeriejane|nightslayer"] = { 3, 6, -39, 16 },
			["Thundersháft|nightslayer"] = { 3, 4, -9, 50 },
			["Ðade|nightslayer"] = { 3, 2, 2, 39 },
			["Ryanin|dreamscythe"] = { 4, 1, 6, 58 },
			["Floridachico|nightslayer"] = { 2, 1, 11, 32 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Faeriejane|nightslayer"] = { 17, 19, -91, 16 },
			["Grazmelkan|dreamscythe"] = { 16, 15, -65, 18 },
			["Quirkydomes|dreamscythe"] = { 16, 15, -67, 18 },
			["Ryanin|dreamscythe"] = { 14, 1, 60, 58 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 158 },
			["Yodead|nightslayer"] = { 10, 3, 77, 158 },
			["Ðade|nightslayer"] = { 5, 5, -27, 39 },
			["Gzlol|dreamscythe"] = { 10, 0, 110, 100 },
			["Thundersháft|nightslayer"] = { 5, 5, 4, 50 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 85 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 163 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 164 },
			["Floridachico|nightslayer"] = { 3, 2, 15, 32 },
		},
		[3] = {
			["Wzb|dreamscythe"] = { 4, 0, 0, 100 },
			["Quirkydomes|dreamscythe"] = { 3, 0, 10, 100 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Faeriejane|nightslayer"] = { 17, 19, -91, 16 },
			["Grazmelkan|dreamscythe"] = { 16, 15, -65, 18 },
			["Quirkydomes|dreamscythe"] = { 16, 15, -67, 18 },
			["Ryanin|dreamscythe"] = { 14, 1, 60, 58 },
			["Yodead|nightslayer"] = { 12, 3, 83, 158 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 158 },
			["Gzlol|dreamscythe"] = { 12, 0, 123, 100 },
			["Ðade|nightslayer"] = { 5, 5, -27, 39 },
			["Thundersháft|nightslayer"] = { 5, 5, 4, 50 },
			["Kohhan|nightslayer"] = { 6, 3, 2, 217 },
			["Triyl|nightslayer"] = { 5, 3, 0, 223 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 261 },
			["Mopz|nightslayer"] = { 5, 2, 14, 255 },
			["Duranabolol|nightslayer"] = { 5, 1, -7, 246 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 85 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 163 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 164 },
			["Willinek|nightslayer"] = { 5, 1, 36, 226 },
			["Floridachico|nightslayer"] = { 3, 2, 15, 32 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 327 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 10, 0, 52, 235 },
			["Quirkydomes|dreamscythe"] = { 10, 0, 52, 100 },
			["Spicyarmpits|dreamscythe"] = { 9, 1, 28, 236 },
			["Wzb|dreamscythe"] = { 10, 0, 0, 100 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Faeriejane|nightslayer"] = { 17, 19, -91, 16 },
			["Gzlol|dreamscythe"] = { 22, 10, 60, 100 },
			["Grazmelkan|dreamscythe"] = { 16, 15, -65, 18 },
			["Quirkydomes|dreamscythe"] = { 16, 15, -67, 18 },
			["Ryanin|dreamscythe"] = { 24, 1, 88, 58 },
			["Yodead|nightslayer"] = { 12, 3, 83, 158 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 158 },
			["Ðade|nightslayer"] = { 5, 5, -27, 39 },
			["Thundersháft|nightslayer"] = { 5, 5, 4, 50 },
			["Kohhan|nightslayer"] = { 6, 3, 2, 217 },
			["Triyl|nightslayer"] = { 6, 3, 2, 223 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 261 },
			["Mopz|nightslayer"] = { 5, 2, 14, 255 },
			["Duranabolol|nightslayer"] = { 5, 1, -7, 246 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 85 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 163 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 164 },
			["Willinek|nightslayer"] = { 5, 1, 36, 226 },
			["Floridachico|nightslayer"] = { 3, 2, 15, 32 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 327 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 10, 0, 52, 235 },
			["Quirkydomes|dreamscythe"] = { 10, 0, 52, 100 },
			["Spicyarmpits|dreamscythe"] = { 9, 1, 28, 236 },
			["Wzb|dreamscythe"] = { 10, 0, 0, 100 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Faeriejane|nightslayer"] = { 17, 19, -91, 16 },
			["Gzlol|dreamscythe"] = { 22, 10, 60, 100 },
			["Grazmelkan|dreamscythe"] = { 16, 15, -65, 18 },
			["Quirkydomes|dreamscythe"] = { 16, 15, -67, 18 },
			["Ryanin|dreamscythe"] = { 24, 1, 88, 58 },
			["Yodead|nightslayer"] = { 12, 3, 83, 158 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 158 },
			["Ðade|nightslayer"] = { 5, 5, -27, 39 },
			["Thundersháft|nightslayer"] = { 5, 5, 4, 50 },
			["Kohhan|nightslayer"] = { 6, 3, 2, 217 },
			["Triyl|nightslayer"] = { 6, 3, 2, 223 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 261 },
			["Mopz|nightslayer"] = { 5, 2, 14, 255 },
			["Duranabolol|nightslayer"] = { 5, 1, -7, 246 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 85 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 163 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 164 },
			["Willinek|nightslayer"] = { 5, 1, 36, 226 },
			["Floridachico|nightslayer"] = { 3, 2, 15, 32 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 327 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 10, 0, 52, 235 },
			["Quirkydomes|dreamscythe"] = { 10, 0, 52, 100 },
			["Spicyarmpits|dreamscythe"] = { 9, 1, 28, 236 },
			["Wzb|dreamscythe"] = { 10, 0, 0, 100 },
		},
	},
}

