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
	built = 1796472022,
	builtText = "2026-12-05 07:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 0, 2, -24, 19 },
			["Enjoybro|shekzeer"] = { 0, 2, -20, 18 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 0, 2, -24, 19 },
			["Enjoybro|shekzeer"] = { 0, 2, -20, 18 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 0, 2, -24, 19 },
			["Enjoybro|shekzeer"] = { 0, 2, -20, 18 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Marlk|shekzeer"] = { 5, 4, 25, 699 },
			["Lilrooster|shekzeer"] = { 6, 2, 38, 587 },
			["Abdiwallahi|shekzeer"] = { 5, 1, 56, 587 },
			["Conservé|shekzeer"] = { 3, 2, 17, 715 },
			["Zabir|everlook"] = { 3, 2, 10, 699 },
			["Savexx|shekzeer"] = { 2, 2, 10, 695 },
			["Brazqrx|shekzeer"] = { 0, 2, -24, 19 },
			["Enjoybro|shekzeer"] = { 0, 2, -20, 18 },
			["Frannkytv|shekzeer"] = { 1, 1, 4, 634 },
			["Kakalocko|shekzeer"] = { 0, 2, -13, 516 },
			["Coldcofeesux|shekzeer"] = { 0, 1, -10, 587 },
			["Mistone|shekzeer"] = { 1, 0, 9, 517 },
			["Tilirao|mirage-raceway"] = { 0, 1, 0, 587 },
			["Zhili|hoptallus"] = { 0, 1, -3, 407 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Conservé|shekzeer"] = { 18, 12, 94, 715 },
			["Savexx|shekzeer"] = { 14, 14, 14, 695 },
			["Lemurians|garalon"] = { 10, 17, 73, 797 },
			["Abdiwallahi|shekzeer"] = { 19, 7, 164, 587 },
			["Frannkytv|shekzeer"] = { 11, 14, 0, 634 },
			["Zabir|everlook"] = { 14, 8, 73, 699 },
			["Reginalds|shekzeer"] = { 9, 11, -8, 846 },
			["Heyblinkin|shekzeer"] = { 8, 10, -2, 767 },
			["Xpa|everlook"] = { 8, 10, -76, 767 },
			["Kakalocko|shekzeer"] = { 3, 11, -26, 516 },
			["Khobkhunkrap|shekzeer"] = { 11, 3, 34, 947 },
			["Lilrooster|shekzeer"] = { 9, 5, 21, 587 },
			["Tilirao|mirage-raceway"] = { 4, 9, 28, 587 },
			["Сенжермэн|flamegor"] = { 4, 8, -35, 870 },
			["Marlk|shekzeer"] = { 6, 5, 26, 699 },
			["Ayvara|shekzeer"] = { 7, 3, 47, 796 },
			["Domnox|auberdine"] = { 2, 8, -7, 727 },
			["Mythrugun|shekzeer"] = { 7, 3, 47, 796 },
			["Brazqrx|shekzeer"] = { 2, 6, -53, 19 },
			["Thepríest|mirage-raceway"] = { 8, 0, 74, 876 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 8, 0, 171, 876 },
			["Tchaktchac|auberdine"] = { 1, 5, -1, 727 },
			["Alesant|shekzeer"] = { 1, 3, 5, 899 },
			["Betix|shekzeer"] = { 0, 4, -16, 925 },
			["Bikethiefx|shekzeer"] = { 3, 1, 63, 802 },
			["Coldcofeesux|shekzeer"] = { 1, 3, -7, 587 },
			["Sapmere|auberdine"] = { 1, 3, -7, 781 },
			["Mwaniel|auberdine"] = { 1, 2, 5, 759 },
			["Premanchan|everlook"] = { 0, 3, -27, 875 },
			["Wasabî|auberdine"] = { 1, 2, 4, 759 },
			["Bakomba|shekzeer"] = { 2, 0, 10, 1045 },
			["Deepshelter|shekzeer"] = { 0, 2, -11, 767 },
			["Enjoybro|shekzeer"] = { 0, 2, -20, 18 },
			["Lastà|everlook"] = { 0, 2, -24, 874 },
			["Nightstream|hoptallus"] = { 1, 1, 16, 767 },
			["Ñqqa|shekzeer"] = { 0, 2, 0, 821 },
			["Zhili|hoptallus"] = { 0, 2, -4, 407 },
			["Zirkniaq|shekzeer"] = { 1, 1, 9, 767 },
			["Flárin|shekzeer"] = { 1, 0, 6, 1067 },
			["Flárín|shekzeer"] = { 1, 0, 4, 1086 },
			["Fünfgizelp|everlook"] = { 0, 1, 0, 899 },
			["Kalreth|shekzeer"] = { 0, 1, -11, 767 },
			["Ludiwig|shekzeer"] = { 0, 1, -5, 893 },
			["Mistone|shekzeer"] = { 1, 0, 9, 517 },
			["Seera|shekzeer"] = { 0, 1, -11, 791 },
		},
		[2] = {
			["Golmash|shekzeer"] = { 3, 11, -85, 947 },
			["Inhale|hoptallus"] = { 3, 11, 288, 1072 },
			["Longshen|everlook"] = { 3, 11, 287, 1073 },
			["Рыкай|flamegor"] = { 11, 1, 143, 947 },
			["Holylax|garalon"] = { 9, 1, 36, 947 },
			["Aramorth|mirage-raceway"] = { 5, 1, 22, 1127 },
			["Bulba|auberdine"] = { 0, 3, 0, 1193 },
			["Cendriier|auberdine"] = { 0, 3, 0, 1152 },
			["Tamr|auberdine"] = { 0, 3, 0, 1144 },
			["Skorpiys|norushen"] = { 2, 0, 10, 1131 },
			["Therealfq|shekzeer"] = { 1, 1, -14, 1078 },
			["Angrycubanx|shekzeer"] = { 1, 0, 1, 1154 },
			["Arabicano|shekzeer"] = { 1, 0, 24, 947 },
			["Derxi|shekzeer"] = { 0, 1, 0, 1083 },
			["Flárin|shekzeer"] = { 1, 0, 21, 1067 },
			["Snaredog|shekzeer"] = { 1, 0, 22, 1150 },
		},
	},
}

