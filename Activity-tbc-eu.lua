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
	built = 1796068758,
	builtText = "2026-11-30 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 7, 4, 10, 35 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 7, 4, 10, 35 },
			["Izabelyrg|spineshatter"] = { 2, 5, -59, 84 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 97 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 7, 4, 10, 35 },
			["Izabelyrg|spineshatter"] = { 2, 5, -59, 84 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 97 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 7, 4, 10, 35 },
			["Izabelyrg|spineshatter"] = { 2, 5, -59, 84 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 97 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 18, 10, 56, 35 },
			["Mfkaxx|spineshatter"] = { 18, 7, 108, 1082 },
			["Crúyff|spineshatter"] = { 18, 6, 134, 1105 },
			["Hurtie|spineshatter"] = { 9, 14, -93, 1187 },
			["Moscuerta|spineshatter"] = { 16, 7, 50, 1158 },
			["Zanven|spineshatter"] = { 9, 14, -104, 1188 },
			["Primár|spineshatter"] = { 14, 5, -35, 1250 },
			["Shadøwsfall|thunderstrike"] = { 11, 6, 46, 1259 },
			["Sprö|spineshatter"] = { 7, 6, 27, 1259 },
			["ßéstcømp|spineshatter"] = { 7, 6, -17, 1258 },
			["Systemhack|spineshatter"] = { 10, 3, 30, 1237 },
			["Therín|spineshatter"] = { 8, 2, -9, 1360 },
			["Imgæy|spineshatter"] = { 6, 3, 16, 1250 },
			["Izabelyrg|spineshatter"] = { 2, 5, -59, 84 },
			["Пиноккио|anniversary"] = { 5, 2, 27, 1254 },
			["Сократ|anniversary"] = { 5, 2, 27, 1245 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 97 },
			["Blazedx|spineshatter"] = { 3, 1, 35, 1425 },
			["Sákuråßurst|spineshatter"] = { 1, 2, -33, 1065 },
			["Keepdistance|spineshatter"] = { 0, 1, -20, 1357 },
			["Radamsa|spineshatter"] = { 0, 1, -20, 1356 },
			["Setupxd|spineshatter"] = { 0, 1, -13, 1425 },
			["Soulmoo|spineshatter"] = { 1, 0, 4, 1341 },
		},
	},
}

