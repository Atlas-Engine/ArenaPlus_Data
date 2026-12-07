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
	built = 1796601565,
	builtText = "2026-12-06 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 8, 3, 3, 45 },
			["Daisyqt|spineshatter"] = { 8, 3, 3, 45 },
			["Daddybeast|spineshatter"] = { 3, 0, 57, 44 },
			["Moscuerta|spineshatter"] = { 3, 0, 30, 45 },
			["Panicspank|spineshatter"] = { 0, 3, -18, 45 },
			["Rejverka|spineshatter"] = { 3, 0, 21, 45 },
			["Veylorth|spineshatter"] = { 1, 1, -8, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 8, 3, 3, 45 },
			["Daisyqt|spineshatter"] = { 8, 3, 3, 45 },
			["Skullords|spineshatter"] = { 3, 1, 1, 172 },
			["Daddybeast|spineshatter"] = { 3, 0, 57, 44 },
			["Moscuerta|spineshatter"] = { 3, 0, 30, 45 },
			["Panicspank|spineshatter"] = { 0, 3, -18, 45 },
			["Rejverka|spineshatter"] = { 3, 0, 21, 45 },
			["Veylorth|spineshatter"] = { 1, 1, -8, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Hanmeimei|spineshatter"] = { 12, 8, 3, 258 },
			["Darkmid|spineshatter"] = { 12, 4, 45, 305 },
			["Tomatohead|spineshatter"] = { 12, 4, -83, 305 },
			["Trongodx|spineshatter"] = { 10, 4, 61, 259 },
			["Clivv|spineshatter"] = { 8, 3, 3, 45 },
			["Daisyqt|spineshatter"] = { 8, 3, 3, 45 },
			["Defaulto|spineshatter"] = { 5, 6, 15, 359 },
			["Forksache|spineshatter"] = { 6, 4, -14, 200 },
			["Nennx|spineshatter"] = { 6, 4, 0, 199 },
			["Sonickan|thunderstrike"] = { 4, 4, 0, 225 },
			["Aethèl|spineshatter"] = { 4, 1, -3, 201 },
			["Skullords|spineshatter"] = { 4, 1, 10, 172 },
			["Daddybeast|spineshatter"] = { 3, 0, 57, 44 },
			["Moscuerta|spineshatter"] = { 3, 0, 30, 45 },
			["Panicspank|spineshatter"] = { 0, 3, -18, 45 },
			["Rejverka|spineshatter"] = { 3, 0, 21, 45 },
			["Rápp|spineshatter"] = { 0, 2, -23, 225 },
			["Veylorth|spineshatter"] = { 1, 1, -8, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Amarol|spineshatter"] = { 25, 11, 149, 360 },
			["Defaulto|spineshatter"] = { 25, 11, 199, 359 },
			["Darkmid|spineshatter"] = { 17, 5, 78, 305 },
			["Tomatohead|spineshatter"] = { 17, 5, -104, 305 },
			["Hanmeimei|spineshatter"] = { 12, 8, 3, 258 },
			["Trongodx|spineshatter"] = { 12, 8, 28, 259 },
			["Dapqueue|spineshatter"] = { 7, 10, -21, 422 },
			["Dominus|spineshatter"] = { 7, 10, -33, 421 },
			["Clivv|spineshatter"] = { 8, 3, 3, 45 },
			["Daisyqt|spineshatter"] = { 8, 3, 3, 45 },
			["Lyswr|spineshatter"] = { 4, 7, -16, 405 },
			["Zalguu|spineshatter"] = { 4, 7, -16, 469 },
			["Forksache|spineshatter"] = { 6, 4, -14, 200 },
			["Nennx|spineshatter"] = { 6, 4, 0, 199 },
			["Sonickan|thunderstrike"] = { 4, 4, 0, 225 },
			["Aethèl|spineshatter"] = { 4, 1, -3, 201 },
			["Skullords|spineshatter"] = { 4, 1, 10, 172 },
			["Daddybeast|spineshatter"] = { 3, 0, 57, 44 },
			["Moscuerta|spineshatter"] = { 3, 0, 30, 45 },
			["Panicspank|spineshatter"] = { 0, 3, -18, 45 },
			["Rejverka|spineshatter"] = { 3, 0, 21, 45 },
			["Rápp|spineshatter"] = { 0, 2, -23, 225 },
			["Veylorth|spineshatter"] = { 1, 1, -8, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Amarol|spineshatter"] = { 25, 11, 149, 360 },
			["Defaulto|spineshatter"] = { 25, 11, 199, 359 },
			["Clivv|spineshatter"] = { 18, 14, 21, 45 },
			["Daisyqt|spineshatter"] = { 18, 14, 21, 45 },
			["Orcabrina|spineshatter"] = { 13, 13, 13, 1316 },
			["Sustanøn|spineshatter"] = { 13, 13, 13, 1316 },
			["Darkmid|spineshatter"] = { 17, 5, 78, 305 },
			["Tomatohead|spineshatter"] = { 17, 5, -104, 305 },
			["Hanmeimei|spineshatter"] = { 12, 8, 3, 258 },
			["Trongodx|spineshatter"] = { 12, 8, 28, 259 },
			["Riotx|spineshatter"] = { 13, 6, -14, 1305 },
			["Dapqueue|spineshatter"] = { 7, 10, -21, 422 },
			["Dominus|spineshatter"] = { 7, 10, -33, 421 },
			["Iggysmalls|spineshatter"] = { 11, 6, -13, 1305 },
			["Moscuerta|spineshatter"] = { 10, 3, 60, 45 },
			["Lyswr|spineshatter"] = { 4, 7, -16, 405 },
			["Zalguu|spineshatter"] = { 4, 7, -16, 469 },
			["Forksache|spineshatter"] = { 6, 4, -14, 200 },
			["Nennx|spineshatter"] = { 6, 4, 0, 199 },
			["Systemhack|spineshatter"] = { 7, 3, 19, 1323 },
			["Sonickan|thunderstrike"] = { 4, 4, 0, 225 },
			["Aethèl|spineshatter"] = { 4, 1, -3, 201 },
			["Skullords|spineshatter"] = { 4, 1, 10, 172 },
			["Moistxo|spineshatter"] = { 2, 2, -36, 1412 },
			["Daddybeast|spineshatter"] = { 3, 0, 57, 44 },
			["Panicspank|spineshatter"] = { 0, 3, -18, 45 },
			["Rejverka|spineshatter"] = { 3, 0, 21, 45 },
			["Halfling|spineshatter"] = { 1, 1, -8, 1305 },
			["Rápp|spineshatter"] = { 0, 2, -23, 225 },
			["Veylorth|spineshatter"] = { 1, 1, -8, 45 },
		},
	},
}

