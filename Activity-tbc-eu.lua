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
	built = 1798736359,
	builtText = "2026-12-31 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Weavex|spineshatter"] = { 5, 7, -27, 27 },
			["Nimmsi|thunderstrike"] = { 4, 6, -34, 50 },
			["Phukkhislife|thunderstrike"] = { 4, 6, -32, 50 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Guzimir|spineshatter"] = { 12, 4, 62, 68 },
			["Mblol|spineshatter"] = { 12, 4, 64, 68 },
			["Luxani|spineshatter"] = { 5, 7, -29, 82 },
			["Weavex|spineshatter"] = { 5, 7, -27, 27 },
			["Nimmsi|thunderstrike"] = { 4, 6, -34, 50 },
			["Phukkhislife|thunderstrike"] = { 4, 6, -32, 50 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Guzimir|spineshatter"] = { 12, 4, 62, 68 },
			["Mblol|spineshatter"] = { 12, 4, 64, 68 },
			["Luxani|spineshatter"] = { 5, 7, -29, 82 },
			["Weavex|spineshatter"] = { 5, 7, -27, 27 },
			["Nimmsi|thunderstrike"] = { 4, 6, -34, 50 },
			["Phukkhislife|thunderstrike"] = { 4, 6, -32, 50 },
			["Oînk|spineshatter"] = { 0, 2, -42, 345 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Guzimir|spineshatter"] = { 12, 4, 62, 68 },
			["Mblol|spineshatter"] = { 12, 4, 64, 68 },
			["Luxani|spineshatter"] = { 5, 7, -29, 82 },
			["Weavex|spineshatter"] = { 5, 7, -27, 27 },
			["Nimmsi|thunderstrike"] = { 4, 6, -34, 50 },
			["Phukkhislife|thunderstrike"] = { 4, 6, -32, 50 },
			["Oînk|spineshatter"] = { 0, 2, -42, 345 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 18, 13, 15, 68 },
			["Fbiopenop|spineshatter"] = { 20, 10, -16, 973 },
			["Guzimir|spineshatter"] = { 15, 9, 38, 68 },
			["Jääkuubik|spineshatter"] = { 15, 6, -8, 991 },
			["Crymez|thunderstrike"] = { 11, 9, 33, 1146 },
			["Darcula|thunderstrike"] = { 11, 9, 33, 1147 },
			["Clivv|spineshatter"] = { 6, 11, 8, 1052 },
			["Daisyqt|spineshatter"] = { 6, 11, 8, 885 },
			["Dapqueue|spineshatter"] = { 6, 11, -66, 1394 },
			["Dominus|spineshatter"] = { 6, 11, -62, 1394 },
			["Elizondax|spineshatter"] = { 10, 6, -46, 1233 },
			["Icehell|spineshatter"] = { 10, 6, -46, 1233 },
			["Alpacinó|spineshatter"] = { 6, 8, -5, 885 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 1063 },
			["Ilovejade|spineshatter"] = { 8, 5, 71, 1206 },
			["Invinciblexx|spineshatter"] = { 8, 5, 71, 1188 },
			["Luxani|spineshatter"] = { 5, 7, -29, 82 },
			["Weavex|spineshatter"] = { 5, 7, -27, 27 },
			["Dîm|spineshatter"] = { 8, 2, 120, 1367 },
			["Nimmsi|thunderstrike"] = { 4, 6, -34, 50 },
			["Phukkhislife|thunderstrike"] = { 4, 6, -32, 50 },
			["Thedarkway|spineshatter"] = { 8, 2, 61, 1374 },
			["Cbà|spineshatter"] = { 4, 3, -23, 1425 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 1065 },
			["Jxnte|spineshatter"] = { 4, 3, -44, 1425 },
			["Nosoxx|thunderstrike"] = { 2, 5, -44, 1147 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 1065 },
			["Crabzxtrapzx|spineshatter"] = { 4, 2, 11, 1197 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 885 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 885 },
			["Málte|spineshatter"] = { 4, 2, 4, 1196 },
			["Myrtilles|spineshatter"] = { 5, 1, 42, 1368 },
			["Cræbxz|spineshatter"] = { 2, 2, -2, 1162 },
			["Malté|spineshatter"] = { 2, 2, -30, 1162 },
			["Dragenxz|spineshatter"] = { 2, 1, 0, 1425 },
			["Greåzy|spineshatter"] = { 0, 3, -21, 1382 },
			["Rohnipol|spineshatter"] = { 2, 1, 0, 1425 },
			["Threecrits|spineshatter"] = { 2, 1, -1, 1425 },
			["Zizzap|spineshatter"] = { 0, 3, -40, 1383 },
			["Dwt|spineshatter"] = { 1, 1, 6, 1245 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 972 },
			["Oînk|spineshatter"] = { 0, 2, -42, 345 },
			["Shadowteenx|spineshatter"] = { 1, 1, 0, 1263 },
			["Stungødx|spineshatter"] = { 2, 0, 19, 1245 },
			["Virixlol|spineshatter"] = { 2, 0, 22, 1245 },
			["Papachi|spineshatter"] = { 0, 1, -12, 1169 },
		},
	},
}

