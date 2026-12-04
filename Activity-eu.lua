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
	built = 1796385626,
	builtText = "2026-12-04 07:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 11, 10, -30, 587 },
			["Marlk|shekzeer"] = { 11, 10, -76, 587 },
			["Savexx|shekzeer"] = { 7, 4, 51, 622 },
			["Xpa|everlook"] = { 7, 3, 27, 677 },
			["Dersdog|shekzeer"] = { 4, 5, -5, 643 },
			["Paggi|shekzeer"] = { 3, 4, 55, 630 },
			["Tuffax|shekzeer"] = { 3, 4, 55, 631 },
			["Luicya|everlook"] = { 0, 4, 0, 605 },
			["Grumpyolbaby|shekzeer"] = { 3, 0, 20, 587 },
			["Hopedieslast|shekzeer"] = { 3, 0, 25, 587 },
			["Tilirao|mirage-raceway"] = { 0, 2, -8, 587 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Marlk|shekzeer"] = { 25, 11, 21, 587 },
			["Savexx|shekzeer"] = { 18, 15, -16, 622 },
			["Andysgone|shekzeer"] = { 7, 14, -62, 770 },
			["Frannkytv|shekzeer"] = { 11, 10, -30, 587 },
			["Kobra|shekzeer"] = { 7, 14, -62, 767 },
			["Lilfeather|shekzeer"] = { 12, 7, 55, 767 },
			["Hitofzaza|shekzeer"] = { 12, 5, 57, 817 },
			["Rodnichekx|shekzeer"] = { 12, 5, 90, 818 },
			["Прокнула|flamegor"] = { 8, 8, 51, 947 },
			["Шаманнутая|flamegor"] = { 8, 8, 100, 992 },
			["Cõmbustz|shekzeer"] = { 7, 7, 31, 869 },
			["Rainbowrider|shekzeer"] = { 7, 7, 12, 869 },
			["Yezze|garalon"] = { 10, 4, 100, 861 },
			["Xpa|everlook"] = { 7, 3, 27, 677 },
			["Dersdog|shekzeer"] = { 4, 5, -5, 643 },
			["Sofear|everlook"] = { 5, 3, -6, 984 },
			["Вполпинка|flamegor"] = { 3, 5, -18, 767 },
			["Dkv|garalon"] = { 1, 6, -10, 978 },
			["Gódx|shekzeer"] = { 3, 4, -11, 752 },
			["Hopedieslast|shekzeer"] = { 6, 1, 46, 587 },
			["Paggi|shekzeer"] = { 3, 4, 55, 630 },
			["Tuffax|shekzeer"] = { 3, 4, 55, 631 },
			["Yhwatch|shekzeer"] = { 3, 4, -38, 838 },
			["Сенжермэн|flamegor"] = { 1, 6, -25, 1045 },
			["Cuckmycoocon|shekzeer"] = { 0, 5, -20, 968 },
			["Kakalocko|shekzeer"] = { 2, 3, -2, 932 },
			["Legìlímens|auberdine"] = { 0, 5, -26, 820 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 5, 732 },
			["ßlinkd|shekzeer"] = { 3, 2, 11, 732 },
			["ßonnießlue|shekzeer"] = { 3, 2, -11, 855 },
			["Tilirao|mirage-raceway"] = { 0, 5, -17, 587 },
			["Triplepizza|shekzeer"] = { 0, 5, -24, 969 },
			["Batix|shekzeer"] = { 1, 3, -6, 822 },
			["Keyoo|shekzeer"] = { 3, 1, 21, 947 },
			["Luicya|everlook"] = { 0, 4, 0, 605 },
			["Дэрмейстер|flamegor"] = { 0, 4, -24, 872 },
			["Grumpyolbaby|shekzeer"] = { 3, 0, 20, 587 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -26, 839 },
			["Sumtinrother|shekzeer"] = { 0, 3, -26, 840 },
			["Zhili|hoptallus"] = { 2, 1, 20, 947 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 947 },
			["Angrycubanx|shekzeer"] = { 2, 0, 22, 1217 },
			["Cavitas|everlook"] = { 2, 0, 18, 839 },
			["Domnox|auberdine"] = { 0, 2, -14, 917 },
			["Ineo|shekzeer"] = { 0, 2, -14, 1086 },
			["Madaurmada|shekzeer"] = { 0, 2, -17, 1127 },
			["Qwanya|shekzeer"] = { 2, 0, 35, 1195 },
			["Xuen|everlook"] = { 2, 0, 20, 767 },
			["Yezze|shekzeer"] = { 2, 0, 6, 1092 },
			["Betix|shekzeer"] = { 0, 1, -9, 767 },
			["Jrabbit|shekzeer"] = { 0, 1, -1, 767 },
			["Nightstream|hoptallus"] = { 0, 1, -8, 947 },
			["Sapmere|auberdine"] = { 0, 1, -7, 928 },
			["Tchaktchac|auberdine"] = { 0, 1, -6, 917 },
			["Zirkniaq|shekzeer"] = { 0, 1, 0, 767 },
			["Сэнжер|flamegor"] = { 0, 1, -4, 860 },
		},
		[2] = {
			["Lazinka|norushen"] = { 19, 2, 61, 947 },
			["Skorpiys|norushen"] = { 20, 1, 68, 1085 },
			["Inhale|hoptallus"] = { 0, 20, 0, 1084 },
			["Screwella|firemaw"] = { 0, 17, 0, 947 },
			["Гаррош|flamegor"] = { 17, 0, 61, 947 },
			["Holylax|garalon"] = { 3, 1, 7, 947 },
			["Golmash|shekzeer"] = { 0, 3, -25, 947 },
			["Savexx|shekzeer"] = { 1, 0, 4, 947 },
			["ßenimãru|shekzeer"] = { 1, 0, 96, 1011 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 1086 },
		},
	},
}

