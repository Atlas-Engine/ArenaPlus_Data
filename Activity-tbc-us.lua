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
	built = 1796713114,
	builtText = "2026-12-08 01:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Faeriejane|nightslayer"] = { 14, 13, -52, 40 },
			["Grazmelkan|dreamscythe"] = { 10, 8, -33, 40 },
			["Quirkydomes|dreamscythe"] = { 10, 8, -34, 40 },
			["Gzlol|dreamscythe"] = { 10, 0, 110, 40 },
			["Ryanin|dreamscythe"] = { 10, 0, 54, 40 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 25 },
			["Ðade|nightslayer"] = { 2, 3, -29, 40 },
			["Thundersháft|nightslayer"] = { 2, 1, 13, 40 },
			["Floridachico|nightslayer"] = { 1, 1, 4, 40 },
		},
		[3] = {
			["Wzb|dreamscythe"] = { 4, 0, 0, 40 },
			["Quirkydomes|dreamscythe"] = { 3, 0, 10, 40 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Faeriejane|nightslayer"] = { 14, 13, -52, 40 },
			["Grazmelkan|dreamscythe"] = { 10, 8, -33, 40 },
			["Quirkydomes|dreamscythe"] = { 10, 8, -34, 40 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 98 },
			["Yodead|nightslayer"] = { 10, 3, 77, 98 },
			["Gzlol|dreamscythe"] = { 10, 0, 110, 40 },
			["Ryanin|dreamscythe"] = { 10, 0, 54, 40 },
			["Kohhan|nightslayer"] = { 5, 3, 0, 157 },
			["Triyl|nightslayer"] = { 5, 3, 0, 163 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 25 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 103 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 104 },
			["Willinek|nightslayer"] = { 5, 1, 36, 166 },
			["Ðade|nightslayer"] = { 2, 3, -29, 40 },
			["Thundersháft|nightslayer"] = { 2, 1, 13, 40 },
			["Floridachico|nightslayer"] = { 1, 1, 4, 40 },
		},
		[3] = {
			["Wzb|dreamscythe"] = { 4, 0, 0, 40 },
			["Avcbrutality|dreamscythe"] = { 3, 0, 10, 175 },
			["Quirkydomes|dreamscythe"] = { 3, 0, 10, 40 },
			["Spicyarmpits|dreamscythe"] = { 2, 1, 4, 176 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Faeriejane|nightslayer"] = { 14, 13, -52, 40 },
			["Grazmelkan|dreamscythe"] = { 10, 8, -33, 40 },
			["Quirkydomes|dreamscythe"] = { 10, 8, -34, 40 },
			["Yodead|nightslayer"] = { 12, 3, 83, 98 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 98 },
			["Gzlol|dreamscythe"] = { 12, 0, 123, 40 },
			["Ryanin|dreamscythe"] = { 10, 0, 54, 40 },
			["Kohhan|nightslayer"] = { 6, 3, 2, 157 },
			["Triyl|nightslayer"] = { 6, 3, 2, 163 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 201 },
			["Mopz|nightslayer"] = { 5, 2, 14, 195 },
			["Duranabolol|nightslayer"] = { 5, 1, -7, 186 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 25 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 103 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 104 },
			["Willinek|nightslayer"] = { 5, 1, 36, 166 },
			["Ðade|nightslayer"] = { 2, 3, -29, 40 },
			["Thundersháft|nightslayer"] = { 2, 1, 13, 40 },
			["Floridachico|nightslayer"] = { 1, 1, 4, 40 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 267 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 10, 0, 52, 175 },
			["Quirkydomes|dreamscythe"] = { 10, 0, 52, 40 },
			["Spicyarmpits|dreamscythe"] = { 9, 1, 28, 176 },
			["Wzb|dreamscythe"] = { 10, 0, 0, 40 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 22, 10, 60, 40 },
			["Faeriejane|nightslayer"] = { 14, 13, -52, 40 },
			["Ryanin|dreamscythe"] = { 20, 0, 82, 40 },
			["Grazmelkan|dreamscythe"] = { 10, 8, -33, 40 },
			["Quirkydomes|dreamscythe"] = { 10, 8, -34, 40 },
			["Yodead|nightslayer"] = { 12, 3, 83, 98 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 98 },
			["Kohhan|nightslayer"] = { 6, 3, 2, 157 },
			["Triyl|nightslayer"] = { 6, 3, 2, 163 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 201 },
			["Mopz|nightslayer"] = { 5, 2, 14, 195 },
			["Duranabolol|nightslayer"] = { 5, 1, -7, 186 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 25 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 103 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 104 },
			["Willinek|nightslayer"] = { 5, 1, 36, 166 },
			["Ðade|nightslayer"] = { 2, 3, -29, 40 },
			["Thundersháft|nightslayer"] = { 2, 1, 13, 40 },
			["Floridachico|nightslayer"] = { 1, 1, 4, 40 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 267 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 10, 0, 52, 175 },
			["Quirkydomes|dreamscythe"] = { 10, 0, 52, 40 },
			["Spicyarmpits|dreamscythe"] = { 9, 1, 28, 176 },
			["Wzb|dreamscythe"] = { 10, 0, 0, 40 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 22, 10, 60, 40 },
			["Faeriejane|nightslayer"] = { 14, 13, -52, 40 },
			["Ryanin|dreamscythe"] = { 20, 0, 82, 40 },
			["Grazmelkan|dreamscythe"] = { 10, 8, -33, 40 },
			["Quirkydomes|dreamscythe"] = { 10, 8, -34, 40 },
			["Yodead|nightslayer"] = { 12, 3, 83, 98 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 98 },
			["Kohhan|nightslayer"] = { 6, 3, 2, 157 },
			["Triyl|nightslayer"] = { 6, 3, 2, 163 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 201 },
			["Mopz|nightslayer"] = { 5, 2, 14, 195 },
			["Duranabolol|nightslayer"] = { 5, 1, -7, 186 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 25 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 103 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 104 },
			["Willinek|nightslayer"] = { 5, 1, 36, 166 },
			["Ðade|nightslayer"] = { 2, 3, -29, 40 },
			["Thundersháft|nightslayer"] = { 2, 1, 13, 40 },
			["Floridachico|nightslayer"] = { 1, 1, 4, 40 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 267 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 10, 0, 52, 175 },
			["Quirkydomes|dreamscythe"] = { 10, 0, 52, 40 },
			["Spicyarmpits|dreamscythe"] = { 9, 1, 28, 176 },
			["Wzb|dreamscythe"] = { 10, 0, 0, 40 },
		},
	},
}

