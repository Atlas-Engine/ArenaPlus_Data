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
	built = 1798714757,
	builtText = "2026-12-31 05:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 20, 10, -16, 613 },
			["Jääkuubik|spineshatter"] = { 15, 6, -8, 631 },
			["Clivv|spineshatter"] = { 6, 11, 8, 692 },
			["Daisyqt|spineshatter"] = { 6, 11, 8, 525 },
			["Alpacinó|spineshatter"] = { 6, 8, -5, 525 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 703 },
			["Guzimir|spineshatter"] = { 3, 5, -24, 619 },
			["Mblol|spineshatter"] = { 3, 5, -22, 619 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 705 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 705 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 525 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 525 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 612 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 20, 10, -16, 613 },
			["Jääkuubik|spineshatter"] = { 15, 6, -8, 631 },
			["Crymez|thunderstrike"] = { 11, 9, 33, 786 },
			["Darcula|thunderstrike"] = { 11, 9, 33, 787 },
			["Clivv|spineshatter"] = { 6, 11, 8, 692 },
			["Daisyqt|spineshatter"] = { 6, 11, 8, 525 },
			["Dapqueue|spineshatter"] = { 6, 11, -66, 1034 },
			["Dominus|spineshatter"] = { 6, 11, -62, 1034 },
			["Elizondax|spineshatter"] = { 10, 6, -46, 873 },
			["Icehell|spineshatter"] = { 10, 6, -46, 873 },
			["Mblol|spineshatter"] = { 6, 9, -49, 619 },
			["Alpacinó|spineshatter"] = { 6, 8, -5, 525 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 703 },
			["Ilovejade|spineshatter"] = { 8, 5, 71, 846 },
			["Invinciblexx|spineshatter"] = { 8, 5, 71, 827 },
			["Dîm|spineshatter"] = { 8, 2, 120, 1007 },
			["Thedarkway|spineshatter"] = { 8, 2, 61, 1014 },
			["Guzimir|spineshatter"] = { 3, 5, -24, 619 },
			["Cbà|spineshatter"] = { 4, 3, -23, 1065 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 705 },
			["Jxnte|spineshatter"] = { 4, 3, -44, 1065 },
			["Nosoxx|thunderstrike"] = { 2, 5, -44, 787 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 705 },
			["Crabzxtrapzx|spineshatter"] = { 4, 2, 11, 837 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 525 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 525 },
			["Málte|spineshatter"] = { 4, 2, 4, 836 },
			["Myrtilles|spineshatter"] = { 5, 1, 42, 1008 },
			["Cræbxz|spineshatter"] = { 2, 2, -2, 802 },
			["Malté|spineshatter"] = { 2, 2, -30, 802 },
			["Nutcracky|spineshatter"] = { 3, 1, 42, 1081 },
			["Dragenxz|spineshatter"] = { 2, 1, 0, 1065 },
			["Greåzy|spineshatter"] = { 0, 3, -21, 1022 },
			["Lomius|spineshatter"] = { 2, 1, 3, 1157 },
			["Rohnipol|spineshatter"] = { 2, 1, 0, 1065 },
			["Threecrits|spineshatter"] = { 2, 1, -1, 1065 },
			["Zizzap|spineshatter"] = { 0, 3, -40, 1023 },
			["Dwt|spineshatter"] = { 1, 1, 6, 885 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 612 },
			["Shadowteenx|spineshatter"] = { 1, 1, 0, 903 },
			["Stungødx|spineshatter"] = { 2, 0, 19, 885 },
			["Virixlol|spineshatter"] = { 2, 0, 22, 885 },
			["Papachi|spineshatter"] = { 0, 1, -12, 809 },
		},
	},
}

