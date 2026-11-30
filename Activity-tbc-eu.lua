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
	built = 1796018367,
	builtText = "2026-11-30 12:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mfkaxx|spineshatter"] = { 15, 5, 94, 242 },
			["Crúyff|spineshatter"] = { 15, 4, 118, 265 },
			["Moscuerta|spineshatter"] = { 7, 4, -6, 318 },
			["Hurtie|spineshatter"] = { 4, 5, -33, 348 },
			["Zanven|spineshatter"] = { 4, 5, -38, 348 },
			["Sákuråßurst|spineshatter"] = { 1, 1, -13, 225 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mfkaxx|spineshatter"] = { 18, 7, 108, 242 },
			["Crúyff|spineshatter"] = { 18, 6, 134, 265 },
			["Hurtie|spineshatter"] = { 9, 14, -93, 348 },
			["Moscuerta|spineshatter"] = { 16, 7, 50, 318 },
			["Zanven|spineshatter"] = { 9, 14, -104, 348 },
			["Primár|spineshatter"] = { 14, 5, -35, 410 },
			["Ellilol|thunderstrike"] = { 11, 6, 46, 405 },
			["Shadøwsfall|thunderstrike"] = { 11, 6, 46, 419 },
			["Sprö|spineshatter"] = { 7, 6, 27, 419 },
			["ßéstcømp|spineshatter"] = { 7, 6, -17, 418 },
			["Systemhack|spineshatter"] = { 10, 3, 30, 397 },
			["Therín|spineshatter"] = { 8, 2, -9, 520 },
			["Imgæy|spineshatter"] = { 6, 3, 16, 410 },
			["Akaaii|spineshatter"] = { 3, 5, -3, 717 },
			["Growthy|spineshatter"] = { 2, 6, -85, 701 },
			["Setupxd|spineshatter"] = { 2, 6, -69, 585 },
			["Пиноккио|anniversary"] = { 5, 2, 27, 414 },
			["Сократ|anniversary"] = { 5, 2, 27, 405 },
			["Blazedx|spineshatter"] = { 3, 1, 35, 585 },
			["Klissang|spineshatter"] = { 3, 1, 35, 646 },
			["Sákuråßurst|spineshatter"] = { 1, 2, -33, 225 },
			["Bimbolo|spineshatter"] = { 0, 2, -28, 613 },
			["Oldp|spineshatter"] = { 2, 0, 19, 687 },
			["Keepdistance|spineshatter"] = { 0, 1, -20, 517 },
			["Radamsa|spineshatter"] = { 0, 1, -20, 517 },
			["Soulmoo|spineshatter"] = { 1, 0, 4, 501 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mfkaxx|spineshatter"] = { 18, 7, 108, 242 },
			["Crúyff|spineshatter"] = { 18, 6, 134, 265 },
			["Hurtie|spineshatter"] = { 9, 14, -93, 348 },
			["Moscuerta|spineshatter"] = { 16, 7, 50, 318 },
			["Zanven|spineshatter"] = { 9, 14, -104, 348 },
			["Primár|spineshatter"] = { 14, 5, -35, 410 },
			["Ellilol|thunderstrike"] = { 11, 6, 46, 405 },
			["Shadøwsfall|thunderstrike"] = { 11, 6, 46, 419 },
			["Setupxd|spineshatter"] = { 5, 10, -113, 585 },
			["Akaaii|spineshatter"] = { 7, 7, 23, 717 },
			["Sprö|spineshatter"] = { 7, 6, 27, 419 },
			["ßéstcømp|spineshatter"] = { 7, 6, -17, 418 },
			["Systemhack|spineshatter"] = { 10, 3, 30, 397 },
			["Therín|spineshatter"] = { 8, 2, -9, 520 },
			["Imgæy|spineshatter"] = { 6, 3, 16, 410 },
			["Growthy|spineshatter"] = { 2, 6, -85, 701 },
			["Mblol|spineshatter"] = { 7, 1, 4, 731 },
			["Notagainqt|spineshatter"] = { 7, 1, 4, 731 },
			["Imzomba|spineshatter"] = { 3, 4, -26, 765 },
			["Пиноккио|anniversary"] = { 5, 2, 27, 414 },
			["Сократ|anniversary"] = { 5, 2, 27, 405 },
			["Blazedx|spineshatter"] = { 3, 1, 35, 585 },
			["Klissang|spineshatter"] = { 3, 1, 35, 646 },
			["Sákuråßurst|spineshatter"] = { 1, 2, -33, 225 },
			["Bimbolo|spineshatter"] = { 0, 2, -28, 613 },
			["Oldp|spineshatter"] = { 2, 0, 19, 687 },
			["Keepdistance|spineshatter"] = { 0, 1, -20, 517 },
			["Radamsa|spineshatter"] = { 0, 1, -20, 517 },
			["Soulmoo|spineshatter"] = { 1, 0, 4, 501 },
		},
	},
}

