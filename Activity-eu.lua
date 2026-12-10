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
	built = 1796925628,
	builtText = "2026-12-10 01:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 3, 1, -8, 26 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 36 },
			["Qwanya|shekzeer"] = { 3, 1, -4, 26 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 36 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 3, 1, -8, 26 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 36 },
			["Qwanya|shekzeer"] = { 3, 1, -4, 26 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 36 },
			["Bradorn|shekzeer"] = { 1, 0, 16, 143 },
			["Cavernicola|garalon"] = { 1, 0, 11, 146 },
			["Sangore|auberdine"] = { 0, 1, -6, 157 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 3, 1, -8, 26 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 36 },
			["Qwanya|shekzeer"] = { 3, 1, -4, 26 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 36 },
			["Bradorn|shekzeer"] = { 1, 0, 16, 143 },
			["Cavernicola|garalon"] = { 1, 0, 11, 146 },
			["Sangore|auberdine"] = { 0, 1, -6, 157 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 3, 1, -8, 26 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 36 },
			["Qwanya|shekzeer"] = { 3, 1, -4, 26 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 36 },
			["Bradorn|shekzeer"] = { 1, 0, 16, 143 },
			["Cavernicola|garalon"] = { 1, 0, 11, 146 },
			["Sangore|auberdine"] = { 0, 1, -6, 157 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 7, 20, -7, 1127 },
			["Jakamaestro|shekzeer"] = { 17, 7, -32, 1029 },
			["ßonnießlue|shekzeer"] = { 17, 7, 12, 1038 },
			["Savexx|shekzeer"] = { 10, 12, 12, 947 },
			["Betix|shekzeer"] = { 3, 11, 3, 1142 },
			["Hitofzaza|shekzeer"] = { 8, 5, 37, 1196 },
			["Ayvara|shekzeer"] = { 5, 6, -18, 1184 },
			["Bakomba|shekzeer"] = { 10, 1, 56, 1279 },
			["Flárin|shekzeer"] = { 10, 1, 51, 1278 },
			["Mythrugun|shekzeer"] = { 5, 6, -18, 1184 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 1085 },
			["Gitrdone|shekzeer"] = { 3, 4, 3, 1194 },
			["Lilfeather|shekzeer"] = { 6, 1, 78, 1263 },
			["Marlkx|shekzeer"] = { 3, 4, 16, 1336 },
			["Rainbowrïder|shekzeer"] = { 3, 4, 9, 1194 },
			["Srtdrippa|everlook"] = { 3, 4, 17, 1336 },
			["Angrycubanx|shekzeer"] = { 3, 3, -25, 26 },
			["Rodnichek|shekzeer"] = { 3, 3, 7, 1353 },
			["Cõmbustz|shekzeer"] = { 2, 3, -9, 1272 },
			["Rainbowrider|shekzeer"] = { 2, 3, -10, 1272 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 36 },
			["Qwanya|shekzeer"] = { 3, 1, -4, 26 },
			["Rofmagex|mirage-raceway"] = { 1, 3, -22, 1307 },
			["Sugarbear|shekzeer"] = { 2, 2, 28, 1307 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 36 },
			["Tastemydmg|shekzeer"] = { 0, 3, -30, 1402 },
			["Tyralíon|shekzeer"] = { 0, 3, -30, 1400 },
			["Froheostern|shekzeer"] = { 2, 0, 10, 1427 },
			["Ineo|shekzeer"] = { 0, 2, -5, 1127 },
			["Srtx|shekzeer"] = { 1, 1, 0, 1396 },
			["Zok|shekzeer"] = { 1, 1, -8, 1396 },
			["Batix|shekzeer"] = { 0, 1, -6, 1268 },
			["Bradorn|shekzeer"] = { 1, 0, 16, 143 },
			["Cavernicola|garalon"] = { 1, 0, 11, 146 },
			["Cavitaas|ook-ook"] = { 1, 0, 4, 1254 },
			["Cavitas|everlook"] = { 1, 0, 12, 1276 },
			["Commitment|shekzeer"] = { 0, 1, -5, 1200 },
			["Psyçhosoçial|shekzeer"] = { 0, 1, -6, 1208 },
			["Sangore|auberdine"] = { 0, 1, -6, 157 },
			["Sixtyzen|everlook"] = { 1, 0, 5, 1254 },
			["Xuen|everlook"] = { 1, 0, 12, 1276 },
		},
	},
}

