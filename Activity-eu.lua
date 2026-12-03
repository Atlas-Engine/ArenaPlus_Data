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
	built = 1796328024,
	builtText = "2026-12-03 03:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Шаманнутая|flamegor"] = { 8, 8, 100, 32 },
			["Sofear|everlook"] = { 5, 3, -6, 24 },
			["Dkv|garalon"] = { 1, 6, -10, 18 },
			["Cuckmycoocon|shekzeer"] = { 0, 5, -20, 8 },
			["Triplepizza|shekzeer"] = { 0, 5, -24, 9 },
		},
		[2] = {
			["ßenimãru|shekzeer"] = { 1, 0, 96, 51 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Шаманнутая|flamegor"] = { 8, 8, 100, 32 },
			["Sofear|everlook"] = { 5, 3, -6, 24 },
			["Dkv|garalon"] = { 1, 6, -10, 18 },
			["Сенжермэн|flamegor"] = { 1, 6, -25, 85 },
			["Cuckmycoocon|shekzeer"] = { 0, 5, -20, 8 },
			["Triplepizza|shekzeer"] = { 0, 5, -24, 9 },
			["Kakalocko|shekzeer"] = { 2, 2, 0, 67 },
			["Ineo|shekzeer"] = { 0, 2, -14, 126 },
			["Madaurmada|shekzeer"] = { 0, 2, -17, 167 },
			["Yezze|shekzeer"] = { 2, 0, 6, 132 },
		},
		[2] = {
			["Skorpiys|norushen"] = { 20, 1, 68, 125 },
			["Inhale|hoptallus"] = { 0, 20, 0, 124 },
			["Lazinka|norushen"] = { 14, 1, 52, 167 },
			["Screwella|firemaw"] = { 0, 15, 0, 167 },
			["Гаррош|flamegor"] = { 15, 0, 55, 167 },
			["ßenimãru|shekzeer"] = { 1, 0, 96, 51 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 126 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Шаманнутая|flamegor"] = { 8, 8, 100, 32 },
			["Sofear|everlook"] = { 5, 3, -6, 24 },
			["Dkv|garalon"] = { 1, 6, -10, 18 },
			["Сенжермэн|flamegor"] = { 1, 6, -25, 85 },
			["Cuckmycoocon|shekzeer"] = { 0, 5, -20, 8 },
			["Triplepizza|shekzeer"] = { 0, 5, -24, 9 },
			["Kakalocko|shekzeer"] = { 2, 2, 0, 67 },
			["Angrycubanx|shekzeer"] = { 2, 0, 22, 257 },
			["Ineo|shekzeer"] = { 0, 2, -14, 126 },
			["Madaurmada|shekzeer"] = { 0, 2, -17, 167 },
			["Qwanya|shekzeer"] = { 2, 0, 35, 235 },
			["Yezze|shekzeer"] = { 2, 0, 6, 132 },
			["Yhwatch|shekzeer"] = { 0, 2, -31, 245 },
		},
		[2] = {
			["Skorpiys|norushen"] = { 20, 1, 68, 125 },
			["Inhale|hoptallus"] = { 0, 20, 0, 124 },
			["Lazinka|norushen"] = { 14, 1, 52, 167 },
			["Screwella|firemaw"] = { 0, 15, 0, 167 },
			["Гаррош|flamegor"] = { 15, 0, 55, 167 },
			["ßenimãru|shekzeer"] = { 1, 0, 96, 51 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 126 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Шаманнутая|flamegor"] = { 8, 8, 100, 32 },
			["Sofear|everlook"] = { 5, 3, -6, 24 },
			["Dkv|garalon"] = { 1, 6, -10, 18 },
			["Сенжермэн|flamegor"] = { 1, 6, -25, 85 },
			["Cuckmycoocon|shekzeer"] = { 0, 5, -20, 8 },
			["Triplepizza|shekzeer"] = { 0, 5, -24, 9 },
			["Kakalocko|shekzeer"] = { 2, 2, 0, 67 },
			["Angrycubanx|shekzeer"] = { 2, 0, 22, 257 },
			["Ineo|shekzeer"] = { 0, 2, -14, 126 },
			["Madaurmada|shekzeer"] = { 0, 2, -17, 167 },
			["Qwanya|shekzeer"] = { 2, 0, 35, 235 },
			["Yezze|shekzeer"] = { 2, 0, 6, 132 },
			["Yhwatch|shekzeer"] = { 0, 2, -31, 245 },
		},
		[2] = {
			["Skorpiys|norushen"] = { 20, 1, 68, 125 },
			["Inhale|hoptallus"] = { 0, 20, 0, 124 },
			["Lazinka|norushen"] = { 14, 1, 52, 167 },
			["Screwella|firemaw"] = { 0, 15, 0, 167 },
			["Гаррош|flamegor"] = { 15, 0, 55, 167 },
			["ßenimãru|shekzeer"] = { 1, 0, 96, 51 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 126 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Шаманнутая|flamegor"] = { 9, 28, 123, 32 },
			["Прокнула|flamegor"] = { 1, 20, 22, 1247 },
			["Brazqrx|shekzeer"] = { 7, 7, -36, 1338 },
			["Marlk|shekzeer"] = { 7, 7, -11, 1332 },
			["Grumpyolbaby|shekzeer"] = { 8, 2, 36, 1067 },
			["Huanita|shekzeer"] = { 5, 5, -12, 1427 },
			["Ithildrin|mirage-raceway"] = { 6, 4, -1, 1427 },
			["Tackiella|shekzeer"] = { 5, 5, -12, 1427 },
			["Abdiwallahi|shekzeer"] = { 4, 5, 6, 1247 },
			["Froheostern|shekzeer"] = { 6, 2, 19, 1247 },
			["Heyblinkin|shekzeer"] = { 3, 5, 21, 1206 },
			["Kream|shekzeer"] = { 2, 6, 14, 1155 },
			["Sofear|everlook"] = { 5, 3, -6, 24 },
			["Sugarbear|shekzeer"] = { 6, 2, 93, 1247 },
			["Xpa|everlook"] = { 3, 5, -14, 1205 },
			["Dkv|garalon"] = { 1, 6, -10, 18 },
			["Markò|shekzeer"] = { 6, 1, 125, 1247 },
			["Ryuuman|shekzeer"] = { 2, 5, 10, 1067 },
			["Сенжермэн|flamegor"] = { 1, 6, -25, 85 },
			["Cuckmycoocon|shekzeer"] = { 0, 5, -20, 8 },
			["Triplepizza|shekzeer"] = { 0, 5, -24, 9 },
			["Kakalocko|shekzeer"] = { 2, 2, 0, 67 },
			["Commitment|shekzeer"] = { 0, 3, -10, 1256 },
			["Mwaniel|auberdine"] = { 0, 3, -12, 1383 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 22, 1348 },
			["Sumtinrother|shekzeer"] = { 2, 1, 22, 1347 },
			["Triplecheese|shekzeer"] = { 1, 2, 6, 1417 },
			["Wasabî|auberdine"] = { 0, 3, -12, 1383 },
			["Angrycubanx|shekzeer"] = { 2, 0, 22, 257 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 1067 },
			["Ineo|shekzeer"] = { 0, 2, -14, 126 },
			["Karnex|shekzeer"] = { 2, 0, 12, 1247 },
			["Madaurmada|shekzeer"] = { 0, 2, -17, 167 },
			["Qwanya|shekzeer"] = { 2, 0, 35, 235 },
			["Srtwhippa|everlook"] = { 2, 0, 16, 1379 },
			["Tilirao|mirage-raceway"] = { 0, 2, -4, 1247 },
			["Vrct|shekzeer"] = { 2, 0, 5, 1338 },
			["Yezze|shekzeer"] = { 2, 0, 6, 132 },
			["Yhwatch|shekzeer"] = { 0, 2, -31, 245 },
			["Вполпинка|flamegor"] = { 0, 2, -24, 1247 },
			["Enjoybro|shekzeer"] = { 1, 0, 16, 1431 },
		},
		[2] = {
			["Skorpiys|norushen"] = { 20, 1, 68, 125 },
			["Inhale|hoptallus"] = { 0, 20, 0, 124 },
			["Lazinka|norushen"] = { 14, 1, 52, 167 },
			["Screwella|firemaw"] = { 0, 15, 0, 167 },
			["Гаррош|flamegor"] = { 15, 0, 55, 167 },
			["ßenimãru|shekzeer"] = { 1, 0, 96, 51 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 126 },
		},
	},
}

