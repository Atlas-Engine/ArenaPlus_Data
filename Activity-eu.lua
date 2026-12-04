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
	built = 1796396424,
	builtText = "2026-12-04 10:00 AM",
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
			["Marlk|shekzeer"] = { 25, 11, 21, 767 },
			["Savexx|shekzeer"] = { 18, 15, -16, 802 },
			["Andysgone|shekzeer"] = { 7, 14, -62, 950 },
			["Frannkytv|shekzeer"] = { 11, 10, -30, 767 },
			["Kobra|shekzeer"] = { 7, 14, -62, 947 },
			["Lilfeather|shekzeer"] = { 12, 7, 55, 947 },
			["Hitofzaza|shekzeer"] = { 12, 5, 57, 997 },
			["Rodnichekx|shekzeer"] = { 12, 5, 90, 998 },
			["Прокнула|flamegor"] = { 8, 8, 51, 1127 },
			["Шаманнутая|flamegor"] = { 8, 8, 100, 1172 },
			["Cõmbustz|shekzeer"] = { 7, 7, 31, 1049 },
			["Rainbowrider|shekzeer"] = { 7, 7, 12, 1048 },
			["Yezze|garalon"] = { 10, 4, 100, 1041 },
			["Xpa|everlook"] = { 7, 3, 27, 857 },
			["Dersdog|shekzeer"] = { 4, 5, -5, 823 },
			["Sofear|everlook"] = { 5, 3, -6, 1164 },
			["Вполпинка|flamegor"] = { 3, 5, -18, 947 },
			["Dkv|garalon"] = { 1, 6, -10, 1158 },
			["Gódx|shekzeer"] = { 3, 4, -11, 931 },
			["Hopedieslast|shekzeer"] = { 6, 1, 46, 767 },
			["Paggi|shekzeer"] = { 3, 4, 55, 810 },
			["Tuffax|shekzeer"] = { 3, 4, 55, 811 },
			["Yhwatch|shekzeer"] = { 3, 4, -38, 1018 },
			["Сенжермэн|flamegor"] = { 1, 6, -25, 1225 },
			["Cuckmycoocon|shekzeer"] = { 0, 5, -20, 1148 },
			["Kakalocko|shekzeer"] = { 2, 3, -2, 1112 },
			["Legìlímens|auberdine"] = { 0, 5, -26, 1000 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 5, 912 },
			["ßlinkd|shekzeer"] = { 3, 2, 11, 912 },
			["ßonnießlue|shekzeer"] = { 3, 2, -11, 1035 },
			["Tilirao|mirage-raceway"] = { 0, 5, -17, 767 },
			["Triplepizza|shekzeer"] = { 0, 5, -24, 1149 },
			["Batix|shekzeer"] = { 1, 3, -6, 1002 },
			["Keyoo|shekzeer"] = { 3, 1, 21, 1127 },
			["Luicya|everlook"] = { 0, 4, 0, 785 },
			["Дэрмейстер|flamegor"] = { 0, 4, -24, 1052 },
			["Grumpyolbaby|shekzeer"] = { 3, 0, 20, 767 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -26, 1019 },
			["Sumtinrother|shekzeer"] = { 0, 3, -26, 1020 },
			["Zhili|hoptallus"] = { 2, 1, 20, 1127 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 1127 },
			["Angrycubanx|shekzeer"] = { 2, 0, 22, 1397 },
			["Cavitas|everlook"] = { 2, 0, 18, 1019 },
			["Domnox|auberdine"] = { 0, 2, -14, 1097 },
			["Ineo|shekzeer"] = { 0, 2, -14, 1266 },
			["Madaurmada|shekzeer"] = { 0, 2, -17, 1307 },
			["Qwanya|shekzeer"] = { 2, 0, 35, 1375 },
			["Xuen|everlook"] = { 2, 0, 20, 947 },
			["Yezze|shekzeer"] = { 2, 0, 6, 1272 },
			["Betix|shekzeer"] = { 0, 1, -9, 947 },
			["Jrabbit|shekzeer"] = { 0, 1, -1, 947 },
			["Nightstream|hoptallus"] = { 0, 1, -8, 1127 },
			["Sapmere|auberdine"] = { 0, 1, -7, 1108 },
			["Tchaktchac|auberdine"] = { 0, 1, -6, 1097 },
			["Zirkniaq|shekzeer"] = { 0, 1, 0, 947 },
			["Сэнжер|flamegor"] = { 0, 1, -4, 1040 },
		},
		[2] = {
			["Lazinka|norushen"] = { 19, 2, 61, 1127 },
			["Skorpiys|norushen"] = { 20, 1, 68, 1265 },
			["Inhale|hoptallus"] = { 0, 20, 0, 1264 },
			["Screwella|firemaw"] = { 0, 17, 0, 1127 },
			["Гаррош|flamegor"] = { 17, 0, 61, 1127 },
			["Holylax|garalon"] = { 3, 1, 7, 1127 },
			["Golmash|shekzeer"] = { 0, 3, -25, 1127 },
			["Savexx|shekzeer"] = { 1, 0, 4, 1127 },
			["ßenimãru|shekzeer"] = { 1, 0, 96, 1191 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 1266 },
		},
	},
}

