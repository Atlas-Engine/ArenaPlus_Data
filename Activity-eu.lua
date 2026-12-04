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
	built = 1796400025,
	builtText = "2026-12-04 11:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Marlk|shekzeer"] = { 25, 11, 21, 827 },
			["Savexx|shekzeer"] = { 18, 15, -16, 862 },
			["Andysgone|shekzeer"] = { 7, 14, -62, 1010 },
			["Frannkytv|shekzeer"] = { 11, 10, -30, 827 },
			["Kobra|shekzeer"] = { 7, 14, -62, 1007 },
			["Lilfeather|shekzeer"] = { 12, 7, 55, 1007 },
			["Hitofzaza|shekzeer"] = { 12, 5, 57, 1057 },
			["Rodnichekx|shekzeer"] = { 12, 5, 90, 1058 },
			["Прокнула|flamegor"] = { 8, 8, 51, 1187 },
			["Шаманнутая|flamegor"] = { 8, 8, 100, 1232 },
			["Cõmbustz|shekzeer"] = { 7, 7, 31, 1109 },
			["Rainbowrider|shekzeer"] = { 7, 7, 12, 1108 },
			["Yezze|garalon"] = { 10, 4, 100, 1101 },
			["Xpa|everlook"] = { 7, 3, 27, 917 },
			["Dersdog|shekzeer"] = { 4, 5, -5, 883 },
			["Sofear|everlook"] = { 5, 3, -6, 1224 },
			["Вполпинка|flamegor"] = { 3, 5, -18, 1007 },
			["Dkv|garalon"] = { 1, 6, -10, 1218 },
			["Gódx|shekzeer"] = { 3, 4, -11, 992 },
			["Hopedieslast|shekzeer"] = { 6, 1, 46, 827 },
			["Paggi|shekzeer"] = { 3, 4, 55, 870 },
			["Tuffax|shekzeer"] = { 3, 4, 55, 871 },
			["Сенжермэн|flamegor"] = { 1, 6, -25, 1285 },
			["Cuckmycoocon|shekzeer"] = { 0, 5, -20, 1208 },
			["Kakalocko|shekzeer"] = { 2, 3, -2, 1172 },
			["Legìlímens|auberdine"] = { 0, 5, -26, 1060 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 5, 972 },
			["ßlinkd|shekzeer"] = { 3, 2, 11, 972 },
			["ßonnießlue|shekzeer"] = { 3, 2, -11, 1095 },
			["Tilirao|mirage-raceway"] = { 0, 5, -17, 827 },
			["Triplepizza|shekzeer"] = { 0, 5, -24, 1209 },
			["Yhwatch|shekzeer"] = { 3, 2, -7, 1078 },
			["Batix|shekzeer"] = { 1, 3, -6, 1062 },
			["Keyoo|shekzeer"] = { 3, 1, 21, 1187 },
			["Luicya|everlook"] = { 0, 4, 0, 845 },
			["Дэрмейстер|flamegor"] = { 0, 4, -24, 1112 },
			["Grumpyolbaby|shekzeer"] = { 3, 0, 20, 827 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -26, 1079 },
			["Sumtinrother|shekzeer"] = { 0, 3, -26, 1080 },
			["Zhili|hoptallus"] = { 2, 1, 20, 1187 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 1187 },
			["Cavitas|everlook"] = { 2, 0, 18, 1079 },
			["Domnox|auberdine"] = { 0, 2, -14, 1157 },
			["Ineo|shekzeer"] = { 0, 2, -14, 1326 },
			["Madaurmada|shekzeer"] = { 0, 2, -17, 1367 },
			["Qwanya|shekzeer"] = { 2, 0, 35, 1435 },
			["Xuen|everlook"] = { 2, 0, 20, 1007 },
			["Yezze|shekzeer"] = { 2, 0, 6, 1332 },
			["Betix|shekzeer"] = { 0, 1, -9, 1007 },
			["Jrabbit|shekzeer"] = { 0, 1, -1, 1007 },
			["Nightstream|hoptallus"] = { 0, 1, -8, 1187 },
			["Sapmere|auberdine"] = { 0, 1, -7, 1168 },
			["Tchaktchac|auberdine"] = { 0, 1, -6, 1157 },
			["Zirkniaq|shekzeer"] = { 0, 1, 0, 1007 },
			["Сэнжер|flamegor"] = { 0, 1, -4, 1100 },
		},
		[2] = {
			["Lazinka|norushen"] = { 19, 2, 61, 1187 },
			["Skorpiys|norushen"] = { 20, 1, 68, 1325 },
			["Inhale|hoptallus"] = { 0, 20, 0, 1324 },
			["Screwella|firemaw"] = { 0, 17, 0, 1187 },
			["Гаррош|flamegor"] = { 17, 0, 61, 1187 },
			["Holylax|garalon"] = { 3, 1, 7, 1187 },
			["Golmash|shekzeer"] = { 0, 3, -25, 1187 },
			["Savexx|shekzeer"] = { 1, 0, 4, 1187 },
			["ßenimãru|shekzeer"] = { 1, 0, 96, 1251 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 1326 },
		},
	},
}

