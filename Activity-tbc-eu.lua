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
	built = 1798685964,
	builtText = "2026-12-30 09:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Daisycow|spineshatter"] = { 2, 4, -6, 45 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 45 },
			["Alpacinó|spineshatter"] = { 1, 0, 13, 45 },
			["Daisyqt|spineshatter"] = { 0, 1, -5, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 9, 2, 35, 133 },
			["Jääkuubik|spineshatter"] = { 7, 2, 12, 151 },
			["Guzimir|spineshatter"] = { 3, 5, -24, 139 },
			["Mblol|spineshatter"] = { 3, 5, -22, 139 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 45 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 45 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 132 },
			["Alpacinó|spineshatter"] = { 1, 0, 13, 45 },
			["Daisyqt|spineshatter"] = { 0, 1, -5, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 20, 10, -16, 133 },
			["Jääkuubik|spineshatter"] = { 15, 6, -8, 151 },
			["Clivv|spineshatter"] = { 6, 11, 8, 212 },
			["Daisyqt|spineshatter"] = { 6, 11, 8, 45 },
			["Crymez|thunderstrike"] = { 11, 4, 70, 306 },
			["Darcula|thunderstrike"] = { 11, 4, 70, 307 },
			["Mblol|spineshatter"] = { 6, 9, -49, 139 },
			["Alpacinó|spineshatter"] = { 6, 8, -5, 45 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 223 },
			["Guzimir|spineshatter"] = { 3, 5, -24, 139 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 225 },
			["Invinciblexx|spineshatter"] = { 3, 4, 20, 348 },
			["Nosoxx|thunderstrike"] = { 2, 5, -44, 307 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 225 },
			["Crabzxtrapzx|spineshatter"] = { 4, 2, 11, 357 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 45 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 45 },
			["Málte|spineshatter"] = { 4, 2, 4, 356 },
			["Cræbxz|spineshatter"] = { 2, 2, -2, 323 },
			["Malté|spineshatter"] = { 2, 2, -30, 323 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 132 },
			["Papachi|spineshatter"] = { 0, 1, -12, 329 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 20, 10, -16, 133 },
			["Jääkuubik|spineshatter"] = { 15, 6, -8, 151 },
			["Crymez|thunderstrike"] = { 11, 9, 33, 306 },
			["Darcula|thunderstrike"] = { 11, 9, 33, 307 },
			["Clivv|spineshatter"] = { 6, 11, 8, 212 },
			["Daisyqt|spineshatter"] = { 6, 11, 8, 45 },
			["Dapqueue|spineshatter"] = { 6, 11, -66, 554 },
			["Dominus|spineshatter"] = { 6, 11, -62, 554 },
			["Elizondax|spineshatter"] = { 10, 6, -46, 393 },
			["Icehell|spineshatter"] = { 10, 6, -46, 393 },
			["Mblol|spineshatter"] = { 6, 9, -49, 139 },
			["Alpacinó|spineshatter"] = { 6, 8, -5, 45 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 223 },
			["Ilovejade|spineshatter"] = { 8, 5, 71, 366 },
			["Invinciblexx|spineshatter"] = { 8, 5, 71, 348 },
			["Dîm|spineshatter"] = { 8, 2, 120, 527 },
			["Thedarkway|spineshatter"] = { 8, 2, 61, 535 },
			["Guzimir|spineshatter"] = { 3, 5, -24, 139 },
			["Cbà|spineshatter"] = { 4, 3, -23, 585 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 225 },
			["Jxnte|spineshatter"] = { 4, 3, -44, 585 },
			["Nosoxx|thunderstrike"] = { 2, 5, -44, 307 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 225 },
			["Crabzxtrapzx|spineshatter"] = { 4, 2, 11, 357 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 45 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 45 },
			["Málte|spineshatter"] = { 4, 2, 4, 356 },
			["Myrtilles|spineshatter"] = { 5, 1, 42, 528 },
			["Cræbxz|spineshatter"] = { 2, 2, -2, 323 },
			["Malté|spineshatter"] = { 2, 2, -30, 323 },
			["Nutcracky|spineshatter"] = { 3, 1, 42, 602 },
			["Dragenxz|spineshatter"] = { 2, 1, 0, 585 },
			["Greåzy|spineshatter"] = { 0, 3, -21, 542 },
			["Lomius|spineshatter"] = { 2, 1, 3, 677 },
			["Rohnipol|spineshatter"] = { 2, 1, 0, 585 },
			["Threecrits|spineshatter"] = { 2, 1, -1, 585 },
			["Zizzap|spineshatter"] = { 0, 3, -40, 543 },
			["Dwt|spineshatter"] = { 1, 1, 6, 405 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 132 },
			["Shadowteenx|spineshatter"] = { 1, 1, 0, 423 },
			["Stungødx|spineshatter"] = { 2, 0, 19, 405 },
			["Virixlol|spineshatter"] = { 2, 0, 22, 405 },
			["Papachi|spineshatter"] = { 0, 1, -12, 329 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 20, 10, -16, 133 },
			["Jääkuubik|spineshatter"] = { 15, 6, -8, 151 },
			["Crymez|thunderstrike"] = { 11, 9, 33, 306 },
			["Darcula|thunderstrike"] = { 11, 9, 33, 307 },
			["Clivv|spineshatter"] = { 6, 11, 8, 212 },
			["Daisyqt|spineshatter"] = { 6, 11, 8, 45 },
			["Dapqueue|spineshatter"] = { 6, 11, -66, 554 },
			["Dominus|spineshatter"] = { 6, 11, -62, 554 },
			["Elizondax|spineshatter"] = { 10, 6, -46, 393 },
			["Icehell|spineshatter"] = { 10, 6, -46, 393 },
			["Mblol|spineshatter"] = { 6, 9, -49, 139 },
			["Alpacinó|spineshatter"] = { 6, 8, -5, 45 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 223 },
			["Ilovejade|spineshatter"] = { 8, 5, 71, 366 },
			["Invinciblexx|spineshatter"] = { 8, 5, 71, 348 },
			["Dîm|spineshatter"] = { 8, 2, 120, 527 },
			["Thedarkway|spineshatter"] = { 8, 2, 61, 535 },
			["Guzimir|spineshatter"] = { 3, 5, -24, 139 },
			["Cbà|spineshatter"] = { 4, 3, -23, 585 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 225 },
			["Jxnte|spineshatter"] = { 4, 3, -44, 585 },
			["Nosoxx|thunderstrike"] = { 2, 5, -44, 307 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 225 },
			["Crabzxtrapzx|spineshatter"] = { 4, 2, 11, 357 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 45 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 45 },
			["Málte|spineshatter"] = { 4, 2, 4, 356 },
			["Myrtilles|spineshatter"] = { 5, 1, 42, 528 },
			["Cræbxz|spineshatter"] = { 2, 2, -2, 323 },
			["Malté|spineshatter"] = { 2, 2, -30, 323 },
			["Nutcracky|spineshatter"] = { 3, 1, 42, 602 },
			["Dragenxz|spineshatter"] = { 2, 1, 0, 585 },
			["Greåzy|spineshatter"] = { 0, 3, -21, 542 },
			["Lomius|spineshatter"] = { 2, 1, 3, 677 },
			["Rohnipol|spineshatter"] = { 2, 1, 0, 585 },
			["Threecrits|spineshatter"] = { 2, 1, -1, 585 },
			["Zizzap|spineshatter"] = { 0, 3, -40, 543 },
			["Dwt|spineshatter"] = { 1, 1, 6, 405 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 132 },
			["Shadowteenx|spineshatter"] = { 1, 1, 0, 423 },
			["Stungødx|spineshatter"] = { 2, 0, 19, 405 },
			["Virixlol|spineshatter"] = { 2, 0, 22, 405 },
			["Papachi|spineshatter"] = { 0, 1, -12, 329 },
		},
	},
}

