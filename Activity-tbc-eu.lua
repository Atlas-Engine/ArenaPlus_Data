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
	built = 1796047163,
	builtText = "2026-11-30 08:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Sákuråßurst|spineshatter"] = { 1, 1, -13, 705 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mfkaxx|spineshatter"] = { 18, 7, 108, 722 },
			["Crúyff|spineshatter"] = { 18, 6, 134, 745 },
			["Hurtie|spineshatter"] = { 9, 14, -93, 828 },
			["Moscuerta|spineshatter"] = { 16, 7, 50, 798 },
			["Zanven|spineshatter"] = { 9, 14, -104, 828 },
			["Primár|spineshatter"] = { 14, 5, -35, 890 },
			["Ellilol|thunderstrike"] = { 11, 6, 46, 885 },
			["Shadøwsfall|thunderstrike"] = { 11, 6, 46, 899 },
			["Setupxd|spineshatter"] = { 5, 10, -113, 1065 },
			["Akaaii|spineshatter"] = { 7, 7, 23, 1197 },
			["Sprö|spineshatter"] = { 7, 6, 27, 899 },
			["ßéstcømp|spineshatter"] = { 7, 6, -17, 898 },
			["Systemhack|spineshatter"] = { 10, 3, 30, 877 },
			["Therín|spineshatter"] = { 8, 2, -9, 1000 },
			["Imgæy|spineshatter"] = { 6, 3, 16, 890 },
			["Growthy|spineshatter"] = { 2, 6, -85, 1181 },
			["Mblol|spineshatter"] = { 7, 1, 4, 1211 },
			["Notagainqt|spineshatter"] = { 7, 1, 4, 1210 },
			["Imzomba|spineshatter"] = { 3, 4, -26, 1245 },
			["Пиноккио|anniversary"] = { 5, 2, 27, 894 },
			["Сократ|anniversary"] = { 5, 2, 27, 885 },
			["Blazedx|spineshatter"] = { 3, 1, 35, 1065 },
			["Klissang|spineshatter"] = { 3, 1, 35, 1126 },
			["Sákuråßurst|spineshatter"] = { 1, 2, -33, 705 },
			["Bimbolo|spineshatter"] = { 0, 2, -28, 1092 },
			["Oldp|spineshatter"] = { 2, 0, 19, 1167 },
			["Keepdistance|spineshatter"] = { 0, 1, -20, 997 },
			["Radamsa|spineshatter"] = { 0, 1, -20, 997 },
			["Soulmoo|spineshatter"] = { 1, 0, 4, 981 },
		},
	},
}

