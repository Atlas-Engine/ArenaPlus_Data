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
	built = 1796680758,
	builtText = "2026-12-07 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 2, 8, -55, 21 },
			["Tìes|spineshatter"] = { 8, 1, 76, 35 },
			["Defaulto|spineshatter"] = { 4, 4, -11, 16 },
			["Forksache|spineshatter"] = { 5, 3, 16, 30 },
			["Nennx|spineshatter"] = { 5, 3, 23, 52 },
			["Visender|spineshatter"] = { 4, 4, 20, 18 },
			["Shadøwsfall|thunderstrike"] = { 0, 2, -29, 12 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Shadøwsfall|thunderstrike"] = { 8, 12, -24, 12 },
			["Ellilol|thunderstrike"] = { 8, 11, -8, 21 },
			["Tìes|spineshatter"] = { 10, 3, 61, 35 },
			["Imgæy|spineshatter"] = { 10, 2, 76, 105 },
			["Primár|spineshatter"] = { 10, 2, 85, 105 },
			["Delivers|spineshatter"] = { 6, 5, -11, 105 },
			["Druidcoachx|spineshatter"] = { 6, 5, -35, 111 },
			["Nosoxx|thunderstrike"] = { 7, 4, 30, 61 },
			["Defaulto|spineshatter"] = { 4, 4, -11, 16 },
			["Forksache|spineshatter"] = { 5, 3, 16, 30 },
			["Nennx|spineshatter"] = { 5, 3, 23, 52 },
			["Visender|spineshatter"] = { 4, 4, 20, 18 },
			["Nutcracky|spineshatter"] = { 2, 4, -26, 105 },
			["Stupidänimal|spineshatter"] = { 2, 2, -37, 105 },
			["Mfkaxx|spineshatter"] = { 0, 3, -39, 89 },
			["Skullords|spineshatter"] = { 0, 3, -31, 105 },
			["Sonickan|thunderstrike"] = { 2, 1, 4, 105 },
			["Izabelyrg|spineshatter"] = { 1, 1, -15, 163 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Shadøwsfall|thunderstrike"] = { 16, 13, 40, 12 },
			["Ellilol|thunderstrike"] = { 16, 12, 56, 21 },
			["Visender|spineshatter"] = { 12, 4, 76, 18 },
			["Tìes|spineshatter"] = { 10, 3, 61, 35 },
			["Imgæy|spineshatter"] = { 10, 2, 76, 105 },
			["Primár|spineshatter"] = { 10, 2, 85, 105 },
			["Delivers|spineshatter"] = { 6, 5, -11, 105 },
			["Druidcoachx|spineshatter"] = { 6, 5, -35, 111 },
			["Nosoxx|thunderstrike"] = { 7, 4, 30, 61 },
			["Luxani|spineshatter"] = { 8, 2, -14, 331 },
			["Weavex|spineshatter"] = { 8, 2, -12, 310 },
			["Defaulto|spineshatter"] = { 4, 4, -11, 16 },
			["Forksache|spineshatter"] = { 5, 3, 16, 30 },
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 236 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 238 },
			["Nennx|spineshatter"] = { 5, 3, 23, 52 },
			["Nutcracky|spineshatter"] = { 2, 4, -26, 105 },
			["Skullords|spineshatter"] = { 0, 5, -43, 105 },
			["Sonickan|thunderstrike"] = { 3, 1, 6, 105 },
			["Stupidänimal|spineshatter"] = { 2, 2, -37, 105 },
			["Mfkaxx|spineshatter"] = { 0, 3, -39, 89 },
			["Djznx|thunderstrike"] = { 2, 0, 30, 312 },
			["Izabelyrg|spineshatter"] = { 1, 1, -15, 163 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 285 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 187 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Shadøwsfall|thunderstrike"] = { 16, 13, 40, 12 },
			["Ellilol|thunderstrike"] = { 16, 12, 56, 21 },
			["Defaulto|spineshatter"] = { 16, 4, 30, 16 },
			["Visender|spineshatter"] = { 16, 4, 112, 18 },
			["Tìes|spineshatter"] = { 10, 3, 61, 35 },
			["Imgæy|spineshatter"] = { 10, 2, 76, 105 },
			["Primár|spineshatter"] = { 10, 2, 85, 105 },
			["Delivers|spineshatter"] = { 6, 5, -11, 105 },
			["Druidcoachx|spineshatter"] = { 6, 5, -35, 111 },
			["Nosoxx|thunderstrike"] = { 7, 4, 30, 61 },
			["Luxani|spineshatter"] = { 8, 2, -14, 331 },
			["Weavex|spineshatter"] = { 8, 2, -12, 310 },
			["Forksache|spineshatter"] = { 5, 3, 16, 30 },
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 236 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 238 },
			["Nennx|spineshatter"] = { 5, 3, 23, 52 },
			["Nutcracky|spineshatter"] = { 2, 4, -26, 105 },
			["Skullords|spineshatter"] = { 0, 5, -43, 105 },
			["Sonickan|thunderstrike"] = { 3, 1, 6, 105 },
			["Stupidänimal|spineshatter"] = { 2, 2, -37, 105 },
			["Mfkaxx|spineshatter"] = { 0, 3, -39, 89 },
			["Djznx|thunderstrike"] = { 2, 0, 30, 312 },
			["Izabelyrg|spineshatter"] = { 1, 1, -15, 163 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 285 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 187 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Shadøwsfall|thunderstrike"] = { 16, 13, 40, 12 },
			["Ellilol|thunderstrike"] = { 16, 12, 56, 21 },
			["Clivv|spineshatter"] = { 10, 12, -39, 1293 },
			["Daisyqt|spineshatter"] = { 10, 12, -39, 1293 },
			["Defaulto|spineshatter"] = { 16, 4, 30, 16 },
			["Visender|spineshatter"] = { 16, 4, 112, 18 },
			["Tìes|spineshatter"] = { 10, 3, 61, 35 },
			["Imgæy|spineshatter"] = { 10, 2, 76, 105 },
			["Primár|spineshatter"] = { 10, 2, 85, 105 },
			["Daddybeast|spineshatter"] = { 9, 2, 152, 1319 },
			["Delivers|spineshatter"] = { 6, 5, -11, 105 },
			["Druidcoachx|spineshatter"] = { 6, 5, -35, 111 },
			["Moscuerta|spineshatter"] = { 9, 2, 46, 1319 },
			["Nosoxx|thunderstrike"] = { 7, 4, 30, 61 },
			["Luxani|spineshatter"] = { 8, 2, -14, 331 },
			["Weavex|spineshatter"] = { 8, 2, -12, 310 },
			["Forksache|spineshatter"] = { 5, 3, 16, 30 },
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 236 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 238 },
			["Nennx|spineshatter"] = { 5, 3, 23, 52 },
			["Nutcracky|spineshatter"] = { 2, 4, -26, 105 },
			["Izabelyrg|spineshatter"] = { 4, 1, 13, 163 },
			["Skullords|spineshatter"] = { 0, 5, -43, 105 },
			["Sonickan|thunderstrike"] = { 3, 1, 6, 105 },
			["Stupidänimal|spineshatter"] = { 2, 2, -37, 105 },
			["Mfkaxx|spineshatter"] = { 0, 3, -39, 89 },
			["Panicspank|spineshatter"] = { 0, 3, -18, 1365 },
			["Pinkwidow|spineshatter"] = { 3, 0, 27, 1287 },
			["Rejverka|spineshatter"] = { 3, 0, 21, 1365 },
			["Djznx|thunderstrike"] = { 2, 0, 30, 312 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 285 },
			["Veylorth|spineshatter"] = { 1, 1, -8, 1365 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 187 },
		},
	},
}

