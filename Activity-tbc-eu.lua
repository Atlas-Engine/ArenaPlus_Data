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
	built = 1798232364,
	builtText = "2026-12-25 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Daisyqt|spineshatter"] = { 17, 8, 47, 44 },
			["Clivv|spineshatter"] = { 12, 4, 49, 44 },
			["Corness|thunderstrike"] = { 4, 11, -85, 44 },
			["Grimroll|thunderstrike"] = { 4, 11, -69, 44 },
			["Takbirlol|spineshatter"] = { 3, 3, -14, 44 },
			["Darkmid|spineshatter"] = { 2, 3, -25, 6 },
			["Palabola|spineshatter"] = { 2, 3, -17, 16 },
			["Doctór|thunderstrike"] = { 3, 1, 10, 44 },
			["Getgladplx|thunderstrike"] = { 3, 1, 10, 44 },
			["Swordrage|thunderstrike"] = { 1, 0, 14, 44 },
			["Wdhero|thunderstrike"] = { 1, 0, 14, 44 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 17, 8, 47, 44 },
			["Daisyqt|spineshatter"] = { 17, 8, 47, 44 },
			["Corness|thunderstrike"] = { 4, 11, -85, 44 },
			["Grimroll|thunderstrike"] = { 4, 11, -69, 44 },
			["Dominus|spineshatter"] = { 4, 3, 39, 176 },
			["Takbirlol|spineshatter"] = { 3, 3, -14, 44 },
			["Darkmid|spineshatter"] = { 2, 3, -25, 6 },
			["Palabola|spineshatter"] = { 2, 3, -17, 16 },
			["Doctór|thunderstrike"] = { 3, 1, 10, 44 },
			["Getgladplx|thunderstrike"] = { 3, 1, 10, 44 },
			["Swordrage|thunderstrike"] = { 1, 0, 14, 44 },
			["Wdhero|thunderstrike"] = { 1, 0, 14, 44 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 9, 54, 44 },
			["Daisyqt|spineshatter"] = { 19, 9, 54, 44 },
			["Corness|thunderstrike"] = { 4, 11, -85, 44 },
			["Grimroll|thunderstrike"] = { 4, 11, -69, 44 },
			["Dapqueue|spineshatter"] = { 5, 5, 37, 180 },
			["Dominus|spineshatter"] = { 5, 5, 39, 176 },
			["Takbirlol|spineshatter"] = { 3, 3, -14, 44 },
			["Darkmid|spineshatter"] = { 2, 3, -25, 6 },
			["Palabola|spineshatter"] = { 2, 3, -17, 16 },
			["Doctór|thunderstrike"] = { 3, 1, 10, 44 },
			["Getgladplx|thunderstrike"] = { 3, 1, 10, 44 },
			["Swordrage|thunderstrike"] = { 1, 0, 14, 44 },
			["Wdhero|thunderstrike"] = { 1, 0, 14, 44 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 9, 54, 44 },
			["Daisyqt|spineshatter"] = { 19, 9, 54, 44 },
			["Corness|thunderstrike"] = { 4, 11, -85, 44 },
			["Grimroll|thunderstrike"] = { 4, 11, -69, 44 },
			["Dapqueue|spineshatter"] = { 5, 5, 37, 180 },
			["Dominus|spineshatter"] = { 5, 5, 39, 176 },
			["Takbirlol|spineshatter"] = { 3, 3, -14, 44 },
			["Darkmid|spineshatter"] = { 2, 3, -25, 6 },
			["Palabola|spineshatter"] = { 2, 3, -17, 16 },
			["Doctór|thunderstrike"] = { 3, 1, 10, 44 },
			["Getgladplx|thunderstrike"] = { 3, 1, 10, 44 },
			["Swordrage|thunderstrike"] = { 1, 0, 14, 44 },
			["Wdhero|thunderstrike"] = { 1, 0, 14, 44 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 9, 54, 44 },
			["Daisyqt|spineshatter"] = { 19, 9, 54, 44 },
			["Corness|thunderstrike"] = { 4, 11, -85, 44 },
			["Grimroll|thunderstrike"] = { 4, 11, -69, 44 },
			["Dapqueue|spineshatter"] = { 5, 5, 37, 180 },
			["Dominus|spineshatter"] = { 5, 5, 39, 176 },
			["Mblol|spineshatter"] = { 8, 0, 24, 1168 },
			["Takbirlol|spineshatter"] = { 3, 3, -14, 44 },
			["Darkmid|spineshatter"] = { 2, 3, -25, 6 },
			["Palabola|spineshatter"] = { 2, 3, -17, 16 },
			["Doctór|thunderstrike"] = { 3, 1, 10, 44 },
			["Getgladplx|thunderstrike"] = { 3, 1, 10, 44 },
			["Alisanne|spineshatter"] = { 0, 1, -13, 1304 },
			["Quernx|spineshatter"] = { 1, 0, 12, 1339 },
			["Sheezlong|spineshatter"] = { 0, 1, -13, 1304 },
			["Stupidänimal|spineshatter"] = { 1, 0, 12, 1338 },
			["Swordrage|thunderstrike"] = { 1, 0, 14, 44 },
			["Wdhero|thunderstrike"] = { 1, 0, 14, 44 },
		},
	},
}

