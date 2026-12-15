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
	built = 1797361165,
	builtText = "2026-12-15 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Doko|spineshatter"] = { 5, 4, 6, 10 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Druidcoachx|spineshatter"] = { 8, 3, 26, 64 },
			["Skullords|spineshatter"] = { 10, 1, 33, 105 },
			["Doko|spineshatter"] = { 5, 4, 6, 10 },
			["Delivers|spineshatter"] = { 4, 0, 24, 105 },
			["Finerqt|spineshatter"] = { 1, 2, -43, 105 },
			["Ggnextdisc|spineshatter"] = { 1, 1, -8, 99 },
			["Milevabog|spineshatter"] = { 1, 1, -3, 100 },
			["Nosoxx|thunderstrike"] = { 0, 2, -25, 92 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 10, 2, 10, 105 },
			["Druidcoachx|spineshatter"] = { 8, 3, 26, 64 },
			["Doko|spineshatter"] = { 5, 4, 6, 10 },
			["Delivers|spineshatter"] = { 4, 0, 24, 105 },
			["Finerqt|spineshatter"] = { 1, 2, -43, 105 },
			["Kugellblitz|spineshatter"] = { 1, 2, -26, 207 },
			["Saptain|spineshatter"] = { 2, 1, 16, 215 },
			["Ggnextdisc|spineshatter"] = { 1, 1, -8, 99 },
			["Milevabog|spineshatter"] = { 1, 1, -3, 100 },
			["Nosoxx|thunderstrike"] = { 0, 2, -25, 92 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 10, 2, 10, 105 },
			["Druidcoachx|spineshatter"] = { 8, 3, 26, 64 },
			["Doko|spineshatter"] = { 5, 4, 6, 10 },
			["Delivers|spineshatter"] = { 4, 0, 24, 105 },
			["Finerqt|spineshatter"] = { 1, 2, -43, 105 },
			["Kugellblitz|spineshatter"] = { 1, 2, -26, 207 },
			["Saptain|spineshatter"] = { 2, 1, 16, 215 },
			["Ggnextdisc|spineshatter"] = { 1, 1, -8, 99 },
			["Milevabog|spineshatter"] = { 1, 1, -3, 100 },
			["Nosoxx|thunderstrike"] = { 0, 2, -25, 92 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 20, 19, -93, 1108 },
			["Meramoon|spineshatter"] = { 18, 13, -9, 1236 },
			["Tomatohead|spineshatter"] = { 18, 13, -37, 1236 },
			["Quernx|spineshatter"] = { 21, 8, 19, 1247 },
			["Stupidänimal|spineshatter"] = { 21, 8, 53, 1245 },
			["Forksache|spineshatter"] = { 12, 14, -25, 1272 },
			["Clivv|spineshatter"] = { 9, 15, -28, 1191 },
			["Daisyqt|spineshatter"] = { 9, 15, -28, 1211 },
			["Vemma|spineshatter"] = { 10, 12, 0, 1109 },
			["Sustanøn|spineshatter"] = { 12, 9, 6, 1098 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 1192 },
			["Firles|spineshatter"] = { 11, 4, 17, 1365 },
			["Skullords|spineshatter"] = { 10, 2, 10, 105 },
			["Druidcoachx|spineshatter"] = { 8, 3, 26, 64 },
			["Iogaila|spineshatter"] = { 6, 4, 35, 1365 },
			["Orcabrina|spineshatter"] = { 7, 3, 12, 1098 },
			["Psychapeute|spineshatter"] = { 4, 6, -124, 1272 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 1332 },
			["Carrÿ|spineshatter"] = { 5, 4, 13, 1233 },
			["Doko|spineshatter"] = { 5, 4, 6, 10 },
			["Agaj|thunderstrike"] = { 2, 4, -20, 1292 },
			["Kugellblitz|spineshatter"] = { 2, 4, -42, 207 },
			["Nutcracky|spineshatter"] = { 4, 2, 40, 1234 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 1185 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 1416 },
			["Delivers|spineshatter"] = { 4, 0, 24, 105 },
			["Klissang|spineshatter"] = { 3, 1, 17, 1365 },
			["Perfecxion|spineshatter"] = { 2, 2, 9, 1303 },
			["Finerqt|spineshatter"] = { 1, 2, -43, 105 },
			["Saptain|spineshatter"] = { 2, 1, 16, 215 },
			["Ggnextdisc|spineshatter"] = { 1, 1, -8, 99 },
			["Henchlex|spineshatter"] = { 1, 1, -7, 1415 },
			["Milevabog|spineshatter"] = { 1, 1, -3, 100 },
			["Nosoxx|thunderstrike"] = { 0, 2, -25, 92 },
			["Udrii|spineshatter"] = { 1, 1, -12, 1365 },
		},
	},
}

