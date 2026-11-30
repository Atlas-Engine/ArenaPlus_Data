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
	built = 1796011159,
	builtText = "2026-11-29 10:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Mfkaxx|spineshatter"] = { 15, 5, 94, 122 },
			["Crúyff|spineshatter"] = { 2, 0, 5, 145 },
			["Sákuråßurst|spineshatter"] = { 1, 1, -13, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mfkaxx|spineshatter"] = { 18, 7, 108, 122 },
			["Crúyff|spineshatter"] = { 18, 6, 134, 145 },
			["Hurtie|spineshatter"] = { 9, 14, -93, 228 },
			["Moscuerta|spineshatter"] = { 16, 7, 50, 198 },
			["Zanven|spineshatter"] = { 9, 14, -104, 228 },
			["Ellilol|thunderstrike"] = { 11, 6, 46, 285 },
			["Shadøwsfall|thunderstrike"] = { 11, 6, 46, 299 },
			["Sprö|spineshatter"] = { 7, 6, 27, 299 },
			["ßéstcømp|spineshatter"] = { 7, 6, -17, 298 },
			["Systemhack|spineshatter"] = { 10, 3, 30, 277 },
			["Imgæy|spineshatter"] = { 6, 3, 16, 290 },
			["Primár|spineshatter"] = { 6, 3, -3, 290 },
			["Пиноккио|anniversary"] = { 5, 2, 27, 294 },
			["Сократ|anniversary"] = { 5, 2, 27, 285 },
			["Sákuråßurst|spineshatter"] = { 1, 2, -33, 105 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mfkaxx|spineshatter"] = { 18, 7, 108, 122 },
			["Crúyff|spineshatter"] = { 18, 6, 134, 145 },
			["Hurtie|spineshatter"] = { 9, 14, -93, 228 },
			["Moscuerta|spineshatter"] = { 16, 7, 50, 198 },
			["Zanven|spineshatter"] = { 9, 14, -104, 228 },
			["Primár|spineshatter"] = { 14, 5, -35, 290 },
			["Ellilol|thunderstrike"] = { 11, 6, 46, 285 },
			["Shadøwsfall|thunderstrike"] = { 11, 6, 46, 299 },
			["Setupxd|spineshatter"] = { 5, 10, -113, 465 },
			["Akaaii|spineshatter"] = { 7, 7, 23, 596 },
			["Sprö|spineshatter"] = { 7, 6, 27, 299 },
			["ßéstcømp|spineshatter"] = { 7, 6, -17, 298 },
			["Systemhack|spineshatter"] = { 10, 3, 30, 277 },
			["Therín|spineshatter"] = { 8, 2, -9, 400 },
			["Imgæy|spineshatter"] = { 6, 3, 16, 290 },
			["Growthy|spineshatter"] = { 2, 6, -85, 581 },
			["Mblol|spineshatter"] = { 7, 1, 4, 611 },
			["Notagainqt|spineshatter"] = { 7, 1, 4, 610 },
			["Imzomba|spineshatter"] = { 3, 4, -26, 645 },
			["Пиноккио|anniversary"] = { 5, 2, 27, 294 },
			["Сократ|anniversary"] = { 5, 2, 27, 285 },
			["Blazedx|spineshatter"] = { 3, 1, 35, 465 },
			["Klissang|spineshatter"] = { 3, 1, 35, 526 },
			["Sákuråßurst|spineshatter"] = { 1, 2, -33, 105 },
			["Bimbolo|spineshatter"] = { 0, 2, -28, 492 },
			["Oldp|spineshatter"] = { 2, 0, 19, 567 },
			["Keepdistance|spineshatter"] = { 0, 1, -20, 397 },
			["Radamsa|spineshatter"] = { 0, 1, -20, 396 },
			["Soulmoo|spineshatter"] = { 1, 0, 4, 381 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mfkaxx|spineshatter"] = { 18, 7, 108, 122 },
			["Crúyff|spineshatter"] = { 18, 6, 134, 145 },
			["Hurtie|spineshatter"] = { 9, 14, -93, 228 },
			["Moscuerta|spineshatter"] = { 16, 7, 50, 198 },
			["Zanven|spineshatter"] = { 9, 14, -104, 228 },
			["Primár|spineshatter"] = { 14, 5, -35, 290 },
			["Ellilol|thunderstrike"] = { 11, 6, 46, 285 },
			["Shadøwsfall|thunderstrike"] = { 11, 6, 46, 299 },
			["Setupxd|spineshatter"] = { 5, 10, -113, 465 },
			["Akaaii|spineshatter"] = { 7, 7, 23, 596 },
			["Sprö|spineshatter"] = { 7, 6, 27, 299 },
			["ßéstcømp|spineshatter"] = { 7, 6, -17, 298 },
			["Systemhack|spineshatter"] = { 10, 3, 30, 277 },
			["Therín|spineshatter"] = { 8, 2, -9, 400 },
			["Imgæy|spineshatter"] = { 6, 3, 16, 290 },
			["Growthy|spineshatter"] = { 2, 6, -85, 581 },
			["Mblol|spineshatter"] = { 7, 1, 4, 611 },
			["Notagainqt|spineshatter"] = { 7, 1, 4, 610 },
			["Imzomba|spineshatter"] = { 3, 4, -26, 645 },
			["Пиноккио|anniversary"] = { 5, 2, 27, 294 },
			["Сократ|anniversary"] = { 5, 2, 27, 285 },
			["Blazedx|spineshatter"] = { 3, 1, 35, 465 },
			["Klissang|spineshatter"] = { 3, 1, 35, 526 },
			["Sákuråßurst|spineshatter"] = { 1, 2, -33, 105 },
			["Bimbolo|spineshatter"] = { 0, 2, -28, 492 },
			["Oldp|spineshatter"] = { 2, 0, 19, 567 },
			["Keepdistance|spineshatter"] = { 0, 1, -20, 397 },
			["Radamsa|spineshatter"] = { 0, 1, -20, 396 },
			["Soulmoo|spineshatter"] = { 1, 0, 4, 381 },
		},
	},
}

