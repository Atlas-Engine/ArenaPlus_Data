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
	built = 1796374833,
	builtText = "2026-12-04 04:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Marlk|shekzeer"] = { 25, 11, 21, 408 },
			["Savexx|shekzeer"] = { 13, 12, -20, 442 },
			["Andysgone|shekzeer"] = { 7, 14, -62, 590 },
			["Frannkytv|shekzeer"] = { 11, 10, -30, 408 },
			["Kobra|shekzeer"] = { 7, 14, -62, 588 },
			["Lilfeather|shekzeer"] = { 11, 7, 43, 588 },
			["Hitofzaza|shekzeer"] = { 10, 5, 34, 637 },
			["Rodnichekx|shekzeer"] = { 10, 5, 61, 638 },
			["Cõmbustz|shekzeer"] = { 7, 7, 31, 689 },
			["Rainbowrider|shekzeer"] = { 7, 7, 12, 689 },
			["Yezze|garalon"] = { 9, 4, 85, 681 },
			["Xpa|everlook"] = { 7, 3, 27, 498 },
			["Dersdog|shekzeer"] = { 4, 5, -5, 463 },
			["Вполпинка|flamegor"] = { 3, 5, -18, 588 },
			["Gódx|shekzeer"] = { 3, 4, -11, 572 },
			["Paggi|shekzeer"] = { 3, 4, 55, 450 },
			["Tuffax|shekzeer"] = { 3, 4, 55, 451 },
			["Legìlímens|auberdine"] = { 0, 5, -26, 640 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 5, 552 },
			["ßlinkd|shekzeer"] = { 3, 2, 11, 552 },
			["ßonnießlue|shekzeer"] = { 3, 2, -11, 675 },
			["Tilirao|mirage-raceway"] = { 0, 5, -17, 408 },
			["Yhwatch|shekzeer"] = { 3, 2, -7, 658 },
			["Batix|shekzeer"] = { 1, 3, -6, 642 },
			["Luicya|everlook"] = { 0, 4, 0, 425 },
			["Дэрмейстер|flamegor"] = { 0, 4, -24, 692 },
			["Grumpyolbaby|shekzeer"] = { 3, 0, 20, 408 },
			["Hopedieslast|shekzeer"] = { 3, 0, 25, 408 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -26, 659 },
			["Sumtinrother|shekzeer"] = { 0, 3, -26, 660 },
			["Cavitas|everlook"] = { 2, 0, 18, 660 },
			["Xuen|everlook"] = { 2, 0, 20, 588 },
			["Betix|shekzeer"] = { 0, 1, -9, 588 },
			["Jrabbit|shekzeer"] = { 0, 1, -1, 588 },
			["Zirkniaq|shekzeer"] = { 0, 1, 0, 588 },
			["Сэнжер|flamegor"] = { 0, 1, -4, 680 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Marlk|shekzeer"] = { 25, 11, 21, 408 },
			["Savexx|shekzeer"] = { 18, 15, -16, 442 },
			["Andysgone|shekzeer"] = { 7, 14, -62, 590 },
			["Frannkytv|shekzeer"] = { 11, 10, -30, 408 },
			["Kobra|shekzeer"] = { 7, 14, -62, 588 },
			["Lilfeather|shekzeer"] = { 12, 7, 55, 588 },
			["Hitofzaza|shekzeer"] = { 12, 5, 57, 637 },
			["Rodnichekx|shekzeer"] = { 12, 5, 90, 638 },
			["Прокнула|flamegor"] = { 8, 8, 51, 768 },
			["Шаманнутая|flamegor"] = { 8, 8, 100, 812 },
			["Cõmbustz|shekzeer"] = { 7, 7, 31, 689 },
			["Rainbowrider|shekzeer"] = { 7, 7, 12, 689 },
			["Yezze|garalon"] = { 10, 4, 100, 681 },
			["Xpa|everlook"] = { 7, 3, 27, 498 },
			["Dersdog|shekzeer"] = { 4, 5, -5, 463 },
			["Sofear|everlook"] = { 5, 3, -6, 804 },
			["Вполпинка|flamegor"] = { 3, 5, -18, 588 },
			["Dkv|garalon"] = { 1, 6, -10, 798 },
			["Gódx|shekzeer"] = { 3, 4, -11, 572 },
			["Hopedieslast|shekzeer"] = { 6, 1, 46, 408 },
			["Paggi|shekzeer"] = { 3, 4, 55, 450 },
			["Tuffax|shekzeer"] = { 3, 4, 55, 451 },
			["Yhwatch|shekzeer"] = { 3, 4, -38, 658 },
			["Сенжермэн|flamegor"] = { 1, 6, -25, 865 },
			["Cuckmycoocon|shekzeer"] = { 0, 5, -20, 788 },
			["Kakalocko|shekzeer"] = { 2, 3, -2, 752 },
			["Legìlímens|auberdine"] = { 0, 5, -26, 640 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 5, 552 },
			["ßlinkd|shekzeer"] = { 3, 2, 11, 552 },
			["ßonnießlue|shekzeer"] = { 3, 2, -11, 675 },
			["Tilirao|mirage-raceway"] = { 0, 5, -17, 408 },
			["Triplepizza|shekzeer"] = { 0, 5, -24, 789 },
			["Batix|shekzeer"] = { 1, 3, -6, 642 },
			["Keyoo|shekzeer"] = { 3, 1, 21, 768 },
			["Luicya|everlook"] = { 0, 4, 0, 425 },
			["Дэрмейстер|flamegor"] = { 0, 4, -24, 692 },
			["Grumpyolbaby|shekzeer"] = { 3, 0, 20, 408 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -26, 659 },
			["Sumtinrother|shekzeer"] = { 0, 3, -26, 660 },
			["Zhili|hoptallus"] = { 2, 1, 20, 768 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 768 },
			["Angrycubanx|shekzeer"] = { 2, 0, 22, 1037 },
			["Cavitas|everlook"] = { 2, 0, 18, 660 },
			["Domnox|auberdine"] = { 0, 2, -14, 737 },
			["Ineo|shekzeer"] = { 0, 2, -14, 906 },
			["Madaurmada|shekzeer"] = { 0, 2, -17, 948 },
			["Qwanya|shekzeer"] = { 2, 0, 35, 1015 },
			["Xuen|everlook"] = { 2, 0, 20, 588 },
			["Yezze|shekzeer"] = { 2, 0, 6, 913 },
			["Betix|shekzeer"] = { 0, 1, -9, 588 },
			["Jrabbit|shekzeer"] = { 0, 1, -1, 588 },
			["Nightstream|hoptallus"] = { 0, 1, -8, 768 },
			["Sapmere|auberdine"] = { 0, 1, -7, 748 },
			["Tchaktchac|auberdine"] = { 0, 1, -6, 737 },
			["Zirkniaq|shekzeer"] = { 0, 1, 0, 588 },
			["Сэнжер|flamegor"] = { 0, 1, -4, 680 },
		},
		[2] = {
			["Lazinka|norushen"] = { 19, 2, 61, 768 },
			["Skorpiys|norushen"] = { 20, 1, 68, 905 },
			["Inhale|hoptallus"] = { 0, 20, 0, 904 },
			["Screwella|firemaw"] = { 0, 17, 0, 768 },
			["Гаррош|flamegor"] = { 17, 0, 61, 768 },
			["Holylax|garalon"] = { 3, 1, 7, 768 },
			["Golmash|shekzeer"] = { 0, 3, -25, 768 },
			["Savexx|shekzeer"] = { 1, 0, 4, 768 },
			["ßenimãru|shekzeer"] = { 1, 0, 96, 831 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 906 },
		},
	},
}

