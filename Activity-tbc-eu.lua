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
	built = 1798750762,
	builtText = "2026-12-31 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Guzimir|spineshatter"] = { 12, 4, 62, 308 },
			["Mblol|spineshatter"] = { 12, 4, 64, 308 },
			["Luxani|spineshatter"] = { 5, 7, -29, 322 },
			["Weavex|spineshatter"] = { 5, 7, -27, 267 },
			["Nimmsi|thunderstrike"] = { 4, 6, -34, 290 },
			["Phukkhislife|thunderstrike"] = { 4, 6, -32, 290 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Guzimir|spineshatter"] = { 12, 4, 62, 308 },
			["Mblol|spineshatter"] = { 12, 4, 64, 308 },
			["Luxani|spineshatter"] = { 5, 7, -29, 322 },
			["Weavex|spineshatter"] = { 5, 7, -27, 267 },
			["Nimmsi|thunderstrike"] = { 4, 6, -34, 290 },
			["Phukkhislife|thunderstrike"] = { 4, 6, -32, 290 },
			["Oînk|spineshatter"] = { 0, 2, -42, 585 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 18, 13, 15, 308 },
			["Fbiopenop|spineshatter"] = { 20, 10, -16, 1213 },
			["Guzimir|spineshatter"] = { 15, 9, 38, 308 },
			["Jääkuubik|spineshatter"] = { 15, 6, -8, 1231 },
			["Clivv|spineshatter"] = { 6, 11, 8, 1292 },
			["Daisyqt|spineshatter"] = { 6, 11, 8, 1125 },
			["Crymez|thunderstrike"] = { 11, 4, 70, 1386 },
			["Darcula|thunderstrike"] = { 11, 4, 70, 1387 },
			["Alpacinó|spineshatter"] = { 6, 8, -5, 1125 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 1303 },
			["Luxani|spineshatter"] = { 5, 7, -29, 322 },
			["Weavex|spineshatter"] = { 5, 7, -27, 267 },
			["Nimmsi|thunderstrike"] = { 4, 6, -34, 290 },
			["Phukkhislife|thunderstrike"] = { 4, 6, -32, 290 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 1305 },
			["Invinciblexx|spineshatter"] = { 3, 4, 20, 1428 },
			["Nosoxx|thunderstrike"] = { 2, 5, -44, 1387 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 1305 },
			["Crabzxtrapzx|spineshatter"] = { 4, 2, 11, 1437 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 1125 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 1125 },
			["Málte|spineshatter"] = { 4, 2, 4, 1436 },
			["Cræbxz|spineshatter"] = { 2, 2, -2, 1403 },
			["Malté|spineshatter"] = { 2, 2, -30, 1402 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 1212 },
			["Oînk|spineshatter"] = { 0, 2, -42, 585 },
			["Papachi|spineshatter"] = { 0, 1, -12, 1409 },
		},
	},
}

