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
	built = 1796475622,
	builtText = "2026-12-05 08:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 0, 2, -24, 79 },
			["Enjoybro|shekzeer"] = { 0, 2, -20, 78 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 0, 2, -24, 79 },
			["Enjoybro|shekzeer"] = { 0, 2, -20, 78 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 6, 2, 38, 647 },
			["Abdiwallahi|shekzeer"] = { 5, 1, 56, 647 },
			["Brazqrx|shekzeer"] = { 0, 2, -24, 79 },
			["Enjoybro|shekzeer"] = { 0, 2, -20, 78 },
			["Frannkytv|shekzeer"] = { 1, 1, 4, 694 },
			["Coldcofeesux|shekzeer"] = { 0, 1, -10, 647 },
			["Kakalocko|shekzeer"] = { 0, 1, -5, 576 },
			["Mistone|shekzeer"] = { 1, 0, 9, 577 },
			["Tilirao|mirage-raceway"] = { 0, 1, 0, 647 },
			["Zhili|hoptallus"] = { 0, 1, -3, 467 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Conservé|shekzeer"] = { 18, 12, 94, 775 },
			["Savexx|shekzeer"] = { 14, 14, 14, 755 },
			["Lemurians|garalon"] = { 10, 17, 73, 857 },
			["Abdiwallahi|shekzeer"] = { 19, 7, 164, 647 },
			["Frannkytv|shekzeer"] = { 11, 14, 0, 694 },
			["Zabir|everlook"] = { 14, 8, 73, 759 },
			["Reginalds|shekzeer"] = { 9, 11, -8, 906 },
			["Heyblinkin|shekzeer"] = { 8, 10, -2, 827 },
			["Xpa|everlook"] = { 8, 10, -76, 827 },
			["Kakalocko|shekzeer"] = { 3, 11, -26, 576 },
			["Khobkhunkrap|shekzeer"] = { 11, 3, 34, 1007 },
			["Lilrooster|shekzeer"] = { 9, 5, 21, 647 },
			["Tilirao|mirage-raceway"] = { 4, 9, 28, 647 },
			["Сенжермэн|flamegor"] = { 4, 8, -35, 930 },
			["Marlk|shekzeer"] = { 6, 5, 26, 759 },
			["Ayvara|shekzeer"] = { 7, 3, 47, 856 },
			["Domnox|auberdine"] = { 2, 8, -7, 787 },
			["Mythrugun|shekzeer"] = { 7, 3, 47, 856 },
			["Brazqrx|shekzeer"] = { 2, 6, -53, 79 },
			["Thepríest|mirage-raceway"] = { 8, 0, 74, 936 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 8, 0, 171, 936 },
			["Tchaktchac|auberdine"] = { 1, 5, -1, 787 },
			["Alesant|shekzeer"] = { 1, 3, 5, 959 },
			["Betix|shekzeer"] = { 0, 4, -16, 985 },
			["Bikethiefx|shekzeer"] = { 3, 1, 63, 862 },
			["Coldcofeesux|shekzeer"] = { 1, 3, -7, 647 },
			["Sapmere|auberdine"] = { 1, 3, -7, 841 },
			["Mwaniel|auberdine"] = { 1, 2, 5, 819 },
			["Premanchan|everlook"] = { 0, 3, -27, 935 },
			["Wasabî|auberdine"] = { 1, 2, 4, 819 },
			["Bakomba|shekzeer"] = { 2, 0, 10, 1105 },
			["Deepshelter|shekzeer"] = { 0, 2, -11, 827 },
			["Enjoybro|shekzeer"] = { 0, 2, -20, 78 },
			["Lastà|everlook"] = { 0, 2, -24, 934 },
			["Nightstream|hoptallus"] = { 1, 1, 16, 827 },
			["Ñqqa|shekzeer"] = { 0, 2, 0, 881 },
			["Zhili|hoptallus"] = { 0, 2, -4, 467 },
			["Zirkniaq|shekzeer"] = { 1, 1, 9, 827 },
			["Flárin|shekzeer"] = { 1, 0, 6, 1127 },
			["Flárín|shekzeer"] = { 1, 0, 4, 1146 },
			["Fünfgizelp|everlook"] = { 0, 1, 0, 959 },
			["Kalreth|shekzeer"] = { 0, 1, -11, 827 },
			["Ludiwig|shekzeer"] = { 0, 1, -5, 953 },
			["Mistone|shekzeer"] = { 1, 0, 9, 577 },
			["Seera|shekzeer"] = { 0, 1, -11, 851 },
		},
		[2] = {
			["Golmash|shekzeer"] = { 3, 11, -85, 1007 },
			["Inhale|hoptallus"] = { 3, 11, 288, 1132 },
			["Longshen|everlook"] = { 3, 11, 287, 1133 },
			["Рыкай|flamegor"] = { 11, 1, 143, 1007 },
			["Holylax|garalon"] = { 9, 1, 36, 1007 },
			["Aramorth|mirage-raceway"] = { 5, 1, 22, 1187 },
			["Bulba|auberdine"] = { 0, 3, 0, 1253 },
			["Cendriier|auberdine"] = { 0, 3, 0, 1212 },
			["Tamr|auberdine"] = { 0, 3, 0, 1204 },
			["Skorpiys|norushen"] = { 2, 0, 10, 1191 },
			["Therealfq|shekzeer"] = { 1, 1, -14, 1138 },
			["Angrycubanx|shekzeer"] = { 1, 0, 1, 1214 },
			["Arabicano|shekzeer"] = { 1, 0, 24, 1007 },
			["Derxi|shekzeer"] = { 0, 1, 0, 1143 },
			["Flárin|shekzeer"] = { 1, 0, 21, 1127 },
			["Snaredog|shekzeer"] = { 1, 0, 22, 1210 },
		},
	},
}

