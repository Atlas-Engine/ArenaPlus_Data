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
	built = 1796007562,
	builtText = "2026-11-29 09:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Sákuråßurst|spineshatter"] = { 1, 1, -13, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Mfkaxx|spineshatter"] = { 15, 5, 94, 62 },
			["Crúyff|spineshatter"] = { 15, 4, 118, 85 },
			["Moscuerta|spineshatter"] = { 7, 4, -6, 138 },
			["Hurtie|spineshatter"] = { 4, 5, -33, 168 },
			["Zanven|spineshatter"] = { 4, 5, -38, 168 },
			["Sákuråßurst|spineshatter"] = { 1, 1, -13, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mfkaxx|spineshatter"] = { 18, 7, 108, 62 },
			["Crúyff|spineshatter"] = { 18, 6, 134, 85 },
			["Hurtie|spineshatter"] = { 9, 14, -93, 168 },
			["Moscuerta|spineshatter"] = { 16, 7, 50, 138 },
			["Zanven|spineshatter"] = { 9, 14, -104, 168 },
			["Primár|spineshatter"] = { 13, 5, -38, 230 },
			["Ellilol|thunderstrike"] = { 11, 6, 46, 225 },
			["Shadøwsfall|thunderstrike"] = { 11, 6, 46, 239 },
			["Sprö|spineshatter"] = { 7, 6, 27, 239 },
			["ßéstcømp|spineshatter"] = { 7, 6, -17, 238 },
			["Systemhack|spineshatter"] = { 10, 3, 30, 217 },
			["Imgæy|spineshatter"] = { 6, 3, 16, 230 },
			["Therín|spineshatter"] = { 7, 2, -14, 340 },
			["Пиноккио|anniversary"] = { 5, 2, 27, 234 },
			["Сократ|anniversary"] = { 5, 2, 27, 225 },
			["Sákuråßurst|spineshatter"] = { 1, 2, -33, 45 },
			["Keepdistance|spineshatter"] = { 0, 1, -20, 337 },
			["Radamsa|spineshatter"] = { 0, 1, -20, 336 },
			["Soulmoo|spineshatter"] = { 1, 0, 4, 321 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mfkaxx|spineshatter"] = { 18, 7, 108, 62 },
			["Crúyff|spineshatter"] = { 18, 6, 134, 85 },
			["Hurtie|spineshatter"] = { 9, 14, -93, 168 },
			["Moscuerta|spineshatter"] = { 16, 7, 50, 138 },
			["Zanven|spineshatter"] = { 9, 14, -104, 168 },
			["Primár|spineshatter"] = { 14, 5, -35, 230 },
			["Ellilol|thunderstrike"] = { 11, 6, 46, 225 },
			["Shadøwsfall|thunderstrike"] = { 11, 6, 46, 239 },
			["Setupxd|spineshatter"] = { 5, 10, -113, 405 },
			["Akaaii|spineshatter"] = { 7, 7, 23, 537 },
			["Sprö|spineshatter"] = { 7, 6, 27, 239 },
			["ßéstcømp|spineshatter"] = { 7, 6, -17, 238 },
			["Systemhack|spineshatter"] = { 10, 3, 30, 217 },
			["Therín|spineshatter"] = { 8, 2, -9, 340 },
			["Imgæy|spineshatter"] = { 6, 3, 16, 230 },
			["Growthy|spineshatter"] = { 2, 6, -85, 521 },
			["Mblol|spineshatter"] = { 7, 1, 4, 551 },
			["Notagainqt|spineshatter"] = { 7, 1, 4, 550 },
			["Imzomba|spineshatter"] = { 3, 4, -26, 585 },
			["Пиноккио|anniversary"] = { 5, 2, 27, 234 },
			["Сократ|anniversary"] = { 5, 2, 27, 225 },
			["Blazedx|spineshatter"] = { 3, 1, 35, 405 },
			["Klissang|spineshatter"] = { 3, 1, 35, 466 },
			["Sákuråßurst|spineshatter"] = { 1, 2, -33, 45 },
			["Bimbolo|spineshatter"] = { 0, 2, -28, 432 },
			["Oldp|spineshatter"] = { 2, 0, 19, 507 },
			["Keepdistance|spineshatter"] = { 0, 1, -20, 337 },
			["Radamsa|spineshatter"] = { 0, 1, -20, 336 },
			["Soulmoo|spineshatter"] = { 1, 0, 4, 321 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mfkaxx|spineshatter"] = { 18, 7, 108, 62 },
			["Crúyff|spineshatter"] = { 18, 6, 134, 85 },
			["Hurtie|spineshatter"] = { 9, 14, -93, 168 },
			["Moscuerta|spineshatter"] = { 16, 7, 50, 138 },
			["Zanven|spineshatter"] = { 9, 14, -104, 168 },
			["Primár|spineshatter"] = { 14, 5, -35, 230 },
			["Ellilol|thunderstrike"] = { 11, 6, 46, 225 },
			["Shadøwsfall|thunderstrike"] = { 11, 6, 46, 239 },
			["Setupxd|spineshatter"] = { 5, 10, -113, 405 },
			["Akaaii|spineshatter"] = { 7, 7, 23, 537 },
			["Sprö|spineshatter"] = { 7, 6, 27, 239 },
			["ßéstcømp|spineshatter"] = { 7, 6, -17, 238 },
			["Systemhack|spineshatter"] = { 10, 3, 30, 217 },
			["Therín|spineshatter"] = { 8, 2, -9, 340 },
			["Imgæy|spineshatter"] = { 6, 3, 16, 230 },
			["Growthy|spineshatter"] = { 2, 6, -85, 521 },
			["Mblol|spineshatter"] = { 7, 1, 4, 551 },
			["Notagainqt|spineshatter"] = { 7, 1, 4, 550 },
			["Пиноккио|anniversary"] = { 6, 2, 37, 234 },
			["Imzomba|spineshatter"] = { 3, 4, -26, 585 },
			["Сократ|anniversary"] = { 5, 2, 27, 225 },
			["Blazedx|spineshatter"] = { 3, 1, 35, 405 },
			["Klissang|spineshatter"] = { 3, 1, 35, 466 },
			["Sákuråßurst|spineshatter"] = { 1, 2, -33, 45 },
			["Bimbolo|spineshatter"] = { 0, 2, -28, 432 },
			["Oldp|spineshatter"] = { 2, 0, 19, 507 },
			["Keepdistance|spineshatter"] = { 0, 1, -20, 337 },
			["Radamsa|spineshatter"] = { 0, 1, -20, 336 },
			["Soulmoo|spineshatter"] = { 1, 0, 4, 321 },
		},
	},
}

