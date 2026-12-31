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
	built = 1798739956,
	builtText = "2026-12-31 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Guzimir|spineshatter"] = { 12, 4, 62, 128 },
			["Mblol|spineshatter"] = { 12, 4, 64, 128 },
			["Luxani|spineshatter"] = { 5, 7, -29, 142 },
			["Weavex|spineshatter"] = { 5, 7, -27, 87 },
			["Nimmsi|thunderstrike"] = { 4, 6, -34, 110 },
			["Phukkhislife|thunderstrike"] = { 4, 6, -32, 110 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Guzimir|spineshatter"] = { 12, 4, 62, 128 },
			["Mblol|spineshatter"] = { 12, 4, 64, 128 },
			["Luxani|spineshatter"] = { 5, 7, -29, 142 },
			["Weavex|spineshatter"] = { 5, 7, -27, 87 },
			["Nimmsi|thunderstrike"] = { 4, 6, -34, 110 },
			["Phukkhislife|thunderstrike"] = { 4, 6, -32, 110 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Guzimir|spineshatter"] = { 12, 4, 62, 128 },
			["Mblol|spineshatter"] = { 12, 4, 64, 128 },
			["Luxani|spineshatter"] = { 5, 7, -29, 142 },
			["Weavex|spineshatter"] = { 5, 7, -27, 87 },
			["Nimmsi|thunderstrike"] = { 4, 6, -34, 110 },
			["Phukkhislife|thunderstrike"] = { 4, 6, -32, 110 },
			["Oînk|spineshatter"] = { 0, 2, -42, 405 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 18, 13, 15, 128 },
			["Fbiopenop|spineshatter"] = { 20, 10, -16, 1033 },
			["Guzimir|spineshatter"] = { 15, 9, 38, 128 },
			["Jääkuubik|spineshatter"] = { 15, 6, -8, 1051 },
			["Crymez|thunderstrike"] = { 11, 9, 33, 1206 },
			["Darcula|thunderstrike"] = { 11, 9, 33, 1207 },
			["Clivv|spineshatter"] = { 6, 11, 8, 1112 },
			["Daisyqt|spineshatter"] = { 6, 11, 8, 945 },
			["Alpacinó|spineshatter"] = { 6, 8, -5, 945 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 1123 },
			["Elizondax|spineshatter"] = { 7, 5, -55, 1293 },
			["Icehell|spineshatter"] = { 7, 5, -55, 1293 },
			["Luxani|spineshatter"] = { 5, 7, -29, 142 },
			["Weavex|spineshatter"] = { 5, 7, -27, 87 },
			["Nimmsi|thunderstrike"] = { 4, 6, -34, 110 },
			["Phukkhislife|thunderstrike"] = { 4, 6, -32, 110 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 1125 },
			["Dîm|spineshatter"] = { 5, 2, 70, 1427 },
			["Ilovejade|spineshatter"] = { 3, 4, 20, 1266 },
			["Invinciblexx|spineshatter"] = { 3, 4, 20, 1247 },
			["Nosoxx|thunderstrike"] = { 2, 5, -44, 1207 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 1125 },
			["Thedarkway|spineshatter"] = { 5, 2, 35, 1434 },
			["Crabzxtrapzx|spineshatter"] = { 4, 2, 11, 1257 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 945 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 945 },
			["Málte|spineshatter"] = { 4, 2, 4, 1256 },
			["Myrtilles|spineshatter"] = { 5, 1, 42, 1428 },
			["Cræbxz|spineshatter"] = { 2, 2, -2, 1222 },
			["Malté|spineshatter"] = { 2, 2, -30, 1222 },
			["Dwt|spineshatter"] = { 1, 1, 6, 1305 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 1032 },
			["Oînk|spineshatter"] = { 0, 2, -42, 405 },
			["Shadowteenx|spineshatter"] = { 1, 1, 0, 1323 },
			["Stungødx|spineshatter"] = { 2, 0, 19, 1305 },
			["Virixlol|spineshatter"] = { 2, 0, 22, 1305 },
			["Papachi|spineshatter"] = { 0, 1, -12, 1229 },
		},
	},
}

