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
	built = 1796382042,
	builtText = "2026-12-04 06:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Marlk|shekzeer"] = { 25, 11, 21, 528 },
			["Savexx|shekzeer"] = { 13, 12, -20, 562 },
			["Andysgone|shekzeer"] = { 7, 14, -62, 710 },
			["Frannkytv|shekzeer"] = { 11, 10, -30, 528 },
			["Kobra|shekzeer"] = { 7, 14, -62, 708 },
			["Lilfeather|shekzeer"] = { 11, 7, 43, 708 },
			["Xpa|everlook"] = { 7, 3, 27, 618 },
			["Dersdog|shekzeer"] = { 4, 5, -5, 584 },
			["Вполпинка|flamegor"] = { 3, 5, -18, 708 },
			["Gódx|shekzeer"] = { 3, 4, -11, 692 },
			["Paggi|shekzeer"] = { 3, 4, 55, 570 },
			["Tuffax|shekzeer"] = { 3, 4, 55, 571 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 5, 672 },
			["ßlinkd|shekzeer"] = { 3, 2, 11, 673 },
			["Tilirao|mirage-raceway"] = { 0, 5, -17, 528 },
			["Luicya|everlook"] = { 0, 4, 0, 545 },
			["Grumpyolbaby|shekzeer"] = { 3, 0, 20, 528 },
			["Hopedieslast|shekzeer"] = { 3, 0, 25, 528 },
			["Xuen|everlook"] = { 2, 0, 20, 708 },
			["Betix|shekzeer"] = { 0, 1, -9, 708 },
			["Jrabbit|shekzeer"] = { 0, 1, -1, 708 },
			["Zirkniaq|shekzeer"] = { 0, 1, 0, 708 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Marlk|shekzeer"] = { 25, 11, 21, 528 },
			["Savexx|shekzeer"] = { 18, 15, -16, 562 },
			["Andysgone|shekzeer"] = { 7, 14, -62, 710 },
			["Frannkytv|shekzeer"] = { 11, 10, -30, 528 },
			["Kobra|shekzeer"] = { 7, 14, -62, 708 },
			["Lilfeather|shekzeer"] = { 12, 7, 55, 708 },
			["Hitofzaza|shekzeer"] = { 12, 5, 57, 758 },
			["Rodnichekx|shekzeer"] = { 12, 5, 90, 759 },
			["Прокнула|flamegor"] = { 8, 8, 51, 888 },
			["Шаманнутая|flamegor"] = { 8, 8, 100, 932 },
			["Cõmbustz|shekzeer"] = { 7, 7, 31, 809 },
			["Rainbowrider|shekzeer"] = { 7, 7, 12, 809 },
			["Yezze|garalon"] = { 10, 4, 100, 801 },
			["Xpa|everlook"] = { 7, 3, 27, 618 },
			["Dersdog|shekzeer"] = { 4, 5, -5, 584 },
			["Sofear|everlook"] = { 5, 3, -6, 924 },
			["Вполпинка|flamegor"] = { 3, 5, -18, 708 },
			["Dkv|garalon"] = { 1, 6, -10, 918 },
			["Gódx|shekzeer"] = { 3, 4, -11, 692 },
			["Hopedieslast|shekzeer"] = { 6, 1, 46, 528 },
			["Paggi|shekzeer"] = { 3, 4, 55, 570 },
			["Tuffax|shekzeer"] = { 3, 4, 55, 571 },
			["Yhwatch|shekzeer"] = { 3, 4, -38, 779 },
			["Сенжермэн|flamegor"] = { 1, 6, -25, 985 },
			["Cuckmycoocon|shekzeer"] = { 0, 5, -20, 908 },
			["Kakalocko|shekzeer"] = { 2, 3, -2, 872 },
			["Legìlímens|auberdine"] = { 0, 5, -26, 760 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 5, 672 },
			["ßlinkd|shekzeer"] = { 3, 2, 11, 673 },
			["ßonnießlue|shekzeer"] = { 3, 2, -11, 796 },
			["Tilirao|mirage-raceway"] = { 0, 5, -17, 528 },
			["Triplepizza|shekzeer"] = { 0, 5, -24, 909 },
			["Batix|shekzeer"] = { 1, 3, -6, 762 },
			["Keyoo|shekzeer"] = { 3, 1, 21, 888 },
			["Luicya|everlook"] = { 0, 4, 0, 545 },
			["Дэрмейстер|flamegor"] = { 0, 4, -24, 813 },
			["Grumpyolbaby|shekzeer"] = { 3, 0, 20, 528 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -26, 779 },
			["Sumtinrother|shekzeer"] = { 0, 3, -26, 780 },
			["Zhili|hoptallus"] = { 2, 1, 20, 888 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 888 },
			["Angrycubanx|shekzeer"] = { 2, 0, 22, 1157 },
			["Cavitas|everlook"] = { 2, 0, 18, 780 },
			["Domnox|auberdine"] = { 0, 2, -14, 857 },
			["Ineo|shekzeer"] = { 0, 2, -14, 1026 },
			["Madaurmada|shekzeer"] = { 0, 2, -17, 1068 },
			["Qwanya|shekzeer"] = { 2, 0, 35, 1135 },
			["Xuen|everlook"] = { 2, 0, 20, 708 },
			["Yezze|shekzeer"] = { 2, 0, 6, 1033 },
			["Betix|shekzeer"] = { 0, 1, -9, 708 },
			["Jrabbit|shekzeer"] = { 0, 1, -1, 708 },
			["Nightstream|hoptallus"] = { 0, 1, -8, 888 },
			["Sapmere|auberdine"] = { 0, 1, -7, 868 },
			["Tchaktchac|auberdine"] = { 0, 1, -6, 857 },
			["Zirkniaq|shekzeer"] = { 0, 1, 0, 708 },
			["Сэнжер|flamegor"] = { 0, 1, -4, 800 },
		},
		[2] = {
			["Lazinka|norushen"] = { 19, 2, 61, 888 },
			["Skorpiys|norushen"] = { 20, 1, 68, 1025 },
			["Inhale|hoptallus"] = { 0, 20, 0, 1024 },
			["Screwella|firemaw"] = { 0, 17, 0, 888 },
			["Гаррош|flamegor"] = { 17, 0, 61, 888 },
			["Holylax|garalon"] = { 3, 1, 7, 888 },
			["Golmash|shekzeer"] = { 0, 3, -25, 888 },
			["Savexx|shekzeer"] = { 1, 0, 4, 888 },
			["ßenimãru|shekzeer"] = { 1, 0, 96, 951 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 1026 },
		},
	},
}

