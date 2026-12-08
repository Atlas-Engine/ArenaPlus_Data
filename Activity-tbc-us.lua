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
	built = 1796745515,
	builtText = "2026-12-08 10:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 16, 15, -65, 498 },
			["Quirkydomes|dreamscythe"] = { 16, 15, -67, 498 },
			["Gzlol|dreamscythe"] = { 22, 6, 156, 400 },
			["Ryanin|dreamscythe"] = { 14, 1, 60, 538 },
			["Couchman|dreamscythe"] = { 8, 5, 67, 460 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 638 },
			["Yodead|nightslayer"] = { 10, 3, 77, 638 },
			["Oxwm|dreamscythe"] = { 9, 3, 12, 400 },
			["Tsoding|dreamscythe"] = { 9, 3, 54, 400 },
			["Ðade|nightslayer"] = { 5, 6, -27, 400 },
			["Thundersháft|nightslayer"] = { 5, 5, 4, 530 },
			["Kohhan|nightslayer"] = { 5, 3, 0, 697 },
			["Triyl|nightslayer"] = { 5, 3, 0, 703 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 565 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 643 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 644 },
			["Willinek|nightslayer"] = { 5, 1, 36, 706 },
			["Floridachico|nightslayer"] = { 3, 2, 15, 512 },
		},
		[3] = {
			["Wzb|dreamscythe"] = { 4, 0, 0, 580 },
			["Avcbrutality|dreamscythe"] = { 3, 0, 10, 715 },
			["Quirkydomes|dreamscythe"] = { 3, 0, 10, 580 },
			["Spicyarmpits|dreamscythe"] = { 2, 1, 4, 716 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 34, 16, 106, 400 },
			["Grazmelkan|dreamscythe"] = { 16, 15, -65, 498 },
			["Quirkydomes|dreamscythe"] = { 16, 15, -67, 498 },
			["Ryanin|dreamscythe"] = { 24, 1, 88, 538 },
			["Yodead|nightslayer"] = { 12, 3, 83, 638 },
			["Couchman|dreamscythe"] = { 8, 5, 67, 460 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 638 },
			["Oxwm|dreamscythe"] = { 9, 3, 12, 400 },
			["Tsoding|dreamscythe"] = { 9, 3, 54, 400 },
			["Ðade|nightslayer"] = { 5, 6, -27, 400 },
			["Thundersháft|nightslayer"] = { 5, 5, 4, 530 },
			["Kohhan|nightslayer"] = { 6, 3, 2, 697 },
			["Triyl|nightslayer"] = { 6, 3, 2, 703 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 741 },
			["Mopz|nightslayer"] = { 5, 2, 14, 735 },
			["Duranabolol|nightslayer"] = { 5, 1, -7, 726 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 565 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 643 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 644 },
			["Willinek|nightslayer"] = { 5, 1, 36, 706 },
			["Floridachico|nightslayer"] = { 3, 2, 15, 512 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 807 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 10, 0, 52, 715 },
			["Quirkydomes|dreamscythe"] = { 10, 0, 52, 580 },
			["Spicyarmpits|dreamscythe"] = { 9, 1, 28, 716 },
			["Wzb|dreamscythe"] = { 10, 0, 0, 580 },
		},
	},
}

