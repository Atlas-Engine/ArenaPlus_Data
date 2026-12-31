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
	built = 1798743557,
	builtText = "2026-12-31 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Weavex|spineshatter"] = { 5, 7, -27, 147 },
			["Nimmsi|thunderstrike"] = { 4, 6, -34, 170 },
			["Phukkhislife|thunderstrike"] = { 4, 6, -32, 170 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Guzimir|spineshatter"] = { 12, 4, 62, 188 },
			["Mblol|spineshatter"] = { 12, 4, 64, 188 },
			["Luxani|spineshatter"] = { 5, 7, -29, 202 },
			["Weavex|spineshatter"] = { 5, 7, -27, 147 },
			["Nimmsi|thunderstrike"] = { 4, 6, -34, 170 },
			["Phukkhislife|thunderstrike"] = { 4, 6, -32, 170 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Guzimir|spineshatter"] = { 12, 4, 62, 188 },
			["Mblol|spineshatter"] = { 12, 4, 64, 188 },
			["Luxani|spineshatter"] = { 5, 7, -29, 202 },
			["Weavex|spineshatter"] = { 5, 7, -27, 147 },
			["Nimmsi|thunderstrike"] = { 4, 6, -34, 170 },
			["Phukkhislife|thunderstrike"] = { 4, 6, -32, 170 },
			["Oînk|spineshatter"] = { 0, 2, -42, 465 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 18, 13, 15, 188 },
			["Fbiopenop|spineshatter"] = { 20, 10, -16, 1093 },
			["Guzimir|spineshatter"] = { 15, 9, 38, 188 },
			["Jääkuubik|spineshatter"] = { 15, 6, -8, 1111 },
			["Crymez|thunderstrike"] = { 11, 9, 33, 1266 },
			["Darcula|thunderstrike"] = { 11, 9, 33, 1267 },
			["Clivv|spineshatter"] = { 6, 11, 8, 1172 },
			["Daisyqt|spineshatter"] = { 6, 11, 8, 1005 },
			["Alpacinó|spineshatter"] = { 6, 8, -5, 1005 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 1183 },
			["Luxani|spineshatter"] = { 5, 7, -29, 202 },
			["Weavex|spineshatter"] = { 5, 7, -27, 147 },
			["Nimmsi|thunderstrike"] = { 4, 6, -34, 170 },
			["Phukkhislife|thunderstrike"] = { 4, 6, -32, 170 },
			["Elizondax|spineshatter"] = { 6, 2, -21, 1353 },
			["Icehell|spineshatter"] = { 6, 2, -21, 1353 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 1185 },
			["Ilovejade|spineshatter"] = { 3, 4, 20, 1326 },
			["Invinciblexx|spineshatter"] = { 3, 4, 20, 1307 },
			["Nosoxx|thunderstrike"] = { 2, 5, -44, 1267 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 1185 },
			["Crabzxtrapzx|spineshatter"] = { 4, 2, 11, 1317 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 1005 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 1005 },
			["Málte|spineshatter"] = { 4, 2, 4, 1316 },
			["Cræbxz|spineshatter"] = { 2, 2, -2, 1282 },
			["Malté|spineshatter"] = { 2, 2, -30, 1282 },
			["Dwt|spineshatter"] = { 1, 1, 6, 1365 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 1092 },
			["Oînk|spineshatter"] = { 0, 2, -42, 465 },
			["Shadowteenx|spineshatter"] = { 1, 1, 0, 1383 },
			["Stungødx|spineshatter"] = { 2, 0, 19, 1365 },
			["Virixlol|spineshatter"] = { 2, 0, 22, 1365 },
			["Papachi|spineshatter"] = { 0, 1, -12, 1289 },
		},
	},
}

