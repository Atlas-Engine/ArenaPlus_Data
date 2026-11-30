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
	built = 1796036362,
	builtText = "2026-11-30 05:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mfkaxx|spineshatter"] = { 18, 7, 108, 542 },
			["Crúyff|spineshatter"] = { 18, 6, 134, 565 },
			["Hurtie|spineshatter"] = { 9, 14, -93, 648 },
			["Moscuerta|spineshatter"] = { 16, 7, 50, 618 },
			["Zanven|spineshatter"] = { 9, 14, -104, 648 },
			["Ellilol|thunderstrike"] = { 11, 6, 46, 705 },
			["Shadøwsfall|thunderstrike"] = { 11, 6, 46, 719 },
			["Sprö|spineshatter"] = { 7, 6, 27, 719 },
			["ßéstcømp|spineshatter"] = { 7, 6, -17, 718 },
			["Systemhack|spineshatter"] = { 10, 3, 30, 697 },
			["Imgæy|spineshatter"] = { 6, 3, 16, 710 },
			["Primár|spineshatter"] = { 6, 3, -3, 710 },
			["Пиноккио|anniversary"] = { 5, 2, 27, 714 },
			["Сократ|anniversary"] = { 5, 2, 27, 705 },
			["Sákuråßurst|spineshatter"] = { 1, 2, -33, 525 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mfkaxx|spineshatter"] = { 18, 7, 108, 542 },
			["Crúyff|spineshatter"] = { 18, 6, 134, 565 },
			["Hurtie|spineshatter"] = { 9, 14, -93, 648 },
			["Moscuerta|spineshatter"] = { 16, 7, 50, 618 },
			["Zanven|spineshatter"] = { 9, 14, -104, 648 },
			["Primár|spineshatter"] = { 14, 5, -35, 710 },
			["Ellilol|thunderstrike"] = { 11, 6, 46, 705 },
			["Shadøwsfall|thunderstrike"] = { 11, 6, 46, 719 },
			["Setupxd|spineshatter"] = { 5, 10, -113, 885 },
			["Akaaii|spineshatter"] = { 7, 7, 23, 1017 },
			["Sprö|spineshatter"] = { 7, 6, 27, 719 },
			["ßéstcømp|spineshatter"] = { 7, 6, -17, 718 },
			["Systemhack|spineshatter"] = { 10, 3, 30, 697 },
			["Therín|spineshatter"] = { 8, 2, -9, 820 },
			["Imgæy|spineshatter"] = { 6, 3, 16, 710 },
			["Growthy|spineshatter"] = { 2, 6, -85, 1001 },
			["Mblol|spineshatter"] = { 7, 1, 4, 1031 },
			["Notagainqt|spineshatter"] = { 7, 1, 4, 1030 },
			["Imzomba|spineshatter"] = { 3, 4, -26, 1065 },
			["Пиноккио|anniversary"] = { 5, 2, 27, 714 },
			["Сократ|anniversary"] = { 5, 2, 27, 705 },
			["Blazedx|spineshatter"] = { 3, 1, 35, 885 },
			["Klissang|spineshatter"] = { 3, 1, 35, 946 },
			["Sákuråßurst|spineshatter"] = { 1, 2, -33, 525 },
			["Bimbolo|spineshatter"] = { 0, 2, -28, 912 },
			["Oldp|spineshatter"] = { 2, 0, 19, 987 },
			["Keepdistance|spineshatter"] = { 0, 1, -20, 817 },
			["Radamsa|spineshatter"] = { 0, 1, -20, 816 },
			["Soulmoo|spineshatter"] = { 1, 0, 4, 801 },
		},
	},
}

