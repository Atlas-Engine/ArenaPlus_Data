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
	built = 1796392825,
	builtText = "2026-12-04 09:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 11, 10, -30, 707 },
			["Marlk|shekzeer"] = { 11, 10, -76, 707 },
			["Grumpyolbaby|shekzeer"] = { 3, 0, 20, 707 },
			["Hopedieslast|shekzeer"] = { 3, 0, 25, 707 },
			["Tilirao|mirage-raceway"] = { 0, 2, -8, 707 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Marlk|shekzeer"] = { 25, 11, 21, 707 },
			["Savexx|shekzeer"] = { 18, 15, -16, 742 },
			["Andysgone|shekzeer"] = { 7, 14, -62, 890 },
			["Frannkytv|shekzeer"] = { 11, 10, -30, 707 },
			["Kobra|shekzeer"] = { 7, 14, -62, 887 },
			["Lilfeather|shekzeer"] = { 12, 7, 55, 887 },
			["Hitofzaza|shekzeer"] = { 12, 5, 57, 937 },
			["Rodnichekx|shekzeer"] = { 12, 5, 90, 938 },
			["Прокнула|flamegor"] = { 8, 8, 51, 1067 },
			["Шаманнутая|flamegor"] = { 8, 8, 100, 1112 },
			["Cõmbustz|shekzeer"] = { 7, 7, 31, 989 },
			["Rainbowrider|shekzeer"] = { 7, 7, 12, 988 },
			["Yezze|garalon"] = { 10, 4, 100, 981 },
			["Xpa|everlook"] = { 7, 3, 27, 797 },
			["Dersdog|shekzeer"] = { 4, 5, -5, 763 },
			["Sofear|everlook"] = { 5, 3, -6, 1104 },
			["Вполпинка|flamegor"] = { 3, 5, -18, 887 },
			["Dkv|garalon"] = { 1, 6, -10, 1098 },
			["Gódx|shekzeer"] = { 3, 4, -11, 872 },
			["Hopedieslast|shekzeer"] = { 6, 1, 46, 707 },
			["Paggi|shekzeer"] = { 3, 4, 55, 750 },
			["Tuffax|shekzeer"] = { 3, 4, 55, 751 },
			["Yhwatch|shekzeer"] = { 3, 4, -38, 958 },
			["Сенжермэн|flamegor"] = { 1, 6, -25, 1165 },
			["Cuckmycoocon|shekzeer"] = { 0, 5, -20, 1088 },
			["Kakalocko|shekzeer"] = { 2, 3, -2, 1052 },
			["Legìlímens|auberdine"] = { 0, 5, -26, 940 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 5, 852 },
			["ßlinkd|shekzeer"] = { 3, 2, 11, 852 },
			["ßonnießlue|shekzeer"] = { 3, 2, -11, 975 },
			["Tilirao|mirage-raceway"] = { 0, 5, -17, 707 },
			["Triplepizza|shekzeer"] = { 0, 5, -24, 1089 },
			["Batix|shekzeer"] = { 1, 3, -6, 942 },
			["Keyoo|shekzeer"] = { 3, 1, 21, 1067 },
			["Luicya|everlook"] = { 0, 4, 0, 725 },
			["Дэрмейстер|flamegor"] = { 0, 4, -24, 992 },
			["Grumpyolbaby|shekzeer"] = { 3, 0, 20, 707 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -26, 959 },
			["Sumtinrother|shekzeer"] = { 0, 3, -26, 960 },
			["Zhili|hoptallus"] = { 2, 1, 20, 1067 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 1067 },
			["Angrycubanx|shekzeer"] = { 2, 0, 22, 1337 },
			["Cavitas|everlook"] = { 2, 0, 18, 959 },
			["Domnox|auberdine"] = { 0, 2, -14, 1037 },
			["Ineo|shekzeer"] = { 0, 2, -14, 1206 },
			["Madaurmada|shekzeer"] = { 0, 2, -17, 1247 },
			["Qwanya|shekzeer"] = { 2, 0, 35, 1315 },
			["Xuen|everlook"] = { 2, 0, 20, 887 },
			["Yezze|shekzeer"] = { 2, 0, 6, 1212 },
			["Betix|shekzeer"] = { 0, 1, -9, 887 },
			["Jrabbit|shekzeer"] = { 0, 1, -1, 887 },
			["Nightstream|hoptallus"] = { 0, 1, -8, 1067 },
			["Sapmere|auberdine"] = { 0, 1, -7, 1048 },
			["Tchaktchac|auberdine"] = { 0, 1, -6, 1037 },
			["Zirkniaq|shekzeer"] = { 0, 1, 0, 887 },
			["Сэнжер|flamegor"] = { 0, 1, -4, 980 },
		},
		[2] = {
			["Lazinka|norushen"] = { 19, 2, 61, 1067 },
			["Skorpiys|norushen"] = { 20, 1, 68, 1205 },
			["Inhale|hoptallus"] = { 0, 20, 0, 1204 },
			["Screwella|firemaw"] = { 0, 17, 0, 1067 },
			["Гаррош|flamegor"] = { 17, 0, 61, 1067 },
			["Holylax|garalon"] = { 3, 1, 7, 1067 },
			["Golmash|shekzeer"] = { 0, 3, -25, 1067 },
			["Savexx|shekzeer"] = { 1, 0, 4, 1067 },
			["ßenimãru|shekzeer"] = { 1, 0, 96, 1131 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 1206 },
		},
	},
}

