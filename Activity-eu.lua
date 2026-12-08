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
	built = 1796731225,
	builtText = "2026-12-08 07:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Hangaku|shekzeer"] = { 1, 0, 2, 301 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Hangaku|shekzeer"] = { 1, 0, 2, 301 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 25, 2, 28, 737 },
			["ßonnießlue|shekzeer"] = { 25, 2, -9, 745 },
			["Savexx|shekzeer"] = { 11, 12, 35, 741 },
			["Andysgone|shekzeer"] = { 10, 12, 34, 825 },
			["Kobra|shekzeer"] = { 10, 12, 34, 820 },
			["Вялыйхант|flamegor"] = { 13, 8, 38, 864 },
			["Hitofzaza|shekzeer"] = { 11, 7, 56, 942 },
			["Ivonsa|garalon"] = { 12, 6, 26, 811 },
			["Brazqrx|shekzeer"] = { 7, 8, 4, 885 },
			["Seaudpurin|shekzeer"] = { 7, 5, 47, 881 },
			["Snairip|shekzeer"] = { 2, 10, 25, 848 },
			["Ineo|shekzeer"] = { 4, 7, 12, 947 },
			["Xasos|mirage-raceway"] = { 4, 7, 73, 947 },
			["Momeny|norushen"] = { 7, 3, 20, 1127 },
			["Zerback|norushen"] = { 7, 3, 14, 1127 },
			["Batix|shekzeer"] = { 3, 6, 9, 767 },
			["Coldcofeesux|shekzeer"] = { 2, 7, -27, 767 },
			["Capcarapkin|shekzeer"] = { 5, 3, 58, 894 },
			["Dardanët|mirage-raceway"] = { 2, 6, -54, 767 },
			["Frannkytv|shekzeer"] = { 0, 8, -27, 745 },
			["Syncix|everlook"] = { 2, 6, -56, 938 },
			["Rainbôwrider|shekzeer"] = { 1, 6, -51, 830 },
			["ßlinkd|shekzeer"] = { 2, 5, -23, 958 },
			["Sumtinrother|shekzeer"] = { 1, 6, -51, 830 },
			["Rainbowrïder|shekzeer"] = { 3, 3, -4, 908 },
			["Вполпинка|flamegor"] = { 5, 1, 44, 812 },
			["Bakomba|shekzeer"] = { 3, 0, 19, 1034 },
			["Derxibro|shekzeer"] = { 2, 1, 12, 846 },
			["Idontflinch|garalon"] = { 2, 1, 10, 767 },
			["Kream|shekzeer"] = { 3, 0, 33, 1127 },
			["Missisclone|shekzeer"] = { 0, 3, 0, 767 },
			["Zhili|hoptallus"] = { 0, 3, -18, 767 },
			["Цианидвектор|flamegor"] = { 3, 0, 23, 1142 },
			["Choroba|mirage-raceway"] = { 0, 2, -2, 1042 },
			["Flárin|shekzeer"] = { 2, 0, 10, 1037 },
			["Healdbyme|shekzeer"] = { 0, 2, -21, 839 },
			["Tenex|norushen"] = { 0, 2, -10, 883 },
			["Flárín|shekzeer"] = { 1, 0, 8, 1064 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 301 },
			["Hopedieslast|shekzeer"] = { 0, 1, -8, 767 },
			["Lilrooster|shekzeer"] = { 0, 1, -7, 798 },
			["Tipsons|shekzeer"] = { 0, 1, 0, 1025 },
		},
		[2] = {
			["Frannkytv|shekzeer"] = { 21, 15, 749, 767 },
			["Цианидвектор|flamegor"] = { 10, 8, 156, 1100 },
			["Ineo|shekzeer"] = { 4, 13, 381, 767 },
			["Kream|shekzeer"] = { 8, 9, 768, 1013 },
			["Xasos|mirage-raceway"] = { 4, 13, 384, 834 },
			["ßenimãru|shekzeer"] = { 9, 6, 719, 1086 },
			["Savexx|shekzeer"] = { 11, 3, 31, 845 },
			["Batix|shekzeer"] = { 6, 7, 110, 1076 },
			["Crazyskill|shekzeer"] = { 6, 7, 503, 1159 },
			["Derxibro|shekzeer"] = { 8, 3, 18, 846 },
			["Baboonplayér|shekzeer"] = { 8, 1, 768, 928 },
			["Numanuxna|shekzeer"] = { 3, 5, 71, 876 },
			["Bulba|auberdine"] = { 0, 5, 0, 1209 },
			["Tamr|auberdine"] = { 0, 3, 0, 1208 },
			["Ceendare|auberdine"] = { 0, 2, 0, 1285 },
			["Cendriier|auberdine"] = { 0, 2, 0, 1269 },
			["Sangore|auberdine"] = { 0, 2, 0, 1285 },
			["Moonshadow|shekzeer"] = { 1, 0, 8, 844 },
			["Onlyswaps|shekzeer"] = { 1, 0, 9, 816 },
			["Pðiððy|shekzeer"] = { 1, 0, 9, 845 },
		},
	},
}

