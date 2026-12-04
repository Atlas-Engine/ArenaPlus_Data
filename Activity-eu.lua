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
	built = 1796410827,
	builtText = "2026-12-04 02:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Bakomba|shekzeer"] = { 2, 0, 10, 25 },
			["Flárin|shekzeer"] = { 1, 0, 6, 47 },
			["Frannkytv|shekzeer"] = { 0, 1, -5, 45 },
		},
		[2] = {
			["Inhale|hoptallus"] = { 0, 8, 0, 52 },
			["Longshen|everlook"] = { 0, 6, 0, 53 },
			["Flárin|shekzeer"] = { 1, 0, 21, 47 },
			["Therealfq|shekzeer"] = { 0, 1, -16, 58 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Bakomba|shekzeer"] = { 2, 0, 10, 25 },
			["Flárin|shekzeer"] = { 1, 0, 6, 47 },
			["Flárín|shekzeer"] = { 1, 0, 4, 66 },
			["Frannkytv|shekzeer"] = { 0, 1, -5, 45 },
		},
		[2] = {
			["Inhale|hoptallus"] = { 3, 11, 288, 52 },
			["Longshen|everlook"] = { 3, 11, 287, 53 },
			["Golmash|shekzeer"] = { 3, 5, -30, 107 },
			["Aramorth|mirage-raceway"] = { 5, 1, 22, 107 },
			["Рыкай|flamegor"] = { 5, 1, 76, 107 },
			["Holylax|garalon"] = { 3, 1, 13, 107 },
			["Bulba|auberdine"] = { 0, 3, 0, 173 },
			["Cendriier|auberdine"] = { 0, 3, 0, 132 },
			["Tamr|auberdine"] = { 0, 3, 0, 124 },
			["Skorpiys|norushen"] = { 2, 0, 10, 111 },
			["Therealfq|shekzeer"] = { 1, 1, -14, 58 },
			["Angrycubanx|shekzeer"] = { 1, 0, 1, 134 },
			["Derxi|shekzeer"] = { 0, 1, 0, 63 },
			["Flárin|shekzeer"] = { 1, 0, 21, 47 },
			["Snaredog|shekzeer"] = { 1, 0, 22, 130 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Bakomba|shekzeer"] = { 2, 0, 10, 25 },
			["Flárin|shekzeer"] = { 1, 0, 6, 47 },
			["Flárín|shekzeer"] = { 1, 0, 4, 66 },
			["Frannkytv|shekzeer"] = { 0, 1, -5, 45 },
		},
		[2] = {
			["Inhale|hoptallus"] = { 3, 11, 288, 52 },
			["Longshen|everlook"] = { 3, 11, 287, 53 },
			["Golmash|shekzeer"] = { 3, 5, -30, 107 },
			["Aramorth|mirage-raceway"] = { 5, 1, 22, 107 },
			["Рыкай|flamegor"] = { 5, 1, 76, 107 },
			["Holylax|garalon"] = { 3, 1, 13, 107 },
			["Bulba|auberdine"] = { 0, 3, 0, 173 },
			["Cendriier|auberdine"] = { 0, 3, 0, 132 },
			["Tamr|auberdine"] = { 0, 3, 0, 124 },
			["Skorpiys|norushen"] = { 2, 0, 10, 111 },
			["Therealfq|shekzeer"] = { 1, 1, -14, 58 },
			["Angrycubanx|shekzeer"] = { 1, 0, 1, 134 },
			["Derxi|shekzeer"] = { 0, 1, 0, 63 },
			["Flárin|shekzeer"] = { 1, 0, 21, 47 },
			["Snaredog|shekzeer"] = { 1, 0, 22, 130 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Bakomba|shekzeer"] = { 2, 0, 10, 25 },
			["Flárin|shekzeer"] = { 1, 0, 6, 47 },
			["Flárín|shekzeer"] = { 1, 0, 4, 66 },
			["Frannkytv|shekzeer"] = { 0, 1, -5, 45 },
		},
		[2] = {
			["Inhale|hoptallus"] = { 3, 11, 288, 52 },
			["Longshen|everlook"] = { 3, 11, 287, 53 },
			["Golmash|shekzeer"] = { 3, 5, -30, 107 },
			["Aramorth|mirage-raceway"] = { 5, 1, 22, 107 },
			["Рыкай|flamegor"] = { 5, 1, 76, 107 },
			["Holylax|garalon"] = { 3, 1, 13, 107 },
			["Bulba|auberdine"] = { 0, 3, 0, 173 },
			["Cendriier|auberdine"] = { 0, 3, 0, 132 },
			["Tamr|auberdine"] = { 0, 3, 0, 124 },
			["Skorpiys|norushen"] = { 2, 0, 10, 111 },
			["Therealfq|shekzeer"] = { 1, 1, -14, 58 },
			["Angrycubanx|shekzeer"] = { 1, 0, 1, 134 },
			["Derxi|shekzeer"] = { 0, 1, 0, 63 },
			["Flárin|shekzeer"] = { 1, 0, 21, 47 },
			["Snaredog|shekzeer"] = { 1, 0, 22, 130 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Marlk|shekzeer"] = { 25, 11, 21, 1007 },
			["Savexx|shekzeer"] = { 18, 15, -16, 1042 },
			["Frannkytv|shekzeer"] = { 11, 11, -35, 45 },
			["Andysgone|shekzeer"] = { 7, 14, -62, 1190 },
			["Kobra|shekzeer"] = { 7, 14, -62, 1187 },
			["Lilfeather|shekzeer"] = { 12, 7, 55, 1187 },
			["Hitofzaza|shekzeer"] = { 12, 5, 57, 1237 },
			["Rodnichekx|shekzeer"] = { 12, 5, 90, 1238 },
			["Прокнула|flamegor"] = { 8, 8, 51, 1367 },
			["Шаманнутая|flamegor"] = { 8, 8, 100, 1412 },
			["Cõmbustz|shekzeer"] = { 7, 7, 31, 1289 },
			["Rainbowrider|shekzeer"] = { 7, 7, 12, 1289 },
			["Yezze|garalon"] = { 10, 4, 100, 1281 },
			["Xpa|everlook"] = { 7, 3, 27, 1098 },
			["Dersdog|shekzeer"] = { 4, 5, -5, 1063 },
			["Sofear|everlook"] = { 5, 3, -6, 1404 },
			["Вполпинка|flamegor"] = { 3, 5, -18, 1187 },
			["Dkv|garalon"] = { 1, 6, -10, 1398 },
			["Gódx|shekzeer"] = { 3, 4, -11, 1172 },
			["Hopedieslast|shekzeer"] = { 6, 1, 46, 1007 },
			["Paggi|shekzeer"] = { 3, 4, 55, 1050 },
			["Tuffax|shekzeer"] = { 3, 4, 55, 1051 },
			["Cuckmycoocon|shekzeer"] = { 0, 5, -20, 1388 },
			["Legìlímens|auberdine"] = { 0, 5, -26, 1240 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 5, 1152 },
			["ßlinkd|shekzeer"] = { 3, 2, 11, 1152 },
			["ßonnießlue|shekzeer"] = { 3, 2, -11, 1275 },
			["Tilirao|mirage-raceway"] = { 0, 5, -17, 1007 },
			["Triplepizza|shekzeer"] = { 0, 5, -24, 1389 },
			["Yhwatch|shekzeer"] = { 3, 2, -7, 1258 },
			["Batix|shekzeer"] = { 1, 3, -6, 1242 },
			["Keyoo|shekzeer"] = { 3, 1, 21, 1367 },
			["Luicya|everlook"] = { 0, 4, 0, 1025 },
			["Дэрмейстер|flamegor"] = { 0, 4, -24, 1292 },
			["Grumpyolbaby|shekzeer"] = { 3, 0, 20, 1007 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -26, 1259 },
			["Sumtinrother|shekzeer"] = { 0, 3, -26, 1260 },
			["Zhili|hoptallus"] = { 2, 1, 20, 1367 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 1367 },
			["Bakomba|shekzeer"] = { 2, 0, 10, 25 },
			["Cavitas|everlook"] = { 2, 0, 18, 1260 },
			["Domnox|auberdine"] = { 0, 2, -14, 1337 },
			["Xuen|everlook"] = { 2, 0, 20, 1187 },
			["Betix|shekzeer"] = { 0, 1, -9, 1187 },
			["Flárin|shekzeer"] = { 1, 0, 6, 47 },
			["Flárín|shekzeer"] = { 1, 0, 4, 66 },
			["Jrabbit|shekzeer"] = { 0, 1, -1, 1187 },
			["Kakalocko|shekzeer"] = { 0, 1, -2, 1352 },
			["Nightstream|hoptallus"] = { 0, 1, -8, 1367 },
			["Sapmere|auberdine"] = { 0, 1, -7, 1348 },
			["Tchaktchac|auberdine"] = { 0, 1, -6, 1337 },
			["Zirkniaq|shekzeer"] = { 0, 1, 0, 1187 },
			["Сэнжер|flamegor"] = { 0, 1, -4, 1280 },
		},
		[2] = {
			["Inhale|hoptallus"] = { 3, 11, 288, 52 },
			["Longshen|everlook"] = { 3, 11, 287, 53 },
			["Golmash|shekzeer"] = { 3, 8, -55, 107 },
			["Holylax|garalon"] = { 6, 2, 20, 107 },
			["Aramorth|mirage-raceway"] = { 5, 1, 22, 107 },
			["Lazinka|norushen"] = { 5, 1, 9, 1367 },
			["Рыкай|flamegor"] = { 5, 1, 76, 107 },
			["Bulba|auberdine"] = { 0, 3, 0, 173 },
			["Cendriier|auberdine"] = { 0, 3, 0, 132 },
			["Tamr|auberdine"] = { 0, 3, 0, 124 },
			["Screwella|firemaw"] = { 0, 2, 0, 1367 },
			["Skorpiys|norushen"] = { 2, 0, 10, 111 },
			["Therealfq|shekzeer"] = { 1, 1, -14, 58 },
			["Гаррош|flamegor"] = { 2, 0, 6, 1367 },
			["Angrycubanx|shekzeer"] = { 1, 0, 1, 134 },
			["Derxi|shekzeer"] = { 0, 1, 0, 63 },
			["Flárin|shekzeer"] = { 1, 0, 21, 47 },
			["Savexx|shekzeer"] = { 1, 0, 4, 1367 },
			["Snaredog|shekzeer"] = { 1, 0, 22, 130 },
			["ßenimãru|shekzeer"] = { 1, 0, 96, 1431 },
		},
	},
}

