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
	built = 1796756314,
	builtText = "2026-12-08 01:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 12, 6, 46, 580 },
			["Couchman|dreamscythe"] = { 8, 5, 67, 640 },
			["Grazmelkan|dreamscythe"] = { 6, 7, -32, 678 },
			["Quirkydomes|dreamscythe"] = { 6, 7, -33, 678 },
			["Oxwm|dreamscythe"] = { 9, 3, 12, 580 },
			["Tsoding|dreamscythe"] = { 9, 3, 54, 580 },
			["Thundersháft|nightslayer"] = { 3, 4, -9, 710 },
			["Ðade|nightslayer"] = { 3, 3, 2, 580 },
			["Ryanin|dreamscythe"] = { 4, 1, 6, 718 },
			["Floridachico|nightslayer"] = { 2, 1, 11, 692 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 34, 16, 106, 580 },
			["Grazmelkan|dreamscythe"] = { 16, 15, -65, 678 },
			["Quirkydomes|dreamscythe"] = { 16, 15, -67, 678 },
			["Ryanin|dreamscythe"] = { 24, 1, 88, 718 },
			["Yodead|nightslayer"] = { 12, 3, 83, 818 },
			["Couchman|dreamscythe"] = { 8, 5, 67, 640 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 818 },
			["Oxwm|dreamscythe"] = { 9, 3, 12, 580 },
			["Tsoding|dreamscythe"] = { 9, 3, 54, 580 },
			["Ðade|nightslayer"] = { 5, 6, -27, 580 },
			["Thundersháft|nightslayer"] = { 5, 5, 4, 710 },
			["Kohhan|nightslayer"] = { 6, 3, 2, 877 },
			["Triyl|nightslayer"] = { 6, 3, 2, 883 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 921 },
			["Mopz|nightslayer"] = { 5, 2, 14, 915 },
			["Duranabolol|nightslayer"] = { 5, 1, -7, 906 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 745 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 823 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 824 },
			["Willinek|nightslayer"] = { 5, 1, 36, 886 },
			["Floridachico|nightslayer"] = { 3, 2, 15, 692 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 987 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 10, 0, 52, 895 },
			["Quirkydomes|dreamscythe"] = { 10, 0, 52, 760 },
			["Spicyarmpits|dreamscythe"] = { 9, 1, 28, 896 },
			["Wzb|dreamscythe"] = { 10, 0, 0, 760 },
		},
	},
}

