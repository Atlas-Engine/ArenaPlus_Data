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
	built = 1796738316,
	builtText = "2026-12-08 08:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 12, 6, 46, 280 },
			["Couchman|dreamscythe"] = { 8, 5, 67, 340 },
			["Oxwm|dreamscythe"] = { 9, 3, 12, 280 },
			["Tsoding|dreamscythe"] = { 9, 3, 54, 280 },
			["Ðade|nightslayer"] = { 0, 1, 0, 280 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 16, 15, -65, 378 },
			["Quirkydomes|dreamscythe"] = { 16, 15, -67, 378 },
			["Gzlol|dreamscythe"] = { 24, 6, 169, 280 },
			["Ryanin|dreamscythe"] = { 14, 1, 60, 418 },
			["Yodead|nightslayer"] = { 12, 3, 83, 518 },
			["Couchman|dreamscythe"] = { 8, 5, 67, 340 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 518 },
			["Oxwm|dreamscythe"] = { 9, 3, 12, 280 },
			["Tsoding|dreamscythe"] = { 9, 3, 54, 280 },
			["Ðade|nightslayer"] = { 5, 6, -27, 280 },
			["Thundersháft|nightslayer"] = { 5, 5, 4, 410 },
			["Kohhan|nightslayer"] = { 6, 3, 2, 577 },
			["Triyl|nightslayer"] = { 5, 3, 0, 583 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 621 },
			["Mopz|nightslayer"] = { 5, 2, 14, 615 },
			["Duranabolol|nightslayer"] = { 5, 1, -7, 606 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 445 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 523 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 524 },
			["Willinek|nightslayer"] = { 5, 1, 36, 586 },
			["Floridachico|nightslayer"] = { 3, 2, 15, 392 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 687 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 10, 0, 52, 595 },
			["Quirkydomes|dreamscythe"] = { 10, 0, 52, 460 },
			["Spicyarmpits|dreamscythe"] = { 9, 1, 28, 596 },
			["Wzb|dreamscythe"] = { 10, 0, 0, 460 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 34, 16, 106, 280 },
			["Grazmelkan|dreamscythe"] = { 16, 15, -65, 378 },
			["Quirkydomes|dreamscythe"] = { 16, 15, -67, 378 },
			["Ryanin|dreamscythe"] = { 24, 1, 88, 418 },
			["Yodead|nightslayer"] = { 12, 3, 83, 518 },
			["Couchman|dreamscythe"] = { 8, 5, 67, 340 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 518 },
			["Oxwm|dreamscythe"] = { 9, 3, 12, 280 },
			["Tsoding|dreamscythe"] = { 9, 3, 54, 280 },
			["Ðade|nightslayer"] = { 5, 6, -27, 280 },
			["Thundersháft|nightslayer"] = { 5, 5, 4, 410 },
			["Kohhan|nightslayer"] = { 6, 3, 2, 577 },
			["Triyl|nightslayer"] = { 6, 3, 2, 583 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 621 },
			["Mopz|nightslayer"] = { 5, 2, 14, 615 },
			["Duranabolol|nightslayer"] = { 5, 1, -7, 606 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 445 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 523 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 524 },
			["Willinek|nightslayer"] = { 5, 1, 36, 586 },
			["Floridachico|nightslayer"] = { 3, 2, 15, 392 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 687 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 10, 0, 52, 595 },
			["Quirkydomes|dreamscythe"] = { 10, 0, 52, 460 },
			["Spicyarmpits|dreamscythe"] = { 9, 1, 28, 596 },
			["Wzb|dreamscythe"] = { 10, 0, 0, 460 },
		},
	},
}

