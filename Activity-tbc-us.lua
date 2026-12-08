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
	built = 1796723914,
	builtText = "2026-12-08 04:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 12, 6, 46, 40 },
			["Oxwm|dreamscythe"] = { 9, 3, 12, 40 },
			["Tsoding|dreamscythe"] = { 9, 3, 54, 40 },
			["Ðade|nightslayer"] = { 0, 1, 0, 40 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 12, 6, 46, 40 },
			["Couchman|dreamscythe"] = { 8, 5, 67, 100 },
			["Grazmelkan|dreamscythe"] = { 6, 7, -32, 138 },
			["Quirkydomes|dreamscythe"] = { 6, 7, -33, 138 },
			["Oxwm|dreamscythe"] = { 9, 3, 12, 40 },
			["Tsoding|dreamscythe"] = { 9, 3, 54, 40 },
			["Thundersháft|nightslayer"] = { 3, 4, -9, 170 },
			["Ðade|nightslayer"] = { 3, 3, 2, 40 },
			["Ryanin|dreamscythe"] = { 4, 1, 6, 178 },
			["Floridachico|nightslayer"] = { 2, 1, 11, 152 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 16, 15, -65, 138 },
			["Quirkydomes|dreamscythe"] = { 16, 15, -67, 138 },
			["Gzlol|dreamscythe"] = { 22, 6, 156, 40 },
			["Ryanin|dreamscythe"] = { 14, 1, 60, 178 },
			["Couchman|dreamscythe"] = { 8, 5, 67, 100 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 278 },
			["Yodead|nightslayer"] = { 10, 3, 77, 278 },
			["Oxwm|dreamscythe"] = { 9, 3, 12, 40 },
			["Tsoding|dreamscythe"] = { 9, 3, 54, 40 },
			["Ðade|nightslayer"] = { 5, 6, -27, 40 },
			["Thundersháft|nightslayer"] = { 5, 5, 4, 170 },
			["Kohhan|nightslayer"] = { 5, 3, 0, 337 },
			["Triyl|nightslayer"] = { 5, 3, 0, 343 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 205 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 283 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 284 },
			["Willinek|nightslayer"] = { 5, 1, 36, 346 },
			["Floridachico|nightslayer"] = { 3, 2, 15, 152 },
		},
		[3] = {
			["Wzb|dreamscythe"] = { 4, 0, 0, 220 },
			["Avcbrutality|dreamscythe"] = { 3, 0, 10, 355 },
			["Quirkydomes|dreamscythe"] = { 3, 0, 10, 220 },
			["Spicyarmpits|dreamscythe"] = { 2, 1, 4, 356 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 34, 16, 106, 40 },
			["Grazmelkan|dreamscythe"] = { 16, 15, -65, 138 },
			["Quirkydomes|dreamscythe"] = { 16, 15, -67, 138 },
			["Ryanin|dreamscythe"] = { 24, 1, 88, 178 },
			["Yodead|nightslayer"] = { 12, 3, 83, 278 },
			["Couchman|dreamscythe"] = { 8, 5, 67, 100 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 278 },
			["Oxwm|dreamscythe"] = { 9, 3, 12, 40 },
			["Tsoding|dreamscythe"] = { 9, 3, 54, 40 },
			["Ðade|nightslayer"] = { 5, 6, -27, 40 },
			["Thundersháft|nightslayer"] = { 5, 5, 4, 170 },
			["Kohhan|nightslayer"] = { 6, 3, 2, 337 },
			["Triyl|nightslayer"] = { 6, 3, 2, 343 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 381 },
			["Mopz|nightslayer"] = { 5, 2, 14, 375 },
			["Duranabolol|nightslayer"] = { 5, 1, -7, 366 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 205 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 283 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 284 },
			["Willinek|nightslayer"] = { 5, 1, 36, 346 },
			["Floridachico|nightslayer"] = { 3, 2, 15, 152 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 447 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 10, 0, 52, 355 },
			["Quirkydomes|dreamscythe"] = { 10, 0, 52, 220 },
			["Spicyarmpits|dreamscythe"] = { 9, 1, 28, 356 },
			["Wzb|dreamscythe"] = { 10, 0, 0, 220 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 34, 16, 106, 40 },
			["Grazmelkan|dreamscythe"] = { 16, 15, -65, 138 },
			["Quirkydomes|dreamscythe"] = { 16, 15, -67, 138 },
			["Ryanin|dreamscythe"] = { 24, 1, 88, 178 },
			["Yodead|nightslayer"] = { 12, 3, 83, 278 },
			["Couchman|dreamscythe"] = { 8, 5, 67, 100 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 278 },
			["Oxwm|dreamscythe"] = { 9, 3, 12, 40 },
			["Tsoding|dreamscythe"] = { 9, 3, 54, 40 },
			["Ðade|nightslayer"] = { 5, 6, -27, 40 },
			["Thundersháft|nightslayer"] = { 5, 5, 4, 170 },
			["Kohhan|nightslayer"] = { 6, 3, 2, 337 },
			["Triyl|nightslayer"] = { 6, 3, 2, 343 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 381 },
			["Mopz|nightslayer"] = { 5, 2, 14, 375 },
			["Duranabolol|nightslayer"] = { 5, 1, -7, 366 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 205 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 283 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 284 },
			["Willinek|nightslayer"] = { 5, 1, 36, 346 },
			["Floridachico|nightslayer"] = { 3, 2, 15, 152 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 447 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 10, 0, 52, 355 },
			["Quirkydomes|dreamscythe"] = { 10, 0, 52, 220 },
			["Spicyarmpits|dreamscythe"] = { 9, 1, 28, 356 },
			["Wzb|dreamscythe"] = { 10, 0, 0, 220 },
		},
	},
}

