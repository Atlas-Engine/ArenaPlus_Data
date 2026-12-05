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
	built = 1796457625,
	builtText = "2026-12-05 03:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Zhili|hoptallus"] = { 0, 1, -3, 167 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 6, 2, 38, 347 },
			["Abdiwallahi|shekzeer"] = { 5, 1, 56, 347 },
			["Coldcofeesux|shekzeer"] = { 0, 1, -10, 347 },
			["Kakalocko|shekzeer"] = { 0, 1, -5, 276 },
			["Mistone|shekzeer"] = { 1, 0, 9, 277 },
			["Tilirao|mirage-raceway"] = { 0, 1, 0, 347 },
			["Zhili|hoptallus"] = { 0, 1, -3, 167 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Conservé|shekzeer"] = { 18, 12, 94, 475 },
			["Savexx|shekzeer"] = { 14, 14, 14, 455 },
			["Lemurians|garalon"] = { 10, 17, 73, 557 },
			["Abdiwallahi|shekzeer"] = { 19, 7, 164, 347 },
			["Frannkytv|shekzeer"] = { 11, 13, 5, 394 },
			["Zabir|everlook"] = { 14, 8, 73, 459 },
			["Reginalds|shekzeer"] = { 9, 11, -8, 606 },
			["Heyblinkin|shekzeer"] = { 8, 10, -2, 527 },
			["Xpa|everlook"] = { 8, 10, -76, 527 },
			["Kakalocko|shekzeer"] = { 3, 11, -26, 276 },
			["Khobkhunkrap|shekzeer"] = { 11, 3, 34, 707 },
			["Lilrooster|shekzeer"] = { 9, 5, 21, 347 },
			["Tilirao|mirage-raceway"] = { 4, 9, 28, 347 },
			["Сенжермэн|flamegor"] = { 4, 8, -35, 630 },
			["Marlk|shekzeer"] = { 6, 5, 26, 459 },
			["Ayvara|shekzeer"] = { 7, 3, 47, 556 },
			["Domnox|auberdine"] = { 2, 8, -7, 487 },
			["Mythrugun|shekzeer"] = { 7, 3, 47, 556 },
			["Thepríest|mirage-raceway"] = { 8, 0, 74, 636 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 8, 0, 171, 636 },
			["Tchaktchac|auberdine"] = { 1, 5, -1, 487 },
			["Alesant|shekzeer"] = { 1, 3, 5, 659 },
			["Betix|shekzeer"] = { 0, 4, -16, 685 },
			["Bikethiefx|shekzeer"] = { 3, 1, 63, 562 },
			["Coldcofeesux|shekzeer"] = { 1, 3, -7, 347 },
			["Sapmere|auberdine"] = { 1, 3, -7, 541 },
			["Mwaniel|auberdine"] = { 1, 2, 5, 519 },
			["Premanchan|everlook"] = { 0, 3, -27, 635 },
			["Wasabî|auberdine"] = { 1, 2, 4, 519 },
			["Deepshelter|shekzeer"] = { 0, 2, -11, 527 },
			["Lastà|everlook"] = { 0, 2, -24, 634 },
			["Nightstream|hoptallus"] = { 1, 1, 16, 527 },
			["Ñqqa|shekzeer"] = { 0, 2, 0, 581 },
			["Zhili|hoptallus"] = { 0, 2, -4, 167 },
			["Zirkniaq|shekzeer"] = { 1, 1, 9, 527 },
			["Fünfgizelp|everlook"] = { 0, 1, 0, 659 },
			["Kalreth|shekzeer"] = { 0, 1, -11, 527 },
			["Ludiwig|shekzeer"] = { 0, 1, -5, 653 },
			["Mistone|shekzeer"] = { 1, 0, 9, 277 },
			["Seera|shekzeer"] = { 0, 1, -11, 551 },
		},
		[2] = {
			["Golmash|shekzeer"] = { 0, 6, -55, 707 },
			["Holylax|garalon"] = { 6, 0, 23, 707 },
			["Рыкай|flamegor"] = { 6, 0, 67, 707 },
			["Arabicano|shekzeer"] = { 1, 0, 24, 707 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Conservé|shekzeer"] = { 18, 12, 94, 475 },
			["Savexx|shekzeer"] = { 14, 14, 14, 455 },
			["Lemurians|garalon"] = { 10, 17, 73, 557 },
			["Abdiwallahi|shekzeer"] = { 19, 7, 164, 347 },
			["Frannkytv|shekzeer"] = { 11, 14, 0, 394 },
			["Zabir|everlook"] = { 14, 8, 73, 459 },
			["Reginalds|shekzeer"] = { 9, 11, -8, 606 },
			["Heyblinkin|shekzeer"] = { 8, 10, -2, 527 },
			["Xpa|everlook"] = { 8, 10, -76, 527 },
			["Kakalocko|shekzeer"] = { 3, 11, -26, 276 },
			["Khobkhunkrap|shekzeer"] = { 11, 3, 34, 707 },
			["Lilrooster|shekzeer"] = { 9, 5, 21, 347 },
			["Tilirao|mirage-raceway"] = { 4, 9, 28, 347 },
			["Сенжермэн|flamegor"] = { 4, 8, -35, 630 },
			["Marlk|shekzeer"] = { 6, 5, 26, 459 },
			["Ayvara|shekzeer"] = { 7, 3, 47, 556 },
			["Domnox|auberdine"] = { 2, 8, -7, 487 },
			["Mythrugun|shekzeer"] = { 7, 3, 47, 556 },
			["Thepríest|mirage-raceway"] = { 8, 0, 74, 636 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 8, 0, 171, 636 },
			["Brazqrx|shekzeer"] = { 2, 4, -29, 778 },
			["Tchaktchac|auberdine"] = { 1, 5, -1, 487 },
			["Alesant|shekzeer"] = { 1, 3, 5, 659 },
			["Betix|shekzeer"] = { 0, 4, -16, 685 },
			["Bikethiefx|shekzeer"] = { 3, 1, 63, 562 },
			["Coldcofeesux|shekzeer"] = { 1, 3, -7, 347 },
			["Sapmere|auberdine"] = { 1, 3, -7, 541 },
			["Mwaniel|auberdine"] = { 1, 2, 5, 519 },
			["Premanchan|everlook"] = { 0, 3, -27, 635 },
			["Wasabî|auberdine"] = { 1, 2, 4, 519 },
			["Bakomba|shekzeer"] = { 2, 0, 10, 805 },
			["Deepshelter|shekzeer"] = { 0, 2, -11, 527 },
			["Lastà|everlook"] = { 0, 2, -24, 634 },
			["Nightstream|hoptallus"] = { 1, 1, 16, 527 },
			["Ñqqa|shekzeer"] = { 0, 2, 0, 581 },
			["Zhili|hoptallus"] = { 0, 2, -4, 167 },
			["Zirkniaq|shekzeer"] = { 1, 1, 9, 527 },
			["Flárin|shekzeer"] = { 1, 0, 6, 827 },
			["Flárín|shekzeer"] = { 1, 0, 4, 846 },
			["Fünfgizelp|everlook"] = { 0, 1, 0, 659 },
			["Kalreth|shekzeer"] = { 0, 1, -11, 527 },
			["Ludiwig|shekzeer"] = { 0, 1, -5, 653 },
			["Mistone|shekzeer"] = { 1, 0, 9, 277 },
			["Seera|shekzeer"] = { 0, 1, -11, 551 },
		},
		[2] = {
			["Golmash|shekzeer"] = { 3, 11, -85, 707 },
			["Inhale|hoptallus"] = { 3, 11, 288, 832 },
			["Longshen|everlook"] = { 3, 11, 287, 833 },
			["Рыкай|flamegor"] = { 11, 1, 143, 707 },
			["Holylax|garalon"] = { 9, 1, 36, 707 },
			["Aramorth|mirage-raceway"] = { 5, 1, 22, 887 },
			["Bulba|auberdine"] = { 0, 3, 0, 953 },
			["Cendriier|auberdine"] = { 0, 3, 0, 912 },
			["Tamr|auberdine"] = { 0, 3, 0, 904 },
			["Skorpiys|norushen"] = { 2, 0, 10, 891 },
			["Therealfq|shekzeer"] = { 1, 1, -14, 838 },
			["Angrycubanx|shekzeer"] = { 1, 0, 1, 914 },
			["Arabicano|shekzeer"] = { 1, 0, 24, 707 },
			["Derxi|shekzeer"] = { 0, 1, 0, 843 },
			["Flárin|shekzeer"] = { 1, 0, 21, 827 },
			["Snaredog|shekzeer"] = { 1, 0, 22, 910 },
		},
	},
}

