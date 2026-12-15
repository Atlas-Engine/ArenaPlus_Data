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
	built = 1797364763,
	builtText = "2026-12-15 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Xiaohong|spineshatter"] = { 8, 8, -5, 36 },
			["Meramoon|spineshatter"] = { 11, 2, 39, 28 },
			["Tomatohead|spineshatter"] = { 11, 2, 35, 28 },
			["Walida|spineshatter"] = { 5, 4, 6, 20 },
			["Shadøwsfall|thunderstrike"] = { 1, 5, -45, 41 },
			["Ellilol|thunderstrike"] = { 1, 4, -40, 46 },
			["Kugellblitz|spineshatter"] = { 4, 1, 26, 18 },
		},
		[3] = {
			["Glk|spineshatter"] = { 9, 1, 27, 30 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Xiaohong|spineshatter"] = { 8, 8, -5, 36 },
			["Meramoon|spineshatter"] = { 11, 2, 39, 28 },
			["Tomatohead|spineshatter"] = { 11, 2, 35, 28 },
			["Firles|spineshatter"] = { 6, 6, -40, 69 },
			["Druidcoachx|spineshatter"] = { 8, 3, 26, 124 },
			["Skullords|spineshatter"] = { 10, 1, 33, 165 },
			["Doko|spineshatter"] = { 5, 4, 6, 70 },
			["Walida|spineshatter"] = { 5, 4, 6, 20 },
			["Shadøwsfall|thunderstrike"] = { 1, 5, -45, 41 },
			["Ellilol|thunderstrike"] = { 1, 4, -40, 46 },
			["Kugellblitz|spineshatter"] = { 4, 1, 26, 18 },
			["Delivers|spineshatter"] = { 4, 0, 24, 165 },
			["Finerqt|spineshatter"] = { 1, 2, -43, 165 },
			["Ggnextdisc|spineshatter"] = { 1, 1, -8, 159 },
			["Milevabog|spineshatter"] = { 1, 1, -3, 160 },
			["Nosoxx|thunderstrike"] = { 0, 2, -25, 152 },
		},
		[3] = {
			["Glk|spineshatter"] = { 9, 1, 27, 30 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Xiaohong|spineshatter"] = { 8, 8, -5, 36 },
			["Meramoon|spineshatter"] = { 11, 2, 39, 28 },
			["Tomatohead|spineshatter"] = { 11, 2, 35, 28 },
			["Firles|spineshatter"] = { 6, 6, -40, 69 },
			["Skullords|spineshatter"] = { 10, 2, 10, 165 },
			["Druidcoachx|spineshatter"] = { 8, 3, 26, 124 },
			["Doko|spineshatter"] = { 5, 4, 6, 70 },
			["Walida|spineshatter"] = { 5, 4, 6, 20 },
			["Kugellblitz|spineshatter"] = { 5, 3, 0, 18 },
			["Shadøwsfall|thunderstrike"] = { 1, 5, -45, 41 },
			["Ellilol|thunderstrike"] = { 1, 4, -40, 46 },
			["Delivers|spineshatter"] = { 4, 0, 24, 165 },
			["Finerqt|spineshatter"] = { 1, 2, -43, 165 },
			["Saptain|spineshatter"] = { 2, 1, 16, 275 },
			["Ggnextdisc|spineshatter"] = { 1, 1, -8, 159 },
			["Milevabog|spineshatter"] = { 1, 1, -3, 160 },
			["Nosoxx|thunderstrike"] = { 0, 2, -25, 152 },
		},
		[3] = {
			["Glk|spineshatter"] = { 9, 1, 27, 30 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Xiaohong|spineshatter"] = { 8, 8, -5, 36 },
			["Meramoon|spineshatter"] = { 11, 2, 39, 28 },
			["Tomatohead|spineshatter"] = { 11, 2, 35, 28 },
			["Firles|spineshatter"] = { 6, 6, -40, 69 },
			["Skullords|spineshatter"] = { 10, 2, 10, 165 },
			["Druidcoachx|spineshatter"] = { 8, 3, 26, 124 },
			["Doko|spineshatter"] = { 5, 4, 6, 70 },
			["Walida|spineshatter"] = { 5, 4, 6, 20 },
			["Kugellblitz|spineshatter"] = { 5, 3, 0, 18 },
			["Shadøwsfall|thunderstrike"] = { 1, 5, -45, 41 },
			["Ellilol|thunderstrike"] = { 1, 4, -40, 46 },
			["Delivers|spineshatter"] = { 4, 0, 24, 165 },
			["Finerqt|spineshatter"] = { 1, 2, -43, 165 },
			["Saptain|spineshatter"] = { 2, 1, 16, 275 },
			["Ggnextdisc|spineshatter"] = { 1, 1, -8, 159 },
			["Milevabog|spineshatter"] = { 1, 1, -3, 160 },
			["Nosoxx|thunderstrike"] = { 0, 2, -25, 152 },
		},
		[3] = {
			["Glk|spineshatter"] = { 9, 1, 27, 30 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Meramoon|spineshatter"] = { 29, 15, 30, 28 },
			["Tomatohead|spineshatter"] = { 29, 15, -2, 28 },
			["Mblol|spineshatter"] = { 16, 16, -78, 1168 },
			["Quernx|spineshatter"] = { 21, 8, 19, 1306 },
			["Stupidänimal|spineshatter"] = { 21, 8, 53, 1305 },
			["Firles|spineshatter"] = { 17, 10, -23, 69 },
			["Forksache|spineshatter"] = { 12, 14, -25, 1332 },
			["Clivv|spineshatter"] = { 9, 15, -28, 1251 },
			["Daisyqt|spineshatter"] = { 9, 15, -28, 1271 },
			["Vemma|spineshatter"] = { 10, 12, 0, 1169 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 1252 },
			["Xiaohong|spineshatter"] = { 8, 8, -5, 36 },
			["Skullords|spineshatter"] = { 10, 2, 10, 165 },
			["Druidcoachx|spineshatter"] = { 8, 3, 26, 124 },
			["Kugellblitz|spineshatter"] = { 6, 5, -16, 18 },
			["Iogaila|spineshatter"] = { 6, 4, 35, 1425 },
			["Orcabrina|spineshatter"] = { 7, 3, 12, 1158 },
			["Psychapeute|spineshatter"] = { 4, 6, -124, 1332 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 1392 },
			["Sustanøn|spineshatter"] = { 7, 3, 12, 1158 },
			["Carrÿ|spineshatter"] = { 5, 4, 13, 1293 },
			["Doko|spineshatter"] = { 5, 4, 6, 70 },
			["Walida|spineshatter"] = { 5, 4, 6, 20 },
			["Agaj|thunderstrike"] = { 2, 4, -20, 1352 },
			["Nutcracky|spineshatter"] = { 4, 2, 40, 1294 },
			["Shadøwsfall|thunderstrike"] = { 1, 5, -45, 41 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 1245 },
			["Ellilol|thunderstrike"] = { 1, 4, -40, 46 },
			["Delivers|spineshatter"] = { 4, 0, 24, 165 },
			["Klissang|spineshatter"] = { 3, 1, 17, 1425 },
			["Perfecxion|spineshatter"] = { 2, 2, 9, 1363 },
			["Finerqt|spineshatter"] = { 1, 2, -43, 165 },
			["Saptain|spineshatter"] = { 2, 1, 16, 275 },
			["Ggnextdisc|spineshatter"] = { 1, 1, -8, 159 },
			["Milevabog|spineshatter"] = { 1, 1, -3, 160 },
			["Nosoxx|thunderstrike"] = { 0, 2, -25, 152 },
			["Udrii|spineshatter"] = { 1, 1, -12, 1425 },
		},
		[3] = {
			["Glk|spineshatter"] = { 9, 1, 27, 30 },
		},
	},
}

