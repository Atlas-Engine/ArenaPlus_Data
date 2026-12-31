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
	built = 1798711156,
	builtText = "2026-12-31 04:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 20, 10, -16, 553 },
			["Jääkuubik|spineshatter"] = { 15, 6, -8, 571 },
			["Clivv|spineshatter"] = { 6, 11, 8, 632 },
			["Daisyqt|spineshatter"] = { 6, 11, 8, 465 },
			["Mblol|spineshatter"] = { 6, 9, -49, 559 },
			["Alpacinó|spineshatter"] = { 6, 8, -5, 465 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 643 },
			["Guzimir|spineshatter"] = { 3, 5, -24, 559 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 645 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 645 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 465 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 465 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 552 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 20, 10, -16, 553 },
			["Jääkuubik|spineshatter"] = { 15, 6, -8, 571 },
			["Crymez|thunderstrike"] = { 11, 9, 33, 726 },
			["Darcula|thunderstrike"] = { 11, 9, 33, 727 },
			["Clivv|spineshatter"] = { 6, 11, 8, 632 },
			["Daisyqt|spineshatter"] = { 6, 11, 8, 465 },
			["Dapqueue|spineshatter"] = { 6, 11, -66, 974 },
			["Dominus|spineshatter"] = { 6, 11, -62, 974 },
			["Elizondax|spineshatter"] = { 10, 6, -46, 813 },
			["Icehell|spineshatter"] = { 10, 6, -46, 813 },
			["Mblol|spineshatter"] = { 6, 9, -49, 559 },
			["Alpacinó|spineshatter"] = { 6, 8, -5, 465 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 643 },
			["Ilovejade|spineshatter"] = { 8, 5, 71, 786 },
			["Invinciblexx|spineshatter"] = { 8, 5, 71, 767 },
			["Dîm|spineshatter"] = { 8, 2, 120, 947 },
			["Thedarkway|spineshatter"] = { 8, 2, 61, 954 },
			["Guzimir|spineshatter"] = { 3, 5, -24, 559 },
			["Cbà|spineshatter"] = { 4, 3, -23, 1005 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 645 },
			["Jxnte|spineshatter"] = { 4, 3, -44, 1005 },
			["Nosoxx|thunderstrike"] = { 2, 5, -44, 727 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 645 },
			["Crabzxtrapzx|spineshatter"] = { 4, 2, 11, 777 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 465 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 465 },
			["Málte|spineshatter"] = { 4, 2, 4, 776 },
			["Myrtilles|spineshatter"] = { 5, 1, 42, 948 },
			["Cræbxz|spineshatter"] = { 2, 2, -2, 742 },
			["Malté|spineshatter"] = { 2, 2, -30, 742 },
			["Nutcracky|spineshatter"] = { 3, 1, 42, 1021 },
			["Dragenxz|spineshatter"] = { 2, 1, 0, 1005 },
			["Greåzy|spineshatter"] = { 0, 3, -21, 962 },
			["Lomius|spineshatter"] = { 2, 1, 3, 1097 },
			["Rohnipol|spineshatter"] = { 2, 1, 0, 1005 },
			["Threecrits|spineshatter"] = { 2, 1, -1, 1005 },
			["Zizzap|spineshatter"] = { 0, 3, -40, 963 },
			["Dwt|spineshatter"] = { 1, 1, 6, 825 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 552 },
			["Shadowteenx|spineshatter"] = { 1, 1, 0, 843 },
			["Stungødx|spineshatter"] = { 2, 0, 19, 825 },
			["Virixlol|spineshatter"] = { 2, 0, 22, 825 },
			["Papachi|spineshatter"] = { 0, 1, -12, 749 },
		},
	},
}

