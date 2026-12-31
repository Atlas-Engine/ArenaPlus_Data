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
	built = 1798696757,
	builtText = "2026-12-31 12:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 9, 2, 35, 313 },
			["Jääkuubik|spineshatter"] = { 7, 2, 12, 331 },
			["Guzimir|spineshatter"] = { 3, 5, -24, 319 },
			["Mblol|spineshatter"] = { 3, 5, -22, 319 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 225 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 225 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 312 },
			["Alpacinó|spineshatter"] = { 1, 0, 13, 225 },
			["Daisyqt|spineshatter"] = { 0, 1, -5, 225 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 20, 10, -16, 313 },
			["Jääkuubik|spineshatter"] = { 15, 6, -8, 331 },
			["Crymez|thunderstrike"] = { 11, 9, 33, 486 },
			["Darcula|thunderstrike"] = { 11, 9, 33, 487 },
			["Clivv|spineshatter"] = { 6, 11, 8, 392 },
			["Daisyqt|spineshatter"] = { 6, 11, 8, 225 },
			["Mblol|spineshatter"] = { 6, 9, -49, 319 },
			["Alpacinó|spineshatter"] = { 6, 8, -5, 225 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 403 },
			["Elizondax|spineshatter"] = { 7, 5, -55, 573 },
			["Icehell|spineshatter"] = { 7, 5, -55, 573 },
			["Guzimir|spineshatter"] = { 3, 5, -24, 319 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 405 },
			["Dîm|spineshatter"] = { 5, 2, 70, 707 },
			["Ilovejade|spineshatter"] = { 3, 4, 20, 546 },
			["Invinciblexx|spineshatter"] = { 3, 4, 20, 527 },
			["Nosoxx|thunderstrike"] = { 2, 5, -44, 487 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 405 },
			["Thedarkway|spineshatter"] = { 5, 2, 35, 714 },
			["Crabzxtrapzx|spineshatter"] = { 4, 2, 11, 537 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 225 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 225 },
			["Málte|spineshatter"] = { 4, 2, 4, 536 },
			["Myrtilles|spineshatter"] = { 5, 1, 42, 708 },
			["Cræbxz|spineshatter"] = { 2, 2, -2, 502 },
			["Malté|spineshatter"] = { 2, 2, -30, 502 },
			["Dwt|spineshatter"] = { 1, 1, 6, 585 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 312 },
			["Shadowteenx|spineshatter"] = { 1, 1, 0, 603 },
			["Stungødx|spineshatter"] = { 2, 0, 19, 585 },
			["Virixlol|spineshatter"] = { 2, 0, 22, 585 },
			["Papachi|spineshatter"] = { 0, 1, -12, 509 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 20, 10, -16, 313 },
			["Jääkuubik|spineshatter"] = { 15, 6, -8, 331 },
			["Crymez|thunderstrike"] = { 11, 9, 33, 486 },
			["Darcula|thunderstrike"] = { 11, 9, 33, 487 },
			["Clivv|spineshatter"] = { 6, 11, 8, 392 },
			["Daisyqt|spineshatter"] = { 6, 11, 8, 225 },
			["Dapqueue|spineshatter"] = { 6, 11, -66, 734 },
			["Dominus|spineshatter"] = { 6, 11, -62, 734 },
			["Elizondax|spineshatter"] = { 10, 6, -46, 573 },
			["Icehell|spineshatter"] = { 10, 6, -46, 573 },
			["Mblol|spineshatter"] = { 6, 9, -49, 319 },
			["Alpacinó|spineshatter"] = { 6, 8, -5, 225 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 403 },
			["Ilovejade|spineshatter"] = { 8, 5, 71, 546 },
			["Invinciblexx|spineshatter"] = { 8, 5, 71, 527 },
			["Dîm|spineshatter"] = { 8, 2, 120, 707 },
			["Thedarkway|spineshatter"] = { 8, 2, 61, 714 },
			["Guzimir|spineshatter"] = { 3, 5, -24, 319 },
			["Cbà|spineshatter"] = { 4, 3, -23, 765 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 405 },
			["Jxnte|spineshatter"] = { 4, 3, -44, 765 },
			["Nosoxx|thunderstrike"] = { 2, 5, -44, 487 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 405 },
			["Crabzxtrapzx|spineshatter"] = { 4, 2, 11, 537 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 225 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 225 },
			["Málte|spineshatter"] = { 4, 2, 4, 536 },
			["Myrtilles|spineshatter"] = { 5, 1, 42, 708 },
			["Cræbxz|spineshatter"] = { 2, 2, -2, 502 },
			["Malté|spineshatter"] = { 2, 2, -30, 502 },
			["Nutcracky|spineshatter"] = { 3, 1, 42, 781 },
			["Dragenxz|spineshatter"] = { 2, 1, 0, 765 },
			["Greåzy|spineshatter"] = { 0, 3, -21, 722 },
			["Lomius|spineshatter"] = { 2, 1, 3, 857 },
			["Rohnipol|spineshatter"] = { 2, 1, 0, 765 },
			["Threecrits|spineshatter"] = { 2, 1, -1, 765 },
			["Zizzap|spineshatter"] = { 0, 3, -40, 723 },
			["Dwt|spineshatter"] = { 1, 1, 6, 585 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 312 },
			["Shadowteenx|spineshatter"] = { 1, 1, 0, 603 },
			["Stungødx|spineshatter"] = { 2, 0, 19, 585 },
			["Virixlol|spineshatter"] = { 2, 0, 22, 585 },
			["Papachi|spineshatter"] = { 0, 1, -12, 509 },
		},
	},
}

