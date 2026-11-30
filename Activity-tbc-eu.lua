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
	built = 1796061564,
	builtText = "2026-11-30 12:59 PM",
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
			["Mfkaxx|spineshatter"] = { 18, 7, 108, 962 },
			["Crúyff|spineshatter"] = { 18, 6, 134, 985 },
			["Hurtie|spineshatter"] = { 9, 14, -93, 1068 },
			["Moscuerta|spineshatter"] = { 16, 7, 50, 1038 },
			["Zanven|spineshatter"] = { 9, 14, -104, 1068 },
			["Primár|spineshatter"] = { 14, 5, -35, 1130 },
			["Ellilol|thunderstrike"] = { 11, 6, 46, 1125 },
			["Shadøwsfall|thunderstrike"] = { 11, 6, 46, 1139 },
			["Sprö|spineshatter"] = { 7, 6, 27, 1139 },
			["ßéstcømp|spineshatter"] = { 7, 6, -17, 1138 },
			["Systemhack|spineshatter"] = { 10, 3, 30, 1117 },
			["Therín|spineshatter"] = { 8, 2, -9, 1240 },
			["Imgæy|spineshatter"] = { 6, 3, 16, 1130 },
			["Akaaii|spineshatter"] = { 3, 5, -3, 1437 },
			["Growthy|spineshatter"] = { 2, 6, -85, 1421 },
			["Setupxd|spineshatter"] = { 2, 6, -69, 1305 },
			["Пиноккио|anniversary"] = { 5, 2, 27, 1134 },
			["Сократ|anniversary"] = { 5, 2, 27, 1125 },
			["Blazedx|spineshatter"] = { 3, 1, 35, 1305 },
			["Klissang|spineshatter"] = { 3, 1, 35, 1366 },
			["Sákuråßurst|spineshatter"] = { 1, 2, -33, 945 },
			["Bimbolo|spineshatter"] = { 0, 2, -28, 1333 },
			["Oldp|spineshatter"] = { 2, 0, 19, 1407 },
			["Keepdistance|spineshatter"] = { 0, 1, -20, 1237 },
			["Radamsa|spineshatter"] = { 0, 1, -20, 1237 },
			["Soulmoo|spineshatter"] = { 1, 0, 4, 1221 },
		},
	},
}

