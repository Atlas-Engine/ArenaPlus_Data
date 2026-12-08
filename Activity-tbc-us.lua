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
	built = 1796727514,
	builtText = "2026-12-08 05:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 12, 6, 46, 100 },
			["Couchman|dreamscythe"] = { 8, 5, 67, 160 },
			["Oxwm|dreamscythe"] = { 9, 3, 12, 100 },
			["Tsoding|dreamscythe"] = { 9, 3, 54, 100 },
			["Ðade|nightslayer"] = { 0, 1, 0, 100 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 16, 15, -65, 198 },
			["Quirkydomes|dreamscythe"] = { 16, 15, -67, 198 },
			["Gzlol|dreamscythe"] = { 22, 6, 156, 100 },
			["Ryanin|dreamscythe"] = { 14, 1, 60, 238 },
			["Couchman|dreamscythe"] = { 8, 5, 67, 160 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 338 },
			["Yodead|nightslayer"] = { 10, 3, 77, 338 },
			["Oxwm|dreamscythe"] = { 9, 3, 12, 100 },
			["Tsoding|dreamscythe"] = { 9, 3, 54, 100 },
			["Ðade|nightslayer"] = { 5, 6, -27, 100 },
			["Thundersháft|nightslayer"] = { 5, 5, 4, 230 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 265 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 343 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 344 },
			["Floridachico|nightslayer"] = { 3, 2, 15, 212 },
		},
		[3] = {
			["Wzb|dreamscythe"] = { 4, 0, 0, 280 },
			["Quirkydomes|dreamscythe"] = { 3, 0, 10, 280 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 34, 16, 106, 100 },
			["Grazmelkan|dreamscythe"] = { 16, 15, -65, 198 },
			["Quirkydomes|dreamscythe"] = { 16, 15, -67, 198 },
			["Ryanin|dreamscythe"] = { 22, 1, 79, 238 },
			["Yodead|nightslayer"] = { 12, 3, 83, 338 },
			["Couchman|dreamscythe"] = { 8, 5, 67, 160 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 338 },
			["Oxwm|dreamscythe"] = { 9, 3, 12, 100 },
			["Tsoding|dreamscythe"] = { 9, 3, 54, 100 },
			["Ðade|nightslayer"] = { 5, 6, -27, 100 },
			["Thundersháft|nightslayer"] = { 5, 5, 4, 230 },
			["Kohhan|nightslayer"] = { 6, 3, 2, 397 },
			["Triyl|nightslayer"] = { 6, 3, 2, 403 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 441 },
			["Mopz|nightslayer"] = { 5, 2, 14, 435 },
			["Duranabolol|nightslayer"] = { 5, 1, -7, 426 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 265 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 343 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 344 },
			["Willinek|nightslayer"] = { 5, 1, 36, 406 },
			["Floridachico|nightslayer"] = { 3, 2, 15, 212 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 507 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 10, 0, 52, 415 },
			["Quirkydomes|dreamscythe"] = { 10, 0, 52, 280 },
			["Spicyarmpits|dreamscythe"] = { 9, 1, 28, 416 },
			["Wzb|dreamscythe"] = { 10, 0, 0, 280 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 34, 16, 106, 100 },
			["Grazmelkan|dreamscythe"] = { 16, 15, -65, 198 },
			["Quirkydomes|dreamscythe"] = { 16, 15, -67, 198 },
			["Ryanin|dreamscythe"] = { 24, 1, 88, 238 },
			["Yodead|nightslayer"] = { 12, 3, 83, 338 },
			["Couchman|dreamscythe"] = { 8, 5, 67, 160 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 338 },
			["Oxwm|dreamscythe"] = { 9, 3, 12, 100 },
			["Tsoding|dreamscythe"] = { 9, 3, 54, 100 },
			["Ðade|nightslayer"] = { 5, 6, -27, 100 },
			["Thundersháft|nightslayer"] = { 5, 5, 4, 230 },
			["Kohhan|nightslayer"] = { 6, 3, 2, 397 },
			["Triyl|nightslayer"] = { 6, 3, 2, 403 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 441 },
			["Mopz|nightslayer"] = { 5, 2, 14, 435 },
			["Duranabolol|nightslayer"] = { 5, 1, -7, 426 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 265 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 343 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 344 },
			["Willinek|nightslayer"] = { 5, 1, 36, 406 },
			["Floridachico|nightslayer"] = { 3, 2, 15, 212 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 507 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 10, 0, 52, 415 },
			["Quirkydomes|dreamscythe"] = { 10, 0, 52, 280 },
			["Spicyarmpits|dreamscythe"] = { 9, 1, 28, 416 },
			["Wzb|dreamscythe"] = { 10, 0, 0, 280 },
		},
	},
}

