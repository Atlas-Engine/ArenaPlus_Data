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
	built = 1798275558,
	builtText = "2026-12-26 03:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 9, 6, 31, 664 },
			["Grimroll|thunderstrike"] = { 9, 6, 40, 663 },
			["Mblol|spineshatter"] = { 14, 1, 82, 632 },
			["Clivv|spineshatter"] = { 3, 6, -32, 584 },
			["Daisyqt|spineshatter"] = { 3, 6, -32, 584 },
			["Ilovejade|spineshatter"] = { 2, 3, -46, 707 },
			["Invinciblexx|spineshatter"] = { 2, 3, -46, 706 },
			["Qusy|spineshatter"] = { 0, 1, -12, 682 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 22, 15, 22, 584 },
			["Daisyqt|spineshatter"] = { 22, 15, 22, 584 },
			["Corness|thunderstrike"] = { 13, 17, -54, 664 },
			["Grimroll|thunderstrike"] = { 13, 17, -29, 663 },
			["Mblol|spineshatter"] = { 14, 1, 82, 632 },
			["Dapqueue|spineshatter"] = { 5, 5, 37, 900 },
			["Dominus|spineshatter"] = { 5, 5, 39, 896 },
			["Takbirlol|spineshatter"] = { 3, 3, -14, 764 },
			["Darkmid|spineshatter"] = { 2, 3, -25, 726 },
			["Ilovejade|spineshatter"] = { 2, 3, -46, 707 },
			["Invinciblexx|spineshatter"] = { 2, 3, -46, 706 },
			["Palabola|spineshatter"] = { 2, 3, -17, 736 },
			["Doctór|thunderstrike"] = { 3, 1, 10, 764 },
			["Getgladplx|thunderstrike"] = { 3, 1, 10, 764 },
			["Crúyff|spineshatter"] = { 0, 1, -17, 760 },
			["Qusy|spineshatter"] = { 0, 1, -12, 682 },
			["Swordrage|thunderstrike"] = { 1, 0, 14, 764 },
			["Wdhero|thunderstrike"] = { 1, 0, 14, 764 },
		},
	},
}

