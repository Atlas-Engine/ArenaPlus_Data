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
	built = 1798693155,
	builtText = "2026-12-30 11:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Daisycow|spineshatter"] = { 2, 4, -6, 165 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 165 },
			["Alpacinó|spineshatter"] = { 1, 0, 13, 165 },
			["Daisyqt|spineshatter"] = { 0, 1, -5, 165 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 20, 10, -16, 253 },
			["Jääkuubik|spineshatter"] = { 15, 6, -8, 271 },
			["Clivv|spineshatter"] = { 6, 11, 8, 332 },
			["Daisyqt|spineshatter"] = { 6, 11, 8, 165 },
			["Alpacinó|spineshatter"] = { 6, 8, -5, 165 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 343 },
			["Guzimir|spineshatter"] = { 3, 5, -24, 259 },
			["Mblol|spineshatter"] = { 3, 5, -22, 259 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 345 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 345 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 165 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 165 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 252 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 20, 10, -16, 253 },
			["Jääkuubik|spineshatter"] = { 15, 6, -8, 271 },
			["Crymez|thunderstrike"] = { 11, 9, 33, 426 },
			["Darcula|thunderstrike"] = { 11, 9, 33, 427 },
			["Clivv|spineshatter"] = { 6, 11, 8, 332 },
			["Daisyqt|spineshatter"] = { 6, 11, 8, 165 },
			["Dapqueue|spineshatter"] = { 6, 11, -66, 674 },
			["Dominus|spineshatter"] = { 6, 11, -62, 674 },
			["Elizondax|spineshatter"] = { 10, 6, -46, 513 },
			["Icehell|spineshatter"] = { 10, 6, -46, 513 },
			["Mblol|spineshatter"] = { 6, 9, -49, 259 },
			["Alpacinó|spineshatter"] = { 6, 8, -5, 165 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 343 },
			["Ilovejade|spineshatter"] = { 8, 5, 71, 486 },
			["Invinciblexx|spineshatter"] = { 8, 5, 71, 467 },
			["Dîm|spineshatter"] = { 8, 2, 120, 647 },
			["Thedarkway|spineshatter"] = { 8, 2, 61, 654 },
			["Guzimir|spineshatter"] = { 3, 5, -24, 259 },
			["Cbà|spineshatter"] = { 4, 3, -23, 705 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 345 },
			["Jxnte|spineshatter"] = { 4, 3, -44, 705 },
			["Nosoxx|thunderstrike"] = { 2, 5, -44, 427 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 345 },
			["Crabzxtrapzx|spineshatter"] = { 4, 2, 11, 477 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 165 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 165 },
			["Málte|spineshatter"] = { 4, 2, 4, 476 },
			["Myrtilles|spineshatter"] = { 5, 1, 42, 647 },
			["Cræbxz|spineshatter"] = { 2, 2, -2, 442 },
			["Malté|spineshatter"] = { 2, 2, -30, 442 },
			["Dragenxz|spineshatter"] = { 2, 1, 0, 705 },
			["Greåzy|spineshatter"] = { 0, 3, -21, 662 },
			["Rohnipol|spineshatter"] = { 2, 1, 0, 705 },
			["Threecrits|spineshatter"] = { 2, 1, -1, 705 },
			["Zizzap|spineshatter"] = { 0, 3, -40, 662 },
			["Dwt|spineshatter"] = { 1, 1, 6, 525 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 252 },
			["Shadowteenx|spineshatter"] = { 1, 1, 0, 543 },
			["Stungødx|spineshatter"] = { 2, 0, 19, 525 },
			["Virixlol|spineshatter"] = { 2, 0, 22, 525 },
			["Papachi|spineshatter"] = { 0, 1, -12, 449 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 20, 10, -16, 253 },
			["Jääkuubik|spineshatter"] = { 15, 6, -8, 271 },
			["Crymez|thunderstrike"] = { 11, 9, 33, 426 },
			["Darcula|thunderstrike"] = { 11, 9, 33, 427 },
			["Clivv|spineshatter"] = { 6, 11, 8, 332 },
			["Daisyqt|spineshatter"] = { 6, 11, 8, 165 },
			["Dapqueue|spineshatter"] = { 6, 11, -66, 674 },
			["Dominus|spineshatter"] = { 6, 11, -62, 674 },
			["Elizondax|spineshatter"] = { 10, 6, -46, 513 },
			["Icehell|spineshatter"] = { 10, 6, -46, 513 },
			["Mblol|spineshatter"] = { 6, 9, -49, 259 },
			["Alpacinó|spineshatter"] = { 6, 8, -5, 165 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 343 },
			["Ilovejade|spineshatter"] = { 8, 5, 71, 486 },
			["Invinciblexx|spineshatter"] = { 8, 5, 71, 467 },
			["Dîm|spineshatter"] = { 8, 2, 120, 647 },
			["Thedarkway|spineshatter"] = { 8, 2, 61, 654 },
			["Guzimir|spineshatter"] = { 3, 5, -24, 259 },
			["Cbà|spineshatter"] = { 4, 3, -23, 705 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 345 },
			["Jxnte|spineshatter"] = { 4, 3, -44, 705 },
			["Nosoxx|thunderstrike"] = { 2, 5, -44, 427 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 345 },
			["Crabzxtrapzx|spineshatter"] = { 4, 2, 11, 477 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 165 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 165 },
			["Málte|spineshatter"] = { 4, 2, 4, 476 },
			["Myrtilles|spineshatter"] = { 5, 1, 42, 647 },
			["Cræbxz|spineshatter"] = { 2, 2, -2, 442 },
			["Malté|spineshatter"] = { 2, 2, -30, 442 },
			["Nutcracky|spineshatter"] = { 3, 1, 42, 721 },
			["Dragenxz|spineshatter"] = { 2, 1, 0, 705 },
			["Greåzy|spineshatter"] = { 0, 3, -21, 662 },
			["Lomius|spineshatter"] = { 2, 1, 3, 797 },
			["Rohnipol|spineshatter"] = { 2, 1, 0, 705 },
			["Threecrits|spineshatter"] = { 2, 1, -1, 705 },
			["Zizzap|spineshatter"] = { 0, 3, -40, 662 },
			["Dwt|spineshatter"] = { 1, 1, 6, 525 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 252 },
			["Shadowteenx|spineshatter"] = { 1, 1, 0, 543 },
			["Stungødx|spineshatter"] = { 2, 0, 19, 525 },
			["Virixlol|spineshatter"] = { 2, 0, 22, 525 },
			["Papachi|spineshatter"] = { 0, 1, -12, 449 },
		},
	},
}

