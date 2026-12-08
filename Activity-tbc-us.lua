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
	built = 1796741915,
	builtText = "2026-12-08 09:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 12, 6, 46, 340 },
			["Oxwm|dreamscythe"] = { 9, 3, 12, 340 },
			["Tsoding|dreamscythe"] = { 9, 3, 54, 340 },
			["Ðade|nightslayer"] = { 0, 1, 0, 340 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 16, 15, -65, 438 },
			["Quirkydomes|dreamscythe"] = { 16, 15, -67, 438 },
			["Gzlol|dreamscythe"] = { 24, 6, 169, 340 },
			["Ryanin|dreamscythe"] = { 14, 1, 60, 478 },
			["Couchman|dreamscythe"] = { 8, 5, 67, 400 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 578 },
			["Yodead|nightslayer"] = { 10, 3, 77, 578 },
			["Oxwm|dreamscythe"] = { 9, 3, 12, 340 },
			["Tsoding|dreamscythe"] = { 9, 3, 54, 340 },
			["Ðade|nightslayer"] = { 5, 6, -27, 340 },
			["Thundersháft|nightslayer"] = { 5, 5, 4, 470 },
			["Kohhan|nightslayer"] = { 5, 3, 0, 637 },
			["Triyl|nightslayer"] = { 5, 3, 0, 643 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 681 },
			["Mopz|nightslayer"] = { 5, 2, 14, 675 },
			["Duranabolol|nightslayer"] = { 5, 1, -7, 666 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 505 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 583 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 584 },
			["Willinek|nightslayer"] = { 5, 1, 36, 646 },
			["Floridachico|nightslayer"] = { 3, 2, 15, 452 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 10, 0, 52, 655 },
			["Quirkydomes|dreamscythe"] = { 10, 0, 52, 520 },
			["Spicyarmpits|dreamscythe"] = { 9, 1, 28, 656 },
			["Wzb|dreamscythe"] = { 10, 0, 0, 520 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 34, 16, 106, 340 },
			["Grazmelkan|dreamscythe"] = { 16, 15, -65, 438 },
			["Quirkydomes|dreamscythe"] = { 16, 15, -67, 438 },
			["Ryanin|dreamscythe"] = { 24, 1, 88, 478 },
			["Yodead|nightslayer"] = { 12, 3, 83, 578 },
			["Couchman|dreamscythe"] = { 8, 5, 67, 400 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 578 },
			["Oxwm|dreamscythe"] = { 9, 3, 12, 340 },
			["Tsoding|dreamscythe"] = { 9, 3, 54, 340 },
			["Ðade|nightslayer"] = { 5, 6, -27, 340 },
			["Thundersháft|nightslayer"] = { 5, 5, 4, 470 },
			["Kohhan|nightslayer"] = { 6, 3, 2, 637 },
			["Triyl|nightslayer"] = { 6, 3, 2, 643 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 681 },
			["Mopz|nightslayer"] = { 5, 2, 14, 675 },
			["Duranabolol|nightslayer"] = { 5, 1, -7, 666 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 505 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 583 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 584 },
			["Willinek|nightslayer"] = { 5, 1, 36, 646 },
			["Floridachico|nightslayer"] = { 3, 2, 15, 452 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 747 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 10, 0, 52, 655 },
			["Quirkydomes|dreamscythe"] = { 10, 0, 52, 520 },
			["Spicyarmpits|dreamscythe"] = { 9, 1, 28, 656 },
			["Wzb|dreamscythe"] = { 10, 0, 0, 520 },
		},
	},
}

