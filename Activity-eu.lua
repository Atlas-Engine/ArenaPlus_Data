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
	built = 1796997643,
	builtText = "2026-12-11 09:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[2] = {
			["Doublecheese|shekzeer"] = { 2, 2, 48, 34 },
			["Frannkytv|shekzeer"] = { 2, 2, 43, 6 },
			["Цианидвектор|flamegor"] = { 2, 2, 33, 35 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[2] = {
			["Doublecheese|shekzeer"] = { 2, 2, 48, 34 },
			["Frannkytv|shekzeer"] = { 2, 2, 43, 6 },
			["Цианидвектор|flamegor"] = { 2, 2, 33, 35 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[2] = {
			["Doublecheese|shekzeer"] = { 2, 2, 48, 34 },
			["Frannkytv|shekzeer"] = { 2, 2, 43, 6 },
			["Цианидвектор|flamegor"] = { 2, 2, 33, 35 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dersdog|shekzeer"] = { 1, 0, 8, 708 },
		},
		[2] = {
			["Doublecheese|shekzeer"] = { 2, 2, 48, 34 },
			["Frannkytv|shekzeer"] = { 2, 2, 43, 6 },
			["Цианидвектор|flamegor"] = { 2, 2, 33, 35 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 16, 26, 58, 788 },
			["Betix|shekzeer"] = { 14, 18, 96, 810 },
			["Biggestegoeu|shekzeer"] = { 16, 11, -63, 761 },
			["Yhwatch|shekzeer"] = { 16, 11, -30, 760 },
			["ßonnießlue|shekzeer"] = { 16, 9, -9, 763 },
			["Momeny|norushen"] = { 7, 12, 38, 852 },
			["Zerback|norushen"] = { 7, 12, 23, 852 },
			["Brazqrx|shekzeer"] = { 8, 10, 4, 968 },
			["Savexx|shekzeer"] = { 8, 8, 0, 838 },
			["Gavno|shekzeer"] = { 11, 4, 4, 758 },
			["Angrycubanx|shekzeer"] = { 8, 3, 1, 988 },
			["Qwanya|shekzeer"] = { 8, 3, 14, 964 },
			["Derxibro|shekzeer"] = { 5, 5, 2, 956 },
			["Jakamaestro|shekzeer"] = { 5, 5, -37, 920 },
			["Karnex|shekzeer"] = { 5, 5, -4, 888 },
			["Sírpressheal|auberdine"] = { 5, 5, 12, 865 },
			["Froheostern|shekzeer"] = { 5, 3, 2, 1097 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 1096 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 1004 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 1036 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 1035 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 1236 },
			["Icantrap|shekzeer"] = { 3, 1, 34, 920 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 999 },
			["Kream|shekzeer"] = { 3, 1, 35, 888 },
			["Seera|shekzeer"] = { 2, 2, 5, 1109 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 1236 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 1137 },
			["Flárin|shekzeer"] = { 3, 0, 21, 1128 },
			["Hapless|everlook"] = { 2, 1, 11, 1176 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 61, 888 },
			["Luxzys|shekzeer"] = { 3, 0, 18, 888 },
			["Marlk|shekzeer"] = { 1, 2, -3, 1162 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 978 },
			["Ivonsa|garalon"] = { 0, 2, -25, 1176 },
			["Yezze|shekzeer"] = { 2, 0, 13, 1134 },
			["Bradorn|shekzeer"] = { 1, 0, 16, 1343 },
			["Cavernicola|garalon"] = { 1, 0, 11, 1346 },
			["Dersdog|shekzeer"] = { 1, 0, 8, 708 },
			["Filmar|shekzeer"] = { 0, 1, 0, 888 },
			["Sangore|auberdine"] = { 0, 1, -6, 1358 },
		},
		[2] = {
			["Doublecheese|shekzeer"] = { 2, 2, 48, 34 },
			["Frannkytv|shekzeer"] = { 2, 2, 43, 6 },
			["Цианидвектор|flamegor"] = { 2, 2, 33, 35 },
		},
	},
}

