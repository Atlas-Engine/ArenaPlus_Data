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
	built = 1796936422,
	builtText = "2026-12-10 04:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 15 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 15 },
			["Frannkytv|shekzeer"] = { 0, 2, -6, 47 },
			["Brazqrx|shekzeer"] = { 0, 1, -6, 47 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 1, 7, -23, 47 },
			["Froheostern|shekzeer"] = { 5, 3, 2, 77 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 76 },
			["Sírpressheal|auberdine"] = { 4, 3, 18, 96 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 15 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 15 },
			["Betix|shekzeer"] = { 1, 3, 1, 100 },
			["Brazqrx|shekzeer"] = { 1, 3, -11, 47 },
			["Seera|shekzeer"] = { 2, 2, 5, 88 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 116 },
			["Flárin|shekzeer"] = { 3, 0, 21, 108 },
			["Hapless|everlook"] = { 2, 1, 11, 155 },
			["Marlk|shekzeer"] = { 1, 2, -3, 142 },
			["Ivonsa|garalon"] = { 0, 2, -25, 155 },
			["Yezze|shekzeer"] = { 2, 0, 13, 113 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 1, 7, -23, 47 },
			["Froheostern|shekzeer"] = { 5, 3, 2, 77 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 76 },
			["Sírpressheal|auberdine"] = { 4, 3, 18, 96 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 15 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 15 },
			["Angrycubanx|shekzeer"] = { 3, 1, -8, 206 },
			["Betix|shekzeer"] = { 1, 3, 1, 100 },
			["Brazqrx|shekzeer"] = { 1, 3, -11, 47 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 216 },
			["Qwanya|shekzeer"] = { 3, 1, -4, 206 },
			["Seera|shekzeer"] = { 2, 2, 5, 88 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 216 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 116 },
			["Flárin|shekzeer"] = { 3, 0, 21, 108 },
			["Hapless|everlook"] = { 2, 1, 11, 155 },
			["Marlk|shekzeer"] = { 1, 2, -3, 142 },
			["Ivonsa|garalon"] = { 0, 2, -25, 155 },
			["Yezze|shekzeer"] = { 2, 0, 13, 113 },
			["Bradorn|shekzeer"] = { 1, 0, 16, 323 },
			["Cavernicola|garalon"] = { 1, 0, 11, 325 },
			["Sangore|auberdine"] = { 0, 1, -6, 337 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 1, 7, -23, 47 },
			["Froheostern|shekzeer"] = { 5, 3, 2, 77 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 76 },
			["Sírpressheal|auberdine"] = { 4, 3, 18, 96 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 15 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 15 },
			["Angrycubanx|shekzeer"] = { 3, 1, -8, 206 },
			["Betix|shekzeer"] = { 1, 3, 1, 100 },
			["Brazqrx|shekzeer"] = { 1, 3, -11, 47 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 216 },
			["Qwanya|shekzeer"] = { 3, 1, -4, 206 },
			["Seera|shekzeer"] = { 2, 2, 5, 88 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 216 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 116 },
			["Flárin|shekzeer"] = { 3, 0, 21, 108 },
			["Hapless|everlook"] = { 2, 1, 11, 155 },
			["Marlk|shekzeer"] = { 1, 2, -3, 142 },
			["Ivonsa|garalon"] = { 0, 2, -25, 155 },
			["Yezze|shekzeer"] = { 2, 0, 13, 113 },
			["Bradorn|shekzeer"] = { 1, 0, 16, 323 },
			["Cavernicola|garalon"] = { 1, 0, 11, 325 },
			["Sangore|auberdine"] = { 0, 1, -6, 337 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 4, 19, -41, 47 },
			["Savexx|shekzeer"] = { 10, 12, 12, 1127 },
			["Jakamaestro|shekzeer"] = { 15, 5, -18, 1209 },
			["ßonnießlue|shekzeer"] = { 15, 5, 17, 1218 },
			["Betix|shekzeer"] = { 4, 14, 4, 100 },
			["Hitofzaza|shekzeer"] = { 8, 5, 37, 1376 },
			["Ayvara|shekzeer"] = { 5, 6, -18, 1364 },
			["Mythrugun|shekzeer"] = { 5, 6, -18, 1364 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 1264 },
			["Froheostern|shekzeer"] = { 5, 3, 2, 77 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 76 },
			["Gitrdone|shekzeer"] = { 3, 4, 3, 1374 },
			["Rainbowrïder|shekzeer"] = { 3, 4, 9, 1374 },
			["Sírpressheal|auberdine"] = { 4, 3, 18, 96 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 15 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 15 },
			["Angrycubanx|shekzeer"] = { 3, 1, -8, 206 },
			["Brazqrx|shekzeer"] = { 1, 3, -11, 47 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 216 },
			["Qwanya|shekzeer"] = { 3, 1, -4, 206 },
			["Seera|shekzeer"] = { 2, 2, 5, 88 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 216 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 116 },
			["Flárin|shekzeer"] = { 3, 0, 21, 108 },
			["Hapless|everlook"] = { 2, 1, 11, 155 },
			["Marlk|shekzeer"] = { 1, 2, -3, 142 },
			["Ivonsa|garalon"] = { 0, 2, -25, 155 },
			["Yezze|shekzeer"] = { 2, 0, 13, 113 },
			["Bradorn|shekzeer"] = { 1, 0, 16, 323 },
			["Cavernicola|garalon"] = { 1, 0, 11, 325 },
			["Cavitaas|ook-ook"] = { 1, 0, 4, 1434 },
			["Commitment|shekzeer"] = { 0, 1, -5, 1380 },
			["Ineo|shekzeer"] = { 0, 1, -2, 1307 },
			["Psyçhosoçial|shekzeer"] = { 0, 1, -6, 1387 },
			["Sangore|auberdine"] = { 0, 1, -6, 337 },
			["Sixtyzen|everlook"] = { 1, 0, 5, 1434 },
		},
	},
}

