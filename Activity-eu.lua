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
	built = 1796378427,
	builtText = "2026-12-04 05:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Marlk|shekzeer"] = { 25, 11, 21, 467 },
			["Savexx|shekzeer"] = { 13, 12, -20, 502 },
			["Andysgone|shekzeer"] = { 7, 14, -62, 650 },
			["Frannkytv|shekzeer"] = { 11, 10, -30, 467 },
			["Kobra|shekzeer"] = { 7, 14, -62, 647 },
			["Lilfeather|shekzeer"] = { 11, 7, 43, 647 },
			["Hitofzaza|shekzeer"] = { 10, 5, 34, 697 },
			["Rodnichekx|shekzeer"] = { 10, 5, 61, 698 },
			["Xpa|everlook"] = { 7, 3, 27, 558 },
			["Dersdog|shekzeer"] = { 4, 5, -5, 523 },
			["Вполпинка|flamegor"] = { 3, 5, -18, 647 },
			["Gódx|shekzeer"] = { 3, 4, -11, 632 },
			["Paggi|shekzeer"] = { 3, 4, 55, 510 },
			["Tuffax|shekzeer"] = { 3, 4, 55, 511 },
			["Legìlímens|auberdine"] = { 0, 5, -26, 700 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 5, 612 },
			["ßlinkd|shekzeer"] = { 3, 2, 11, 612 },
			["Tilirao|mirage-raceway"] = { 0, 5, -17, 467 },
			["Yhwatch|shekzeer"] = { 3, 2, -7, 718 },
			["Batix|shekzeer"] = { 1, 3, -6, 702 },
			["Luicya|everlook"] = { 0, 4, 0, 485 },
			["Grumpyolbaby|shekzeer"] = { 3, 0, 20, 467 },
			["Hopedieslast|shekzeer"] = { 3, 0, 25, 467 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -26, 719 },
			["Xuen|everlook"] = { 2, 0, 20, 647 },
			["Betix|shekzeer"] = { 0, 1, -9, 647 },
			["Cavitas|everlook"] = { 1, 0, 9, 720 },
			["Jrabbit|shekzeer"] = { 0, 1, -1, 647 },
			["Zirkniaq|shekzeer"] = { 0, 1, 0, 647 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Marlk|shekzeer"] = { 25, 11, 21, 467 },
			["Savexx|shekzeer"] = { 18, 15, -16, 502 },
			["Andysgone|shekzeer"] = { 7, 14, -62, 650 },
			["Frannkytv|shekzeer"] = { 11, 10, -30, 467 },
			["Kobra|shekzeer"] = { 7, 14, -62, 647 },
			["Lilfeather|shekzeer"] = { 12, 7, 55, 647 },
			["Hitofzaza|shekzeer"] = { 12, 5, 57, 697 },
			["Rodnichekx|shekzeer"] = { 12, 5, 90, 698 },
			["Прокнула|flamegor"] = { 8, 8, 51, 827 },
			["Шаманнутая|flamegor"] = { 8, 8, 100, 872 },
			["Cõmbustz|shekzeer"] = { 7, 7, 31, 749 },
			["Rainbowrider|shekzeer"] = { 7, 7, 12, 749 },
			["Yezze|garalon"] = { 10, 4, 100, 741 },
			["Xpa|everlook"] = { 7, 3, 27, 558 },
			["Dersdog|shekzeer"] = { 4, 5, -5, 523 },
			["Sofear|everlook"] = { 5, 3, -6, 864 },
			["Вполпинка|flamegor"] = { 3, 5, -18, 647 },
			["Dkv|garalon"] = { 1, 6, -10, 858 },
			["Gódx|shekzeer"] = { 3, 4, -11, 632 },
			["Hopedieslast|shekzeer"] = { 6, 1, 46, 467 },
			["Paggi|shekzeer"] = { 3, 4, 55, 510 },
			["Tuffax|shekzeer"] = { 3, 4, 55, 511 },
			["Yhwatch|shekzeer"] = { 3, 4, -38, 718 },
			["Сенжермэн|flamegor"] = { 1, 6, -25, 925 },
			["Cuckmycoocon|shekzeer"] = { 0, 5, -20, 848 },
			["Kakalocko|shekzeer"] = { 2, 3, -2, 812 },
			["Legìlímens|auberdine"] = { 0, 5, -26, 700 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 5, 612 },
			["ßlinkd|shekzeer"] = { 3, 2, 11, 612 },
			["ßonnießlue|shekzeer"] = { 3, 2, -11, 735 },
			["Tilirao|mirage-raceway"] = { 0, 5, -17, 467 },
			["Triplepizza|shekzeer"] = { 0, 5, -24, 849 },
			["Batix|shekzeer"] = { 1, 3, -6, 702 },
			["Keyoo|shekzeer"] = { 3, 1, 21, 827 },
			["Luicya|everlook"] = { 0, 4, 0, 485 },
			["Дэрмейстер|flamegor"] = { 0, 4, -24, 752 },
			["Grumpyolbaby|shekzeer"] = { 3, 0, 20, 467 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -26, 719 },
			["Sumtinrother|shekzeer"] = { 0, 3, -26, 720 },
			["Zhili|hoptallus"] = { 2, 1, 20, 827 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 827 },
			["Angrycubanx|shekzeer"] = { 2, 0, 22, 1097 },
			["Cavitas|everlook"] = { 2, 0, 18, 720 },
			["Domnox|auberdine"] = { 0, 2, -14, 797 },
			["Ineo|shekzeer"] = { 0, 2, -14, 966 },
			["Madaurmada|shekzeer"] = { 0, 2, -17, 1007 },
			["Qwanya|shekzeer"] = { 2, 0, 35, 1075 },
			["Xuen|everlook"] = { 2, 0, 20, 647 },
			["Yezze|shekzeer"] = { 2, 0, 6, 973 },
			["Betix|shekzeer"] = { 0, 1, -9, 647 },
			["Jrabbit|shekzeer"] = { 0, 1, -1, 647 },
			["Nightstream|hoptallus"] = { 0, 1, -8, 827 },
			["Sapmere|auberdine"] = { 0, 1, -7, 808 },
			["Tchaktchac|auberdine"] = { 0, 1, -6, 797 },
			["Zirkniaq|shekzeer"] = { 0, 1, 0, 647 },
			["Сэнжер|flamegor"] = { 0, 1, -4, 740 },
		},
		[2] = {
			["Lazinka|norushen"] = { 19, 2, 61, 827 },
			["Skorpiys|norushen"] = { 20, 1, 68, 965 },
			["Inhale|hoptallus"] = { 0, 20, 0, 964 },
			["Screwella|firemaw"] = { 0, 17, 0, 827 },
			["Гаррош|flamegor"] = { 17, 0, 61, 827 },
			["Holylax|garalon"] = { 3, 1, 7, 827 },
			["Golmash|shekzeer"] = { 0, 3, -25, 827 },
			["Savexx|shekzeer"] = { 1, 0, 4, 827 },
			["ßenimãru|shekzeer"] = { 1, 0, 96, 891 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 966 },
		},
	},
}

