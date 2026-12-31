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
	built = 1798707558,
	builtText = "2026-12-31 03:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 20, 10, -16, 493 },
			["Jääkuubik|spineshatter"] = { 15, 6, -8, 511 },
			["Clivv|spineshatter"] = { 6, 11, 8, 572 },
			["Daisyqt|spineshatter"] = { 6, 11, 8, 405 },
			["Crymez|thunderstrike"] = { 11, 4, 70, 666 },
			["Darcula|thunderstrike"] = { 11, 4, 70, 667 },
			["Mblol|spineshatter"] = { 6, 9, -49, 499 },
			["Alpacinó|spineshatter"] = { 6, 8, -5, 405 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 583 },
			["Guzimir|spineshatter"] = { 3, 5, -24, 499 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 585 },
			["Invinciblexx|spineshatter"] = { 3, 4, 20, 707 },
			["Nosoxx|thunderstrike"] = { 2, 5, -44, 667 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 585 },
			["Crabzxtrapzx|spineshatter"] = { 4, 2, 11, 717 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 405 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 405 },
			["Málte|spineshatter"] = { 4, 2, 4, 716 },
			["Cræbxz|spineshatter"] = { 2, 2, -2, 682 },
			["Malté|spineshatter"] = { 2, 2, -30, 682 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 492 },
			["Papachi|spineshatter"] = { 0, 1, -12, 689 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 20, 10, -16, 493 },
			["Jääkuubik|spineshatter"] = { 15, 6, -8, 511 },
			["Crymez|thunderstrike"] = { 11, 9, 33, 666 },
			["Darcula|thunderstrike"] = { 11, 9, 33, 667 },
			["Clivv|spineshatter"] = { 6, 11, 8, 572 },
			["Daisyqt|spineshatter"] = { 6, 11, 8, 405 },
			["Dapqueue|spineshatter"] = { 6, 11, -66, 914 },
			["Dominus|spineshatter"] = { 6, 11, -62, 914 },
			["Elizondax|spineshatter"] = { 10, 6, -46, 753 },
			["Icehell|spineshatter"] = { 10, 6, -46, 753 },
			["Mblol|spineshatter"] = { 6, 9, -49, 499 },
			["Alpacinó|spineshatter"] = { 6, 8, -5, 405 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 583 },
			["Ilovejade|spineshatter"] = { 8, 5, 71, 726 },
			["Invinciblexx|spineshatter"] = { 8, 5, 71, 707 },
			["Dîm|spineshatter"] = { 8, 2, 120, 887 },
			["Thedarkway|spineshatter"] = { 8, 2, 61, 894 },
			["Guzimir|spineshatter"] = { 3, 5, -24, 499 },
			["Cbà|spineshatter"] = { 4, 3, -23, 945 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 585 },
			["Jxnte|spineshatter"] = { 4, 3, -44, 945 },
			["Nosoxx|thunderstrike"] = { 2, 5, -44, 667 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 585 },
			["Crabzxtrapzx|spineshatter"] = { 4, 2, 11, 717 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 405 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 405 },
			["Málte|spineshatter"] = { 4, 2, 4, 716 },
			["Myrtilles|spineshatter"] = { 5, 1, 42, 888 },
			["Cræbxz|spineshatter"] = { 2, 2, -2, 682 },
			["Malté|spineshatter"] = { 2, 2, -30, 682 },
			["Nutcracky|spineshatter"] = { 3, 1, 42, 961 },
			["Dragenxz|spineshatter"] = { 2, 1, 0, 945 },
			["Greåzy|spineshatter"] = { 0, 3, -21, 902 },
			["Lomius|spineshatter"] = { 2, 1, 3, 1037 },
			["Rohnipol|spineshatter"] = { 2, 1, 0, 945 },
			["Threecrits|spineshatter"] = { 2, 1, -1, 945 },
			["Zizzap|spineshatter"] = { 0, 3, -40, 903 },
			["Dwt|spineshatter"] = { 1, 1, 6, 765 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 492 },
			["Shadowteenx|spineshatter"] = { 1, 1, 0, 783 },
			["Stungødx|spineshatter"] = { 2, 0, 19, 765 },
			["Virixlol|spineshatter"] = { 2, 0, 22, 765 },
			["Papachi|spineshatter"] = { 0, 1, -12, 689 },
		},
	},
}

