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
	built = 1797350363,
	builtText = "2026-12-15 10:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Kugellblitz|spineshatter"] = { 1, 2, -26, 27 },
			["Skullords|spineshatter"] = { 0, 1, -23, 51 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Kugellblitz|spineshatter"] = { 1, 2, -26, 27 },
			["Skullords|spineshatter"] = { 0, 1, -23, 51 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Kugellblitz|spineshatter"] = { 1, 2, -26, 27 },
			["Skullords|spineshatter"] = { 0, 1, -23, 51 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kugellblitz|spineshatter"] = { 1, 2, -26, 27 },
			["Skullords|spineshatter"] = { 0, 1, -23, 51 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 21, 22, -116, 928 },
			["Meramoon|spineshatter"] = { 18, 13, -9, 1056 },
			["Tomatohead|spineshatter"] = { 18, 13, -37, 1056 },
			["Quernx|spineshatter"] = { 21, 8, 19, 1066 },
			["Stupidänimal|spineshatter"] = { 21, 8, 53, 1065 },
			["Vemma|spineshatter"] = { 11, 16, -9, 929 },
			["Forksache|spineshatter"] = { 12, 14, -25, 1092 },
			["Clivv|spineshatter"] = { 9, 15, -28, 1011 },
			["Daisyqt|spineshatter"] = { 9, 15, -28, 1031 },
			["Orcabrina|spineshatter"] = { 12, 9, 6, 918 },
			["Sustanøn|spineshatter"] = { 12, 9, 6, 918 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 1012 },
			["Firles|spineshatter"] = { 11, 4, 17, 1185 },
			["Lôlgroundit|spineshatter"] = { 11, 4, 90, 1264 },
			["Iogaila|spineshatter"] = { 6, 4, 35, 1185 },
			["Psychapeute|spineshatter"] = { 4, 6, -124, 1092 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 1152 },
			["Carrÿ|spineshatter"] = { 5, 4, 13, 1053 },
			["Agaj|thunderstrike"] = { 2, 4, -20, 1112 },
			["Kugellblitz|spineshatter"] = { 2, 4, -42, 27 },
			["Nutcracky|spineshatter"] = { 4, 2, 40, 1054 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 1005 },
			["Bernadotte|thunderstrike"] = { 4, 1, 29, 1399 },
			["Henchlex|spineshatter"] = { 2, 3, -23, 1235 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 1365 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 1236 },
			["Klissang|spineshatter"] = { 3, 1, 17, 1185 },
			["Perfecxion|spineshatter"] = { 2, 2, 9, 1123 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 1269 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 1310 },
			["Icehell|spineshatter"] = { 2, 0, 7, 1311 },
			["Udrii|spineshatter"] = { 1, 1, -12, 1185 },
			["Doko|spineshatter"] = { 1, 0, 8, 1292 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 1365 },
			["Skullords|spineshatter"] = { 0, 1, -23, 51 },
			["Walida|spineshatter"] = { 1, 0, 8, 1263 },
		},
	},
}

