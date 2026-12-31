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
	built = 1798757957,
	builtText = "2026-12-31 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 0, 1, -20, 66 },
			["Notagainqt|spineshatter"] = { 0, 1, -17, 66 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 0, 1, -20, 66 },
			["Notagainqt|spineshatter"] = { 0, 1, -17, 66 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 12, 5, 44, 66 },
			["Guzimir|spineshatter"] = { 12, 4, 62, 428 },
			["Luxani|spineshatter"] = { 5, 7, -29, 442 },
			["Weavex|spineshatter"] = { 5, 7, -27, 387 },
			["Nimmsi|thunderstrike"] = { 4, 6, -34, 410 },
			["Phukkhislife|thunderstrike"] = { 4, 6, -32, 410 },
			["Oînk|spineshatter"] = { 0, 2, -42, 705 },
			["Notagainqt|spineshatter"] = { 0, 1, -17, 66 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 20, 10, -16, 1333 },
			["Mblol|spineshatter"] = { 15, 10, 22, 66 },
			["Guzimir|spineshatter"] = { 15, 9, 38, 428 },
			["Jääkuubik|spineshatter"] = { 15, 6, -8, 1351 },
			["Clivv|spineshatter"] = { 6, 11, 8, 1412 },
			["Daisyqt|spineshatter"] = { 6, 11, 8, 1245 },
			["Alpacinó|spineshatter"] = { 6, 8, -5, 1245 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 1423 },
			["Luxani|spineshatter"] = { 5, 7, -29, 442 },
			["Weavex|spineshatter"] = { 5, 7, -27, 387 },
			["Nimmsi|thunderstrike"] = { 4, 6, -34, 410 },
			["Phukkhislife|thunderstrike"] = { 4, 6, -32, 410 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 1425 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 1425 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 1245 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 1245 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 1332 },
			["Oînk|spineshatter"] = { 0, 2, -42, 705 },
			["Notagainqt|spineshatter"] = { 0, 1, -17, 66 },
		},
	},
}

