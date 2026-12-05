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
	built = 1796461224,
	builtText = "2026-12-05 04:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Kakalocko|shekzeer"] = { 0, 1, -5, 336 },
			["Mistone|shekzeer"] = { 1, 0, 9, 337 },
			["Zhili|hoptallus"] = { 0, 1, -3, 227 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lemurians|garalon"] = { 10, 16, 74, 617 },
			["Savexx|shekzeer"] = { 12, 8, 42, 515 },
			["Frannkytv|shekzeer"] = { 11, 8, 45, 454 },
			["Reginalds|shekzeer"] = { 9, 10, -5, 666 },
			["Conservé|shekzeer"] = { 13, 5, 106, 535 },
			["Heyblinkin|shekzeer"] = { 8, 10, -2, 587 },
			["Xpa|everlook"] = { 8, 10, -76, 587 },
			["Kakalocko|shekzeer"] = { 3, 11, -26, 336 },
			["Lilrooster|shekzeer"] = { 9, 5, 21, 407 },
			["Tilirao|mirage-raceway"] = { 4, 9, 28, 407 },
			["Zabir|everlook"] = { 10, 3, 91, 519 },
			["Abdiwallahi|shekzeer"] = { 8, 4, 55, 407 },
			["Сенжермэн|flamegor"] = { 4, 8, -35, 690 },
			["Marlk|shekzeer"] = { 6, 5, 26, 519 },
			["Ayvara|shekzeer"] = { 7, 3, 47, 616 },
			["Domnox|auberdine"] = { 2, 8, -7, 547 },
			["Mythrugun|shekzeer"] = { 7, 3, 47, 616 },
			["Thepríest|mirage-raceway"] = { 8, 0, 74, 696 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 8, 0, 171, 696 },
			["Tchaktchac|auberdine"] = { 1, 5, -1, 547 },
			["Alesant|shekzeer"] = { 1, 3, 5, 719 },
			["Bikethiefx|shekzeer"] = { 3, 1, 63, 622 },
			["Coldcofeesux|shekzeer"] = { 1, 3, -7, 407 },
			["Sapmere|auberdine"] = { 1, 3, -7, 601 },
			["Mwaniel|auberdine"] = { 1, 2, 5, 579 },
			["Premanchan|everlook"] = { 0, 3, -27, 695 },
			["Wasabî|auberdine"] = { 1, 2, 4, 579 },
			["Deepshelter|shekzeer"] = { 0, 2, -11, 587 },
			["Lastà|everlook"] = { 0, 2, -24, 694 },
			["Nightstream|hoptallus"] = { 1, 1, 16, 587 },
			["Ñqqa|shekzeer"] = { 0, 2, 0, 641 },
			["Zhili|hoptallus"] = { 0, 2, -4, 227 },
			["Zirkniaq|shekzeer"] = { 1, 1, 9, 587 },
			["Fünfgizelp|everlook"] = { 0, 1, 0, 719 },
			["Kalreth|shekzeer"] = { 0, 1, -11, 587 },
			["Ludiwig|shekzeer"] = { 0, 1, -5, 713 },
			["Mistone|shekzeer"] = { 1, 0, 9, 337 },
			["Seera|shekzeer"] = { 0, 1, -11, 611 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Conservé|shekzeer"] = { 18, 12, 94, 535 },
			["Savexx|shekzeer"] = { 14, 14, 14, 515 },
			["Lemurians|garalon"] = { 10, 17, 73, 617 },
			["Abdiwallahi|shekzeer"] = { 19, 7, 164, 407 },
			["Frannkytv|shekzeer"] = { 11, 14, 0, 454 },
			["Zabir|everlook"] = { 14, 8, 73, 519 },
			["Reginalds|shekzeer"] = { 9, 11, -8, 666 },
			["Heyblinkin|shekzeer"] = { 8, 10, -2, 587 },
			["Xpa|everlook"] = { 8, 10, -76, 587 },
			["Kakalocko|shekzeer"] = { 3, 11, -26, 336 },
			["Khobkhunkrap|shekzeer"] = { 11, 3, 34, 767 },
			["Lilrooster|shekzeer"] = { 9, 5, 21, 407 },
			["Tilirao|mirage-raceway"] = { 4, 9, 28, 407 },
			["Сенжермэн|flamegor"] = { 4, 8, -35, 690 },
			["Marlk|shekzeer"] = { 6, 5, 26, 519 },
			["Ayvara|shekzeer"] = { 7, 3, 47, 616 },
			["Domnox|auberdine"] = { 2, 8, -7, 547 },
			["Mythrugun|shekzeer"] = { 7, 3, 47, 616 },
			["Thepríest|mirage-raceway"] = { 8, 0, 74, 696 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 8, 0, 171, 696 },
			["Brazqrx|shekzeer"] = { 2, 4, -29, 838 },
			["Tchaktchac|auberdine"] = { 1, 5, -1, 547 },
			["Alesant|shekzeer"] = { 1, 3, 5, 719 },
			["Betix|shekzeer"] = { 0, 4, -16, 745 },
			["Bikethiefx|shekzeer"] = { 3, 1, 63, 622 },
			["Coldcofeesux|shekzeer"] = { 1, 3, -7, 407 },
			["Sapmere|auberdine"] = { 1, 3, -7, 601 },
			["Mwaniel|auberdine"] = { 1, 2, 5, 579 },
			["Premanchan|everlook"] = { 0, 3, -27, 695 },
			["Wasabî|auberdine"] = { 1, 2, 4, 579 },
			["Bakomba|shekzeer"] = { 2, 0, 10, 865 },
			["Deepshelter|shekzeer"] = { 0, 2, -11, 587 },
			["Lastà|everlook"] = { 0, 2, -24, 694 },
			["Nightstream|hoptallus"] = { 1, 1, 16, 587 },
			["Ñqqa|shekzeer"] = { 0, 2, 0, 641 },
			["Zhili|hoptallus"] = { 0, 2, -4, 227 },
			["Zirkniaq|shekzeer"] = { 1, 1, 9, 587 },
			["Flárin|shekzeer"] = { 1, 0, 6, 887 },
			["Flárín|shekzeer"] = { 1, 0, 4, 906 },
			["Fünfgizelp|everlook"] = { 0, 1, 0, 719 },
			["Kalreth|shekzeer"] = { 0, 1, -11, 587 },
			["Ludiwig|shekzeer"] = { 0, 1, -5, 713 },
			["Mistone|shekzeer"] = { 1, 0, 9, 337 },
			["Seera|shekzeer"] = { 0, 1, -11, 611 },
		},
		[2] = {
			["Golmash|shekzeer"] = { 3, 11, -85, 767 },
			["Inhale|hoptallus"] = { 3, 11, 288, 892 },
			["Longshen|everlook"] = { 3, 11, 287, 893 },
			["Рыкай|flamegor"] = { 11, 1, 143, 767 },
			["Holylax|garalon"] = { 9, 1, 36, 767 },
			["Aramorth|mirage-raceway"] = { 5, 1, 22, 947 },
			["Bulba|auberdine"] = { 0, 3, 0, 1013 },
			["Cendriier|auberdine"] = { 0, 3, 0, 972 },
			["Tamr|auberdine"] = { 0, 3, 0, 964 },
			["Skorpiys|norushen"] = { 2, 0, 10, 951 },
			["Therealfq|shekzeer"] = { 1, 1, -14, 898 },
			["Angrycubanx|shekzeer"] = { 1, 0, 1, 974 },
			["Arabicano|shekzeer"] = { 1, 0, 24, 767 },
			["Derxi|shekzeer"] = { 0, 1, 0, 903 },
			["Flárin|shekzeer"] = { 1, 0, 21, 887 },
			["Snaredog|shekzeer"] = { 1, 0, 22, 970 },
		},
	},
}

