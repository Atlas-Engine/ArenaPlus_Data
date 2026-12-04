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
	built = 1796414425,
	builtText = "2026-12-04 03:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 2, 4, -29, 58 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 2, 4, -29, 58 },
			["Bakomba|shekzeer"] = { 2, 0, 10, 85 },
			["Flárin|shekzeer"] = { 1, 0, 6, 107 },
			["Flárín|shekzeer"] = { 1, 0, 4, 126 },
			["Frannkytv|shekzeer"] = { 0, 1, -5, 105 },
		},
		[2] = {
			["Golmash|shekzeer"] = { 3, 5, -30, 167 },
			["Inhale|hoptallus"] = { 0, 8, 0, 112 },
			["Longshen|everlook"] = { 0, 8, 0, 113 },
			["Aramorth|mirage-raceway"] = { 5, 1, 22, 167 },
			["Рыкай|flamegor"] = { 5, 1, 76, 167 },
			["Holylax|garalon"] = { 3, 1, 13, 167 },
			["Skorpiys|norushen"] = { 2, 0, 10, 171 },
			["Derxi|shekzeer"] = { 0, 1, 0, 123 },
			["Flárin|shekzeer"] = { 1, 0, 21, 107 },
			["Therealfq|shekzeer"] = { 0, 1, -16, 118 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 2, 4, -29, 58 },
			["Bakomba|shekzeer"] = { 2, 0, 10, 85 },
			["Flárin|shekzeer"] = { 1, 0, 6, 107 },
			["Flárín|shekzeer"] = { 1, 0, 4, 126 },
			["Frannkytv|shekzeer"] = { 0, 1, -5, 105 },
		},
		[2] = {
			["Inhale|hoptallus"] = { 3, 11, 288, 112 },
			["Longshen|everlook"] = { 3, 11, 287, 113 },
			["Golmash|shekzeer"] = { 3, 5, -30, 167 },
			["Aramorth|mirage-raceway"] = { 5, 1, 22, 167 },
			["Рыкай|flamegor"] = { 5, 1, 76, 167 },
			["Holylax|garalon"] = { 3, 1, 13, 167 },
			["Bulba|auberdine"] = { 0, 3, 0, 233 },
			["Cendriier|auberdine"] = { 0, 3, 0, 192 },
			["Tamr|auberdine"] = { 0, 3, 0, 184 },
			["Skorpiys|norushen"] = { 2, 0, 10, 171 },
			["Therealfq|shekzeer"] = { 1, 1, -14, 118 },
			["Angrycubanx|shekzeer"] = { 1, 0, 1, 194 },
			["Derxi|shekzeer"] = { 0, 1, 0, 123 },
			["Flárin|shekzeer"] = { 1, 0, 21, 107 },
			["Snaredog|shekzeer"] = { 1, 0, 22, 190 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 2, 4, -29, 58 },
			["Bakomba|shekzeer"] = { 2, 0, 10, 85 },
			["Flárin|shekzeer"] = { 1, 0, 6, 107 },
			["Flárín|shekzeer"] = { 1, 0, 4, 126 },
			["Frannkytv|shekzeer"] = { 0, 1, -5, 105 },
		},
		[2] = {
			["Inhale|hoptallus"] = { 3, 11, 288, 112 },
			["Longshen|everlook"] = { 3, 11, 287, 113 },
			["Golmash|shekzeer"] = { 3, 5, -30, 167 },
			["Aramorth|mirage-raceway"] = { 5, 1, 22, 167 },
			["Рыкай|flamegor"] = { 5, 1, 76, 167 },
			["Holylax|garalon"] = { 3, 1, 13, 167 },
			["Bulba|auberdine"] = { 0, 3, 0, 233 },
			["Cendriier|auberdine"] = { 0, 3, 0, 192 },
			["Tamr|auberdine"] = { 0, 3, 0, 184 },
			["Skorpiys|norushen"] = { 2, 0, 10, 171 },
			["Therealfq|shekzeer"] = { 1, 1, -14, 118 },
			["Angrycubanx|shekzeer"] = { 1, 0, 1, 194 },
			["Derxi|shekzeer"] = { 0, 1, 0, 123 },
			["Flárin|shekzeer"] = { 1, 0, 21, 107 },
			["Snaredog|shekzeer"] = { 1, 0, 22, 190 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Marlk|shekzeer"] = { 25, 11, 21, 1067 },
			["Savexx|shekzeer"] = { 18, 15, -16, 1102 },
			["Frannkytv|shekzeer"] = { 11, 11, -35, 105 },
			["Andysgone|shekzeer"] = { 7, 14, -62, 1250 },
			["Kobra|shekzeer"] = { 7, 14, -62, 1247 },
			["Lilfeather|shekzeer"] = { 12, 7, 55, 1247 },
			["Hitofzaza|shekzeer"] = { 12, 5, 57, 1297 },
			["Rodnichekx|shekzeer"] = { 12, 5, 90, 1298 },
			["Прокнула|flamegor"] = { 8, 8, 51, 1427 },
			["Cõmbustz|shekzeer"] = { 7, 7, 31, 1349 },
			["Rainbowrider|shekzeer"] = { 7, 7, 12, 1348 },
			["Yezze|garalon"] = { 10, 4, 100, 1341 },
			["Xpa|everlook"] = { 7, 3, 27, 1157 },
			["Dersdog|shekzeer"] = { 4, 5, -5, 1123 },
			["Вполпинка|flamegor"] = { 3, 5, -18, 1247 },
			["Gódx|shekzeer"] = { 3, 4, -11, 1232 },
			["Hopedieslast|shekzeer"] = { 6, 1, 46, 1067 },
			["Paggi|shekzeer"] = { 3, 4, 55, 1110 },
			["Tuffax|shekzeer"] = { 3, 4, 55, 1111 },
			["Brazqrx|shekzeer"] = { 2, 4, -29, 58 },
			["Legìlímens|auberdine"] = { 0, 5, -26, 1300 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 5, 1212 },
			["ßlinkd|shekzeer"] = { 3, 2, 11, 1212 },
			["ßonnießlue|shekzeer"] = { 3, 2, -11, 1335 },
			["Tilirao|mirage-raceway"] = { 0, 5, -17, 1067 },
			["Yhwatch|shekzeer"] = { 3, 2, -7, 1318 },
			["Batix|shekzeer"] = { 1, 3, -6, 1302 },
			["Keyoo|shekzeer"] = { 3, 1, 21, 1427 },
			["Luicya|everlook"] = { 0, 4, 0, 1085 },
			["Дэрмейстер|flamegor"] = { 0, 4, -24, 1352 },
			["Grumpyolbaby|shekzeer"] = { 3, 0, 20, 1067 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -26, 1319 },
			["Sumtinrother|shekzeer"] = { 0, 3, -26, 1320 },
			["Zhili|hoptallus"] = { 2, 1, 20, 1427 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 1427 },
			["Bakomba|shekzeer"] = { 2, 0, 10, 85 },
			["Cavitas|everlook"] = { 2, 0, 18, 1319 },
			["Domnox|auberdine"] = { 0, 2, -14, 1397 },
			["Xuen|everlook"] = { 2, 0, 20, 1247 },
			["Betix|shekzeer"] = { 0, 1, -9, 1247 },
			["Flárin|shekzeer"] = { 1, 0, 6, 107 },
			["Flárín|shekzeer"] = { 1, 0, 4, 126 },
			["Jrabbit|shekzeer"] = { 0, 1, -1, 1247 },
			["Kakalocko|shekzeer"] = { 0, 1, -2, 1412 },
			["Nightstream|hoptallus"] = { 0, 1, -8, 1427 },
			["Sapmere|auberdine"] = { 0, 1, -7, 1408 },
			["Tchaktchac|auberdine"] = { 0, 1, -6, 1397 },
			["Zirkniaq|shekzeer"] = { 0, 1, 0, 1247 },
			["Сэнжер|flamegor"] = { 0, 1, -4, 1340 },
		},
		[2] = {
			["Inhale|hoptallus"] = { 3, 11, 288, 112 },
			["Longshen|everlook"] = { 3, 11, 287, 113 },
			["Golmash|shekzeer"] = { 3, 8, -55, 167 },
			["Holylax|garalon"] = { 6, 2, 20, 167 },
			["Aramorth|mirage-raceway"] = { 5, 1, 22, 167 },
			["Lazinka|norushen"] = { 5, 1, 9, 1427 },
			["Рыкай|flamegor"] = { 5, 1, 76, 167 },
			["Bulba|auberdine"] = { 0, 3, 0, 233 },
			["Cendriier|auberdine"] = { 0, 3, 0, 192 },
			["Tamr|auberdine"] = { 0, 3, 0, 184 },
			["Screwella|firemaw"] = { 0, 2, 0, 1427 },
			["Skorpiys|norushen"] = { 2, 0, 10, 171 },
			["Therealfq|shekzeer"] = { 1, 1, -14, 118 },
			["Гаррош|flamegor"] = { 2, 0, 6, 1427 },
			["Angrycubanx|shekzeer"] = { 1, 0, 1, 194 },
			["Derxi|shekzeer"] = { 0, 1, 0, 123 },
			["Flárin|shekzeer"] = { 1, 0, 21, 107 },
			["Savexx|shekzeer"] = { 1, 0, 4, 1427 },
			["Snaredog|shekzeer"] = { 1, 0, 22, 190 },
		},
	},
}

