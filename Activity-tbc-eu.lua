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
	built = 1796050764,
	builtText = "2026-11-30 09:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mfkaxx|spineshatter"] = { 18, 7, 108, 782 },
			["Crúyff|spineshatter"] = { 18, 6, 134, 805 },
			["Hurtie|spineshatter"] = { 9, 14, -93, 888 },
			["Moscuerta|spineshatter"] = { 16, 7, 50, 858 },
			["Zanven|spineshatter"] = { 9, 14, -104, 888 },
			["Primár|spineshatter"] = { 14, 5, -35, 950 },
			["Ellilol|thunderstrike"] = { 11, 6, 46, 945 },
			["Shadøwsfall|thunderstrike"] = { 11, 6, 46, 959 },
			["Setupxd|spineshatter"] = { 5, 10, -113, 1125 },
			["Akaaii|spineshatter"] = { 7, 7, 23, 1257 },
			["Sprö|spineshatter"] = { 7, 6, 27, 959 },
			["ßéstcømp|spineshatter"] = { 7, 6, -17, 958 },
			["Systemhack|spineshatter"] = { 10, 3, 30, 937 },
			["Therín|spineshatter"] = { 8, 2, -9, 1060 },
			["Imgæy|spineshatter"] = { 6, 3, 16, 950 },
			["Growthy|spineshatter"] = { 2, 6, -85, 1241 },
			["Mblol|spineshatter"] = { 7, 1, 4, 1271 },
			["Notagainqt|spineshatter"] = { 7, 1, 4, 1271 },
			["Imzomba|spineshatter"] = { 3, 4, -26, 1305 },
			["Пиноккио|anniversary"] = { 5, 2, 27, 954 },
			["Сократ|anniversary"] = { 5, 2, 27, 945 },
			["Blazedx|spineshatter"] = { 3, 1, 35, 1125 },
			["Klissang|spineshatter"] = { 3, 1, 35, 1186 },
			["Sákuråßurst|spineshatter"] = { 1, 2, -33, 765 },
			["Bimbolo|spineshatter"] = { 0, 2, -28, 1153 },
			["Oldp|spineshatter"] = { 2, 0, 19, 1227 },
			["Keepdistance|spineshatter"] = { 0, 1, -20, 1057 },
			["Radamsa|spineshatter"] = { 0, 1, -20, 1057 },
			["Soulmoo|spineshatter"] = { 1, 0, 4, 1041 },
		},
	},
}

