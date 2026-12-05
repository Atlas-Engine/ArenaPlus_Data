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
	built = 1796464822,
	builtText = "2026-12-05 05:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Zhili|hoptallus"] = { 0, 1, -3, 287 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lemurians|garalon"] = { 10, 16, 74, 677 },
			["Savexx|shekzeer"] = { 12, 8, 42, 575 },
			["Frannkytv|shekzeer"] = { 11, 8, 45, 514 },
			["Conservé|shekzeer"] = { 13, 5, 106, 595 },
			["Heyblinkin|shekzeer"] = { 8, 10, -2, 647 },
			["Xpa|everlook"] = { 8, 10, -76, 647 },
			["Lilrooster|shekzeer"] = { 9, 5, 21, 467 },
			["Tilirao|mirage-raceway"] = { 4, 9, 28, 467 },
			["Zabir|everlook"] = { 10, 3, 91, 579 },
			["Abdiwallahi|shekzeer"] = { 8, 4, 55, 467 },
			["Kakalocko|shekzeer"] = { 2, 9, -12, 396 },
			["Marlk|shekzeer"] = { 6, 5, 26, 579 },
			["Ayvara|shekzeer"] = { 7, 3, 47, 676 },
			["Domnox|auberdine"] = { 2, 8, -7, 607 },
			["Mythrugun|shekzeer"] = { 7, 3, 47, 676 },
			["Tchaktchac|auberdine"] = { 1, 5, -1, 607 },
			["Coldcofeesux|shekzeer"] = { 1, 3, -7, 467 },
			["Sapmere|auberdine"] = { 1, 3, -7, 661 },
			["Mwaniel|auberdine"] = { 1, 2, 5, 639 },
			["Wasabî|auberdine"] = { 1, 2, 4, 639 },
			["Bikethiefx|shekzeer"] = { 1, 1, 23, 682 },
			["Deepshelter|shekzeer"] = { 0, 2, -11, 647 },
			["Nightstream|hoptallus"] = { 1, 1, 16, 647 },
			["Ñqqa|shekzeer"] = { 0, 2, 0, 701 },
			["Zhili|hoptallus"] = { 0, 2, -4, 287 },
			["Zirkniaq|shekzeer"] = { 1, 1, 9, 647 },
			["Kalreth|shekzeer"] = { 0, 1, -11, 647 },
			["Mistone|shekzeer"] = { 1, 0, 9, 397 },
			["Seera|shekzeer"] = { 0, 1, -11, 671 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Conservé|shekzeer"] = { 18, 12, 94, 595 },
			["Savexx|shekzeer"] = { 14, 14, 14, 575 },
			["Lemurians|garalon"] = { 10, 17, 73, 677 },
			["Abdiwallahi|shekzeer"] = { 19, 7, 164, 467 },
			["Frannkytv|shekzeer"] = { 11, 14, 0, 514 },
			["Zabir|everlook"] = { 14, 8, 73, 579 },
			["Reginalds|shekzeer"] = { 9, 11, -8, 726 },
			["Heyblinkin|shekzeer"] = { 8, 10, -2, 647 },
			["Xpa|everlook"] = { 8, 10, -76, 647 },
			["Kakalocko|shekzeer"] = { 3, 11, -26, 396 },
			["Khobkhunkrap|shekzeer"] = { 11, 3, 34, 827 },
			["Lilrooster|shekzeer"] = { 9, 5, 21, 467 },
			["Tilirao|mirage-raceway"] = { 4, 9, 28, 467 },
			["Сенжермэн|flamegor"] = { 4, 8, -35, 750 },
			["Marlk|shekzeer"] = { 6, 5, 26, 579 },
			["Ayvara|shekzeer"] = { 7, 3, 47, 676 },
			["Domnox|auberdine"] = { 2, 8, -7, 607 },
			["Mythrugun|shekzeer"] = { 7, 3, 47, 676 },
			["Thepríest|mirage-raceway"] = { 8, 0, 74, 756 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 8, 0, 171, 756 },
			["Brazqrx|shekzeer"] = { 2, 4, -29, 898 },
			["Tchaktchac|auberdine"] = { 1, 5, -1, 607 },
			["Alesant|shekzeer"] = { 1, 3, 5, 779 },
			["Betix|shekzeer"] = { 0, 4, -16, 805 },
			["Bikethiefx|shekzeer"] = { 3, 1, 63, 682 },
			["Coldcofeesux|shekzeer"] = { 1, 3, -7, 467 },
			["Sapmere|auberdine"] = { 1, 3, -7, 661 },
			["Mwaniel|auberdine"] = { 1, 2, 5, 639 },
			["Premanchan|everlook"] = { 0, 3, -27, 755 },
			["Wasabî|auberdine"] = { 1, 2, 4, 639 },
			["Bakomba|shekzeer"] = { 2, 0, 10, 925 },
			["Deepshelter|shekzeer"] = { 0, 2, -11, 647 },
			["Lastà|everlook"] = { 0, 2, -24, 754 },
			["Nightstream|hoptallus"] = { 1, 1, 16, 647 },
			["Ñqqa|shekzeer"] = { 0, 2, 0, 701 },
			["Zhili|hoptallus"] = { 0, 2, -4, 287 },
			["Zirkniaq|shekzeer"] = { 1, 1, 9, 647 },
			["Flárin|shekzeer"] = { 1, 0, 6, 947 },
			["Flárín|shekzeer"] = { 1, 0, 4, 966 },
			["Fünfgizelp|everlook"] = { 0, 1, 0, 779 },
			["Kalreth|shekzeer"] = { 0, 1, -11, 647 },
			["Ludiwig|shekzeer"] = { 0, 1, -5, 773 },
			["Mistone|shekzeer"] = { 1, 0, 9, 397 },
			["Seera|shekzeer"] = { 0, 1, -11, 671 },
		},
		[2] = {
			["Golmash|shekzeer"] = { 3, 11, -85, 827 },
			["Inhale|hoptallus"] = { 3, 11, 288, 952 },
			["Longshen|everlook"] = { 3, 11, 287, 953 },
			["Рыкай|flamegor"] = { 11, 1, 143, 827 },
			["Holylax|garalon"] = { 9, 1, 36, 827 },
			["Aramorth|mirage-raceway"] = { 5, 1, 22, 1007 },
			["Bulba|auberdine"] = { 0, 3, 0, 1073 },
			["Cendriier|auberdine"] = { 0, 3, 0, 1032 },
			["Tamr|auberdine"] = { 0, 3, 0, 1024 },
			["Skorpiys|norushen"] = { 2, 0, 10, 1011 },
			["Therealfq|shekzeer"] = { 1, 1, -14, 958 },
			["Angrycubanx|shekzeer"] = { 1, 0, 1, 1034 },
			["Arabicano|shekzeer"] = { 1, 0, 24, 827 },
			["Derxi|shekzeer"] = { 0, 1, 0, 963 },
			["Flárin|shekzeer"] = { 1, 0, 21, 947 },
			["Snaredog|shekzeer"] = { 1, 0, 22, 1030 },
		},
	},
}

