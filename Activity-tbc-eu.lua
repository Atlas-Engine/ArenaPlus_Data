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
	built = 1798732757,
	builtText = "2026-12-31 10:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Guzimir|spineshatter"] = { 12, 4, 62, 8 },
			["Mblol|spineshatter"] = { 12, 4, 64, 8 },
			["Luxani|spineshatter"] = { 5, 7, -29, 22 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Guzimir|spineshatter"] = { 12, 4, 62, 8 },
			["Mblol|spineshatter"] = { 12, 4, 64, 8 },
			["Luxani|spineshatter"] = { 5, 7, -29, 22 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Guzimir|spineshatter"] = { 12, 4, 62, 8 },
			["Mblol|spineshatter"] = { 12, 4, 64, 8 },
			["Luxani|spineshatter"] = { 5, 7, -29, 22 },
			["Oînk|spineshatter"] = { 0, 2, -42, 285 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Guzimir|spineshatter"] = { 12, 4, 62, 8 },
			["Mblol|spineshatter"] = { 12, 4, 64, 8 },
			["Luxani|spineshatter"] = { 5, 7, -29, 22 },
			["Oînk|spineshatter"] = { 0, 2, -42, 285 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 18, 13, 15, 8 },
			["Fbiopenop|spineshatter"] = { 20, 10, -16, 913 },
			["Guzimir|spineshatter"] = { 15, 9, 38, 8 },
			["Jääkuubik|spineshatter"] = { 15, 6, -8, 931 },
			["Crymez|thunderstrike"] = { 11, 9, 33, 1086 },
			["Darcula|thunderstrike"] = { 11, 9, 33, 1087 },
			["Clivv|spineshatter"] = { 6, 11, 8, 992 },
			["Daisyqt|spineshatter"] = { 6, 11, 8, 825 },
			["Dapqueue|spineshatter"] = { 6, 11, -66, 1334 },
			["Dominus|spineshatter"] = { 6, 11, -62, 1334 },
			["Elizondax|spineshatter"] = { 10, 6, -46, 1173 },
			["Icehell|spineshatter"] = { 10, 6, -46, 1173 },
			["Alpacinó|spineshatter"] = { 6, 8, -5, 825 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 1003 },
			["Ilovejade|spineshatter"] = { 8, 5, 71, 1146 },
			["Invinciblexx|spineshatter"] = { 8, 5, 71, 1127 },
			["Luxani|spineshatter"] = { 5, 7, -29, 22 },
			["Dîm|spineshatter"] = { 8, 2, 120, 1307 },
			["Thedarkway|spineshatter"] = { 8, 2, 61, 1314 },
			["Cbà|spineshatter"] = { 4, 3, -23, 1365 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 1005 },
			["Jxnte|spineshatter"] = { 4, 3, -44, 1365 },
			["Nosoxx|thunderstrike"] = { 2, 5, -44, 1087 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 1005 },
			["Crabzxtrapzx|spineshatter"] = { 4, 2, 11, 1137 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 825 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 825 },
			["Málte|spineshatter"] = { 4, 2, 4, 1136 },
			["Myrtilles|spineshatter"] = { 5, 1, 42, 1308 },
			["Cræbxz|spineshatter"] = { 2, 2, -2, 1102 },
			["Malté|spineshatter"] = { 2, 2, -30, 1102 },
			["Nutcracky|spineshatter"] = { 3, 1, 42, 1381 },
			["Dragenxz|spineshatter"] = { 2, 1, 0, 1365 },
			["Greåzy|spineshatter"] = { 0, 3, -21, 1322 },
			["Rohnipol|spineshatter"] = { 2, 1, 0, 1365 },
			["Threecrits|spineshatter"] = { 2, 1, -1, 1365 },
			["Zizzap|spineshatter"] = { 0, 3, -40, 1323 },
			["Dwt|spineshatter"] = { 1, 1, 6, 1185 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 912 },
			["Oînk|spineshatter"] = { 0, 2, -42, 285 },
			["Shadowteenx|spineshatter"] = { 1, 1, 0, 1203 },
			["Stungødx|spineshatter"] = { 2, 0, 19, 1185 },
			["Virixlol|spineshatter"] = { 2, 0, 22, 1185 },
			["Papachi|spineshatter"] = { 0, 1, -12, 1109 },
		},
	},
}

