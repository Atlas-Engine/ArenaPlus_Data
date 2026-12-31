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
	built = 1798747156,
	builtText = "2026-12-31 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Guzimir|spineshatter"] = { 12, 4, 62, 248 },
			["Mblol|spineshatter"] = { 12, 4, 64, 248 },
			["Luxani|spineshatter"] = { 5, 7, -29, 262 },
			["Weavex|spineshatter"] = { 5, 7, -27, 207 },
			["Nimmsi|thunderstrike"] = { 4, 6, -34, 230 },
			["Phukkhislife|thunderstrike"] = { 4, 6, -32, 230 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Guzimir|spineshatter"] = { 12, 4, 62, 248 },
			["Mblol|spineshatter"] = { 12, 4, 64, 248 },
			["Luxani|spineshatter"] = { 5, 7, -29, 262 },
			["Weavex|spineshatter"] = { 5, 7, -27, 207 },
			["Nimmsi|thunderstrike"] = { 4, 6, -34, 230 },
			["Phukkhislife|thunderstrike"] = { 4, 6, -32, 230 },
			["Oînk|spineshatter"] = { 0, 2, -42, 525 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 18, 13, 15, 248 },
			["Fbiopenop|spineshatter"] = { 20, 10, -16, 1153 },
			["Guzimir|spineshatter"] = { 15, 9, 38, 248 },
			["Jääkuubik|spineshatter"] = { 15, 6, -8, 1171 },
			["Crymez|thunderstrike"] = { 11, 9, 33, 1326 },
			["Darcula|thunderstrike"] = { 11, 9, 33, 1327 },
			["Clivv|spineshatter"] = { 6, 11, 8, 1232 },
			["Daisyqt|spineshatter"] = { 6, 11, 8, 1065 },
			["Alpacinó|spineshatter"] = { 6, 8, -5, 1065 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 1243 },
			["Luxani|spineshatter"] = { 5, 7, -29, 262 },
			["Weavex|spineshatter"] = { 5, 7, -27, 207 },
			["Nimmsi|thunderstrike"] = { 4, 6, -34, 230 },
			["Phukkhislife|thunderstrike"] = { 4, 6, -32, 230 },
			["Elizondax|spineshatter"] = { 6, 2, -21, 1413 },
			["Icehell|spineshatter"] = { 6, 2, -21, 1413 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 1245 },
			["Ilovejade|spineshatter"] = { 3, 4, 20, 1386 },
			["Invinciblexx|spineshatter"] = { 3, 4, 20, 1367 },
			["Nosoxx|thunderstrike"] = { 2, 5, -44, 1327 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 1245 },
			["Crabzxtrapzx|spineshatter"] = { 4, 2, 11, 1377 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 1065 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 1065 },
			["Málte|spineshatter"] = { 4, 2, 4, 1376 },
			["Cræbxz|spineshatter"] = { 2, 2, -2, 1342 },
			["Malté|spineshatter"] = { 2, 2, -30, 1342 },
			["Dwt|spineshatter"] = { 1, 1, 6, 1425 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 1152 },
			["Oînk|spineshatter"] = { 0, 2, -42, 525 },
			["Stungødx|spineshatter"] = { 2, 0, 19, 1425 },
			["Virixlol|spineshatter"] = { 2, 0, 22, 1425 },
			["Papachi|spineshatter"] = { 0, 1, -12, 1349 },
		},
	},
}

