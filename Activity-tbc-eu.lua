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
	built = 1798729156,
	builtText = "2026-12-31 09:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Oînk|spineshatter"] = { 0, 2, -42, 225 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Oînk|spineshatter"] = { 0, 2, -42, 225 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 20, 10, -16, 853 },
			["Jääkuubik|spineshatter"] = { 15, 6, -8, 871 },
			["Crymez|thunderstrike"] = { 11, 9, 33, 1026 },
			["Darcula|thunderstrike"] = { 11, 9, 33, 1027 },
			["Clivv|spineshatter"] = { 6, 11, 8, 932 },
			["Daisyqt|spineshatter"] = { 6, 11, 8, 765 },
			["Dapqueue|spineshatter"] = { 6, 11, -66, 1274 },
			["Dominus|spineshatter"] = { 6, 11, -62, 1274 },
			["Elizondax|spineshatter"] = { 10, 6, -46, 1113 },
			["Icehell|spineshatter"] = { 10, 6, -46, 1113 },
			["Mblol|spineshatter"] = { 6, 9, -49, 859 },
			["Alpacinó|spineshatter"] = { 6, 8, -5, 765 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 943 },
			["Ilovejade|spineshatter"] = { 8, 5, 71, 1086 },
			["Invinciblexx|spineshatter"] = { 8, 5, 71, 1067 },
			["Dîm|spineshatter"] = { 8, 2, 120, 1247 },
			["Thedarkway|spineshatter"] = { 8, 2, 61, 1254 },
			["Guzimir|spineshatter"] = { 3, 5, -24, 859 },
			["Cbà|spineshatter"] = { 4, 3, -23, 1305 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 945 },
			["Jxnte|spineshatter"] = { 4, 3, -44, 1305 },
			["Nosoxx|thunderstrike"] = { 2, 5, -44, 1027 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 945 },
			["Crabzxtrapzx|spineshatter"] = { 4, 2, 11, 1077 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 765 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 765 },
			["Málte|spineshatter"] = { 4, 2, 4, 1076 },
			["Myrtilles|spineshatter"] = { 5, 1, 42, 1248 },
			["Cræbxz|spineshatter"] = { 2, 2, -2, 1042 },
			["Malté|spineshatter"] = { 2, 2, -30, 1042 },
			["Nutcracky|spineshatter"] = { 3, 1, 42, 1321 },
			["Dragenxz|spineshatter"] = { 2, 1, 0, 1305 },
			["Greåzy|spineshatter"] = { 0, 3, -21, 1262 },
			["Lomius|spineshatter"] = { 2, 1, 3, 1397 },
			["Rohnipol|spineshatter"] = { 2, 1, 0, 1305 },
			["Threecrits|spineshatter"] = { 2, 1, -1, 1305 },
			["Zizzap|spineshatter"] = { 0, 3, -40, 1263 },
			["Dwt|spineshatter"] = { 1, 1, 6, 1125 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 852 },
			["Oînk|spineshatter"] = { 0, 2, -42, 225 },
			["Shadowteenx|spineshatter"] = { 1, 1, 0, 1143 },
			["Stungødx|spineshatter"] = { 2, 0, 19, 1125 },
			["Virixlol|spineshatter"] = { 2, 0, 22, 1125 },
			["Papachi|spineshatter"] = { 0, 1, -12, 1049 },
		},
	},
}

