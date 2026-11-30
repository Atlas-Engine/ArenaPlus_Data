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
	built = 1796003960,
	builtText = "2026-11-29 08:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Daisyqt|spineshatter"] = { 5, 11, -25, 41 },
			["Crúyff|spineshatter"] = { 2, 0, 5, 25 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Crúyff|spineshatter"] = { 18, 6, 134, 25 },
			["Hurtie|spineshatter"] = { 9, 14, -93, 108 },
			["Moscuerta|spineshatter"] = { 16, 7, 50, 78 },
			["Zanven|spineshatter"] = { 9, 14, -104, 108 },
			["Clivv|spineshatter"] = { 6, 13, -37, 68 },
			["Daisyqt|spineshatter"] = { 6, 13, -43, 41 },
			["Ellilol|thunderstrike"] = { 11, 6, 46, 165 },
			["Shadøwsfall|thunderstrike"] = { 11, 6, 46, 179 },
			["Sprö|spineshatter"] = { 7, 6, 27, 179 },
			["ßéstcømp|spineshatter"] = { 7, 6, -17, 178 },
			["Systemhack|spineshatter"] = { 10, 3, 30, 157 },
			["Imgæy|spineshatter"] = { 6, 3, 16, 170 },
			["Primár|spineshatter"] = { 6, 3, -3, 170 },
			["Пиноккио|anniversary"] = { 5, 2, 27, 174 },
			["Сократ|anniversary"] = { 5, 2, 27, 165 },
			["Mfkaxx|spineshatter"] = { 3, 2, 14, 165 },
			["Sákuråßurst|spineshatter"] = { 0, 1, -20, 165 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Crúyff|spineshatter"] = { 18, 6, 134, 25 },
			["Hurtie|spineshatter"] = { 9, 14, -93, 108 },
			["Moscuerta|spineshatter"] = { 16, 7, 50, 78 },
			["Zanven|spineshatter"] = { 9, 14, -104, 108 },
			["Clivv|spineshatter"] = { 6, 13, -37, 68 },
			["Daisyqt|spineshatter"] = { 6, 13, -43, 41 },
			["Primár|spineshatter"] = { 14, 5, -35, 170 },
			["Ellilol|thunderstrike"] = { 11, 6, 46, 165 },
			["Shadøwsfall|thunderstrike"] = { 11, 6, 46, 179 },
			["Sprö|spineshatter"] = { 7, 6, 27, 179 },
			["ßéstcømp|spineshatter"] = { 7, 6, -17, 178 },
			["Systemhack|spineshatter"] = { 10, 3, 30, 157 },
			["Therín|spineshatter"] = { 8, 2, -9, 280 },
			["Imgæy|spineshatter"] = { 6, 3, 16, 170 },
			["Пиноккио|anniversary"] = { 5, 2, 27, 174 },
			["Сократ|anniversary"] = { 5, 2, 27, 165 },
			["Mfkaxx|spineshatter"] = { 3, 2, 14, 165 },
			["Blazedx|spineshatter"] = { 3, 1, 35, 345 },
			["Keepdistance|spineshatter"] = { 0, 1, -20, 277 },
			["Radamsa|spineshatter"] = { 0, 1, -20, 276 },
			["Sákuråßurst|spineshatter"] = { 0, 1, -20, 165 },
			["Setupxd|spineshatter"] = { 0, 1, -13, 345 },
			["Soulmoo|spineshatter"] = { 1, 0, 4, 261 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Crúyff|spineshatter"] = { 18, 6, 134, 25 },
			["Hurtie|spineshatter"] = { 9, 14, -93, 108 },
			["Moscuerta|spineshatter"] = { 16, 7, 50, 78 },
			["Zanven|spineshatter"] = { 9, 14, -104, 108 },
			["Clivv|spineshatter"] = { 6, 13, -37, 68 },
			["Daisyqt|spineshatter"] = { 6, 13, -43, 41 },
			["Primár|spineshatter"] = { 14, 5, -35, 170 },
			["Ellilol|thunderstrike"] = { 11, 6, 46, 165 },
			["Shadøwsfall|thunderstrike"] = { 11, 6, 46, 179 },
			["Setupxd|spineshatter"] = { 5, 10, -113, 345 },
			["Akaaii|spineshatter"] = { 7, 7, 23, 477 },
			["Sprö|spineshatter"] = { 7, 6, 27, 179 },
			["ßéstcømp|spineshatter"] = { 7, 6, -17, 178 },
			["Systemhack|spineshatter"] = { 10, 3, 30, 157 },
			["Therín|spineshatter"] = { 8, 2, -9, 280 },
			["Imgæy|spineshatter"] = { 6, 3, 16, 170 },
			["Growthy|spineshatter"] = { 2, 6, -85, 461 },
			["Mblol|spineshatter"] = { 7, 1, 4, 491 },
			["Notagainqt|spineshatter"] = { 7, 1, 4, 490 },
			["Imzomba|spineshatter"] = { 3, 4, -26, 525 },
			["Пиноккио|anniversary"] = { 5, 2, 27, 174 },
			["Сократ|anniversary"] = { 5, 2, 27, 165 },
			["Mfkaxx|spineshatter"] = { 3, 2, 14, 165 },
			["Blazedx|spineshatter"] = { 3, 1, 35, 345 },
			["Klissang|spineshatter"] = { 3, 1, 35, 406 },
			["Bimbolo|spineshatter"] = { 0, 2, -28, 372 },
			["Oldp|spineshatter"] = { 2, 0, 19, 447 },
			["Keepdistance|spineshatter"] = { 0, 1, -20, 277 },
			["Radamsa|spineshatter"] = { 0, 1, -20, 276 },
			["Sákuråßurst|spineshatter"] = { 0, 1, -20, 165 },
			["Soulmoo|spineshatter"] = { 1, 0, 4, 261 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Daisyqt|spineshatter"] = { 15, 20, -11, 41 },
			["Пиноккио|anniversary"] = { 19, 9, 63, 174 },
			["Сократ|anniversary"] = { 19, 9, 63, 165 },
			["Crúyff|spineshatter"] = { 18, 6, 134, 25 },
			["Hurtie|spineshatter"] = { 9, 14, -93, 108 },
			["Moscuerta|spineshatter"] = { 16, 7, 50, 78 },
			["Orcabrina|spineshatter"] = { 15, 8, 12, 1405 },
			["Sustanøn|spineshatter"] = { 15, 8, 10, 1405 },
			["Zanven|spineshatter"] = { 9, 14, -104, 108 },
			["Clivv|spineshatter"] = { 6, 13, -37, 68 },
			["Primár|spineshatter"] = { 14, 5, -35, 170 },
			["Ellilol|thunderstrike"] = { 11, 6, 46, 165 },
			["Shadøwsfall|thunderstrike"] = { 11, 6, 46, 179 },
			["Setupxd|spineshatter"] = { 5, 10, -113, 345 },
			["Akaaii|spineshatter"] = { 7, 7, 23, 477 },
			["Sprö|spineshatter"] = { 7, 6, 27, 179 },
			["ßéstcømp|spineshatter"] = { 7, 6, -17, 178 },
			["Systemhack|spineshatter"] = { 10, 3, 30, 157 },
			["Therín|spineshatter"] = { 8, 2, -9, 280 },
			["Imgæy|spineshatter"] = { 6, 3, 16, 170 },
			["Growthy|spineshatter"] = { 2, 6, -85, 461 },
			["Mblol|spineshatter"] = { 7, 1, 4, 491 },
			["Notagainqt|spineshatter"] = { 7, 1, 4, 490 },
			["Imzomba|spineshatter"] = { 3, 4, -26, 525 },
			["Mfkaxx|spineshatter"] = { 3, 2, 14, 165 },
			["Blazedx|spineshatter"] = { 3, 1, 35, 345 },
			["Klissang|spineshatter"] = { 3, 1, 35, 406 },
			["Bimbolo|spineshatter"] = { 0, 2, -28, 372 },
			["Oldp|spineshatter"] = { 2, 0, 19, 447 },
			["Keepdistance|spineshatter"] = { 0, 1, -20, 277 },
			["Radamsa|spineshatter"] = { 0, 1, -20, 276 },
			["Sákuråßurst|spineshatter"] = { 0, 1, -20, 165 },
			["Soulmoo|spineshatter"] = { 1, 0, 4, 261 },
		},
	},
}

