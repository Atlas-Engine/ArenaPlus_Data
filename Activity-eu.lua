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
	built = 1796468423,
	builtText = "2026-12-05 06:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Zhili|hoptallus"] = { 0, 1, -3, 347 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 11, 8, 45, 574 },
			["Conservé|shekzeer"] = { 13, 5, 106, 655 },
			["Heyblinkin|shekzeer"] = { 8, 10, -2, 707 },
			["Xpa|everlook"] = { 8, 10, -76, 707 },
			["Lilrooster|shekzeer"] = { 9, 5, 21, 527 },
			["Tilirao|mirage-raceway"] = { 4, 9, 28, 527 },
			["Zabir|everlook"] = { 10, 3, 91, 639 },
			["Abdiwallahi|shekzeer"] = { 8, 4, 55, 527 },
			["Kakalocko|shekzeer"] = { 2, 9, -12, 456 },
			["Marlk|shekzeer"] = { 6, 5, 26, 639 },
			["Savexx|shekzeer"] = { 5, 3, 34, 635 },
			["Domnox|auberdine"] = { 1, 5, 1, 667 },
			["Tchaktchac|auberdine"] = { 1, 5, -1, 667 },
			["Coldcofeesux|shekzeer"] = { 1, 3, -7, 527 },
			["Mwaniel|auberdine"] = { 1, 2, 5, 699 },
			["Wasabî|auberdine"] = { 1, 2, 4, 699 },
			["Deepshelter|shekzeer"] = { 0, 2, -11, 707 },
			["Nightstream|hoptallus"] = { 1, 1, 16, 707 },
			["Zhili|hoptallus"] = { 0, 2, -4, 347 },
			["Zirkniaq|shekzeer"] = { 1, 1, 9, 707 },
			["Kalreth|shekzeer"] = { 0, 1, -11, 707 },
			["Mistone|shekzeer"] = { 1, 0, 9, 457 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Conservé|shekzeer"] = { 18, 12, 94, 655 },
			["Savexx|shekzeer"] = { 14, 14, 14, 635 },
			["Lemurians|garalon"] = { 10, 17, 73, 737 },
			["Abdiwallahi|shekzeer"] = { 19, 7, 164, 527 },
			["Frannkytv|shekzeer"] = { 11, 14, 0, 574 },
			["Zabir|everlook"] = { 14, 8, 73, 639 },
			["Reginalds|shekzeer"] = { 9, 11, -8, 786 },
			["Heyblinkin|shekzeer"] = { 8, 10, -2, 707 },
			["Xpa|everlook"] = { 8, 10, -76, 707 },
			["Kakalocko|shekzeer"] = { 3, 11, -26, 456 },
			["Khobkhunkrap|shekzeer"] = { 11, 3, 34, 887 },
			["Lilrooster|shekzeer"] = { 9, 5, 21, 527 },
			["Tilirao|mirage-raceway"] = { 4, 9, 28, 527 },
			["Сенжермэн|flamegor"] = { 4, 8, -35, 810 },
			["Marlk|shekzeer"] = { 6, 5, 26, 639 },
			["Ayvara|shekzeer"] = { 7, 3, 47, 736 },
			["Domnox|auberdine"] = { 2, 8, -7, 667 },
			["Mythrugun|shekzeer"] = { 7, 3, 47, 736 },
			["Thepríest|mirage-raceway"] = { 8, 0, 74, 816 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 8, 0, 171, 816 },
			["Brazqrx|shekzeer"] = { 2, 4, -29, 958 },
			["Tchaktchac|auberdine"] = { 1, 5, -1, 667 },
			["Alesant|shekzeer"] = { 1, 3, 5, 839 },
			["Betix|shekzeer"] = { 0, 4, -16, 865 },
			["Bikethiefx|shekzeer"] = { 3, 1, 63, 742 },
			["Coldcofeesux|shekzeer"] = { 1, 3, -7, 527 },
			["Sapmere|auberdine"] = { 1, 3, -7, 721 },
			["Mwaniel|auberdine"] = { 1, 2, 5, 699 },
			["Premanchan|everlook"] = { 0, 3, -27, 815 },
			["Wasabî|auberdine"] = { 1, 2, 4, 699 },
			["Bakomba|shekzeer"] = { 2, 0, 10, 985 },
			["Deepshelter|shekzeer"] = { 0, 2, -11, 707 },
			["Lastà|everlook"] = { 0, 2, -24, 814 },
			["Nightstream|hoptallus"] = { 1, 1, 16, 707 },
			["Ñqqa|shekzeer"] = { 0, 2, 0, 761 },
			["Zhili|hoptallus"] = { 0, 2, -4, 347 },
			["Zirkniaq|shekzeer"] = { 1, 1, 9, 707 },
			["Flárin|shekzeer"] = { 1, 0, 6, 1007 },
			["Flárín|shekzeer"] = { 1, 0, 4, 1026 },
			["Fünfgizelp|everlook"] = { 0, 1, 0, 839 },
			["Kalreth|shekzeer"] = { 0, 1, -11, 707 },
			["Ludiwig|shekzeer"] = { 0, 1, -5, 833 },
			["Mistone|shekzeer"] = { 1, 0, 9, 457 },
			["Seera|shekzeer"] = { 0, 1, -11, 731 },
		},
		[2] = {
			["Golmash|shekzeer"] = { 3, 11, -85, 887 },
			["Inhale|hoptallus"] = { 3, 11, 288, 1012 },
			["Longshen|everlook"] = { 3, 11, 287, 1013 },
			["Рыкай|flamegor"] = { 11, 1, 143, 887 },
			["Holylax|garalon"] = { 9, 1, 36, 887 },
			["Aramorth|mirage-raceway"] = { 5, 1, 22, 1067 },
			["Bulba|auberdine"] = { 0, 3, 0, 1133 },
			["Cendriier|auberdine"] = { 0, 3, 0, 1092 },
			["Tamr|auberdine"] = { 0, 3, 0, 1084 },
			["Skorpiys|norushen"] = { 2, 0, 10, 1071 },
			["Therealfq|shekzeer"] = { 1, 1, -14, 1018 },
			["Angrycubanx|shekzeer"] = { 1, 0, 1, 1094 },
			["Arabicano|shekzeer"] = { 1, 0, 24, 887 },
			["Derxi|shekzeer"] = { 0, 1, 0, 1023 },
			["Flárin|shekzeer"] = { 1, 0, 21, 1007 },
			["Snaredog|shekzeer"] = { 1, 0, 22, 1090 },
		},
	},
}

