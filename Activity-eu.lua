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
	built = 1796320823,
	builtText = "2026-12-03 01:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ineo|shekzeer"] = { 0, 2, -14, 6 },
			["Madaurmada|shekzeer"] = { 0, 2, -17, 47 },
			["Yezze|shekzeer"] = { 2, 0, 6, 12 },
		},
		[2] = {
			["Skorpiys|norushen"] = { 20, 1, 68, 5 },
			["Inhale|hoptallus"] = { 0, 20, 0, 4 },
			["Lazinka|norushen"] = { 14, 1, 52, 47 },
			["Screwella|firemaw"] = { 0, 15, 0, 47 },
			["Гаррош|flamegor"] = { 15, 0, 55, 47 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 2, 0, 22, 137 },
			["Ineo|shekzeer"] = { 0, 2, -14, 6 },
			["Madaurmada|shekzeer"] = { 0, 2, -17, 47 },
			["Qwanya|shekzeer"] = { 2, 0, 35, 115 },
			["Yezze|shekzeer"] = { 2, 0, 6, 12 },
			["Yhwatch|shekzeer"] = { 0, 2, -31, 125 },
		},
		[2] = {
			["Skorpiys|norushen"] = { 20, 1, 68, 5 },
			["Inhale|hoptallus"] = { 0, 20, 0, 4 },
			["Lazinka|norushen"] = { 14, 1, 52, 47 },
			["Screwella|firemaw"] = { 0, 15, 0, 47 },
			["Гаррош|flamegor"] = { 15, 0, 55, 47 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 2, 0, 22, 137 },
			["Ineo|shekzeer"] = { 0, 2, -14, 6 },
			["Madaurmada|shekzeer"] = { 0, 2, -17, 47 },
			["Qwanya|shekzeer"] = { 2, 0, 35, 115 },
			["Yezze|shekzeer"] = { 2, 0, 6, 12 },
			["Yhwatch|shekzeer"] = { 0, 2, -31, 125 },
		},
		[2] = {
			["Skorpiys|norushen"] = { 20, 1, 68, 5 },
			["Inhale|hoptallus"] = { 0, 20, 0, 4 },
			["Lazinka|norushen"] = { 14, 1, 52, 47 },
			["Screwella|firemaw"] = { 0, 15, 0, 47 },
			["Гаррош|flamegor"] = { 15, 0, 55, 47 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 2, 0, 22, 137 },
			["Ineo|shekzeer"] = { 0, 2, -14, 6 },
			["Madaurmada|shekzeer"] = { 0, 2, -17, 47 },
			["Qwanya|shekzeer"] = { 2, 0, 35, 115 },
			["Yezze|shekzeer"] = { 2, 0, 6, 12 },
			["Yhwatch|shekzeer"] = { 0, 2, -31, 125 },
		},
		[2] = {
			["Skorpiys|norushen"] = { 20, 1, 68, 5 },
			["Inhale|hoptallus"] = { 0, 20, 0, 4 },
			["Lazinka|norushen"] = { 14, 1, 52, 47 },
			["Screwella|firemaw"] = { 0, 15, 0, 47 },
			["Гаррош|flamegor"] = { 15, 0, 55, 47 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Прокнула|flamegor"] = { 1, 20, 22, 1127 },
			["Шаманнутая|flamegor"] = { 1, 20, 23, 1307 },
			["Brazqrx|shekzeer"] = { 8, 8, -43, 1218 },
			["Marlk|shekzeer"] = { 7, 7, -11, 1212 },
			["Grumpyolbaby|shekzeer"] = { 8, 2, 36, 947 },
			["Huanita|shekzeer"] = { 5, 5, -12, 1307 },
			["Ithildrin|mirage-raceway"] = { 6, 4, -1, 1307 },
			["Tackiella|shekzeer"] = { 5, 5, -12, 1307 },
			["Abdiwallahi|shekzeer"] = { 4, 5, 6, 1127 },
			["Enjoybro|shekzeer"] = { 5, 3, 35, 1310 },
			["Froheostern|shekzeer"] = { 6, 2, 19, 1127 },
			["Heyblinkin|shekzeer"] = { 3, 5, 21, 1086 },
			["Kream|shekzeer"] = { 2, 6, 14, 1035 },
			["Rodnichek|shekzeer"] = { 6, 2, 50, 1407 },
			["Sugarbear|shekzeer"] = { 6, 2, 93, 1127 },
			["Xpa|everlook"] = { 3, 5, -14, 1085 },
			["Markò|shekzeer"] = { 6, 1, 125, 1127 },
			["Ryuuman|shekzeer"] = { 2, 5, 10, 947 },
			["Sofear|everlook"] = { 4, 3, -1, 1356 },
			["Bakomba|shekzeer"] = { 5, 1, 20, 1339 },
			["Flárín|shekzeer"] = { 5, 1, 29, 1338 },
			["Cuckmycoocon|shekzeer"] = { 2, 2, 15, 1326 },
			["Triplepizza|shekzeer"] = { 2, 2, 8, 1325 },
			["Zok|shekzeer"] = { 3, 1, 14, 1359 },
			["Commitment|shekzeer"] = { 0, 3, -10, 1136 },
			["Mwaniel|auberdine"] = { 0, 3, -12, 1263 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 22, 1228 },
			["Sumtinrother|shekzeer"] = { 2, 1, 22, 1227 },
			["Triplecheese|shekzeer"] = { 1, 2, 6, 1297 },
			["Wasabî|auberdine"] = { 0, 3, -12, 1263 },
			["Angrycubanx|shekzeer"] = { 2, 0, 22, 137 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 947 },
			["Ineo|shekzeer"] = { 0, 2, -14, 6 },
			["Karnex|shekzeer"] = { 2, 0, 12, 1127 },
			["Madaurmada|shekzeer"] = { 0, 2, -17, 47 },
			["Qwanya|shekzeer"] = { 2, 0, 35, 115 },
			["Srtwhippa|everlook"] = { 2, 0, 16, 1259 },
			["ßlinkd|shekzeer"] = { 1, 1, -6, 1349 },
			["Tilirao|mirage-raceway"] = { 0, 2, -4, 1127 },
			["Vrct|shekzeer"] = { 2, 0, 5, 1218 },
			["Yezze|shekzeer"] = { 2, 0, 6, 12 },
			["Yhwatch|shekzeer"] = { 0, 2, -31, 125 },
			["Вполпинка|flamegor"] = { 0, 2, -24, 1127 },
		},
		[2] = {
			["Skorpiys|norushen"] = { 20, 1, 68, 5 },
			["Inhale|hoptallus"] = { 0, 20, 0, 4 },
			["Lazinka|norushen"] = { 14, 1, 52, 47 },
			["Screwella|firemaw"] = { 0, 15, 0, 47 },
			["Гаррош|flamegor"] = { 15, 0, 55, 47 },
		},
	},
}

