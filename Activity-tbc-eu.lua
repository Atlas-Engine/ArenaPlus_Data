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
	built = 1798239561,
	builtText = "2026-12-25 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 14, 1, 82, 32 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 13, 17, -54, 65 },
			["Grimroll|thunderstrike"] = { 13, 17, -29, 63 },
			["Daisyqt|spineshatter"] = { 17, 8, 47, 164 },
			["Clivv|spineshatter"] = { 12, 4, 49, 164 },
			["Mblol|spineshatter"] = { 14, 1, 82, 32 },
			["Takbirlol|spineshatter"] = { 3, 3, -14, 164 },
			["Darkmid|spineshatter"] = { 2, 3, -25, 126 },
			["Ilovejade|spineshatter"] = { 2, 3, -46, 107 },
			["Invinciblexx|spineshatter"] = { 2, 3, -46, 106 },
			["Palabola|spineshatter"] = { 2, 3, -17, 136 },
			["Doctór|thunderstrike"] = { 3, 1, 10, 164 },
			["Getgladplx|thunderstrike"] = { 3, 1, 10, 164 },
			["Crúyff|spineshatter"] = { 0, 1, -17, 160 },
			["Qusy|spineshatter"] = { 0, 1, -12, 82 },
			["Swordrage|thunderstrike"] = { 1, 0, 14, 164 },
			["Wdhero|thunderstrike"] = { 1, 0, 14, 164 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 13, 17, -54, 65 },
			["Grimroll|thunderstrike"] = { 13, 17, -29, 63 },
			["Clivv|spineshatter"] = { 19, 9, 54, 164 },
			["Daisyqt|spineshatter"] = { 19, 9, 54, 164 },
			["Mblol|spineshatter"] = { 14, 1, 82, 32 },
			["Dapqueue|spineshatter"] = { 5, 5, 37, 300 },
			["Dominus|spineshatter"] = { 5, 5, 39, 296 },
			["Takbirlol|spineshatter"] = { 3, 3, -14, 164 },
			["Darkmid|spineshatter"] = { 2, 3, -25, 126 },
			["Ilovejade|spineshatter"] = { 2, 3, -46, 107 },
			["Invinciblexx|spineshatter"] = { 2, 3, -46, 106 },
			["Palabola|spineshatter"] = { 2, 3, -17, 136 },
			["Doctór|thunderstrike"] = { 3, 1, 10, 164 },
			["Getgladplx|thunderstrike"] = { 3, 1, 10, 164 },
			["Crúyff|spineshatter"] = { 0, 1, -17, 160 },
			["Qusy|spineshatter"] = { 0, 1, -12, 82 },
			["Swordrage|thunderstrike"] = { 1, 0, 14, 164 },
			["Wdhero|thunderstrike"] = { 1, 0, 14, 164 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 13, 17, -54, 65 },
			["Grimroll|thunderstrike"] = { 13, 17, -29, 63 },
			["Clivv|spineshatter"] = { 19, 9, 54, 164 },
			["Daisyqt|spineshatter"] = { 19, 9, 54, 164 },
			["Mblol|spineshatter"] = { 14, 1, 82, 32 },
			["Dapqueue|spineshatter"] = { 5, 5, 37, 300 },
			["Dominus|spineshatter"] = { 5, 5, 39, 296 },
			["Takbirlol|spineshatter"] = { 3, 3, -14, 164 },
			["Darkmid|spineshatter"] = { 2, 3, -25, 126 },
			["Ilovejade|spineshatter"] = { 2, 3, -46, 107 },
			["Invinciblexx|spineshatter"] = { 2, 3, -46, 106 },
			["Palabola|spineshatter"] = { 2, 3, -17, 136 },
			["Doctór|thunderstrike"] = { 3, 1, 10, 164 },
			["Getgladplx|thunderstrike"] = { 3, 1, 10, 164 },
			["Crúyff|spineshatter"] = { 0, 1, -17, 160 },
			["Qusy|spineshatter"] = { 0, 1, -12, 82 },
			["Swordrage|thunderstrike"] = { 1, 0, 14, 164 },
			["Wdhero|thunderstrike"] = { 1, 0, 14, 164 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 13, 17, -54, 65 },
			["Grimroll|thunderstrike"] = { 13, 17, -29, 63 },
			["Clivv|spineshatter"] = { 19, 9, 54, 164 },
			["Daisyqt|spineshatter"] = { 19, 9, 54, 164 },
			["Mblol|spineshatter"] = { 22, 1, 106, 32 },
			["Dapqueue|spineshatter"] = { 5, 5, 37, 300 },
			["Dominus|spineshatter"] = { 5, 5, 39, 296 },
			["Takbirlol|spineshatter"] = { 3, 3, -14, 164 },
			["Darkmid|spineshatter"] = { 2, 3, -25, 126 },
			["Ilovejade|spineshatter"] = { 2, 3, -46, 107 },
			["Invinciblexx|spineshatter"] = { 2, 3, -46, 106 },
			["Palabola|spineshatter"] = { 2, 3, -17, 136 },
			["Doctór|thunderstrike"] = { 3, 1, 10, 164 },
			["Getgladplx|thunderstrike"] = { 3, 1, 10, 164 },
			["Alisanne|spineshatter"] = { 0, 1, -13, 1424 },
			["Crúyff|spineshatter"] = { 0, 1, -17, 160 },
			["Qusy|spineshatter"] = { 0, 1, -12, 82 },
			["Sheezlong|spineshatter"] = { 0, 1, -13, 1424 },
			["Swordrage|thunderstrike"] = { 1, 0, 14, 164 },
			["Wdhero|thunderstrike"] = { 1, 0, 14, 164 },
		},
	},
}

