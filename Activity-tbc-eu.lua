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
	built = 1798761555,
	builtText = "2026-12-31 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Gougerx|spineshatter"] = { 10, 1, 13, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gougerx|spineshatter"] = { 10, 1, 13, 45 },
			["Mblol|spineshatter"] = { 0, 1, -20, 126 },
			["Notagainqt|spineshatter"] = { 0, 1, -17, 126 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gougerx|spineshatter"] = { 10, 1, 13, 45 },
			["Mblol|spineshatter"] = { 0, 1, -20, 126 },
			["Notagainqt|spineshatter"] = { 0, 1, -17, 126 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 12, 5, 44, 126 },
			["Guzimir|spineshatter"] = { 12, 4, 62, 488 },
			["Luxani|spineshatter"] = { 5, 7, -29, 502 },
			["Weavex|spineshatter"] = { 5, 7, -27, 447 },
			["Gougerx|spineshatter"] = { 10, 1, 13, 45 },
			["Nimmsi|thunderstrike"] = { 4, 6, -34, 470 },
			["Phukkhislife|thunderstrike"] = { 4, 6, -32, 470 },
			["Notagainqt|spineshatter"] = { 0, 1, -17, 126 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 15, 10, 22, 126 },
			["Guzimir|spineshatter"] = { 15, 9, 38, 488 },
			["Luxani|spineshatter"] = { 5, 7, -29, 502 },
			["Weavex|spineshatter"] = { 5, 7, -27, 447 },
			["Fbiopenop|spineshatter"] = { 9, 2, 35, 1393 },
			["Gougerx|spineshatter"] = { 10, 1, 13, 45 },
			["Nimmsi|thunderstrike"] = { 4, 6, -34, 470 },
			["Phukkhislife|thunderstrike"] = { 4, 6, -32, 470 },
			["Jääkuubik|spineshatter"] = { 7, 2, 12, 1411 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 1305 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 1305 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 1392 },
			["Oînk|spineshatter"] = { 0, 2, -42, 765 },
			["Alpacinó|spineshatter"] = { 1, 0, 13, 1305 },
			["Daisyqt|spineshatter"] = { 0, 1, -5, 1305 },
			["Notagainqt|spineshatter"] = { 0, 1, -17, 126 },
		},
	},
}

