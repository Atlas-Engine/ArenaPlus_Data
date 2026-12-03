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
	built = 1796324425,
	builtText = "2026-12-03 02:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Сенжермэн|flamegor"] = { 1, 6, -25, 25 },
			["Kakalocko|shekzeer"] = { 2, 2, 0, 7 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Сенжермэн|flamegor"] = { 1, 6, -25, 25 },
			["Kakalocko|shekzeer"] = { 2, 2, 0, 7 },
			["Ineo|shekzeer"] = { 0, 2, -14, 66 },
			["Madaurmada|shekzeer"] = { 0, 2, -17, 107 },
			["Qwanya|shekzeer"] = { 2, 0, 35, 175 },
			["Yezze|shekzeer"] = { 2, 0, 6, 72 },
		},
		[2] = {
			["Skorpiys|norushen"] = { 20, 1, 68, 65 },
			["Inhale|hoptallus"] = { 0, 20, 0, 64 },
			["Lazinka|norushen"] = { 14, 1, 52, 107 },
			["Screwella|firemaw"] = { 0, 15, 0, 107 },
			["Гаррош|flamegor"] = { 15, 0, 55, 107 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 66 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Сенжермэн|flamegor"] = { 1, 6, -25, 25 },
			["Kakalocko|shekzeer"] = { 2, 2, 0, 7 },
			["Angrycubanx|shekzeer"] = { 2, 0, 22, 197 },
			["Ineo|shekzeer"] = { 0, 2, -14, 66 },
			["Madaurmada|shekzeer"] = { 0, 2, -17, 107 },
			["Qwanya|shekzeer"] = { 2, 0, 35, 175 },
			["Yezze|shekzeer"] = { 2, 0, 6, 72 },
			["Yhwatch|shekzeer"] = { 0, 2, -31, 185 },
		},
		[2] = {
			["Skorpiys|norushen"] = { 20, 1, 68, 65 },
			["Inhale|hoptallus"] = { 0, 20, 0, 64 },
			["Lazinka|norushen"] = { 14, 1, 52, 107 },
			["Screwella|firemaw"] = { 0, 15, 0, 107 },
			["Гаррош|flamegor"] = { 15, 0, 55, 107 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 66 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Сенжермэн|flamegor"] = { 1, 6, -25, 25 },
			["Kakalocko|shekzeer"] = { 2, 2, 0, 7 },
			["Angrycubanx|shekzeer"] = { 2, 0, 22, 197 },
			["Ineo|shekzeer"] = { 0, 2, -14, 66 },
			["Madaurmada|shekzeer"] = { 0, 2, -17, 107 },
			["Qwanya|shekzeer"] = { 2, 0, 35, 175 },
			["Yezze|shekzeer"] = { 2, 0, 6, 72 },
			["Yhwatch|shekzeer"] = { 0, 2, -31, 185 },
		},
		[2] = {
			["Skorpiys|norushen"] = { 20, 1, 68, 65 },
			["Inhale|hoptallus"] = { 0, 20, 0, 64 },
			["Lazinka|norushen"] = { 14, 1, 52, 107 },
			["Screwella|firemaw"] = { 0, 15, 0, 107 },
			["Гаррош|flamegor"] = { 15, 0, 55, 107 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 66 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Прокнула|flamegor"] = { 1, 20, 22, 1187 },
			["Шаманнутая|flamegor"] = { 1, 20, 23, 1367 },
			["Brazqrx|shekzeer"] = { 8, 8, -43, 1278 },
			["Marlk|shekzeer"] = { 7, 7, -11, 1272 },
			["Grumpyolbaby|shekzeer"] = { 8, 2, 36, 1007 },
			["Huanita|shekzeer"] = { 5, 5, -12, 1367 },
			["Ithildrin|mirage-raceway"] = { 6, 4, -1, 1367 },
			["Tackiella|shekzeer"] = { 5, 5, -12, 1367 },
			["Abdiwallahi|shekzeer"] = { 4, 5, 6, 1187 },
			["Enjoybro|shekzeer"] = { 5, 3, 35, 1371 },
			["Froheostern|shekzeer"] = { 6, 2, 19, 1187 },
			["Heyblinkin|shekzeer"] = { 3, 5, 21, 1146 },
			["Kream|shekzeer"] = { 2, 6, 14, 1095 },
			["Sugarbear|shekzeer"] = { 6, 2, 93, 1187 },
			["Xpa|everlook"] = { 3, 5, -14, 1145 },
			["Markò|shekzeer"] = { 6, 1, 125, 1187 },
			["Ryuuman|shekzeer"] = { 2, 5, 10, 1007 },
			["Sofear|everlook"] = { 4, 3, -1, 1416 },
			["Сенжермэн|flamegor"] = { 1, 6, -25, 25 },
			["Bakomba|shekzeer"] = { 5, 1, 20, 1399 },
			["Flárín|shekzeer"] = { 5, 1, 29, 1398 },
			["Cuckmycoocon|shekzeer"] = { 2, 2, 15, 1386 },
			["Kakalocko|shekzeer"] = { 2, 2, 0, 7 },
			["Triplepizza|shekzeer"] = { 2, 2, 8, 1385 },
			["Zok|shekzeer"] = { 3, 1, 14, 1419 },
			["Commitment|shekzeer"] = { 0, 3, -10, 1196 },
			["Mwaniel|auberdine"] = { 0, 3, -12, 1323 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 22, 1288 },
			["Sumtinrother|shekzeer"] = { 2, 1, 22, 1287 },
			["Triplecheese|shekzeer"] = { 1, 2, 6, 1357 },
			["Wasabî|auberdine"] = { 0, 3, -12, 1323 },
			["Angrycubanx|shekzeer"] = { 2, 0, 22, 197 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 1007 },
			["Ineo|shekzeer"] = { 0, 2, -14, 66 },
			["Karnex|shekzeer"] = { 2, 0, 12, 1187 },
			["Madaurmada|shekzeer"] = { 0, 2, -17, 107 },
			["Qwanya|shekzeer"] = { 2, 0, 35, 175 },
			["Srtwhippa|everlook"] = { 2, 0, 16, 1319 },
			["ßlinkd|shekzeer"] = { 1, 1, -6, 1409 },
			["Tilirao|mirage-raceway"] = { 0, 2, -4, 1187 },
			["Vrct|shekzeer"] = { 2, 0, 5, 1278 },
			["Yezze|shekzeer"] = { 2, 0, 6, 72 },
			["Yhwatch|shekzeer"] = { 0, 2, -31, 185 },
			["Вполпинка|flamegor"] = { 0, 2, -24, 1187 },
		},
		[2] = {
			["Skorpiys|norushen"] = { 20, 1, 68, 65 },
			["Inhale|hoptallus"] = { 0, 20, 0, 64 },
			["Lazinka|norushen"] = { 14, 1, 52, 107 },
			["Screwella|firemaw"] = { 0, 15, 0, 107 },
			["Гаррош|flamegor"] = { 15, 0, 55, 107 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 66 },
		},
	},
}

