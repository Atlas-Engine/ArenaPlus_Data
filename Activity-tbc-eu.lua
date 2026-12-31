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
	built = 1798725565,
	builtText = "2026-12-31 08:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Oînk|spineshatter"] = { 0, 2, -42, 165 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Oînk|spineshatter"] = { 0, 2, -42, 165 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Daisycow|spineshatter"] = { 2, 4, -6, 705 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 705 },
			["Oînk|spineshatter"] = { 0, 2, -42, 165 },
			["Alpacinó|spineshatter"] = { 1, 0, 13, 705 },
			["Daisyqt|spineshatter"] = { 0, 1, -5, 705 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 20, 10, -16, 793 },
			["Jääkuubik|spineshatter"] = { 15, 6, -8, 811 },
			["Crymez|thunderstrike"] = { 11, 9, 33, 966 },
			["Darcula|thunderstrike"] = { 11, 9, 33, 967 },
			["Clivv|spineshatter"] = { 6, 11, 8, 872 },
			["Daisyqt|spineshatter"] = { 6, 11, 8, 705 },
			["Dapqueue|spineshatter"] = { 6, 11, -66, 1214 },
			["Dominus|spineshatter"] = { 6, 11, -62, 1214 },
			["Elizondax|spineshatter"] = { 10, 6, -46, 1053 },
			["Icehell|spineshatter"] = { 10, 6, -46, 1053 },
			["Mblol|spineshatter"] = { 6, 9, -49, 799 },
			["Alpacinó|spineshatter"] = { 6, 8, -5, 705 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 883 },
			["Ilovejade|spineshatter"] = { 8, 5, 71, 1026 },
			["Invinciblexx|spineshatter"] = { 8, 5, 71, 1008 },
			["Dîm|spineshatter"] = { 8, 2, 120, 1187 },
			["Thedarkway|spineshatter"] = { 8, 2, 61, 1195 },
			["Guzimir|spineshatter"] = { 3, 5, -24, 799 },
			["Cbà|spineshatter"] = { 4, 3, -23, 1245 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 885 },
			["Jxnte|spineshatter"] = { 4, 3, -44, 1245 },
			["Nosoxx|thunderstrike"] = { 2, 5, -44, 967 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 885 },
			["Crabzxtrapzx|spineshatter"] = { 4, 2, 11, 1017 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 705 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 705 },
			["Málte|spineshatter"] = { 4, 2, 4, 1016 },
			["Myrtilles|spineshatter"] = { 5, 1, 42, 1188 },
			["Cræbxz|spineshatter"] = { 2, 2, -2, 983 },
			["Malté|spineshatter"] = { 2, 2, -30, 983 },
			["Nutcracky|spineshatter"] = { 3, 1, 42, 1262 },
			["Dragenxz|spineshatter"] = { 2, 1, 0, 1245 },
			["Greåzy|spineshatter"] = { 0, 3, -21, 1202 },
			["Lomius|spineshatter"] = { 2, 1, 3, 1337 },
			["Rohnipol|spineshatter"] = { 2, 1, 0, 1245 },
			["Threecrits|spineshatter"] = { 2, 1, -1, 1245 },
			["Zizzap|spineshatter"] = { 0, 3, -40, 1203 },
			["Dwt|spineshatter"] = { 1, 1, 6, 1065 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 792 },
			["Oînk|spineshatter"] = { 0, 2, -42, 165 },
			["Shadowteenx|spineshatter"] = { 1, 1, 0, 1083 },
			["Stungødx|spineshatter"] = { 2, 0, 19, 1065 },
			["Virixlol|spineshatter"] = { 2, 0, 22, 1065 },
			["Papachi|spineshatter"] = { 0, 1, -12, 989 },
		},
	},
}

