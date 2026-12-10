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
	built = 1796943624,
	builtText = "2026-12-10 06:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Derxibro|shekzeer"] = { 5, 5, 2, 55 },
			["Jakamaestro|shekzeer"] = { 5, 5, -37, 20 },
			["Icantrap|shekzeer"] = { 3, 1, 34, 19 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 7, 8, 9, 68 },
			["Derxibro|shekzeer"] = { 5, 5, 2, 55 },
			["Jakamaestro|shekzeer"] = { 5, 5, -37, 20 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 103 },
			["Angrycubanx|shekzeer"] = { 5, 2, 9, 88 },
			["Qwanya|shekzeer"] = { 5, 2, 18, 63 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 135 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 135 },
			["Icantrap|shekzeer"] = { 3, 1, 34, 19 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 98 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 78 },
			["Frannkytv|shekzeer"] = { 0, 2, -6, 167 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 8, 10, 4, 68 },
			["Angrycubanx|shekzeer"] = { 8, 3, 1, 88 },
			["Qwanya|shekzeer"] = { 8, 3, 14, 63 },
			["Derxibro|shekzeer"] = { 5, 5, 2, 55 },
			["Jakamaestro|shekzeer"] = { 5, 5, -37, 20 },
			["Frannkytv|shekzeer"] = { 1, 7, -23, 167 },
			["Froheostern|shekzeer"] = { 5, 3, 2, 197 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 196 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 103 },
			["Sírpressheal|auberdine"] = { 4, 3, 18, 216 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 135 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 135 },
			["Betix|shekzeer"] = { 1, 3, 1, 220 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 336 },
			["Icantrap|shekzeer"] = { 3, 1, 34, 19 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 98 },
			["Seera|shekzeer"] = { 2, 2, 5, 208 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 336 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 237 },
			["Flárin|shekzeer"] = { 3, 0, 21, 228 },
			["Hapless|everlook"] = { 2, 1, 11, 275 },
			["Marlk|shekzeer"] = { 1, 2, -3, 262 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 78 },
			["Ivonsa|garalon"] = { 0, 2, -25, 275 },
			["Yezze|shekzeer"] = { 2, 0, 13, 233 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 8, 10, 4, 68 },
			["Angrycubanx|shekzeer"] = { 8, 3, 1, 88 },
			["Qwanya|shekzeer"] = { 8, 3, 14, 63 },
			["Derxibro|shekzeer"] = { 5, 5, 2, 55 },
			["Jakamaestro|shekzeer"] = { 5, 5, -37, 20 },
			["Frannkytv|shekzeer"] = { 1, 7, -23, 167 },
			["Froheostern|shekzeer"] = { 5, 3, 2, 197 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 196 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 103 },
			["Sírpressheal|auberdine"] = { 4, 3, 18, 216 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 135 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 135 },
			["Betix|shekzeer"] = { 1, 3, 1, 220 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 336 },
			["Icantrap|shekzeer"] = { 3, 1, 34, 19 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 98 },
			["Seera|shekzeer"] = { 2, 2, 5, 208 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 336 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 237 },
			["Flárin|shekzeer"] = { 3, 0, 21, 228 },
			["Hapless|everlook"] = { 2, 1, 11, 275 },
			["Marlk|shekzeer"] = { 1, 2, -3, 262 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 78 },
			["Ivonsa|garalon"] = { 0, 2, -25, 275 },
			["Yezze|shekzeer"] = { 2, 0, 13, 233 },
			["Bradorn|shekzeer"] = { 1, 0, 16, 443 },
			["Cavernicola|garalon"] = { 1, 0, 11, 446 },
			["Sangore|auberdine"] = { 0, 1, -6, 457 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 20, 10, -55, 20 },
			["Frannkytv|shekzeer"] = { 4, 19, -41, 167 },
			["Savexx|shekzeer"] = { 10, 12, 12, 1247 },
			["Brazqrx|shekzeer"] = { 8, 10, 4, 68 },
			["ßonnießlue|shekzeer"] = { 12, 1, 43, 1338 },
			["Angrycubanx|shekzeer"] = { 8, 3, 1, 88 },
			["Qwanya|shekzeer"] = { 8, 3, 14, 63 },
			["Derxibro|shekzeer"] = { 5, 5, 2, 55 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 1384 },
			["Froheostern|shekzeer"] = { 5, 3, 2, 197 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 196 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 103 },
			["Sírpressheal|auberdine"] = { 4, 3, 18, 216 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 135 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 135 },
			["Betix|shekzeer"] = { 1, 3, 1, 220 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 336 },
			["Icantrap|shekzeer"] = { 3, 1, 34, 19 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 98 },
			["Seera|shekzeer"] = { 2, 2, 5, 208 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 336 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 237 },
			["Flárin|shekzeer"] = { 3, 0, 21, 228 },
			["Hapless|everlook"] = { 2, 1, 11, 275 },
			["Marlk|shekzeer"] = { 1, 2, -3, 262 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 78 },
			["Ivonsa|garalon"] = { 0, 2, -25, 275 },
			["Yezze|shekzeer"] = { 2, 0, 13, 233 },
			["Bradorn|shekzeer"] = { 1, 0, 16, 443 },
			["Cavernicola|garalon"] = { 1, 0, 11, 446 },
			["Ineo|shekzeer"] = { 0, 1, -2, 1427 },
			["Sangore|auberdine"] = { 0, 1, -6, 457 },
		},
	},
}

