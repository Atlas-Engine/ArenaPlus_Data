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
	built = 1796014766,
	builtText = "2026-11-29 11:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Sákuråßurst|spineshatter"] = { 1, 1, -13, 165 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mfkaxx|spineshatter"] = { 18, 7, 108, 182 },
			["Crúyff|spineshatter"] = { 18, 6, 134, 205 },
			["Hurtie|spineshatter"] = { 9, 14, -93, 288 },
			["Moscuerta|spineshatter"] = { 16, 7, 50, 258 },
			["Zanven|spineshatter"] = { 9, 14, -104, 288 },
			["Ellilol|thunderstrike"] = { 11, 6, 46, 345 },
			["Shadøwsfall|thunderstrike"] = { 11, 6, 46, 359 },
			["Sprö|spineshatter"] = { 7, 6, 27, 359 },
			["ßéstcømp|spineshatter"] = { 7, 6, -17, 358 },
			["Systemhack|spineshatter"] = { 10, 3, 30, 337 },
			["Imgæy|spineshatter"] = { 6, 3, 16, 350 },
			["Primár|spineshatter"] = { 6, 3, -3, 350 },
			["Пиноккио|anniversary"] = { 5, 2, 27, 354 },
			["Сократ|anniversary"] = { 5, 2, 27, 345 },
			["Sákuråßurst|spineshatter"] = { 1, 2, -33, 165 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mfkaxx|spineshatter"] = { 18, 7, 108, 182 },
			["Crúyff|spineshatter"] = { 18, 6, 134, 205 },
			["Hurtie|spineshatter"] = { 9, 14, -93, 288 },
			["Moscuerta|spineshatter"] = { 16, 7, 50, 258 },
			["Zanven|spineshatter"] = { 9, 14, -104, 288 },
			["Primár|spineshatter"] = { 14, 5, -35, 350 },
			["Ellilol|thunderstrike"] = { 11, 6, 46, 345 },
			["Shadøwsfall|thunderstrike"] = { 11, 6, 46, 359 },
			["Setupxd|spineshatter"] = { 5, 10, -113, 525 },
			["Akaaii|spineshatter"] = { 7, 7, 23, 657 },
			["Sprö|spineshatter"] = { 7, 6, 27, 359 },
			["ßéstcømp|spineshatter"] = { 7, 6, -17, 358 },
			["Systemhack|spineshatter"] = { 10, 3, 30, 337 },
			["Therín|spineshatter"] = { 8, 2, -9, 460 },
			["Imgæy|spineshatter"] = { 6, 3, 16, 350 },
			["Growthy|spineshatter"] = { 2, 6, -85, 641 },
			["Mblol|spineshatter"] = { 7, 1, 4, 671 },
			["Notagainqt|spineshatter"] = { 7, 1, 4, 671 },
			["Imzomba|spineshatter"] = { 3, 4, -26, 705 },
			["Пиноккио|anniversary"] = { 5, 2, 27, 354 },
			["Сократ|anniversary"] = { 5, 2, 27, 345 },
			["Blazedx|spineshatter"] = { 3, 1, 35, 525 },
			["Klissang|spineshatter"] = { 3, 1, 35, 586 },
			["Sákuråßurst|spineshatter"] = { 1, 2, -33, 165 },
			["Bimbolo|spineshatter"] = { 0, 2, -28, 553 },
			["Oldp|spineshatter"] = { 2, 0, 19, 627 },
			["Keepdistance|spineshatter"] = { 0, 1, -20, 457 },
			["Radamsa|spineshatter"] = { 0, 1, -20, 457 },
			["Soulmoo|spineshatter"] = { 1, 0, 4, 441 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mfkaxx|spineshatter"] = { 18, 7, 108, 182 },
			["Crúyff|spineshatter"] = { 18, 6, 134, 205 },
			["Hurtie|spineshatter"] = { 9, 14, -93, 288 },
			["Moscuerta|spineshatter"] = { 16, 7, 50, 258 },
			["Zanven|spineshatter"] = { 9, 14, -104, 288 },
			["Primár|spineshatter"] = { 14, 5, -35, 350 },
			["Ellilol|thunderstrike"] = { 11, 6, 46, 345 },
			["Shadøwsfall|thunderstrike"] = { 11, 6, 46, 359 },
			["Setupxd|spineshatter"] = { 5, 10, -113, 525 },
			["Akaaii|spineshatter"] = { 7, 7, 23, 657 },
			["Sprö|spineshatter"] = { 7, 6, 27, 359 },
			["ßéstcømp|spineshatter"] = { 7, 6, -17, 358 },
			["Systemhack|spineshatter"] = { 10, 3, 30, 337 },
			["Therín|spineshatter"] = { 8, 2, -9, 460 },
			["Imgæy|spineshatter"] = { 6, 3, 16, 350 },
			["Growthy|spineshatter"] = { 2, 6, -85, 641 },
			["Mblol|spineshatter"] = { 7, 1, 4, 671 },
			["Notagainqt|spineshatter"] = { 7, 1, 4, 671 },
			["Imzomba|spineshatter"] = { 3, 4, -26, 705 },
			["Пиноккио|anniversary"] = { 5, 2, 27, 354 },
			["Сократ|anniversary"] = { 5, 2, 27, 345 },
			["Blazedx|spineshatter"] = { 3, 1, 35, 525 },
			["Klissang|spineshatter"] = { 3, 1, 35, 586 },
			["Sákuråßurst|spineshatter"] = { 1, 2, -33, 165 },
			["Bimbolo|spineshatter"] = { 0, 2, -28, 553 },
			["Oldp|spineshatter"] = { 2, 0, 19, 627 },
			["Keepdistance|spineshatter"] = { 0, 1, -20, 457 },
			["Radamsa|spineshatter"] = { 0, 1, -20, 457 },
			["Soulmoo|spineshatter"] = { 1, 0, 4, 441 },
		},
	},
}

