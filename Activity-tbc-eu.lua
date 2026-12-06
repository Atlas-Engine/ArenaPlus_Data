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
	built = 1796597974,
	builtText = "2026-12-06 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Forksache|spineshatter"] = { 6, 4, -14, 140 },
			["Nennx|spineshatter"] = { 6, 4, 0, 139 },
			["Sonickan|thunderstrike"] = { 4, 4, 0, 166 },
			["Aethèl|spineshatter"] = { 4, 1, -3, 141 },
			["Skullords|spineshatter"] = { 4, 1, 10, 112 },
			["Rápp|spineshatter"] = { 0, 2, -23, 166 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Amarol|spineshatter"] = { 25, 11, 149, 300 },
			["Defaulto|spineshatter"] = { 25, 11, 199, 299 },
			["Darkmid|spineshatter"] = { 17, 5, 78, 245 },
			["Tomatohead|spineshatter"] = { 17, 5, -104, 245 },
			["Hanmeimei|spineshatter"] = { 12, 8, 3, 198 },
			["Trongodx|spineshatter"] = { 12, 8, 28, 199 },
			["Lyswr|spineshatter"] = { 4, 7, -16, 346 },
			["Forksache|spineshatter"] = { 6, 4, -14, 140 },
			["Nennx|spineshatter"] = { 6, 4, 0, 139 },
			["Sonickan|thunderstrike"] = { 4, 4, 0, 166 },
			["Aethèl|spineshatter"] = { 4, 1, -3, 141 },
			["Skullords|spineshatter"] = { 4, 1, 10, 112 },
			["Rápp|spineshatter"] = { 0, 2, -23, 166 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Amarol|spineshatter"] = { 25, 11, 149, 300 },
			["Defaulto|spineshatter"] = { 25, 11, 199, 299 },
			["Darkmid|spineshatter"] = { 17, 5, 78, 245 },
			["Tomatohead|spineshatter"] = { 17, 5, -104, 245 },
			["Hanmeimei|spineshatter"] = { 12, 8, 3, 198 },
			["Trongodx|spineshatter"] = { 12, 8, 28, 199 },
			["Dapqueue|spineshatter"] = { 7, 10, -21, 363 },
			["Dominus|spineshatter"] = { 7, 10, -33, 361 },
			["Lyswr|spineshatter"] = { 4, 7, -16, 346 },
			["Zalguu|spineshatter"] = { 4, 7, -16, 409 },
			["Forksache|spineshatter"] = { 6, 4, -14, 140 },
			["Nennx|spineshatter"] = { 6, 4, 0, 139 },
			["Sonickan|thunderstrike"] = { 4, 4, 0, 166 },
			["Aethèl|spineshatter"] = { 4, 1, -3, 141 },
			["Skullords|spineshatter"] = { 4, 1, 10, 112 },
			["Rápp|spineshatter"] = { 0, 2, -23, 166 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Amarol|spineshatter"] = { 25, 11, 149, 300 },
			["Defaulto|spineshatter"] = { 25, 11, 199, 299 },
			["Clivv|spineshatter"] = { 16, 17, 17, 1311 },
			["Daisyqt|spineshatter"] = { 16, 17, 17, 1283 },
			["Orcabrina|spineshatter"] = { 13, 13, 13, 1256 },
			["Sustanøn|spineshatter"] = { 13, 13, 13, 1256 },
			["Darkmid|spineshatter"] = { 17, 5, 78, 245 },
			["Tomatohead|spineshatter"] = { 17, 5, -104, 245 },
			["Hanmeimei|spineshatter"] = { 12, 8, 3, 198 },
			["Trongodx|spineshatter"] = { 12, 8, 28, 199 },
			["Iggysmalls|spineshatter"] = { 13, 6, -1, 1246 },
			["Riotx|spineshatter"] = { 13, 6, -14, 1246 },
			["Anhedønia|spineshatter"] = { 11, 7, -143, 1426 },
			["Dapqueue|spineshatter"] = { 7, 10, -21, 363 },
			["Dominus|spineshatter"] = { 7, 10, -33, 361 },
			["Crymez|thunderstrike"] = { 8, 5, 22, 1426 },
			["Darcula|thunderstrike"] = { 8, 5, 22, 1426 },
			["Lyswr|spineshatter"] = { 4, 7, -16, 346 },
			["Zalguu|spineshatter"] = { 4, 7, -16, 409 },
			["Forksache|spineshatter"] = { 6, 4, -14, 140 },
			["Moscuerta|spineshatter"] = { 7, 3, 30, 1262 },
			["Nennx|spineshatter"] = { 6, 4, 0, 139 },
			["Systemhack|spineshatter"] = { 7, 3, 19, 1263 },
			["Mortallovex|spineshatter"] = { 3, 6, -75, 1390 },
			["Sonickan|thunderstrike"] = { 4, 4, 0, 166 },
			["Aethèl|spineshatter"] = { 4, 1, -3, 141 },
			["Skullords|spineshatter"] = { 4, 1, 10, 112 },
			["Moistxo|spineshatter"] = { 2, 2, -36, 1352 },
			["Panicspank|spineshatter"] = { 1, 2, -12, 1434 },
			["Halfling|spineshatter"] = { 1, 1, -8, 1246 },
			["Rápp|spineshatter"] = { 0, 2, -23, 166 },
			["Qusy|spineshatter"] = { 0, 1, -15, 1426 },
		},
	},
}

