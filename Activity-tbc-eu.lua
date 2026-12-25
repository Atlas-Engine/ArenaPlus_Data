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
	built = 1798235958,
	builtText = "2026-12-25 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 9, 6, 31, 4 },
			["Grimroll|thunderstrike"] = { 9, 6, 40, 3 },
			["Ilovejade|spineshatter"] = { 2, 3, -46, 47 },
			["Invinciblexx|spineshatter"] = { 2, 3, -46, 46 },
			["Qusy|spineshatter"] = { 0, 1, -12, 22 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 13, 17, -54, 4 },
			["Grimroll|thunderstrike"] = { 13, 17, -29, 3 },
			["Daisyqt|spineshatter"] = { 17, 8, 47, 104 },
			["Clivv|spineshatter"] = { 12, 4, 49, 104 },
			["Takbirlol|spineshatter"] = { 3, 3, -14, 104 },
			["Darkmid|spineshatter"] = { 2, 3, -25, 66 },
			["Ilovejade|spineshatter"] = { 2, 3, -46, 47 },
			["Invinciblexx|spineshatter"] = { 2, 3, -46, 46 },
			["Palabola|spineshatter"] = { 2, 3, -17, 76 },
			["Doctór|thunderstrike"] = { 3, 1, 10, 104 },
			["Getgladplx|thunderstrike"] = { 3, 1, 10, 104 },
			["Crúyff|spineshatter"] = { 0, 1, -17, 100 },
			["Qusy|spineshatter"] = { 0, 1, -12, 22 },
			["Swordrage|thunderstrike"] = { 1, 0, 14, 104 },
			["Wdhero|thunderstrike"] = { 1, 0, 14, 104 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 13, 17, -54, 4 },
			["Grimroll|thunderstrike"] = { 13, 17, -29, 3 },
			["Clivv|spineshatter"] = { 19, 9, 54, 104 },
			["Daisyqt|spineshatter"] = { 19, 9, 54, 104 },
			["Dapqueue|spineshatter"] = { 5, 5, 37, 240 },
			["Dominus|spineshatter"] = { 5, 5, 39, 236 },
			["Takbirlol|spineshatter"] = { 3, 3, -14, 104 },
			["Darkmid|spineshatter"] = { 2, 3, -25, 66 },
			["Ilovejade|spineshatter"] = { 2, 3, -46, 47 },
			["Invinciblexx|spineshatter"] = { 2, 3, -46, 46 },
			["Palabola|spineshatter"] = { 2, 3, -17, 76 },
			["Doctór|thunderstrike"] = { 3, 1, 10, 104 },
			["Getgladplx|thunderstrike"] = { 3, 1, 10, 104 },
			["Crúyff|spineshatter"] = { 0, 1, -17, 100 },
			["Qusy|spineshatter"] = { 0, 1, -12, 22 },
			["Swordrage|thunderstrike"] = { 1, 0, 14, 104 },
			["Wdhero|thunderstrike"] = { 1, 0, 14, 104 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 13, 17, -54, 4 },
			["Grimroll|thunderstrike"] = { 13, 17, -29, 3 },
			["Clivv|spineshatter"] = { 19, 9, 54, 104 },
			["Daisyqt|spineshatter"] = { 19, 9, 54, 104 },
			["Dapqueue|spineshatter"] = { 5, 5, 37, 240 },
			["Dominus|spineshatter"] = { 5, 5, 39, 236 },
			["Takbirlol|spineshatter"] = { 3, 3, -14, 104 },
			["Darkmid|spineshatter"] = { 2, 3, -25, 66 },
			["Ilovejade|spineshatter"] = { 2, 3, -46, 47 },
			["Invinciblexx|spineshatter"] = { 2, 3, -46, 46 },
			["Palabola|spineshatter"] = { 2, 3, -17, 76 },
			["Doctór|thunderstrike"] = { 3, 1, 10, 104 },
			["Getgladplx|thunderstrike"] = { 3, 1, 10, 104 },
			["Crúyff|spineshatter"] = { 0, 1, -17, 100 },
			["Qusy|spineshatter"] = { 0, 1, -12, 22 },
			["Swordrage|thunderstrike"] = { 1, 0, 14, 104 },
			["Wdhero|thunderstrike"] = { 1, 0, 14, 104 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 13, 17, -54, 4 },
			["Grimroll|thunderstrike"] = { 13, 17, -29, 3 },
			["Clivv|spineshatter"] = { 19, 9, 54, 104 },
			["Daisyqt|spineshatter"] = { 19, 9, 54, 104 },
			["Dapqueue|spineshatter"] = { 5, 5, 37, 240 },
			["Dominus|spineshatter"] = { 5, 5, 39, 236 },
			["Mblol|spineshatter"] = { 8, 0, 24, 1228 },
			["Takbirlol|spineshatter"] = { 3, 3, -14, 104 },
			["Darkmid|spineshatter"] = { 2, 3, -25, 66 },
			["Ilovejade|spineshatter"] = { 2, 3, -46, 47 },
			["Invinciblexx|spineshatter"] = { 2, 3, -46, 46 },
			["Palabola|spineshatter"] = { 2, 3, -17, 76 },
			["Doctór|thunderstrike"] = { 3, 1, 10, 104 },
			["Getgladplx|thunderstrike"] = { 3, 1, 10, 104 },
			["Alisanne|spineshatter"] = { 0, 1, -13, 1364 },
			["Crúyff|spineshatter"] = { 0, 1, -17, 100 },
			["Quernx|spineshatter"] = { 1, 0, 12, 1399 },
			["Qusy|spineshatter"] = { 0, 1, -12, 22 },
			["Sheezlong|spineshatter"] = { 0, 1, -13, 1364 },
			["Stupidänimal|spineshatter"] = { 1, 0, 12, 1398 },
			["Swordrage|thunderstrike"] = { 1, 0, 14, 104 },
			["Wdhero|thunderstrike"] = { 1, 0, 14, 104 },
		},
	},
}

