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
	built = 1798700360,
	builtText = "2026-12-31 01:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Daisycow|spineshatter"] = { 2, 4, -6, 285 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 285 },
			["Alpacinó|spineshatter"] = { 1, 0, 13, 285 },
			["Daisyqt|spineshatter"] = { 0, 1, -5, 285 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 20, 10, -16, 373 },
			["Jääkuubik|spineshatter"] = { 15, 6, -8, 391 },
			["Crymez|thunderstrike"] = { 11, 9, 33, 546 },
			["Darcula|thunderstrike"] = { 11, 9, 33, 547 },
			["Clivv|spineshatter"] = { 6, 11, 8, 452 },
			["Daisyqt|spineshatter"] = { 6, 11, 8, 285 },
			["Mblol|spineshatter"] = { 6, 9, -49, 379 },
			["Alpacinó|spineshatter"] = { 6, 8, -5, 285 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 463 },
			["Elizondax|spineshatter"] = { 6, 2, -21, 633 },
			["Guzimir|spineshatter"] = { 3, 5, -24, 379 },
			["Icehell|spineshatter"] = { 6, 2, -21, 633 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 465 },
			["Ilovejade|spineshatter"] = { 3, 4, 20, 606 },
			["Invinciblexx|spineshatter"] = { 3, 4, 20, 588 },
			["Nosoxx|thunderstrike"] = { 2, 5, -44, 547 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 465 },
			["Crabzxtrapzx|spineshatter"] = { 4, 2, 11, 597 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 285 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 285 },
			["Málte|spineshatter"] = { 4, 2, 4, 596 },
			["Cræbxz|spineshatter"] = { 2, 2, -2, 562 },
			["Malté|spineshatter"] = { 2, 2, -30, 562 },
			["Dwt|spineshatter"] = { 1, 1, 6, 645 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 372 },
			["Shadowteenx|spineshatter"] = { 1, 1, 0, 663 },
			["Stungødx|spineshatter"] = { 2, 0, 19, 645 },
			["Virixlol|spineshatter"] = { 2, 0, 22, 645 },
			["Papachi|spineshatter"] = { 0, 1, -12, 569 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 20, 10, -16, 373 },
			["Jääkuubik|spineshatter"] = { 15, 6, -8, 391 },
			["Crymez|thunderstrike"] = { 11, 9, 33, 546 },
			["Darcula|thunderstrike"] = { 11, 9, 33, 547 },
			["Clivv|spineshatter"] = { 6, 11, 8, 452 },
			["Daisyqt|spineshatter"] = { 6, 11, 8, 285 },
			["Dapqueue|spineshatter"] = { 6, 11, -66, 794 },
			["Dominus|spineshatter"] = { 6, 11, -62, 794 },
			["Elizondax|spineshatter"] = { 10, 6, -46, 633 },
			["Icehell|spineshatter"] = { 10, 6, -46, 633 },
			["Mblol|spineshatter"] = { 6, 9, -49, 379 },
			["Alpacinó|spineshatter"] = { 6, 8, -5, 285 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 463 },
			["Ilovejade|spineshatter"] = { 8, 5, 71, 606 },
			["Invinciblexx|spineshatter"] = { 8, 5, 71, 588 },
			["Dîm|spineshatter"] = { 8, 2, 120, 767 },
			["Thedarkway|spineshatter"] = { 8, 2, 61, 774 },
			["Guzimir|spineshatter"] = { 3, 5, -24, 379 },
			["Cbà|spineshatter"] = { 4, 3, -23, 825 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 465 },
			["Jxnte|spineshatter"] = { 4, 3, -44, 825 },
			["Nosoxx|thunderstrike"] = { 2, 5, -44, 547 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 465 },
			["Crabzxtrapzx|spineshatter"] = { 4, 2, 11, 597 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 285 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 285 },
			["Málte|spineshatter"] = { 4, 2, 4, 596 },
			["Myrtilles|spineshatter"] = { 5, 1, 42, 768 },
			["Cræbxz|spineshatter"] = { 2, 2, -2, 562 },
			["Malté|spineshatter"] = { 2, 2, -30, 562 },
			["Nutcracky|spineshatter"] = { 3, 1, 42, 841 },
			["Dragenxz|spineshatter"] = { 2, 1, 0, 825 },
			["Greåzy|spineshatter"] = { 0, 3, -21, 782 },
			["Lomius|spineshatter"] = { 2, 1, 3, 917 },
			["Rohnipol|spineshatter"] = { 2, 1, 0, 825 },
			["Threecrits|spineshatter"] = { 2, 1, -1, 825 },
			["Zizzap|spineshatter"] = { 0, 3, -40, 783 },
			["Dwt|spineshatter"] = { 1, 1, 6, 645 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 372 },
			["Shadowteenx|spineshatter"] = { 1, 1, 0, 663 },
			["Stungødx|spineshatter"] = { 2, 0, 19, 645 },
			["Virixlol|spineshatter"] = { 2, 0, 22, 645 },
			["Papachi|spineshatter"] = { 0, 1, -12, 569 },
		},
	},
}

