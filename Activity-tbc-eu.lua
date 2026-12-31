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
	built = 1798718357,
	builtText = "2026-12-31 06:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Oînk|spineshatter"] = { 0, 2, -42, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Oînk|spineshatter"] = { 0, 2, -42, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Oînk|spineshatter"] = { 0, 2, -42, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 9, 2, 35, 673 },
			["Jääkuubik|spineshatter"] = { 7, 2, 12, 691 },
			["Guzimir|spineshatter"] = { 3, 5, -24, 679 },
			["Mblol|spineshatter"] = { 3, 5, -22, 679 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 585 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 585 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 672 },
			["Oînk|spineshatter"] = { 0, 2, -42, 45 },
			["Alpacinó|spineshatter"] = { 1, 0, 13, 585 },
			["Daisyqt|spineshatter"] = { 0, 1, -5, 585 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 20, 10, -16, 673 },
			["Jääkuubik|spineshatter"] = { 15, 6, -8, 691 },
			["Crymez|thunderstrike"] = { 11, 9, 33, 846 },
			["Darcula|thunderstrike"] = { 11, 9, 33, 847 },
			["Clivv|spineshatter"] = { 6, 11, 8, 752 },
			["Daisyqt|spineshatter"] = { 6, 11, 8, 585 },
			["Dapqueue|spineshatter"] = { 6, 11, -66, 1094 },
			["Dominus|spineshatter"] = { 6, 11, -62, 1094 },
			["Elizondax|spineshatter"] = { 10, 6, -46, 933 },
			["Icehell|spineshatter"] = { 10, 6, -46, 933 },
			["Mblol|spineshatter"] = { 6, 9, -49, 679 },
			["Alpacinó|spineshatter"] = { 6, 8, -5, 585 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 763 },
			["Ilovejade|spineshatter"] = { 8, 5, 71, 906 },
			["Invinciblexx|spineshatter"] = { 8, 5, 71, 887 },
			["Dîm|spineshatter"] = { 8, 2, 120, 1067 },
			["Thedarkway|spineshatter"] = { 8, 2, 61, 1074 },
			["Guzimir|spineshatter"] = { 3, 5, -24, 679 },
			["Cbà|spineshatter"] = { 4, 3, -23, 1125 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 765 },
			["Jxnte|spineshatter"] = { 4, 3, -44, 1125 },
			["Nosoxx|thunderstrike"] = { 2, 5, -44, 847 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 765 },
			["Crabzxtrapzx|spineshatter"] = { 4, 2, 11, 897 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 585 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 585 },
			["Málte|spineshatter"] = { 4, 2, 4, 896 },
			["Myrtilles|spineshatter"] = { 5, 1, 42, 1068 },
			["Cræbxz|spineshatter"] = { 2, 2, -2, 862 },
			["Malté|spineshatter"] = { 2, 2, -30, 862 },
			["Nutcracky|spineshatter"] = { 3, 1, 42, 1141 },
			["Dragenxz|spineshatter"] = { 2, 1, 0, 1125 },
			["Greåzy|spineshatter"] = { 0, 3, -21, 1082 },
			["Lomius|spineshatter"] = { 2, 1, 3, 1217 },
			["Rohnipol|spineshatter"] = { 2, 1, 0, 1125 },
			["Threecrits|spineshatter"] = { 2, 1, -1, 1125 },
			["Zizzap|spineshatter"] = { 0, 3, -40, 1083 },
			["Dwt|spineshatter"] = { 1, 1, 6, 945 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 672 },
			["Oînk|spineshatter"] = { 0, 2, -42, 45 },
			["Shadowteenx|spineshatter"] = { 1, 1, 0, 963 },
			["Stungødx|spineshatter"] = { 2, 0, 19, 945 },
			["Virixlol|spineshatter"] = { 2, 0, 22, 945 },
			["Papachi|spineshatter"] = { 0, 1, -12, 869 },
		},
	},
}

