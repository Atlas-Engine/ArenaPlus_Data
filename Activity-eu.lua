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
	built = 1796450437,
	builtText = "2026-12-05 01:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Zhili|hoptallus"] = { 0, 1, -3, 48 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Kakalocko|shekzeer"] = { 0, 1, -5, 156 },
			["Mistone|shekzeer"] = { 1, 0, 9, 157 },
			["Zhili|hoptallus"] = { 0, 1, -3, 48 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Marlk|shekzeer"] = { 5, 4, 25, 339 },
			["Lilrooster|shekzeer"] = { 6, 2, 38, 228 },
			["Abdiwallahi|shekzeer"] = { 5, 1, 56, 228 },
			["Conservé|shekzeer"] = { 3, 2, 17, 355 },
			["Zabir|everlook"] = { 3, 2, 10, 340 },
			["Savexx|shekzeer"] = { 2, 2, 10, 335 },
			["Frannkytv|shekzeer"] = { 1, 1, 4, 274 },
			["Kakalocko|shekzeer"] = { 0, 2, -13, 156 },
			["Coldcofeesux|shekzeer"] = { 0, 1, -10, 228 },
			["Mistone|shekzeer"] = { 1, 0, 9, 157 },
			["Tilirao|mirage-raceway"] = { 0, 1, 0, 228 },
			["Zhili|hoptallus"] = { 0, 1, -3, 48 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Conservé|shekzeer"] = { 18, 12, 94, 355 },
			["Savexx|shekzeer"] = { 14, 14, 14, 335 },
			["Lemurians|garalon"] = { 10, 17, 73, 437 },
			["Abdiwallahi|shekzeer"] = { 19, 7, 164, 228 },
			["Frannkytv|shekzeer"] = { 11, 14, 0, 274 },
			["Zabir|everlook"] = { 14, 8, 73, 340 },
			["Reginalds|shekzeer"] = { 9, 11, -8, 486 },
			["Heyblinkin|shekzeer"] = { 8, 10, -2, 408 },
			["Xpa|everlook"] = { 8, 10, -76, 408 },
			["Kakalocko|shekzeer"] = { 3, 11, -26, 156 },
			["Khobkhunkrap|shekzeer"] = { 11, 3, 34, 588 },
			["Lilrooster|shekzeer"] = { 9, 5, 21, 228 },
			["Tilirao|mirage-raceway"] = { 4, 9, 28, 228 },
			["Сенжермэн|flamegor"] = { 4, 8, -35, 510 },
			["Marlk|shekzeer"] = { 6, 5, 26, 339 },
			["Ayvara|shekzeer"] = { 7, 3, 47, 436 },
			["Domnox|auberdine"] = { 2, 8, -7, 367 },
			["Mythrugun|shekzeer"] = { 7, 3, 47, 436 },
			["Thepríest|mirage-raceway"] = { 8, 0, 74, 517 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 8, 0, 171, 517 },
			["Brazqrx|shekzeer"] = { 2, 4, -29, 658 },
			["Tchaktchac|auberdine"] = { 1, 5, -1, 367 },
			["Alesant|shekzeer"] = { 1, 3, 5, 539 },
			["Betix|shekzeer"] = { 0, 4, -16, 565 },
			["Bikethiefx|shekzeer"] = { 3, 1, 63, 443 },
			["Coldcofeesux|shekzeer"] = { 1, 3, -7, 228 },
			["Sapmere|auberdine"] = { 1, 3, -7, 421 },
			["Mwaniel|auberdine"] = { 1, 2, 5, 399 },
			["Premanchan|everlook"] = { 0, 3, -27, 515 },
			["Wasabî|auberdine"] = { 1, 2, 4, 399 },
			["Bakomba|shekzeer"] = { 2, 0, 10, 685 },
			["Deepshelter|shekzeer"] = { 0, 2, -11, 408 },
			["Lastà|everlook"] = { 0, 2, -24, 515 },
			["Nightstream|hoptallus"] = { 1, 1, 16, 408 },
			["Ñqqa|shekzeer"] = { 0, 2, 0, 461 },
			["Zhili|hoptallus"] = { 0, 2, -4, 48 },
			["Zirkniaq|shekzeer"] = { 1, 1, 9, 408 },
			["Flárin|shekzeer"] = { 1, 0, 6, 707 },
			["Fünfgizelp|everlook"] = { 0, 1, 0, 539 },
			["Kalreth|shekzeer"] = { 0, 1, -11, 408 },
			["Ludiwig|shekzeer"] = { 0, 1, -5, 533 },
			["Mistone|shekzeer"] = { 1, 0, 9, 157 },
			["Seera|shekzeer"] = { 0, 1, -11, 431 },
		},
		[2] = {
			["Inhale|hoptallus"] = { 0, 8, 0, 713 },
			["Golmash|shekzeer"] = { 0, 6, -55, 588 },
			["Holylax|garalon"] = { 6, 0, 23, 588 },
			["Longshen|everlook"] = { 0, 6, 0, 713 },
			["Рыкай|flamegor"] = { 6, 0, 67, 588 },
			["Arabicano|shekzeer"] = { 1, 0, 24, 588 },
			["Flárin|shekzeer"] = { 1, 0, 21, 707 },
			["Therealfq|shekzeer"] = { 0, 1, -16, 718 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Conservé|shekzeer"] = { 18, 12, 94, 355 },
			["Savexx|shekzeer"] = { 14, 14, 14, 335 },
			["Lemurians|garalon"] = { 10, 17, 73, 437 },
			["Abdiwallahi|shekzeer"] = { 19, 7, 164, 228 },
			["Frannkytv|shekzeer"] = { 11, 14, 0, 274 },
			["Zabir|everlook"] = { 14, 8, 73, 340 },
			["Reginalds|shekzeer"] = { 9, 11, -8, 486 },
			["Heyblinkin|shekzeer"] = { 8, 10, -2, 408 },
			["Xpa|everlook"] = { 8, 10, -76, 408 },
			["Kakalocko|shekzeer"] = { 3, 11, -26, 156 },
			["Khobkhunkrap|shekzeer"] = { 11, 3, 34, 588 },
			["Lilrooster|shekzeer"] = { 9, 5, 21, 228 },
			["Tilirao|mirage-raceway"] = { 4, 9, 28, 228 },
			["Сенжермэн|flamegor"] = { 4, 8, -35, 510 },
			["Marlk|shekzeer"] = { 6, 5, 26, 339 },
			["Ayvara|shekzeer"] = { 7, 3, 47, 436 },
			["Domnox|auberdine"] = { 2, 8, -7, 367 },
			["Mythrugun|shekzeer"] = { 7, 3, 47, 436 },
			["Thepríest|mirage-raceway"] = { 8, 0, 74, 517 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 8, 0, 171, 517 },
			["Brazqrx|shekzeer"] = { 2, 4, -29, 658 },
			["Tchaktchac|auberdine"] = { 1, 5, -1, 367 },
			["Alesant|shekzeer"] = { 1, 3, 5, 539 },
			["Betix|shekzeer"] = { 0, 4, -16, 565 },
			["Bikethiefx|shekzeer"] = { 3, 1, 63, 443 },
			["Coldcofeesux|shekzeer"] = { 1, 3, -7, 228 },
			["Sapmere|auberdine"] = { 1, 3, -7, 421 },
			["Mwaniel|auberdine"] = { 1, 2, 5, 399 },
			["Premanchan|everlook"] = { 0, 3, -27, 515 },
			["Wasabî|auberdine"] = { 1, 2, 4, 399 },
			["Bakomba|shekzeer"] = { 2, 0, 10, 685 },
			["Deepshelter|shekzeer"] = { 0, 2, -11, 408 },
			["Lastà|everlook"] = { 0, 2, -24, 515 },
			["Nightstream|hoptallus"] = { 1, 1, 16, 408 },
			["Ñqqa|shekzeer"] = { 0, 2, 0, 461 },
			["Zhili|hoptallus"] = { 0, 2, -4, 48 },
			["Zirkniaq|shekzeer"] = { 1, 1, 9, 408 },
			["Flárin|shekzeer"] = { 1, 0, 6, 707 },
			["Flárín|shekzeer"] = { 1, 0, 4, 726 },
			["Fünfgizelp|everlook"] = { 0, 1, 0, 539 },
			["Kalreth|shekzeer"] = { 0, 1, -11, 408 },
			["Ludiwig|shekzeer"] = { 0, 1, -5, 533 },
			["Mistone|shekzeer"] = { 1, 0, 9, 157 },
			["Seera|shekzeer"] = { 0, 1, -11, 431 },
		},
		[2] = {
			["Golmash|shekzeer"] = { 3, 11, -85, 588 },
			["Inhale|hoptallus"] = { 3, 11, 288, 713 },
			["Longshen|everlook"] = { 3, 11, 287, 713 },
			["Рыкай|flamegor"] = { 11, 1, 143, 588 },
			["Holylax|garalon"] = { 9, 1, 36, 588 },
			["Aramorth|mirage-raceway"] = { 5, 1, 22, 768 },
			["Bulba|auberdine"] = { 0, 3, 0, 833 },
			["Cendriier|auberdine"] = { 0, 3, 0, 792 },
			["Tamr|auberdine"] = { 0, 3, 0, 784 },
			["Skorpiys|norushen"] = { 2, 0, 10, 771 },
			["Therealfq|shekzeer"] = { 1, 1, -14, 718 },
			["Angrycubanx|shekzeer"] = { 1, 0, 1, 794 },
			["Arabicano|shekzeer"] = { 1, 0, 24, 588 },
			["Derxi|shekzeer"] = { 0, 1, 0, 723 },
			["Flárin|shekzeer"] = { 1, 0, 21, 707 },
			["Snaredog|shekzeer"] = { 1, 0, 22, 790 },
		},
	},
}

