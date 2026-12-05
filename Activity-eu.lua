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
	built = 1796454024,
	builtText = "2026-12-05 02:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Zhili|hoptallus"] = { 0, 1, -3, 107 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 6, 2, 38, 287 },
			["Abdiwallahi|shekzeer"] = { 5, 1, 56, 287 },
			["Frannkytv|shekzeer"] = { 1, 1, 4, 334 },
			["Coldcofeesux|shekzeer"] = { 0, 1, -10, 287 },
			["Kakalocko|shekzeer"] = { 0, 1, -5, 216 },
			["Mistone|shekzeer"] = { 1, 0, 9, 217 },
			["Tilirao|mirage-raceway"] = { 0, 1, 0, 287 },
			["Zhili|hoptallus"] = { 0, 1, -3, 107 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Conservé|shekzeer"] = { 18, 12, 94, 415 },
			["Savexx|shekzeer"] = { 14, 14, 14, 395 },
			["Lemurians|garalon"] = { 10, 17, 73, 497 },
			["Abdiwallahi|shekzeer"] = { 19, 7, 164, 287 },
			["Frannkytv|shekzeer"] = { 11, 13, 5, 334 },
			["Zabir|everlook"] = { 14, 8, 73, 399 },
			["Reginalds|shekzeer"] = { 9, 11, -8, 546 },
			["Heyblinkin|shekzeer"] = { 8, 10, -2, 467 },
			["Xpa|everlook"] = { 8, 10, -76, 467 },
			["Kakalocko|shekzeer"] = { 3, 11, -26, 216 },
			["Khobkhunkrap|shekzeer"] = { 11, 3, 34, 647 },
			["Lilrooster|shekzeer"] = { 9, 5, 21, 287 },
			["Tilirao|mirage-raceway"] = { 4, 9, 28, 287 },
			["Сенжермэн|flamegor"] = { 4, 8, -35, 570 },
			["Marlk|shekzeer"] = { 6, 5, 26, 399 },
			["Ayvara|shekzeer"] = { 7, 3, 47, 496 },
			["Domnox|auberdine"] = { 2, 8, -7, 427 },
			["Mythrugun|shekzeer"] = { 7, 3, 47, 496 },
			["Thepríest|mirage-raceway"] = { 8, 0, 74, 576 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 8, 0, 171, 576 },
			["Brazqrx|shekzeer"] = { 2, 4, -29, 718 },
			["Tchaktchac|auberdine"] = { 1, 5, -1, 427 },
			["Alesant|shekzeer"] = { 1, 3, 5, 599 },
			["Betix|shekzeer"] = { 0, 4, -16, 625 },
			["Bikethiefx|shekzeer"] = { 3, 1, 63, 502 },
			["Coldcofeesux|shekzeer"] = { 1, 3, -7, 287 },
			["Sapmere|auberdine"] = { 1, 3, -7, 481 },
			["Mwaniel|auberdine"] = { 1, 2, 5, 459 },
			["Premanchan|everlook"] = { 0, 3, -27, 575 },
			["Wasabî|auberdine"] = { 1, 2, 4, 459 },
			["Deepshelter|shekzeer"] = { 0, 2, -11, 467 },
			["Lastà|everlook"] = { 0, 2, -24, 574 },
			["Nightstream|hoptallus"] = { 1, 1, 16, 467 },
			["Ñqqa|shekzeer"] = { 0, 2, 0, 521 },
			["Zhili|hoptallus"] = { 0, 2, -4, 107 },
			["Zirkniaq|shekzeer"] = { 1, 1, 9, 467 },
			["Fünfgizelp|everlook"] = { 0, 1, 0, 599 },
			["Kalreth|shekzeer"] = { 0, 1, -11, 467 },
			["Ludiwig|shekzeer"] = { 0, 1, -5, 593 },
			["Mistone|shekzeer"] = { 1, 0, 9, 217 },
			["Seera|shekzeer"] = { 0, 1, -11, 491 },
		},
		[2] = {
			["Golmash|shekzeer"] = { 0, 6, -55, 647 },
			["Holylax|garalon"] = { 6, 0, 23, 647 },
			["Рыкай|flamegor"] = { 6, 0, 67, 647 },
			["Arabicano|shekzeer"] = { 1, 0, 24, 647 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Conservé|shekzeer"] = { 18, 12, 94, 415 },
			["Savexx|shekzeer"] = { 14, 14, 14, 395 },
			["Lemurians|garalon"] = { 10, 17, 73, 497 },
			["Abdiwallahi|shekzeer"] = { 19, 7, 164, 287 },
			["Frannkytv|shekzeer"] = { 11, 14, 0, 334 },
			["Zabir|everlook"] = { 14, 8, 73, 399 },
			["Reginalds|shekzeer"] = { 9, 11, -8, 546 },
			["Heyblinkin|shekzeer"] = { 8, 10, -2, 467 },
			["Xpa|everlook"] = { 8, 10, -76, 467 },
			["Kakalocko|shekzeer"] = { 3, 11, -26, 216 },
			["Khobkhunkrap|shekzeer"] = { 11, 3, 34, 647 },
			["Lilrooster|shekzeer"] = { 9, 5, 21, 287 },
			["Tilirao|mirage-raceway"] = { 4, 9, 28, 287 },
			["Сенжермэн|flamegor"] = { 4, 8, -35, 570 },
			["Marlk|shekzeer"] = { 6, 5, 26, 399 },
			["Ayvara|shekzeer"] = { 7, 3, 47, 496 },
			["Domnox|auberdine"] = { 2, 8, -7, 427 },
			["Mythrugun|shekzeer"] = { 7, 3, 47, 496 },
			["Thepríest|mirage-raceway"] = { 8, 0, 74, 576 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 8, 0, 171, 576 },
			["Brazqrx|shekzeer"] = { 2, 4, -29, 718 },
			["Tchaktchac|auberdine"] = { 1, 5, -1, 427 },
			["Alesant|shekzeer"] = { 1, 3, 5, 599 },
			["Betix|shekzeer"] = { 0, 4, -16, 625 },
			["Bikethiefx|shekzeer"] = { 3, 1, 63, 502 },
			["Coldcofeesux|shekzeer"] = { 1, 3, -7, 287 },
			["Sapmere|auberdine"] = { 1, 3, -7, 481 },
			["Mwaniel|auberdine"] = { 1, 2, 5, 459 },
			["Premanchan|everlook"] = { 0, 3, -27, 575 },
			["Wasabî|auberdine"] = { 1, 2, 4, 459 },
			["Bakomba|shekzeer"] = { 2, 0, 10, 745 },
			["Deepshelter|shekzeer"] = { 0, 2, -11, 467 },
			["Lastà|everlook"] = { 0, 2, -24, 574 },
			["Nightstream|hoptallus"] = { 1, 1, 16, 467 },
			["Ñqqa|shekzeer"] = { 0, 2, 0, 521 },
			["Zhili|hoptallus"] = { 0, 2, -4, 107 },
			["Zirkniaq|shekzeer"] = { 1, 1, 9, 467 },
			["Flárin|shekzeer"] = { 1, 0, 6, 767 },
			["Flárín|shekzeer"] = { 1, 0, 4, 786 },
			["Fünfgizelp|everlook"] = { 0, 1, 0, 599 },
			["Kalreth|shekzeer"] = { 0, 1, -11, 467 },
			["Ludiwig|shekzeer"] = { 0, 1, -5, 593 },
			["Mistone|shekzeer"] = { 1, 0, 9, 217 },
			["Seera|shekzeer"] = { 0, 1, -11, 491 },
		},
		[2] = {
			["Golmash|shekzeer"] = { 3, 11, -85, 647 },
			["Inhale|hoptallus"] = { 3, 11, 288, 772 },
			["Longshen|everlook"] = { 3, 11, 287, 773 },
			["Рыкай|flamegor"] = { 11, 1, 143, 647 },
			["Holylax|garalon"] = { 9, 1, 36, 647 },
			["Aramorth|mirage-raceway"] = { 5, 1, 22, 827 },
			["Bulba|auberdine"] = { 0, 3, 0, 893 },
			["Cendriier|auberdine"] = { 0, 3, 0, 852 },
			["Tamr|auberdine"] = { 0, 3, 0, 844 },
			["Skorpiys|norushen"] = { 2, 0, 10, 831 },
			["Therealfq|shekzeer"] = { 1, 1, -14, 778 },
			["Angrycubanx|shekzeer"] = { 1, 0, 1, 854 },
			["Arabicano|shekzeer"] = { 1, 0, 24, 647 },
			["Derxi|shekzeer"] = { 0, 1, 0, 783 },
			["Flárin|shekzeer"] = { 1, 0, 21, 767 },
			["Snaredog|shekzeer"] = { 1, 0, 22, 850 },
		},
	},
}

