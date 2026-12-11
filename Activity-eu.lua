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

ns.ACTIVITY_BY_REGION["eu"] = {
	built = 1796990425,
	builtText = "2026-12-11 07:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 7, 6, -35, 641 },
			["Yhwatch|shekzeer"] = { 7, 6, -18, 640 },
			["Gavno|shekzeer"] = { 8, 4, -7, 638 },
			["Betix|shekzeer"] = { 5, 4, 66, 689 },
			["Frannkytv|shekzeer"] = { 5, 4, 56, 667 },
			["ßonnießlue|shekzeer"] = { 4, 4, -25, 642 },
			["Savexx|shekzeer"] = { 0, 2, -24, 718 },
			["Dersdog|shekzeer"] = { 1, 0, 8, 587 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 16, 26, 58, 667 },
			["Betix|shekzeer"] = { 14, 18, 96, 689 },
			["Biggestegoeu|shekzeer"] = { 16, 11, -63, 641 },
			["Yhwatch|shekzeer"] = { 16, 11, -30, 640 },
			["ßonnießlue|shekzeer"] = { 16, 9, -9, 642 },
			["Momeny|norushen"] = { 7, 12, 38, 731 },
			["Zerback|norushen"] = { 7, 12, 23, 731 },
			["Brazqrx|shekzeer"] = { 8, 10, 4, 848 },
			["Savexx|shekzeer"] = { 8, 8, 0, 718 },
			["Gavno|shekzeer"] = { 11, 4, 4, 638 },
			["Angrycubanx|shekzeer"] = { 8, 3, 1, 868 },
			["Qwanya|shekzeer"] = { 8, 3, 14, 843 },
			["Derxibro|shekzeer"] = { 5, 5, 2, 835 },
			["Jakamaestro|shekzeer"] = { 5, 5, -37, 800 },
			["Karnex|shekzeer"] = { 5, 5, -4, 767 },
			["Sírpressheal|auberdine"] = { 5, 5, 12, 745 },
			["Froheostern|shekzeer"] = { 5, 3, 2, 977 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 976 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 883 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 915 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 915 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 1116 },
			["Icantrap|shekzeer"] = { 3, 1, 34, 799 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 878 },
			["Kream|shekzeer"] = { 3, 1, 35, 767 },
			["Seera|shekzeer"] = { 2, 2, 5, 988 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 1116 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 1017 },
			["Flárin|shekzeer"] = { 3, 0, 21, 1008 },
			["Hapless|everlook"] = { 2, 1, 11, 1055 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 61, 767 },
			["Luxzys|shekzeer"] = { 3, 0, 18, 767 },
			["Marlk|shekzeer"] = { 1, 2, -3, 1042 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 858 },
			["Ivonsa|garalon"] = { 0, 2, -25, 1055 },
			["Yezze|shekzeer"] = { 2, 0, 13, 1013 },
			["Bradorn|shekzeer"] = { 1, 0, 16, 1223 },
			["Cavernicola|garalon"] = { 1, 0, 11, 1226 },
			["Dersdog|shekzeer"] = { 1, 0, 8, 587 },
			["Filmar|shekzeer"] = { 0, 1, 0, 767 },
			["Sangore|auberdine"] = { 0, 1, -6, 1237 },
		},
	},
}

