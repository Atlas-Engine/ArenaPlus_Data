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
	built = 1797357564,
	builtText = "2026-12-15 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Druidcoachx|spineshatter"] = { 8, 3, 26, 4 },
			["Skullords|spineshatter"] = { 10, 1, 33, 45 },
			["Delivers|spineshatter"] = { 4, 0, 24, 45 },
			["Finerqt|spineshatter"] = { 1, 2, -43, 45 },
			["Ggnextdisc|spineshatter"] = { 1, 1, -8, 39 },
			["Milevabog|spineshatter"] = { 1, 1, -3, 40 },
			["Nosoxx|thunderstrike"] = { 0, 2, -25, 32 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 10, 2, 10, 45 },
			["Druidcoachx|spineshatter"] = { 8, 3, 26, 4 },
			["Delivers|spineshatter"] = { 4, 0, 24, 45 },
			["Finerqt|spineshatter"] = { 1, 2, -43, 45 },
			["Kugellblitz|spineshatter"] = { 1, 2, -26, 147 },
			["Saptain|spineshatter"] = { 2, 1, 16, 155 },
			["Ggnextdisc|spineshatter"] = { 1, 1, -8, 39 },
			["Milevabog|spineshatter"] = { 1, 1, -3, 40 },
			["Nosoxx|thunderstrike"] = { 0, 2, -25, 32 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 10, 2, 10, 45 },
			["Druidcoachx|spineshatter"] = { 8, 3, 26, 4 },
			["Delivers|spineshatter"] = { 4, 0, 24, 45 },
			["Finerqt|spineshatter"] = { 1, 2, -43, 45 },
			["Kugellblitz|spineshatter"] = { 1, 2, -26, 147 },
			["Saptain|spineshatter"] = { 2, 1, 16, 155 },
			["Ggnextdisc|spineshatter"] = { 1, 1, -8, 39 },
			["Milevabog|spineshatter"] = { 1, 1, -3, 40 },
			["Nosoxx|thunderstrike"] = { 0, 2, -25, 32 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 10, 2, 10, 45 },
			["Druidcoachx|spineshatter"] = { 8, 3, 26, 4 },
			["Delivers|spineshatter"] = { 4, 0, 24, 45 },
			["Finerqt|spineshatter"] = { 1, 2, -43, 45 },
			["Kugellblitz|spineshatter"] = { 1, 2, -26, 147 },
			["Saptain|spineshatter"] = { 2, 1, 16, 155 },
			["Ggnextdisc|spineshatter"] = { 1, 1, -8, 39 },
			["Milevabog|spineshatter"] = { 1, 1, -3, 40 },
			["Nosoxx|thunderstrike"] = { 0, 2, -25, 32 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 20, 19, -93, 1048 },
			["Meramoon|spineshatter"] = { 18, 13, -9, 1176 },
			["Tomatohead|spineshatter"] = { 18, 13, -37, 1176 },
			["Quernx|spineshatter"] = { 21, 8, 19, 1187 },
			["Stupidänimal|spineshatter"] = { 21, 8, 53, 1185 },
			["Forksache|spineshatter"] = { 12, 14, -25, 1212 },
			["Clivv|spineshatter"] = { 9, 15, -28, 1131 },
			["Daisyqt|spineshatter"] = { 9, 15, -28, 1151 },
			["Vemma|spineshatter"] = { 10, 12, 0, 1049 },
			["Orcabrina|spineshatter"] = { 12, 9, 6, 1038 },
			["Sustanøn|spineshatter"] = { 12, 9, 6, 1038 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 1132 },
			["Firles|spineshatter"] = { 11, 4, 17, 1305 },
			["Skullords|spineshatter"] = { 10, 2, 10, 45 },
			["Druidcoachx|spineshatter"] = { 8, 3, 26, 4 },
			["Lôlgroundit|spineshatter"] = { 8, 3, 69, 1384 },
			["Iogaila|spineshatter"] = { 6, 4, 35, 1305 },
			["Psychapeute|spineshatter"] = { 4, 6, -124, 1212 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 1272 },
			["Carrÿ|spineshatter"] = { 5, 4, 13, 1173 },
			["Agaj|thunderstrike"] = { 2, 4, -20, 1232 },
			["Kugellblitz|spineshatter"] = { 2, 4, -42, 147 },
			["Nutcracky|spineshatter"] = { 4, 2, 40, 1174 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 1125 },
			["Henchlex|spineshatter"] = { 2, 3, -23, 1355 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 1356 },
			["Delivers|spineshatter"] = { 4, 0, 24, 45 },
			["Klissang|spineshatter"] = { 3, 1, 17, 1305 },
			["Perfecxion|spineshatter"] = { 2, 2, 9, 1243 },
			["Finerqt|spineshatter"] = { 1, 2, -43, 45 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 1389 },
			["Saptain|spineshatter"] = { 2, 1, 16, 155 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 1430 },
			["Ggnextdisc|spineshatter"] = { 1, 1, -8, 39 },
			["Icehell|spineshatter"] = { 2, 0, 7, 1431 },
			["Milevabog|spineshatter"] = { 1, 1, -3, 40 },
			["Nosoxx|thunderstrike"] = { 0, 2, -25, 32 },
			["Udrii|spineshatter"] = { 1, 1, -12, 1305 },
			["Doko|spineshatter"] = { 1, 0, 8, 1412 },
			["Walida|spineshatter"] = { 1, 0, 8, 1383 },
		},
	},
}

