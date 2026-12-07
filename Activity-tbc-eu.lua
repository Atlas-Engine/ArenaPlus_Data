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
	built = 1796608767,
	builtText = "2026-12-06 08:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 10, 12, -39, 93 },
			["Daisyqt|spineshatter"] = { 10, 12, -39, 93 },
			["Daddybeast|spineshatter"] = { 9, 2, 152, 119 },
			["Moscuerta|spineshatter"] = { 9, 2, 46, 119 },
			["Izabelyrg|spineshatter"] = { 3, 0, 28, 78 },
			["Panicspank|spineshatter"] = { 0, 3, -18, 165 },
			["Pinkwidow|spineshatter"] = { 3, 0, 27, 88 },
			["Rejverka|spineshatter"] = { 3, 0, 21, 165 },
			["Veylorth|spineshatter"] = { 1, 1, -8, 165 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 10, 12, -39, 93 },
			["Daisyqt|spineshatter"] = { 10, 12, -39, 93 },
			["Daddybeast|spineshatter"] = { 9, 2, 152, 119 },
			["Moscuerta|spineshatter"] = { 9, 2, 46, 119 },
			["Forksache|spineshatter"] = { 6, 4, -14, 320 },
			["Nennx|spineshatter"] = { 6, 4, 0, 319 },
			["Sonickan|thunderstrike"] = { 4, 4, 0, 345 },
			["Aethèl|spineshatter"] = { 4, 1, -3, 321 },
			["Skullords|spineshatter"] = { 4, 1, 10, 292 },
			["Izabelyrg|spineshatter"] = { 3, 0, 28, 78 },
			["Panicspank|spineshatter"] = { 0, 3, -18, 165 },
			["Pinkwidow|spineshatter"] = { 3, 0, 27, 88 },
			["Rejverka|spineshatter"] = { 3, 0, 21, 165 },
			["Rápp|spineshatter"] = { 0, 2, -23, 345 },
			["Veylorth|spineshatter"] = { 1, 1, -8, 165 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Amarol|spineshatter"] = { 25, 11, 149, 480 },
			["Defaulto|spineshatter"] = { 25, 11, 199, 479 },
			["Clivv|spineshatter"] = { 10, 12, -39, 93 },
			["Daisyqt|spineshatter"] = { 10, 12, -39, 93 },
			["Darkmid|spineshatter"] = { 17, 5, 78, 425 },
			["Tomatohead|spineshatter"] = { 17, 5, -104, 425 },
			["Hanmeimei|spineshatter"] = { 12, 8, 3, 378 },
			["Trongodx|spineshatter"] = { 12, 8, 28, 379 },
			["Dapqueue|spineshatter"] = { 7, 10, -21, 542 },
			["Dominus|spineshatter"] = { 7, 10, -33, 541 },
			["Daddybeast|spineshatter"] = { 9, 2, 152, 119 },
			["Lyswr|spineshatter"] = { 4, 7, -16, 525 },
			["Moscuerta|spineshatter"] = { 9, 2, 46, 119 },
			["Zalguu|spineshatter"] = { 4, 7, -16, 589 },
			["Forksache|spineshatter"] = { 6, 4, -14, 320 },
			["Nennx|spineshatter"] = { 6, 4, 0, 319 },
			["Sonickan|thunderstrike"] = { 4, 4, 0, 345 },
			["Aethèl|spineshatter"] = { 4, 1, -3, 321 },
			["Skullords|spineshatter"] = { 4, 1, 10, 292 },
			["Izabelyrg|spineshatter"] = { 3, 0, 28, 78 },
			["Panicspank|spineshatter"] = { 0, 3, -18, 165 },
			["Pinkwidow|spineshatter"] = { 3, 0, 27, 88 },
			["Rejverka|spineshatter"] = { 3, 0, 21, 165 },
			["Rápp|spineshatter"] = { 0, 2, -23, 345 },
			["Veylorth|spineshatter"] = { 1, 1, -8, 165 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Amarol|spineshatter"] = { 25, 11, 149, 480 },
			["Defaulto|spineshatter"] = { 25, 11, 199, 479 },
			["Orcabrina|spineshatter"] = { 13, 13, 13, 1436 },
			["Sustanøn|spineshatter"] = { 13, 13, 13, 1436 },
			["Clivv|spineshatter"] = { 10, 12, -39, 93 },
			["Daisyqt|spineshatter"] = { 10, 12, -39, 93 },
			["Darkmid|spineshatter"] = { 17, 5, 78, 425 },
			["Tomatohead|spineshatter"] = { 17, 5, -104, 425 },
			["Hanmeimei|spineshatter"] = { 12, 8, 3, 378 },
			["Trongodx|spineshatter"] = { 12, 8, 28, 379 },
			["Riotx|spineshatter"] = { 13, 6, -14, 1425 },
			["Dapqueue|spineshatter"] = { 7, 10, -21, 542 },
			["Dominus|spineshatter"] = { 7, 10, -33, 541 },
			["Iggysmalls|spineshatter"] = { 11, 6, -13, 1425 },
			["Daddybeast|spineshatter"] = { 9, 2, 152, 119 },
			["Lyswr|spineshatter"] = { 4, 7, -16, 525 },
			["Moscuerta|spineshatter"] = { 9, 2, 46, 119 },
			["Zalguu|spineshatter"] = { 4, 7, -16, 589 },
			["Forksache|spineshatter"] = { 6, 4, -14, 320 },
			["Nennx|spineshatter"] = { 6, 4, 0, 319 },
			["Sonickan|thunderstrike"] = { 4, 4, 0, 345 },
			["Aethèl|spineshatter"] = { 4, 1, -3, 321 },
			["Skullords|spineshatter"] = { 4, 1, 10, 292 },
			["Izabelyrg|spineshatter"] = { 3, 0, 28, 78 },
			["Panicspank|spineshatter"] = { 0, 3, -18, 165 },
			["Pinkwidow|spineshatter"] = { 3, 0, 27, 88 },
			["Rejverka|spineshatter"] = { 3, 0, 21, 165 },
			["Halfling|spineshatter"] = { 1, 1, -8, 1425 },
			["Rápp|spineshatter"] = { 0, 2, -23, 345 },
			["Veylorth|spineshatter"] = { 1, 1, -8, 165 },
		},
	},
}

