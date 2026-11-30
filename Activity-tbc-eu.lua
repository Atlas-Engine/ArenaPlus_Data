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
	built = 1796043564,
	builtText = "2026-11-30 07:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mfkaxx|spineshatter"] = { 15, 5, 94, 662 },
			["Crúyff|spineshatter"] = { 2, 0, 5, 685 },
			["Sákuråßurst|spineshatter"] = { 1, 1, -13, 645 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mfkaxx|spineshatter"] = { 18, 7, 108, 662 },
			["Crúyff|spineshatter"] = { 18, 6, 134, 685 },
			["Hurtie|spineshatter"] = { 9, 14, -93, 768 },
			["Moscuerta|spineshatter"] = { 16, 7, 50, 738 },
			["Zanven|spineshatter"] = { 9, 14, -104, 768 },
			["Primár|spineshatter"] = { 14, 5, -35, 830 },
			["Ellilol|thunderstrike"] = { 11, 6, 46, 825 },
			["Shadøwsfall|thunderstrike"] = { 11, 6, 46, 839 },
			["Setupxd|spineshatter"] = { 5, 10, -113, 1005 },
			["Akaaii|spineshatter"] = { 7, 7, 23, 1137 },
			["Sprö|spineshatter"] = { 7, 6, 27, 839 },
			["ßéstcømp|spineshatter"] = { 7, 6, -17, 838 },
			["Systemhack|spineshatter"] = { 10, 3, 30, 817 },
			["Therín|spineshatter"] = { 8, 2, -9, 940 },
			["Imgæy|spineshatter"] = { 6, 3, 16, 830 },
			["Growthy|spineshatter"] = { 2, 6, -85, 1121 },
			["Mblol|spineshatter"] = { 7, 1, 4, 1151 },
			["Notagainqt|spineshatter"] = { 7, 1, 4, 1151 },
			["Imzomba|spineshatter"] = { 3, 4, -26, 1185 },
			["Пиноккио|anniversary"] = { 5, 2, 27, 834 },
			["Сократ|anniversary"] = { 5, 2, 27, 825 },
			["Blazedx|spineshatter"] = { 3, 1, 35, 1005 },
			["Klissang|spineshatter"] = { 3, 1, 35, 1066 },
			["Sákuråßurst|spineshatter"] = { 1, 2, -33, 645 },
			["Bimbolo|spineshatter"] = { 0, 2, -28, 1033 },
			["Oldp|spineshatter"] = { 2, 0, 19, 1107 },
			["Keepdistance|spineshatter"] = { 0, 1, -20, 937 },
			["Radamsa|spineshatter"] = { 0, 1, -20, 937 },
			["Soulmoo|spineshatter"] = { 1, 0, 4, 921 },
		},
	},
}

