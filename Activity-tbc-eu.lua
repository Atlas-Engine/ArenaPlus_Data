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

ns.ACTIVITY_BY_REGION["tbc-eu"] = {
	built = 1797353963,
	builtText = "2026-12-15 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Kugellblitz|spineshatter"] = { 1, 2, -26, 87 },
			["Saptain|spineshatter"] = { 2, 1, 16, 95 },
			["Skullords|spineshatter"] = { 0, 1, -23, 111 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Kugellblitz|spineshatter"] = { 1, 2, -26, 87 },
			["Saptain|spineshatter"] = { 2, 1, 16, 95 },
			["Skullords|spineshatter"] = { 0, 1, -23, 111 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kugellblitz|spineshatter"] = { 1, 2, -26, 87 },
			["Saptain|spineshatter"] = { 2, 1, 16, 95 },
			["Skullords|spineshatter"] = { 0, 1, -23, 111 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 20, 19, -93, 988 },
			["Meramoon|spineshatter"] = { 18, 13, -9, 1116 },
			["Tomatohead|spineshatter"] = { 18, 13, -37, 1116 },
			["Quernx|spineshatter"] = { 21, 8, 19, 1126 },
			["Stupidänimal|spineshatter"] = { 21, 8, 53, 1125 },
			["Forksache|spineshatter"] = { 12, 14, -25, 1152 },
			["Clivv|spineshatter"] = { 9, 15, -28, 1071 },
			["Daisyqt|spineshatter"] = { 9, 15, -28, 1091 },
			["Vemma|spineshatter"] = { 10, 12, 0, 989 },
			["Orcabrina|spineshatter"] = { 12, 9, 6, 978 },
			["Sustanøn|spineshatter"] = { 12, 9, 6, 978 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 1072 },
			["Firles|spineshatter"] = { 11, 4, 17, 1245 },
			["Lôlgroundit|spineshatter"] = { 11, 4, 90, 1324 },
			["Iogaila|spineshatter"] = { 6, 4, 35, 1245 },
			["Psychapeute|spineshatter"] = { 4, 6, -124, 1152 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 1212 },
			["Carrÿ|spineshatter"] = { 5, 4, 13, 1113 },
			["Agaj|thunderstrike"] = { 2, 4, -20, 1172 },
			["Kugellblitz|spineshatter"] = { 2, 4, -42, 87 },
			["Nutcracky|spineshatter"] = { 4, 2, 40, 1114 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 1065 },
			["Henchlex|spineshatter"] = { 2, 3, -23, 1295 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 1425 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 1296 },
			["Klissang|spineshatter"] = { 3, 1, 17, 1245 },
			["Perfecxion|spineshatter"] = { 2, 2, 9, 1183 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 1329 },
			["Saptain|spineshatter"] = { 2, 1, 16, 95 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 1370 },
			["Icehell|spineshatter"] = { 2, 0, 7, 1371 },
			["Udrii|spineshatter"] = { 1, 1, -12, 1245 },
			["Doko|spineshatter"] = { 1, 0, 8, 1352 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 1425 },
			["Skullords|spineshatter"] = { 0, 1, -23, 111 },
			["Walida|spineshatter"] = { 1, 0, 8, 1323 },
		},
	},
}

