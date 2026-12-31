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
	built = 1798703962,
	builtText = "2026-12-31 02:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Daisycow|spineshatter"] = { 2, 4, -6, 345 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 345 },
			["Alpacinó|spineshatter"] = { 1, 0, 13, 345 },
			["Daisyqt|spineshatter"] = { 0, 1, -5, 345 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 20, 10, -16, 433 },
			["Jääkuubik|spineshatter"] = { 15, 6, -8, 451 },
			["Crymez|thunderstrike"] = { 11, 9, 33, 606 },
			["Darcula|thunderstrike"] = { 11, 9, 33, 607 },
			["Clivv|spineshatter"] = { 6, 11, 8, 512 },
			["Daisyqt|spineshatter"] = { 6, 11, 8, 345 },
			["Mblol|spineshatter"] = { 6, 9, -49, 439 },
			["Alpacinó|spineshatter"] = { 6, 8, -5, 345 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 523 },
			["Elizondax|spineshatter"] = { 6, 2, -21, 693 },
			["Guzimir|spineshatter"] = { 3, 5, -24, 439 },
			["Icehell|spineshatter"] = { 6, 2, -21, 693 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 525 },
			["Ilovejade|spineshatter"] = { 3, 4, 20, 666 },
			["Invinciblexx|spineshatter"] = { 3, 4, 20, 648 },
			["Nosoxx|thunderstrike"] = { 2, 5, -44, 607 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 525 },
			["Crabzxtrapzx|spineshatter"] = { 4, 2, 11, 657 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 345 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 345 },
			["Málte|spineshatter"] = { 4, 2, 4, 656 },
			["Cræbxz|spineshatter"] = { 2, 2, -2, 623 },
			["Malté|spineshatter"] = { 2, 2, -30, 622 },
			["Dwt|spineshatter"] = { 1, 1, 6, 705 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 432 },
			["Stungødx|spineshatter"] = { 2, 0, 19, 705 },
			["Virixlol|spineshatter"] = { 2, 0, 22, 705 },
			["Papachi|spineshatter"] = { 0, 1, -12, 629 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 20, 10, -16, 433 },
			["Jääkuubik|spineshatter"] = { 15, 6, -8, 451 },
			["Crymez|thunderstrike"] = { 11, 9, 33, 606 },
			["Darcula|thunderstrike"] = { 11, 9, 33, 607 },
			["Clivv|spineshatter"] = { 6, 11, 8, 512 },
			["Daisyqt|spineshatter"] = { 6, 11, 8, 345 },
			["Dapqueue|spineshatter"] = { 6, 11, -66, 854 },
			["Dominus|spineshatter"] = { 6, 11, -62, 854 },
			["Elizondax|spineshatter"] = { 10, 6, -46, 693 },
			["Icehell|spineshatter"] = { 10, 6, -46, 693 },
			["Mblol|spineshatter"] = { 6, 9, -49, 439 },
			["Alpacinó|spineshatter"] = { 6, 8, -5, 345 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 523 },
			["Ilovejade|spineshatter"] = { 8, 5, 71, 666 },
			["Invinciblexx|spineshatter"] = { 8, 5, 71, 648 },
			["Dîm|spineshatter"] = { 8, 2, 120, 827 },
			["Thedarkway|spineshatter"] = { 8, 2, 61, 835 },
			["Guzimir|spineshatter"] = { 3, 5, -24, 439 },
			["Cbà|spineshatter"] = { 4, 3, -23, 885 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 525 },
			["Jxnte|spineshatter"] = { 4, 3, -44, 885 },
			["Nosoxx|thunderstrike"] = { 2, 5, -44, 607 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 525 },
			["Crabzxtrapzx|spineshatter"] = { 4, 2, 11, 657 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 345 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 345 },
			["Málte|spineshatter"] = { 4, 2, 4, 656 },
			["Myrtilles|spineshatter"] = { 5, 1, 42, 828 },
			["Cræbxz|spineshatter"] = { 2, 2, -2, 623 },
			["Malté|spineshatter"] = { 2, 2, -30, 622 },
			["Nutcracky|spineshatter"] = { 3, 1, 42, 902 },
			["Dragenxz|spineshatter"] = { 2, 1, 0, 885 },
			["Greåzy|spineshatter"] = { 0, 3, -21, 842 },
			["Lomius|spineshatter"] = { 2, 1, 3, 977 },
			["Rohnipol|spineshatter"] = { 2, 1, 0, 885 },
			["Threecrits|spineshatter"] = { 2, 1, -1, 885 },
			["Zizzap|spineshatter"] = { 0, 3, -40, 843 },
			["Dwt|spineshatter"] = { 1, 1, 6, 705 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 432 },
			["Shadowteenx|spineshatter"] = { 1, 1, 0, 723 },
			["Stungødx|spineshatter"] = { 2, 0, 19, 705 },
			["Virixlol|spineshatter"] = { 2, 0, 22, 705 },
			["Papachi|spineshatter"] = { 0, 1, -12, 629 },
		},
	},
}

