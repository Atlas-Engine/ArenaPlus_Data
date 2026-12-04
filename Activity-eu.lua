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
	built = 1796371223,
	builtText = "2026-12-04 03:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 11, 10, -30, 347 },
			["Marlk|shekzeer"] = { 11, 10, -76, 347 },
			["Grumpyolbaby|shekzeer"] = { 3, 0, 20, 347 },
			["Hopedieslast|shekzeer"] = { 3, 0, 25, 347 },
			["Tilirao|mirage-raceway"] = { 0, 2, -8, 347 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Marlk|shekzeer"] = { 25, 11, 21, 347 },
			["Savexx|shekzeer"] = { 18, 15, -16, 382 },
			["Andysgone|shekzeer"] = { 7, 14, -62, 530 },
			["Frannkytv|shekzeer"] = { 11, 10, -30, 347 },
			["Kobra|shekzeer"] = { 7, 14, -62, 527 },
			["Lilfeather|shekzeer"] = { 12, 7, 55, 527 },
			["Hitofzaza|shekzeer"] = { 12, 5, 57, 577 },
			["Rodnichekx|shekzeer"] = { 12, 5, 90, 578 },
			["Прокнула|flamegor"] = { 8, 8, 51, 707 },
			["Cõmbustz|shekzeer"] = { 7, 7, 31, 629 },
			["Rainbowrider|shekzeer"] = { 7, 7, 12, 628 },
			["Yezze|garalon"] = { 10, 4, 100, 621 },
			["Xpa|everlook"] = { 7, 3, 27, 437 },
			["Dersdog|shekzeer"] = { 4, 5, -5, 403 },
			["Вполпинка|flamegor"] = { 3, 5, -18, 527 },
			["Gódx|shekzeer"] = { 3, 4, -11, 511 },
			["Hopedieslast|shekzeer"] = { 6, 1, 46, 347 },
			["Paggi|shekzeer"] = { 3, 4, 55, 390 },
			["Tuffax|shekzeer"] = { 3, 4, 55, 391 },
			["Legìlímens|auberdine"] = { 0, 5, -26, 580 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 5, 492 },
			["ßlinkd|shekzeer"] = { 3, 2, 11, 492 },
			["ßonnießlue|shekzeer"] = { 3, 2, -11, 615 },
			["Tilirao|mirage-raceway"] = { 0, 5, -17, 347 },
			["Yhwatch|shekzeer"] = { 3, 2, -7, 598 },
			["Batix|shekzeer"] = { 1, 3, -6, 582 },
			["Keyoo|shekzeer"] = { 3, 1, 21, 707 },
			["Luicya|everlook"] = { 0, 4, 0, 365 },
			["Дэрмейстер|flamegor"] = { 0, 4, -24, 632 },
			["Grumpyolbaby|shekzeer"] = { 3, 0, 20, 347 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -26, 599 },
			["Sumtinrother|shekzeer"] = { 0, 3, -26, 600 },
			["Zhili|hoptallus"] = { 2, 1, 20, 707 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 707 },
			["Cavitas|everlook"] = { 2, 0, 18, 599 },
			["Domnox|auberdine"] = { 0, 2, -14, 677 },
			["Xuen|everlook"] = { 2, 0, 20, 527 },
			["Betix|shekzeer"] = { 0, 1, -9, 527 },
			["Jrabbit|shekzeer"] = { 0, 1, -1, 527 },
			["Kakalocko|shekzeer"] = { 0, 1, -2, 692 },
			["Nightstream|hoptallus"] = { 0, 1, -8, 707 },
			["Sapmere|auberdine"] = { 0, 1, -7, 688 },
			["Tchaktchac|auberdine"] = { 0, 1, -6, 677 },
			["Zirkniaq|shekzeer"] = { 0, 1, 0, 527 },
			["Сэнжер|flamegor"] = { 0, 1, -4, 620 },
		},
		[2] = {
			["Lazinka|norushen"] = { 5, 1, 9, 707 },
			["Holylax|garalon"] = { 3, 1, 7, 707 },
			["Golmash|shekzeer"] = { 0, 3, -25, 707 },
			["Screwella|firemaw"] = { 0, 2, 0, 707 },
			["Гаррош|flamegor"] = { 2, 0, 6, 707 },
			["Savexx|shekzeer"] = { 1, 0, 4, 707 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Marlk|shekzeer"] = { 25, 11, 21, 347 },
			["Savexx|shekzeer"] = { 18, 15, -16, 382 },
			["Andysgone|shekzeer"] = { 7, 14, -62, 530 },
			["Frannkytv|shekzeer"] = { 11, 10, -30, 347 },
			["Kobra|shekzeer"] = { 7, 14, -62, 527 },
			["Lilfeather|shekzeer"] = { 12, 7, 55, 527 },
			["Hitofzaza|shekzeer"] = { 12, 5, 57, 577 },
			["Rodnichekx|shekzeer"] = { 12, 5, 90, 578 },
			["Прокнула|flamegor"] = { 8, 8, 51, 707 },
			["Шаманнутая|flamegor"] = { 8, 8, 100, 752 },
			["Cõmbustz|shekzeer"] = { 7, 7, 31, 629 },
			["Rainbowrider|shekzeer"] = { 7, 7, 12, 628 },
			["Yezze|garalon"] = { 10, 4, 100, 621 },
			["Xpa|everlook"] = { 7, 3, 27, 437 },
			["Dersdog|shekzeer"] = { 4, 5, -5, 403 },
			["Sofear|everlook"] = { 5, 3, -6, 744 },
			["Вполпинка|flamegor"] = { 3, 5, -18, 527 },
			["Dkv|garalon"] = { 1, 6, -10, 738 },
			["Gódx|shekzeer"] = { 3, 4, -11, 511 },
			["Hopedieslast|shekzeer"] = { 6, 1, 46, 347 },
			["Paggi|shekzeer"] = { 3, 4, 55, 390 },
			["Tuffax|shekzeer"] = { 3, 4, 55, 391 },
			["Yhwatch|shekzeer"] = { 3, 4, -38, 598 },
			["Сенжермэн|flamegor"] = { 1, 6, -25, 805 },
			["Cuckmycoocon|shekzeer"] = { 0, 5, -20, 728 },
			["Kakalocko|shekzeer"] = { 2, 3, -2, 692 },
			["Legìlímens|auberdine"] = { 0, 5, -26, 580 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 5, 492 },
			["ßlinkd|shekzeer"] = { 3, 2, 11, 492 },
			["ßonnießlue|shekzeer"] = { 3, 2, -11, 615 },
			["Tilirao|mirage-raceway"] = { 0, 5, -17, 347 },
			["Triplepizza|shekzeer"] = { 0, 5, -24, 729 },
			["Batix|shekzeer"] = { 1, 3, -6, 582 },
			["Keyoo|shekzeer"] = { 3, 1, 21, 707 },
			["Luicya|everlook"] = { 0, 4, 0, 365 },
			["Дэрмейстер|flamegor"] = { 0, 4, -24, 632 },
			["Grumpyolbaby|shekzeer"] = { 3, 0, 20, 347 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -26, 599 },
			["Sumtinrother|shekzeer"] = { 0, 3, -26, 600 },
			["Zhili|hoptallus"] = { 2, 1, 20, 707 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 707 },
			["Angrycubanx|shekzeer"] = { 2, 0, 22, 977 },
			["Cavitas|everlook"] = { 2, 0, 18, 599 },
			["Domnox|auberdine"] = { 0, 2, -14, 677 },
			["Ineo|shekzeer"] = { 0, 2, -14, 846 },
			["Madaurmada|shekzeer"] = { 0, 2, -17, 887 },
			["Qwanya|shekzeer"] = { 2, 0, 35, 955 },
			["Xuen|everlook"] = { 2, 0, 20, 527 },
			["Yezze|shekzeer"] = { 2, 0, 6, 852 },
			["Betix|shekzeer"] = { 0, 1, -9, 527 },
			["Jrabbit|shekzeer"] = { 0, 1, -1, 527 },
			["Nightstream|hoptallus"] = { 0, 1, -8, 707 },
			["Sapmere|auberdine"] = { 0, 1, -7, 688 },
			["Tchaktchac|auberdine"] = { 0, 1, -6, 677 },
			["Zirkniaq|shekzeer"] = { 0, 1, 0, 527 },
			["Сэнжер|flamegor"] = { 0, 1, -4, 620 },
		},
		[2] = {
			["Lazinka|norushen"] = { 19, 2, 61, 707 },
			["Skorpiys|norushen"] = { 20, 1, 68, 845 },
			["Inhale|hoptallus"] = { 0, 20, 0, 844 },
			["Screwella|firemaw"] = { 0, 17, 0, 707 },
			["Гаррош|flamegor"] = { 17, 0, 61, 707 },
			["Holylax|garalon"] = { 3, 1, 7, 707 },
			["Golmash|shekzeer"] = { 0, 3, -25, 707 },
			["Savexx|shekzeer"] = { 1, 0, 4, 707 },
			["ßenimãru|shekzeer"] = { 1, 0, 96, 771 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 846 },
		},
	},
}

