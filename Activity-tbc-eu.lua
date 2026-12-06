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
	built = 1796594371,
	builtText = "2026-12-06 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 3, 1, 1, 52 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Hanmeimei|spineshatter"] = { 12, 8, 3, 138 },
			["Forksache|spineshatter"] = { 6, 4, -14, 80 },
			["Nennx|spineshatter"] = { 6, 4, 0, 79 },
			["Sonickan|thunderstrike"] = { 4, 4, 0, 106 },
			["Aethèl|spineshatter"] = { 4, 1, -3, 81 },
			["Skullords|spineshatter"] = { 4, 1, 10, 52 },
			["Trongodx|spineshatter"] = { 5, 0, 45, 139 },
			["Rápp|spineshatter"] = { 0, 2, -23, 106 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Amarol|spineshatter"] = { 25, 11, 149, 240 },
			["Defaulto|spineshatter"] = { 25, 11, 199, 239 },
			["Darkmid|spineshatter"] = { 17, 5, 78, 185 },
			["Tomatohead|spineshatter"] = { 17, 5, -104, 185 },
			["Hanmeimei|spineshatter"] = { 12, 8, 3, 138 },
			["Trongodx|spineshatter"] = { 12, 8, 28, 139 },
			["Dapqueue|spineshatter"] = { 7, 10, -21, 303 },
			["Dominus|spineshatter"] = { 7, 10, -33, 301 },
			["Lyswr|spineshatter"] = { 4, 7, -16, 286 },
			["Zalguu|spineshatter"] = { 4, 7, -16, 349 },
			["Forksache|spineshatter"] = { 6, 4, -14, 80 },
			["Nennx|spineshatter"] = { 6, 4, 0, 79 },
			["Sonickan|thunderstrike"] = { 4, 4, 0, 106 },
			["Aethèl|spineshatter"] = { 4, 1, -3, 81 },
			["Skullords|spineshatter"] = { 4, 1, 10, 52 },
			["Rápp|spineshatter"] = { 0, 2, -23, 106 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Amarol|spineshatter"] = { 25, 11, 149, 240 },
			["Defaulto|spineshatter"] = { 25, 11, 199, 239 },
			["Darkmid|spineshatter"] = { 17, 5, 78, 185 },
			["Tomatohead|spineshatter"] = { 17, 5, -104, 185 },
			["Hanmeimei|spineshatter"] = { 12, 8, 3, 138 },
			["Trongodx|spineshatter"] = { 12, 8, 28, 139 },
			["Dapqueue|spineshatter"] = { 7, 10, -21, 303 },
			["Dominus|spineshatter"] = { 7, 10, -33, 301 },
			["Lyswr|spineshatter"] = { 4, 7, -16, 286 },
			["Zalguu|spineshatter"] = { 4, 7, -16, 349 },
			["Forksache|spineshatter"] = { 6, 4, -14, 80 },
			["Nennx|spineshatter"] = { 6, 4, 0, 79 },
			["Sonickan|thunderstrike"] = { 4, 4, 0, 106 },
			["Aethèl|spineshatter"] = { 4, 1, -3, 81 },
			["Skullords|spineshatter"] = { 4, 1, 10, 52 },
			["Rápp|spineshatter"] = { 0, 2, -23, 106 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Amarol|spineshatter"] = { 25, 11, 149, 240 },
			["Defaulto|spineshatter"] = { 25, 11, 199, 239 },
			["Clivv|spineshatter"] = { 16, 17, 17, 1251 },
			["Daisyqt|spineshatter"] = { 16, 17, 17, 1223 },
			["Orcabrina|spineshatter"] = { 13, 13, 13, 1196 },
			["Sustanøn|spineshatter"] = { 13, 13, 13, 1196 },
			["Aethèl|spineshatter"] = { 15, 8, -22, 81 },
			["Darkmid|spineshatter"] = { 17, 5, 78, 185 },
			["Tomatohead|spineshatter"] = { 17, 5, -104, 185 },
			["Hanmeimei|spineshatter"] = { 12, 8, 3, 138 },
			["Trongodx|spineshatter"] = { 12, 8, 28, 139 },
			["Iggysmalls|spineshatter"] = { 13, 6, -1, 1186 },
			["Riotx|spineshatter"] = { 13, 6, -14, 1186 },
			["Anhedønia|spineshatter"] = { 11, 7, -143, 1366 },
			["Dapqueue|spineshatter"] = { 7, 10, -21, 303 },
			["Dominus|spineshatter"] = { 7, 10, -33, 301 },
			["Moscuerta|spineshatter"] = { 13, 3, 88, 1202 },
			["Panicspank|spineshatter"] = { 7, 9, -39, 1374 },
			["Systemhack|spineshatter"] = { 13, 3, 68, 1203 },
			["Crymez|thunderstrike"] = { 8, 5, 22, 1366 },
			["Darcula|thunderstrike"] = { 8, 5, 22, 1366 },
			["Lyswr|spineshatter"] = { 4, 7, -16, 286 },
			["Zalguu|spineshatter"] = { 4, 7, -16, 349 },
			["Forksache|spineshatter"] = { 6, 4, -14, 80 },
			["Nennx|spineshatter"] = { 6, 4, 0, 79 },
			["Mortallovex|spineshatter"] = { 3, 6, -75, 1330 },
			["Sonickan|thunderstrike"] = { 4, 4, 0, 106 },
			["Skullords|spineshatter"] = { 4, 1, 10, 52 },
			["Moistxo|spineshatter"] = { 2, 2, -36, 1292 },
			["Halfling|spineshatter"] = { 1, 1, -8, 1186 },
			["Rápp|spineshatter"] = { 0, 2, -23, 106 },
			["Qusy|spineshatter"] = { 0, 1, -15, 1366 },
		},
	},
}

