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
	built = 1796065157,
	builtText = "2026-11-30 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 2, 5, -59, 24 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 2, 5, -59, 24 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 2, 5, -59, 24 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 2, 5, -59, 24 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mfkaxx|spineshatter"] = { 18, 7, 108, 1022 },
			["Crúyff|spineshatter"] = { 18, 6, 134, 1045 },
			["Hurtie|spineshatter"] = { 9, 14, -93, 1127 },
			["Moscuerta|spineshatter"] = { 16, 7, 50, 1098 },
			["Zanven|spineshatter"] = { 9, 14, -104, 1128 },
			["Primár|spineshatter"] = { 14, 5, -35, 1190 },
			["Ellilol|thunderstrike"] = { 11, 6, 46, 1185 },
			["Shadøwsfall|thunderstrike"] = { 11, 6, 46, 1199 },
			["Sprö|spineshatter"] = { 7, 6, 27, 1199 },
			["ßéstcømp|spineshatter"] = { 7, 6, -17, 1198 },
			["Systemhack|spineshatter"] = { 10, 3, 30, 1177 },
			["Therín|spineshatter"] = { 8, 2, -9, 1300 },
			["Imgæy|spineshatter"] = { 6, 3, 16, 1190 },
			["Izabelyrg|spineshatter"] = { 2, 5, -59, 24 },
			["Пиноккио|anniversary"] = { 5, 2, 27, 1194 },
			["Сократ|anniversary"] = { 5, 2, 27, 1185 },
			["Blazedx|spineshatter"] = { 3, 1, 35, 1365 },
			["Klissang|spineshatter"] = { 3, 1, 35, 1426 },
			["Sákuråßurst|spineshatter"] = { 1, 2, -33, 1005 },
			["Bimbolo|spineshatter"] = { 0, 2, -28, 1392 },
			["Keepdistance|spineshatter"] = { 0, 1, -20, 1297 },
			["Radamsa|spineshatter"] = { 0, 1, -20, 1296 },
			["Setupxd|spineshatter"] = { 0, 1, -13, 1365 },
			["Soulmoo|spineshatter"] = { 1, 0, 4, 1281 },
		},
	},
}

