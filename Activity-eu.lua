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
	built = 1796389224,
	builtText = "2026-12-04 08:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 11, 10, -30, 647 },
			["Marlk|shekzeer"] = { 11, 10, -76, 647 },
			["Savexx|shekzeer"] = { 7, 4, 51, 682 },
			["Dersdog|shekzeer"] = { 4, 5, -5, 703 },
			["Paggi|shekzeer"] = { 3, 4, 55, 690 },
			["Tuffax|shekzeer"] = { 3, 4, 55, 691 },
			["Luicya|everlook"] = { 0, 4, 0, 665 },
			["Grumpyolbaby|shekzeer"] = { 3, 0, 20, 647 },
			["Hopedieslast|shekzeer"] = { 3, 0, 25, 647 },
			["Tilirao|mirage-raceway"] = { 0, 2, -8, 647 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Marlk|shekzeer"] = { 25, 11, 21, 647 },
			["Savexx|shekzeer"] = { 18, 15, -16, 682 },
			["Andysgone|shekzeer"] = { 7, 14, -62, 830 },
			["Frannkytv|shekzeer"] = { 11, 10, -30, 647 },
			["Kobra|shekzeer"] = { 7, 14, -62, 827 },
			["Lilfeather|shekzeer"] = { 12, 7, 55, 827 },
			["Hitofzaza|shekzeer"] = { 12, 5, 57, 877 },
			["Rodnichekx|shekzeer"] = { 12, 5, 90, 878 },
			["Прокнула|flamegor"] = { 8, 8, 51, 1007 },
			["Шаманнутая|flamegor"] = { 8, 8, 100, 1052 },
			["Cõmbustz|shekzeer"] = { 7, 7, 31, 929 },
			["Rainbowrider|shekzeer"] = { 7, 7, 12, 928 },
			["Yezze|garalon"] = { 10, 4, 100, 921 },
			["Xpa|everlook"] = { 7, 3, 27, 737 },
			["Dersdog|shekzeer"] = { 4, 5, -5, 703 },
			["Sofear|everlook"] = { 5, 3, -6, 1044 },
			["Вполпинка|flamegor"] = { 3, 5, -18, 827 },
			["Dkv|garalon"] = { 1, 6, -10, 1038 },
			["Gódx|shekzeer"] = { 3, 4, -11, 811 },
			["Hopedieslast|shekzeer"] = { 6, 1, 46, 647 },
			["Paggi|shekzeer"] = { 3, 4, 55, 690 },
			["Tuffax|shekzeer"] = { 3, 4, 55, 691 },
			["Yhwatch|shekzeer"] = { 3, 4, -38, 898 },
			["Сенжермэн|flamegor"] = { 1, 6, -25, 1105 },
			["Cuckmycoocon|shekzeer"] = { 0, 5, -20, 1028 },
			["Kakalocko|shekzeer"] = { 2, 3, -2, 992 },
			["Legìlímens|auberdine"] = { 0, 5, -26, 880 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 5, 792 },
			["ßlinkd|shekzeer"] = { 3, 2, 11, 792 },
			["ßonnießlue|shekzeer"] = { 3, 2, -11, 915 },
			["Tilirao|mirage-raceway"] = { 0, 5, -17, 647 },
			["Triplepizza|shekzeer"] = { 0, 5, -24, 1029 },
			["Batix|shekzeer"] = { 1, 3, -6, 882 },
			["Keyoo|shekzeer"] = { 3, 1, 21, 1007 },
			["Luicya|everlook"] = { 0, 4, 0, 665 },
			["Дэрмейстер|flamegor"] = { 0, 4, -24, 932 },
			["Grumpyolbaby|shekzeer"] = { 3, 0, 20, 647 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -26, 899 },
			["Sumtinrother|shekzeer"] = { 0, 3, -26, 900 },
			["Zhili|hoptallus"] = { 2, 1, 20, 1007 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 1007 },
			["Angrycubanx|shekzeer"] = { 2, 0, 22, 1277 },
			["Cavitas|everlook"] = { 2, 0, 18, 899 },
			["Domnox|auberdine"] = { 0, 2, -14, 977 },
			["Ineo|shekzeer"] = { 0, 2, -14, 1146 },
			["Madaurmada|shekzeer"] = { 0, 2, -17, 1187 },
			["Qwanya|shekzeer"] = { 2, 0, 35, 1255 },
			["Xuen|everlook"] = { 2, 0, 20, 827 },
			["Yezze|shekzeer"] = { 2, 0, 6, 1152 },
			["Betix|shekzeer"] = { 0, 1, -9, 827 },
			["Jrabbit|shekzeer"] = { 0, 1, -1, 827 },
			["Nightstream|hoptallus"] = { 0, 1, -8, 1007 },
			["Sapmere|auberdine"] = { 0, 1, -7, 988 },
			["Tchaktchac|auberdine"] = { 0, 1, -6, 977 },
			["Zirkniaq|shekzeer"] = { 0, 1, 0, 827 },
			["Сэнжер|flamegor"] = { 0, 1, -4, 920 },
		},
		[2] = {
			["Lazinka|norushen"] = { 19, 2, 61, 1007 },
			["Skorpiys|norushen"] = { 20, 1, 68, 1145 },
			["Inhale|hoptallus"] = { 0, 20, 0, 1144 },
			["Screwella|firemaw"] = { 0, 17, 0, 1007 },
			["Гаррош|flamegor"] = { 17, 0, 61, 1007 },
			["Holylax|garalon"] = { 3, 1, 7, 1007 },
			["Golmash|shekzeer"] = { 0, 3, -25, 1007 },
			["Savexx|shekzeer"] = { 1, 0, 4, 1007 },
			["ßenimãru|shekzeer"] = { 1, 0, 96, 1071 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 1146 },
		},
	},
}

