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
	built = 1796605175,
	builtText = "2026-12-06 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 2, 9, -42, 34 },
			["Daisyqt|spineshatter"] = { 2, 9, -42, 33 },
			["Daddybeast|spineshatter"] = { 6, 2, 95, 59 },
			["Moscuerta|spineshatter"] = { 6, 2, 16, 59 },
			["Izabelyrg|spineshatter"] = { 3, 0, 28, 19 },
			["Pinkwidow|spineshatter"] = { 3, 0, 27, 28 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 10, 12, -39, 34 },
			["Daisyqt|spineshatter"] = { 10, 12, -39, 33 },
			["Daddybeast|spineshatter"] = { 9, 2, 152, 59 },
			["Moscuerta|spineshatter"] = { 9, 2, 46, 59 },
			["Izabelyrg|spineshatter"] = { 3, 0, 28, 19 },
			["Panicspank|spineshatter"] = { 0, 3, -18, 106 },
			["Pinkwidow|spineshatter"] = { 3, 0, 27, 28 },
			["Rejverka|spineshatter"] = { 3, 0, 21, 106 },
			["Veylorth|spineshatter"] = { 1, 1, -8, 106 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 10, 12, -39, 34 },
			["Daisyqt|spineshatter"] = { 10, 12, -39, 33 },
			["Hanmeimei|spineshatter"] = { 12, 8, 3, 318 },
			["Daddybeast|spineshatter"] = { 9, 2, 152, 59 },
			["Moscuerta|spineshatter"] = { 9, 2, 46, 59 },
			["Forksache|spineshatter"] = { 6, 4, -14, 260 },
			["Nennx|spineshatter"] = { 6, 4, 0, 259 },
			["Sonickan|thunderstrike"] = { 4, 4, 0, 286 },
			["Aethèl|spineshatter"] = { 4, 1, -3, 261 },
			["Skullords|spineshatter"] = { 4, 1, 10, 232 },
			["Trongodx|spineshatter"] = { 5, 0, 45, 319 },
			["Izabelyrg|spineshatter"] = { 3, 0, 28, 19 },
			["Panicspank|spineshatter"] = { 0, 3, -18, 106 },
			["Pinkwidow|spineshatter"] = { 3, 0, 27, 28 },
			["Rejverka|spineshatter"] = { 3, 0, 21, 106 },
			["Rápp|spineshatter"] = { 0, 2, -23, 286 },
			["Veylorth|spineshatter"] = { 1, 1, -8, 106 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Amarol|spineshatter"] = { 25, 11, 149, 420 },
			["Defaulto|spineshatter"] = { 25, 11, 199, 419 },
			["Clivv|spineshatter"] = { 10, 12, -39, 34 },
			["Daisyqt|spineshatter"] = { 10, 12, -39, 33 },
			["Darkmid|spineshatter"] = { 17, 5, 78, 365 },
			["Tomatohead|spineshatter"] = { 17, 5, -104, 365 },
			["Hanmeimei|spineshatter"] = { 12, 8, 3, 318 },
			["Trongodx|spineshatter"] = { 12, 8, 28, 319 },
			["Dapqueue|spineshatter"] = { 7, 10, -21, 483 },
			["Dominus|spineshatter"] = { 7, 10, -33, 481 },
			["Daddybeast|spineshatter"] = { 9, 2, 152, 59 },
			["Lyswr|spineshatter"] = { 4, 7, -16, 466 },
			["Moscuerta|spineshatter"] = { 9, 2, 46, 59 },
			["Zalguu|spineshatter"] = { 4, 7, -16, 529 },
			["Forksache|spineshatter"] = { 6, 4, -14, 260 },
			["Nennx|spineshatter"] = { 6, 4, 0, 259 },
			["Sonickan|thunderstrike"] = { 4, 4, 0, 286 },
			["Aethèl|spineshatter"] = { 4, 1, -3, 261 },
			["Skullords|spineshatter"] = { 4, 1, 10, 232 },
			["Izabelyrg|spineshatter"] = { 3, 0, 28, 19 },
			["Panicspank|spineshatter"] = { 0, 3, -18, 106 },
			["Pinkwidow|spineshatter"] = { 3, 0, 27, 28 },
			["Rejverka|spineshatter"] = { 3, 0, 21, 106 },
			["Rápp|spineshatter"] = { 0, 2, -23, 286 },
			["Veylorth|spineshatter"] = { 1, 1, -8, 106 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 20, 23, -21, 34 },
			["Daisyqt|spineshatter"] = { 20, 23, -21, 33 },
			["Amarol|spineshatter"] = { 25, 11, 149, 420 },
			["Defaulto|spineshatter"] = { 25, 11, 199, 419 },
			["Orcabrina|spineshatter"] = { 13, 13, 13, 1376 },
			["Sustanøn|spineshatter"] = { 13, 13, 13, 1376 },
			["Darkmid|spineshatter"] = { 17, 5, 78, 365 },
			["Tomatohead|spineshatter"] = { 17, 5, -104, 365 },
			["Moscuerta|spineshatter"] = { 16, 5, 76, 59 },
			["Hanmeimei|spineshatter"] = { 12, 8, 3, 318 },
			["Trongodx|spineshatter"] = { 12, 8, 28, 319 },
			["Riotx|spineshatter"] = { 13, 6, -14, 1366 },
			["Dapqueue|spineshatter"] = { 7, 10, -21, 483 },
			["Dominus|spineshatter"] = { 7, 10, -33, 481 },
			["Iggysmalls|spineshatter"] = { 11, 6, -13, 1366 },
			["Daddybeast|spineshatter"] = { 9, 2, 152, 59 },
			["Lyswr|spineshatter"] = { 4, 7, -16, 466 },
			["Zalguu|spineshatter"] = { 4, 7, -16, 529 },
			["Forksache|spineshatter"] = { 6, 4, -14, 260 },
			["Nennx|spineshatter"] = { 6, 4, 0, 259 },
			["Systemhack|spineshatter"] = { 7, 3, 19, 1383 },
			["Sonickan|thunderstrike"] = { 4, 4, 0, 286 },
			["Aethèl|spineshatter"] = { 4, 1, -3, 261 },
			["Skullords|spineshatter"] = { 4, 1, 10, 232 },
			["Izabelyrg|spineshatter"] = { 3, 0, 28, 19 },
			["Panicspank|spineshatter"] = { 0, 3, -18, 106 },
			["Pinkwidow|spineshatter"] = { 3, 0, 27, 28 },
			["Rejverka|spineshatter"] = { 3, 0, 21, 106 },
			["Halfling|spineshatter"] = { 1, 1, -8, 1366 },
			["Rápp|spineshatter"] = { 0, 2, -23, 286 },
			["Veylorth|spineshatter"] = { 1, 1, -8, 106 },
		},
	},
}

