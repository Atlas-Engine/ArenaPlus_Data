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
	built = 1796403638,
	builtText = "2026-12-04 12:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[2] = {
			["Inhale|hoptallus"] = { 3, 3, 288, 25 },
			["Bulba|auberdine"] = { 0, 3, 0, 53 },
			["Cendriier|auberdine"] = { 0, 3, 0, 12 },
			["Tamr|auberdine"] = { 0, 3, 0, 4 },
			["Angrycubanx|shekzeer"] = { 1, 0, 1, 14 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 31 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[2] = {
			["Inhale|hoptallus"] = { 3, 3, 288, 25 },
			["Bulba|auberdine"] = { 0, 3, 0, 53 },
			["Cendriier|auberdine"] = { 0, 3, 0, 12 },
			["Tamr|auberdine"] = { 0, 3, 0, 4 },
			["Angrycubanx|shekzeer"] = { 1, 0, 1, 14 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 31 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[2] = {
			["Inhale|hoptallus"] = { 3, 3, 288, 25 },
			["Bulba|auberdine"] = { 0, 3, 0, 53 },
			["Cendriier|auberdine"] = { 0, 3, 0, 12 },
			["Tamr|auberdine"] = { 0, 3, 0, 4 },
			["Angrycubanx|shekzeer"] = { 1, 0, 1, 14 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 31 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[2] = {
			["Inhale|hoptallus"] = { 3, 3, 288, 25 },
			["Bulba|auberdine"] = { 0, 3, 0, 53 },
			["Cendriier|auberdine"] = { 0, 3, 0, 12 },
			["Tamr|auberdine"] = { 0, 3, 0, 4 },
			["Angrycubanx|shekzeer"] = { 1, 0, 1, 14 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 31 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Marlk|shekzeer"] = { 25, 11, 21, 888 },
			["Savexx|shekzeer"] = { 18, 15, -16, 922 },
			["Andysgone|shekzeer"] = { 7, 14, -62, 1070 },
			["Frannkytv|shekzeer"] = { 11, 10, -30, 888 },
			["Kobra|shekzeer"] = { 7, 14, -62, 1068 },
			["Lilfeather|shekzeer"] = { 12, 7, 55, 1068 },
			["Hitofzaza|shekzeer"] = { 12, 5, 57, 1118 },
			["Rodnichekx|shekzeer"] = { 12, 5, 90, 1119 },
			["Прокнула|flamegor"] = { 8, 8, 51, 1248 },
			["Шаманнутая|flamegor"] = { 8, 8, 100, 1292 },
			["Cõmbustz|shekzeer"] = { 7, 7, 31, 1169 },
			["Rainbowrider|shekzeer"] = { 7, 7, 12, 1169 },
			["Yezze|garalon"] = { 10, 4, 100, 1161 },
			["Xpa|everlook"] = { 7, 3, 27, 978 },
			["Dersdog|shekzeer"] = { 4, 5, -5, 944 },
			["Sofear|everlook"] = { 5, 3, -6, 1284 },
			["Вполпинка|flamegor"] = { 3, 5, -18, 1068 },
			["Dkv|garalon"] = { 1, 6, -10, 1278 },
			["Gódx|shekzeer"] = { 3, 4, -11, 1052 },
			["Hopedieslast|shekzeer"] = { 6, 1, 46, 888 },
			["Paggi|shekzeer"] = { 3, 4, 55, 930 },
			["Tuffax|shekzeer"] = { 3, 4, 55, 931 },
			["Сенжермэн|flamegor"] = { 1, 6, -25, 1345 },
			["Cuckmycoocon|shekzeer"] = { 0, 5, -20, 1268 },
			["Kakalocko|shekzeer"] = { 2, 3, -2, 1232 },
			["Legìlímens|auberdine"] = { 0, 5, -26, 1120 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 5, 1032 },
			["ßlinkd|shekzeer"] = { 3, 2, 11, 1033 },
			["ßonnießlue|shekzeer"] = { 3, 2, -11, 1155 },
			["Tilirao|mirage-raceway"] = { 0, 5, -17, 888 },
			["Triplepizza|shekzeer"] = { 0, 5, -24, 1269 },
			["Yhwatch|shekzeer"] = { 3, 2, -7, 1138 },
			["Batix|shekzeer"] = { 1, 3, -6, 1122 },
			["Keyoo|shekzeer"] = { 3, 1, 21, 1248 },
			["Luicya|everlook"] = { 0, 4, 0, 905 },
			["Дэрмейстер|flamegor"] = { 0, 4, -24, 1172 },
			["Grumpyolbaby|shekzeer"] = { 3, 0, 20, 888 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -26, 1139 },
			["Sumtinrother|shekzeer"] = { 0, 3, -26, 1140 },
			["Zhili|hoptallus"] = { 2, 1, 20, 1248 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 1248 },
			["Cavitas|everlook"] = { 2, 0, 18, 1140 },
			["Domnox|auberdine"] = { 0, 2, -14, 1217 },
			["Ineo|shekzeer"] = { 0, 2, -14, 1386 },
			["Madaurmada|shekzeer"] = { 0, 2, -17, 1428 },
			["Xuen|everlook"] = { 2, 0, 20, 1068 },
			["Yezze|shekzeer"] = { 2, 0, 6, 1393 },
			["Betix|shekzeer"] = { 0, 1, -9, 1068 },
			["Jrabbit|shekzeer"] = { 0, 1, -1, 1068 },
			["Nightstream|hoptallus"] = { 0, 1, -8, 1248 },
			["Sapmere|auberdine"] = { 0, 1, -7, 1228 },
			["Tchaktchac|auberdine"] = { 0, 1, -6, 1217 },
			["Zirkniaq|shekzeer"] = { 0, 1, 0, 1068 },
			["Сэнжер|flamegor"] = { 0, 1, -4, 1160 },
		},
		[2] = {
			["Inhale|hoptallus"] = { 3, 23, 288, 25 },
			["Lazinka|norushen"] = { 19, 2, 61, 1248 },
			["Skorpiys|norushen"] = { 20, 1, 68, 1385 },
			["Screwella|firemaw"] = { 0, 17, 0, 1248 },
			["Гаррош|flamegor"] = { 17, 0, 61, 1248 },
			["Holylax|garalon"] = { 3, 1, 7, 1248 },
			["Bulba|auberdine"] = { 0, 3, 0, 53 },
			["Cendriier|auberdine"] = { 0, 3, 0, 12 },
			["Golmash|shekzeer"] = { 0, 3, -25, 1248 },
			["Tamr|auberdine"] = { 0, 3, 0, 4 },
			["Therealfq|shekzeer"] = { 2, 0, 4, 31 },
			["Angrycubanx|shekzeer"] = { 1, 0, 1, 14 },
			["Savexx|shekzeer"] = { 1, 0, 4, 1248 },
			["ßenimãru|shekzeer"] = { 1, 0, 96, 1311 },
		},
	},
}

