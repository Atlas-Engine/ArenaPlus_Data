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
	built = 1798768755,
	builtText = "2026-12-31 08:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gougerx|spineshatter"] = { 10, 1, 13, 165 },
			["Glf|spineshatter"] = { 2, 0, 8, 107 },
			["Kugellblitz|spineshatter"] = { 1, 0, 4, 89 },
			["Mdmaxlockx|spineshatter"] = { 1, 0, 5, 136 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gougerx|spineshatter"] = { 10, 1, 13, 165 },
			["Glf|spineshatter"] = { 2, 0, 8, 107 },
			["Kugellblitz|spineshatter"] = { 1, 0, 4, 89 },
			["Mblol|spineshatter"] = { 0, 1, -20, 246 },
			["Mdmaxlockx|spineshatter"] = { 1, 0, 5, 136 },
			["Notagainqt|spineshatter"] = { 0, 1, -17, 246 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 12, 5, 44, 246 },
			["Guzimir|spineshatter"] = { 12, 4, 62, 608 },
			["Luxani|spineshatter"] = { 5, 7, -29, 622 },
			["Weavex|spineshatter"] = { 5, 7, -27, 567 },
			["Gougerx|spineshatter"] = { 10, 1, 13, 165 },
			["Nimmsi|thunderstrike"] = { 4, 6, -34, 590 },
			["Phukkhislife|thunderstrike"] = { 4, 6, -32, 590 },
			["Glf|spineshatter"] = { 2, 0, 8, 107 },
			["Kugellblitz|spineshatter"] = { 1, 0, 4, 89 },
			["Mdmaxlockx|spineshatter"] = { 1, 0, 5, 136 },
			["Notagainqt|spineshatter"] = { 0, 1, -17, 246 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 12, 5, 44, 246 },
			["Guzimir|spineshatter"] = { 12, 4, 62, 608 },
			["Luxani|spineshatter"] = { 5, 7, -29, 622 },
			["Weavex|spineshatter"] = { 5, 7, -27, 567 },
			["Gougerx|spineshatter"] = { 10, 1, 13, 165 },
			["Nimmsi|thunderstrike"] = { 4, 6, -34, 590 },
			["Phukkhislife|thunderstrike"] = { 4, 6, -32, 590 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 1425 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 1425 },
			["Glf|spineshatter"] = { 2, 0, 8, 107 },
			["Oînk|spineshatter"] = { 0, 2, -42, 885 },
			["Alpacinó|spineshatter"] = { 1, 0, 13, 1425 },
			["Daisyqt|spineshatter"] = { 0, 1, -5, 1425 },
			["Kugellblitz|spineshatter"] = { 1, 0, 4, 89 },
			["Mdmaxlockx|spineshatter"] = { 1, 0, 5, 136 },
			["Notagainqt|spineshatter"] = { 0, 1, -17, 246 },
		},
	},
}

