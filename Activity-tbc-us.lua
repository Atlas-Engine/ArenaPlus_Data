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
	built = 1796749114,
	builtText = "2026-12-08 11:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 16, 15, -65, 558 },
			["Quirkydomes|dreamscythe"] = { 16, 15, -67, 558 },
			["Gzlol|dreamscythe"] = { 22, 6, 156, 460 },
			["Ryanin|dreamscythe"] = { 14, 1, 60, 598 },
			["Couchman|dreamscythe"] = { 8, 5, 67, 520 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 698 },
			["Yodead|nightslayer"] = { 10, 3, 77, 698 },
			["Oxwm|dreamscythe"] = { 9, 3, 12, 460 },
			["Tsoding|dreamscythe"] = { 9, 3, 54, 460 },
			["Ðade|nightslayer"] = { 5, 6, -27, 460 },
			["Thundersháft|nightslayer"] = { 5, 5, 4, 590 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 625 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 703 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 704 },
			["Floridachico|nightslayer"] = { 3, 2, 15, 572 },
		},
		[3] = {
			["Wzb|dreamscythe"] = { 4, 0, 0, 640 },
			["Quirkydomes|dreamscythe"] = { 3, 0, 10, 640 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 34, 16, 106, 460 },
			["Grazmelkan|dreamscythe"] = { 16, 15, -65, 558 },
			["Quirkydomes|dreamscythe"] = { 16, 15, -67, 558 },
			["Ryanin|dreamscythe"] = { 24, 1, 88, 598 },
			["Yodead|nightslayer"] = { 12, 3, 83, 698 },
			["Couchman|dreamscythe"] = { 8, 5, 67, 520 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 698 },
			["Oxwm|dreamscythe"] = { 9, 3, 12, 460 },
			["Tsoding|dreamscythe"] = { 9, 3, 54, 460 },
			["Ðade|nightslayer"] = { 5, 6, -27, 460 },
			["Thundersháft|nightslayer"] = { 5, 5, 4, 590 },
			["Kohhan|nightslayer"] = { 6, 3, 2, 757 },
			["Triyl|nightslayer"] = { 6, 3, 2, 763 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 801 },
			["Mopz|nightslayer"] = { 5, 2, 14, 795 },
			["Duranabolol|nightslayer"] = { 5, 1, -7, 786 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 625 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 703 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 704 },
			["Willinek|nightslayer"] = { 5, 1, 36, 766 },
			["Floridachico|nightslayer"] = { 3, 2, 15, 572 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 867 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 10, 0, 52, 775 },
			["Quirkydomes|dreamscythe"] = { 10, 0, 52, 640 },
			["Spicyarmpits|dreamscythe"] = { 9, 1, 28, 776 },
			["Wzb|dreamscythe"] = { 10, 0, 0, 640 },
		},
	},
}

