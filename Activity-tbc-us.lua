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
	built = 1796731114,
	builtText = "2026-12-08 06:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 12, 6, 46, 160 },
			["Oxwm|dreamscythe"] = { 9, 3, 12, 160 },
			["Tsoding|dreamscythe"] = { 9, 3, 54, 160 },
			["Ðade|nightslayer"] = { 0, 1, 0, 160 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 16, 15, -65, 258 },
			["Quirkydomes|dreamscythe"] = { 16, 15, -67, 258 },
			["Gzlol|dreamscythe"] = { 22, 6, 156, 160 },
			["Ryanin|dreamscythe"] = { 14, 1, 60, 298 },
			["Couchman|dreamscythe"] = { 8, 5, 67, 220 },
			["Oxwm|dreamscythe"] = { 9, 3, 12, 160 },
			["Tsoding|dreamscythe"] = { 9, 3, 54, 160 },
			["Ðade|nightslayer"] = { 5, 6, -27, 160 },
			["Thundersháft|nightslayer"] = { 5, 5, 4, 290 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 325 },
			["Floridachico|nightslayer"] = { 3, 2, 15, 272 },
		},
		[3] = {
			["Wzb|dreamscythe"] = { 4, 0, 0, 340 },
			["Quirkydomes|dreamscythe"] = { 3, 0, 10, 340 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 34, 16, 106, 160 },
			["Grazmelkan|dreamscythe"] = { 16, 15, -65, 258 },
			["Quirkydomes|dreamscythe"] = { 16, 15, -67, 258 },
			["Ryanin|dreamscythe"] = { 22, 1, 79, 298 },
			["Yodead|nightslayer"] = { 12, 3, 83, 398 },
			["Couchman|dreamscythe"] = { 8, 5, 67, 220 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 398 },
			["Oxwm|dreamscythe"] = { 9, 3, 12, 160 },
			["Tsoding|dreamscythe"] = { 9, 3, 54, 160 },
			["Ðade|nightslayer"] = { 5, 6, -27, 160 },
			["Thundersháft|nightslayer"] = { 5, 5, 4, 290 },
			["Kohhan|nightslayer"] = { 6, 3, 2, 457 },
			["Triyl|nightslayer"] = { 6, 3, 2, 463 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 501 },
			["Mopz|nightslayer"] = { 5, 2, 14, 495 },
			["Duranabolol|nightslayer"] = { 5, 1, -7, 486 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 325 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 403 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 404 },
			["Willinek|nightslayer"] = { 5, 1, 36, 466 },
			["Floridachico|nightslayer"] = { 3, 2, 15, 272 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 567 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 10, 0, 52, 475 },
			["Quirkydomes|dreamscythe"] = { 10, 0, 52, 340 },
			["Spicyarmpits|dreamscythe"] = { 9, 1, 28, 476 },
			["Wzb|dreamscythe"] = { 10, 0, 0, 340 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 34, 16, 106, 160 },
			["Grazmelkan|dreamscythe"] = { 16, 15, -65, 258 },
			["Quirkydomes|dreamscythe"] = { 16, 15, -67, 258 },
			["Ryanin|dreamscythe"] = { 24, 1, 88, 298 },
			["Yodead|nightslayer"] = { 12, 3, 83, 398 },
			["Couchman|dreamscythe"] = { 8, 5, 67, 220 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 398 },
			["Oxwm|dreamscythe"] = { 9, 3, 12, 160 },
			["Tsoding|dreamscythe"] = { 9, 3, 54, 160 },
			["Ðade|nightslayer"] = { 5, 6, -27, 160 },
			["Thundersháft|nightslayer"] = { 5, 5, 4, 290 },
			["Kohhan|nightslayer"] = { 6, 3, 2, 457 },
			["Triyl|nightslayer"] = { 6, 3, 2, 463 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 501 },
			["Mopz|nightslayer"] = { 5, 2, 14, 495 },
			["Duranabolol|nightslayer"] = { 5, 1, -7, 486 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 325 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 403 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 404 },
			["Willinek|nightslayer"] = { 5, 1, 36, 466 },
			["Floridachico|nightslayer"] = { 3, 2, 15, 272 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 567 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 10, 0, 52, 475 },
			["Quirkydomes|dreamscythe"] = { 10, 0, 52, 340 },
			["Spicyarmpits|dreamscythe"] = { 9, 1, 28, 476 },
			["Wzb|dreamscythe"] = { 10, 0, 0, 340 },
		},
	},
}

