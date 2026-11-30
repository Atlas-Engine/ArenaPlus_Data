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
	built = 1796025572,
	builtText = "2026-11-30 02:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Sákuråßurst|spineshatter"] = { 1, 1, -13, 346 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mfkaxx|spineshatter"] = { 18, 7, 108, 362 },
			["Crúyff|spineshatter"] = { 18, 6, 134, 385 },
			["Hurtie|spineshatter"] = { 9, 14, -93, 468 },
			["Moscuerta|spineshatter"] = { 16, 7, 50, 438 },
			["Zanven|spineshatter"] = { 9, 14, -104, 468 },
			["Primár|spineshatter"] = { 14, 5, -35, 530 },
			["Ellilol|thunderstrike"] = { 11, 6, 46, 526 },
			["Shadøwsfall|thunderstrike"] = { 11, 6, 46, 539 },
			["Sprö|spineshatter"] = { 7, 6, 27, 539 },
			["ßéstcømp|spineshatter"] = { 7, 6, -17, 538 },
			["Systemhack|spineshatter"] = { 10, 3, 30, 517 },
			["Therín|spineshatter"] = { 8, 2, -9, 640 },
			["Imgæy|spineshatter"] = { 6, 3, 16, 531 },
			["Пиноккио|anniversary"] = { 5, 2, 27, 534 },
			["Сократ|anniversary"] = { 5, 2, 27, 526 },
			["Blazedx|spineshatter"] = { 3, 1, 35, 706 },
			["Sákuråßurst|spineshatter"] = { 1, 2, -33, 346 },
			["Keepdistance|spineshatter"] = { 0, 1, -20, 637 },
			["Radamsa|spineshatter"] = { 0, 1, -20, 637 },
			["Setupxd|spineshatter"] = { 0, 1, -13, 706 },
			["Soulmoo|spineshatter"] = { 1, 0, 4, 621 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mfkaxx|spineshatter"] = { 18, 7, 108, 362 },
			["Crúyff|spineshatter"] = { 18, 6, 134, 385 },
			["Hurtie|spineshatter"] = { 9, 14, -93, 468 },
			["Moscuerta|spineshatter"] = { 16, 7, 50, 438 },
			["Zanven|spineshatter"] = { 9, 14, -104, 468 },
			["Primár|spineshatter"] = { 14, 5, -35, 530 },
			["Ellilol|thunderstrike"] = { 11, 6, 46, 526 },
			["Shadøwsfall|thunderstrike"] = { 11, 6, 46, 539 },
			["Setupxd|spineshatter"] = { 5, 10, -113, 706 },
			["Akaaii|spineshatter"] = { 7, 7, 23, 837 },
			["Sprö|spineshatter"] = { 7, 6, 27, 539 },
			["ßéstcømp|spineshatter"] = { 7, 6, -17, 538 },
			["Systemhack|spineshatter"] = { 10, 3, 30, 517 },
			["Therín|spineshatter"] = { 8, 2, -9, 640 },
			["Imgæy|spineshatter"] = { 6, 3, 16, 531 },
			["Growthy|spineshatter"] = { 2, 6, -85, 821 },
			["Mblol|spineshatter"] = { 7, 1, 4, 851 },
			["Notagainqt|spineshatter"] = { 7, 1, 4, 851 },
			["Imzomba|spineshatter"] = { 3, 4, -26, 886 },
			["Пиноккио|anniversary"] = { 5, 2, 27, 534 },
			["Сократ|anniversary"] = { 5, 2, 27, 526 },
			["Blazedx|spineshatter"] = { 3, 1, 35, 706 },
			["Klissang|spineshatter"] = { 3, 1, 35, 766 },
			["Sákuråßurst|spineshatter"] = { 1, 2, -33, 346 },
			["Bimbolo|spineshatter"] = { 0, 2, -28, 733 },
			["Oldp|spineshatter"] = { 2, 0, 19, 807 },
			["Keepdistance|spineshatter"] = { 0, 1, -20, 637 },
			["Radamsa|spineshatter"] = { 0, 1, -20, 637 },
			["Soulmoo|spineshatter"] = { 1, 0, 4, 621 },
		},
	},
}

