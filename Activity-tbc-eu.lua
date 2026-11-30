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
	built = 1796000363,
	builtText = "2026-11-29 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Crúyff|spineshatter"] = { 13, 4, 113, 5 },
			["Clivv|spineshatter"] = { 5, 11, -21, 8 },
			["Moscuerta|spineshatter"] = { 7, 4, -6, 18 },
			["Hurtie|spineshatter"] = { 4, 5, -33, 48 },
			["Zanven|spineshatter"] = { 4, 5, -38, 48 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Hurtie|spineshatter"] = { 9, 14, -93, 48 },
			["Moscuerta|spineshatter"] = { 16, 7, 50, 18 },
			["Zanven|spineshatter"] = { 9, 14, -104, 48 },
			["Crúyff|spineshatter"] = { 16, 6, 129, 5 },
			["Clivv|spineshatter"] = { 6, 13, -37, 8 },
			["Ellilol|thunderstrike"] = { 11, 6, 46, 105 },
			["Shadøwsfall|thunderstrike"] = { 11, 6, 46, 119 },
			["Sprö|spineshatter"] = { 7, 6, 27, 119 },
			["ßéstcømp|spineshatter"] = { 7, 6, -17, 118 },
			["Systemhack|spineshatter"] = { 10, 3, 30, 97 },
			["Imgæy|spineshatter"] = { 6, 3, 16, 110 },
			["Primár|spineshatter"] = { 6, 3, -3, 110 },
			["Пиноккио|anniversary"] = { 5, 2, 27, 114 },
			["Сократ|anniversary"] = { 5, 2, 27, 105 },
			["Mfkaxx|spineshatter"] = { 3, 2, 14, 105 },
			["Daisyqt|spineshatter"] = { 1, 2, -18, 105 },
			["Sákuråßurst|spineshatter"] = { 0, 1, -20, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Hurtie|spineshatter"] = { 9, 14, -93, 48 },
			["Moscuerta|spineshatter"] = { 16, 7, 50, 18 },
			["Zanven|spineshatter"] = { 9, 14, -104, 48 },
			["Crúyff|spineshatter"] = { 16, 6, 129, 5 },
			["Clivv|spineshatter"] = { 6, 13, -37, 8 },
			["Primár|spineshatter"] = { 14, 5, -35, 110 },
			["Ellilol|thunderstrike"] = { 11, 6, 46, 105 },
			["Shadøwsfall|thunderstrike"] = { 11, 6, 46, 119 },
			["Sprö|spineshatter"] = { 7, 6, 27, 119 },
			["ßéstcømp|spineshatter"] = { 7, 6, -17, 118 },
			["Systemhack|spineshatter"] = { 10, 3, 30, 97 },
			["Therín|spineshatter"] = { 8, 2, -9, 220 },
			["Imgæy|spineshatter"] = { 6, 3, 16, 110 },
			["Пиноккио|anniversary"] = { 5, 2, 27, 114 },
			["Сократ|anniversary"] = { 5, 2, 27, 105 },
			["Mfkaxx|spineshatter"] = { 3, 2, 14, 105 },
			["Blazedx|spineshatter"] = { 3, 1, 35, 285 },
			["Klissang|spineshatter"] = { 3, 1, 35, 346 },
			["Daisyqt|spineshatter"] = { 1, 2, -18, 105 },
			["Bimbolo|spineshatter"] = { 0, 2, -28, 312 },
			["Keepdistance|spineshatter"] = { 0, 1, -20, 217 },
			["Radamsa|spineshatter"] = { 0, 1, -20, 217 },
			["Sákuråßurst|spineshatter"] = { 0, 1, -20, 105 },
			["Setupxd|spineshatter"] = { 0, 1, -13, 285 },
			["Soulmoo|spineshatter"] = { 1, 0, 4, 201 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Hurtie|spineshatter"] = { 9, 14, -93, 48 },
			["Moscuerta|spineshatter"] = { 16, 7, 50, 18 },
			["Zanven|spineshatter"] = { 9, 14, -104, 48 },
			["Crúyff|spineshatter"] = { 16, 6, 129, 5 },
			["Clivv|spineshatter"] = { 6, 13, -37, 8 },
			["Primár|spineshatter"] = { 14, 5, -35, 110 },
			["Ellilol|thunderstrike"] = { 11, 6, 46, 105 },
			["Shadøwsfall|thunderstrike"] = { 11, 6, 46, 119 },
			["Setupxd|spineshatter"] = { 5, 10, -113, 285 },
			["Akaaii|spineshatter"] = { 7, 7, 23, 417 },
			["Sprö|spineshatter"] = { 7, 6, 27, 119 },
			["ßéstcømp|spineshatter"] = { 7, 6, -17, 118 },
			["Systemhack|spineshatter"] = { 10, 3, 30, 97 },
			["Therín|spineshatter"] = { 8, 2, -9, 220 },
			["Imgæy|spineshatter"] = { 6, 3, 16, 110 },
			["Growthy|spineshatter"] = { 2, 6, -85, 401 },
			["Mblol|spineshatter"] = { 7, 1, 4, 431 },
			["Notagainqt|spineshatter"] = { 7, 1, 4, 430 },
			["Imzomba|spineshatter"] = { 3, 4, -26, 465 },
			["Пиноккио|anniversary"] = { 5, 2, 27, 114 },
			["Сократ|anniversary"] = { 5, 2, 27, 105 },
			["Mfkaxx|spineshatter"] = { 3, 2, 14, 105 },
			["Blazedx|spineshatter"] = { 3, 1, 35, 285 },
			["Klissang|spineshatter"] = { 3, 1, 35, 346 },
			["Daisyqt|spineshatter"] = { 1, 2, -18, 105 },
			["Bimbolo|spineshatter"] = { 0, 2, -28, 312 },
			["Oldp|spineshatter"] = { 2, 0, 19, 387 },
			["Keepdistance|spineshatter"] = { 0, 1, -20, 217 },
			["Radamsa|spineshatter"] = { 0, 1, -20, 217 },
			["Sákuråßurst|spineshatter"] = { 0, 1, -20, 105 },
			["Soulmoo|spineshatter"] = { 1, 0, 4, 201 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Пиноккио|anniversary"] = { 19, 9, 63, 114 },
			["Сократ|anniversary"] = { 19, 9, 63, 105 },
			["Hurtie|spineshatter"] = { 9, 14, -93, 48 },
			["Moscuerta|spineshatter"] = { 16, 7, 50, 18 },
			["Orcabrina|spineshatter"] = { 15, 8, 12, 1345 },
			["Sustanøn|spineshatter"] = { 15, 8, 10, 1345 },
			["Zanven|spineshatter"] = { 9, 14, -104, 48 },
			["Crúyff|spineshatter"] = { 16, 6, 129, 5 },
			["Clivv|spineshatter"] = { 6, 13, -37, 8 },
			["Daisyqt|spineshatter"] = { 10, 9, 14, 105 },
			["Primár|spineshatter"] = { 14, 5, -35, 110 },
			["Ellilol|thunderstrike"] = { 11, 6, 46, 105 },
			["Shadøwsfall|thunderstrike"] = { 11, 6, 46, 119 },
			["Setupxd|spineshatter"] = { 5, 10, -113, 285 },
			["Akaaii|spineshatter"] = { 7, 7, 23, 417 },
			["Sprö|spineshatter"] = { 7, 6, 27, 119 },
			["ßéstcømp|spineshatter"] = { 7, 6, -17, 118 },
			["Systemhack|spineshatter"] = { 10, 3, 30, 97 },
			["Therín|spineshatter"] = { 8, 2, -9, 220 },
			["Imgæy|spineshatter"] = { 6, 3, 16, 110 },
			["Growthy|spineshatter"] = { 2, 6, -85, 401 },
			["Mblol|spineshatter"] = { 7, 1, 4, 431 },
			["Notagainqt|spineshatter"] = { 7, 1, 4, 430 },
			["Imzomba|spineshatter"] = { 3, 4, -26, 465 },
			["Mfkaxx|spineshatter"] = { 3, 2, 14, 105 },
			["Blazedx|spineshatter"] = { 3, 1, 35, 285 },
			["Klissang|spineshatter"] = { 3, 1, 35, 346 },
			["Bimbolo|spineshatter"] = { 0, 2, -28, 312 },
			["Oldp|spineshatter"] = { 2, 0, 19, 387 },
			["Keepdistance|spineshatter"] = { 0, 1, -20, 217 },
			["Radamsa|spineshatter"] = { 0, 1, -20, 217 },
			["Sákuråßurst|spineshatter"] = { 0, 1, -20, 105 },
			["Soulmoo|spineshatter"] = { 1, 0, 4, 201 },
		},
	},
}

