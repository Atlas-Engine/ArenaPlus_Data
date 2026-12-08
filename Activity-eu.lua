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
	built = 1796734825,
	builtText = "2026-12-08 08:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Hangaku|shekzeer"] = { 1, 0, 2, 361 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 25, 2, 28, 797 },
			["ßonnießlue|shekzeer"] = { 25, 2, -9, 805 },
			["Savexx|shekzeer"] = { 11, 12, 35, 801 },
			["Andysgone|shekzeer"] = { 10, 12, 34, 885 },
			["Kobra|shekzeer"] = { 10, 12, 34, 880 },
			["Вялыйхант|flamegor"] = { 13, 8, 38, 924 },
			["Hitofzaza|shekzeer"] = { 11, 7, 56, 1002 },
			["Ivonsa|garalon"] = { 12, 6, 26, 871 },
			["Brazqrx|shekzeer"] = { 7, 8, 4, 945 },
			["Seaudpurin|shekzeer"] = { 7, 5, 47, 941 },
			["Snairip|shekzeer"] = { 2, 10, 25, 908 },
			["Ineo|shekzeer"] = { 4, 7, 12, 1007 },
			["Xasos|mirage-raceway"] = { 4, 7, 73, 1007 },
			["Momeny|norushen"] = { 7, 3, 20, 1187 },
			["Zerback|norushen"] = { 7, 3, 14, 1187 },
			["Batix|shekzeer"] = { 3, 6, 9, 827 },
			["Coldcofeesux|shekzeer"] = { 2, 7, -27, 827 },
			["Capcarapkin|shekzeer"] = { 5, 3, 58, 954 },
			["Dardanët|mirage-raceway"] = { 2, 6, -54, 827 },
			["Frannkytv|shekzeer"] = { 0, 8, -27, 805 },
			["Syncix|everlook"] = { 2, 6, -56, 998 },
			["Rainbôwrider|shekzeer"] = { 1, 6, -51, 890 },
			["ßlinkd|shekzeer"] = { 2, 5, -23, 1018 },
			["Sumtinrother|shekzeer"] = { 1, 6, -51, 890 },
			["Rainbowrïder|shekzeer"] = { 3, 3, -4, 968 },
			["Вполпинка|flamegor"] = { 5, 1, 44, 872 },
			["Bakomba|shekzeer"] = { 3, 0, 19, 1094 },
			["Derxibro|shekzeer"] = { 2, 1, 12, 906 },
			["Idontflinch|garalon"] = { 2, 1, 10, 827 },
			["Kream|shekzeer"] = { 3, 0, 33, 1187 },
			["Missisclone|shekzeer"] = { 0, 3, 0, 827 },
			["Zhili|hoptallus"] = { 0, 3, -18, 827 },
			["Цианидвектор|flamegor"] = { 3, 0, 23, 1202 },
			["Choroba|mirage-raceway"] = { 0, 2, -2, 1102 },
			["Flárin|shekzeer"] = { 2, 0, 10, 1097 },
			["Healdbyme|shekzeer"] = { 0, 2, -21, 899 },
			["Tenex|norushen"] = { 0, 2, -10, 943 },
			["Flárín|shekzeer"] = { 1, 0, 8, 1124 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 361 },
			["Hopedieslast|shekzeer"] = { 0, 1, -8, 827 },
			["Lilrooster|shekzeer"] = { 0, 1, -7, 858 },
			["Tipsons|shekzeer"] = { 0, 1, 0, 1085 },
		},
		[2] = {
			["Frannkytv|shekzeer"] = { 21, 15, 749, 827 },
			["Цианидвектор|flamegor"] = { 10, 8, 156, 1160 },
			["Ineo|shekzeer"] = { 4, 13, 381, 827 },
			["Kream|shekzeer"] = { 8, 9, 768, 1073 },
			["Xasos|mirage-raceway"] = { 4, 13, 384, 894 },
			["ßenimãru|shekzeer"] = { 9, 6, 719, 1146 },
			["Savexx|shekzeer"] = { 11, 3, 31, 905 },
			["Batix|shekzeer"] = { 6, 7, 110, 1136 },
			["Crazyskill|shekzeer"] = { 6, 7, 503, 1219 },
			["Derxibro|shekzeer"] = { 8, 3, 18, 906 },
			["Baboonplayér|shekzeer"] = { 8, 1, 768, 988 },
			["Numanuxna|shekzeer"] = { 3, 5, 71, 936 },
			["Bulba|auberdine"] = { 0, 5, 0, 1269 },
			["Tamr|auberdine"] = { 0, 3, 0, 1268 },
			["Ceendare|auberdine"] = { 0, 2, 0, 1345 },
			["Cendriier|auberdine"] = { 0, 2, 0, 1329 },
			["Sangore|auberdine"] = { 0, 2, 0, 1345 },
			["Moonshadow|shekzeer"] = { 1, 0, 8, 904 },
			["Onlyswaps|shekzeer"] = { 1, 0, 9, 876 },
			["Pðiððy|shekzeer"] = { 1, 0, 9, 905 },
		},
	},
}

