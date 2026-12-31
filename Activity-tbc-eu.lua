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
	built = 1798689562,
	builtText = "2026-12-30 10:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Daisycow|spineshatter"] = { 2, 4, -6, 105 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 105 },
			["Alpacinó|spineshatter"] = { 1, 0, 13, 105 },
			["Daisyqt|spineshatter"] = { 0, 1, -5, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 20, 10, -16, 193 },
			["Jääkuubik|spineshatter"] = { 15, 6, -8, 211 },
			["Clivv|spineshatter"] = { 6, 11, 8, 272 },
			["Daisyqt|spineshatter"] = { 6, 11, 8, 105 },
			["Mblol|spineshatter"] = { 6, 9, -49, 199 },
			["Alpacinó|spineshatter"] = { 6, 8, -5, 105 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 283 },
			["Guzimir|spineshatter"] = { 3, 5, -24, 199 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 285 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 285 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 105 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 105 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 192 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 20, 10, -16, 193 },
			["Jääkuubik|spineshatter"] = { 15, 6, -8, 211 },
			["Crymez|thunderstrike"] = { 11, 9, 33, 366 },
			["Darcula|thunderstrike"] = { 11, 9, 33, 367 },
			["Clivv|spineshatter"] = { 6, 11, 8, 272 },
			["Daisyqt|spineshatter"] = { 6, 11, 8, 105 },
			["Dapqueue|spineshatter"] = { 6, 11, -66, 614 },
			["Dominus|spineshatter"] = { 6, 11, -62, 614 },
			["Elizondax|spineshatter"] = { 10, 6, -46, 453 },
			["Icehell|spineshatter"] = { 10, 6, -46, 453 },
			["Mblol|spineshatter"] = { 6, 9, -49, 199 },
			["Alpacinó|spineshatter"] = { 6, 8, -5, 105 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 283 },
			["Ilovejade|spineshatter"] = { 8, 5, 71, 426 },
			["Invinciblexx|spineshatter"] = { 8, 5, 71, 408 },
			["Dîm|spineshatter"] = { 8, 2, 120, 587 },
			["Thedarkway|spineshatter"] = { 8, 2, 61, 595 },
			["Guzimir|spineshatter"] = { 3, 5, -24, 199 },
			["Cbà|spineshatter"] = { 4, 3, -23, 645 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 285 },
			["Jxnte|spineshatter"] = { 4, 3, -44, 645 },
			["Nosoxx|thunderstrike"] = { 2, 5, -44, 367 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 285 },
			["Crabzxtrapzx|spineshatter"] = { 4, 2, 11, 417 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 105 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 105 },
			["Málte|spineshatter"] = { 4, 2, 4, 416 },
			["Myrtilles|spineshatter"] = { 5, 1, 42, 588 },
			["Cræbxz|spineshatter"] = { 2, 2, -2, 383 },
			["Malté|spineshatter"] = { 2, 2, -30, 382 },
			["Nutcracky|spineshatter"] = { 3, 1, 42, 662 },
			["Dragenxz|spineshatter"] = { 2, 1, 0, 645 },
			["Greåzy|spineshatter"] = { 0, 3, -21, 602 },
			["Rohnipol|spineshatter"] = { 2, 1, 0, 645 },
			["Threecrits|spineshatter"] = { 2, 1, -1, 645 },
			["Zizzap|spineshatter"] = { 0, 3, -40, 603 },
			["Dwt|spineshatter"] = { 1, 1, 6, 465 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 192 },
			["Shadowteenx|spineshatter"] = { 1, 1, 0, 483 },
			["Stungødx|spineshatter"] = { 2, 0, 19, 465 },
			["Virixlol|spineshatter"] = { 2, 0, 22, 465 },
			["Papachi|spineshatter"] = { 0, 1, -12, 389 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 20, 10, -16, 193 },
			["Jääkuubik|spineshatter"] = { 15, 6, -8, 211 },
			["Crymez|thunderstrike"] = { 11, 9, 33, 366 },
			["Darcula|thunderstrike"] = { 11, 9, 33, 367 },
			["Clivv|spineshatter"] = { 6, 11, 8, 272 },
			["Daisyqt|spineshatter"] = { 6, 11, 8, 105 },
			["Dapqueue|spineshatter"] = { 6, 11, -66, 614 },
			["Dominus|spineshatter"] = { 6, 11, -62, 614 },
			["Elizondax|spineshatter"] = { 10, 6, -46, 453 },
			["Icehell|spineshatter"] = { 10, 6, -46, 453 },
			["Mblol|spineshatter"] = { 6, 9, -49, 199 },
			["Alpacinó|spineshatter"] = { 6, 8, -5, 105 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 283 },
			["Ilovejade|spineshatter"] = { 8, 5, 71, 426 },
			["Invinciblexx|spineshatter"] = { 8, 5, 71, 408 },
			["Dîm|spineshatter"] = { 8, 2, 120, 587 },
			["Thedarkway|spineshatter"] = { 8, 2, 61, 595 },
			["Guzimir|spineshatter"] = { 3, 5, -24, 199 },
			["Cbà|spineshatter"] = { 4, 3, -23, 645 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 285 },
			["Jxnte|spineshatter"] = { 4, 3, -44, 645 },
			["Nosoxx|thunderstrike"] = { 2, 5, -44, 367 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 285 },
			["Crabzxtrapzx|spineshatter"] = { 4, 2, 11, 417 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 105 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 105 },
			["Málte|spineshatter"] = { 4, 2, 4, 416 },
			["Myrtilles|spineshatter"] = { 5, 1, 42, 588 },
			["Cræbxz|spineshatter"] = { 2, 2, -2, 383 },
			["Malté|spineshatter"] = { 2, 2, -30, 382 },
			["Nutcracky|spineshatter"] = { 3, 1, 42, 662 },
			["Dragenxz|spineshatter"] = { 2, 1, 0, 645 },
			["Greåzy|spineshatter"] = { 0, 3, -21, 602 },
			["Lomius|spineshatter"] = { 2, 1, 3, 737 },
			["Rohnipol|spineshatter"] = { 2, 1, 0, 645 },
			["Threecrits|spineshatter"] = { 2, 1, -1, 645 },
			["Zizzap|spineshatter"] = { 0, 3, -40, 603 },
			["Dwt|spineshatter"] = { 1, 1, 6, 465 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 192 },
			["Shadowteenx|spineshatter"] = { 1, 1, 0, 483 },
			["Stungødx|spineshatter"] = { 2, 0, 19, 465 },
			["Virixlol|spineshatter"] = { 2, 0, 22, 465 },
			["Papachi|spineshatter"] = { 0, 1, -12, 389 },
		},
	},
}

