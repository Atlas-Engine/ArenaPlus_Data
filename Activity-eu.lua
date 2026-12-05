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
	built = 1796482823,
	builtText = "2026-12-05 10:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 4, 3, 6, 47 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 4, 3, 6, 47 },
			["Angrycubanx|shekzeer"] = { 5, 1, 39, 69 },
			["Qwanya|shekzeer"] = { 5, 1, 79, 69 },
			["Biggestegoeu|shekzeer"] = { 1, 2, -18, 104 },
			["Yhwatch|shekzeer"] = { 1, 2, -15, 99 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 4, 3, 6, 47 },
			["Angrycubanx|shekzeer"] = { 5, 1, 39, 69 },
			["Qwanya|shekzeer"] = { 5, 1, 79, 69 },
			["Biggestegoeu|shekzeer"] = { 1, 2, -18, 104 },
			["Yhwatch|shekzeer"] = { 1, 2, -15, 99 },
			["Brazqrx|shekzeer"] = { 0, 2, -24, 199 },
			["Enjoybro|shekzeer"] = { 0, 2, -20, 198 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 4, 3, 6, 47 },
			["Angrycubanx|shekzeer"] = { 5, 1, 39, 69 },
			["Qwanya|shekzeer"] = { 5, 1, 79, 69 },
			["Biggestegoeu|shekzeer"] = { 1, 2, -18, 104 },
			["Yhwatch|shekzeer"] = { 1, 2, -15, 99 },
			["Brazqrx|shekzeer"] = { 0, 2, -24, 199 },
			["Enjoybro|shekzeer"] = { 0, 2, -20, 198 },
			["Kakalocko|shekzeer"] = { 0, 1, -5, 696 },
			["Mistone|shekzeer"] = { 1, 0, 9, 697 },
			["Zhili|hoptallus"] = { 0, 1, -3, 587 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Conservé|shekzeer"] = { 18, 12, 94, 895 },
			["Savexx|shekzeer"] = { 14, 14, 14, 875 },
			["Lemurians|garalon"] = { 10, 17, 73, 977 },
			["Abdiwallahi|shekzeer"] = { 19, 7, 164, 767 },
			["Frannkytv|shekzeer"] = { 11, 14, 0, 814 },
			["Zabir|everlook"] = { 14, 8, 73, 879 },
			["Reginalds|shekzeer"] = { 9, 11, -8, 1026 },
			["Heyblinkin|shekzeer"] = { 8, 10, -2, 947 },
			["Xpa|everlook"] = { 8, 10, -76, 947 },
			["Kakalocko|shekzeer"] = { 3, 11, -26, 696 },
			["Khobkhunkrap|shekzeer"] = { 11, 3, 34, 1127 },
			["Lilrooster|shekzeer"] = { 9, 5, 21, 767 },
			["Tilirao|mirage-raceway"] = { 4, 9, 28, 767 },
			["Сенжермэн|flamegor"] = { 4, 8, -35, 1050 },
			["Marlk|shekzeer"] = { 6, 5, 26, 879 },
			["Ayvara|shekzeer"] = { 7, 3, 47, 976 },
			["Domnox|auberdine"] = { 2, 8, -7, 907 },
			["Mythrugun|shekzeer"] = { 7, 3, 47, 976 },
			["Brazqrx|shekzeer"] = { 2, 6, -53, 199 },
			["Thepríest|mirage-raceway"] = { 8, 0, 74, 1056 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 8, 0, 171, 1056 },
			["Madaurmada|shekzeer"] = { 4, 3, 6, 47 },
			["Angrycubanx|shekzeer"] = { 5, 1, 39, 69 },
			["Qwanya|shekzeer"] = { 5, 1, 79, 69 },
			["Tchaktchac|auberdine"] = { 1, 5, -1, 907 },
			["Alesant|shekzeer"] = { 1, 3, 5, 1079 },
			["Betix|shekzeer"] = { 0, 4, -16, 1105 },
			["Bikethiefx|shekzeer"] = { 3, 1, 63, 982 },
			["Coldcofeesux|shekzeer"] = { 1, 3, -7, 767 },
			["Sapmere|auberdine"] = { 1, 3, -7, 961 },
			["Biggestegoeu|shekzeer"] = { 1, 2, -18, 104 },
			["Mwaniel|auberdine"] = { 1, 2, 5, 939 },
			["Premanchan|everlook"] = { 0, 3, -27, 1055 },
			["Wasabî|auberdine"] = { 1, 2, 4, 939 },
			["Yhwatch|shekzeer"] = { 1, 2, -15, 99 },
			["Bakomba|shekzeer"] = { 2, 0, 10, 1225 },
			["Deepshelter|shekzeer"] = { 0, 2, -11, 947 },
			["Enjoybro|shekzeer"] = { 0, 2, -20, 198 },
			["Lastà|everlook"] = { 0, 2, -24, 1054 },
			["Nightstream|hoptallus"] = { 1, 1, 16, 947 },
			["Ñqqa|shekzeer"] = { 0, 2, 0, 1001 },
			["Zhili|hoptallus"] = { 0, 2, -4, 587 },
			["Zirkniaq|shekzeer"] = { 1, 1, 9, 947 },
			["Flárin|shekzeer"] = { 1, 0, 6, 1247 },
			["Flárín|shekzeer"] = { 1, 0, 4, 1266 },
			["Fünfgizelp|everlook"] = { 0, 1, 0, 1079 },
			["Kalreth|shekzeer"] = { 0, 1, -11, 947 },
			["Ludiwig|shekzeer"] = { 0, 1, -5, 1073 },
			["Mistone|shekzeer"] = { 1, 0, 9, 697 },
			["Seera|shekzeer"] = { 0, 1, -11, 971 },
		},
		[2] = {
			["Golmash|shekzeer"] = { 3, 11, -85, 1127 },
			["Inhale|hoptallus"] = { 3, 11, 288, 1252 },
			["Longshen|everlook"] = { 3, 11, 287, 1253 },
			["Рыкай|flamegor"] = { 11, 1, 143, 1127 },
			["Holylax|garalon"] = { 9, 1, 36, 1127 },
			["Aramorth|mirage-raceway"] = { 5, 1, 22, 1307 },
			["Bulba|auberdine"] = { 0, 3, 0, 1373 },
			["Cendriier|auberdine"] = { 0, 3, 0, 1332 },
			["Tamr|auberdine"] = { 0, 3, 0, 1324 },
			["Skorpiys|norushen"] = { 2, 0, 10, 1311 },
			["Therealfq|shekzeer"] = { 1, 1, -14, 1258 },
			["Angrycubanx|shekzeer"] = { 1, 0, 1, 1334 },
			["Arabicano|shekzeer"] = { 1, 0, 24, 1127 },
			["Derxi|shekzeer"] = { 0, 1, 0, 1263 },
			["Flárin|shekzeer"] = { 1, 0, 21, 1247 },
			["Snaredog|shekzeer"] = { 1, 0, 22, 1330 },
		},
	},
}

