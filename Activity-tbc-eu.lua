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
	built = 1798721955,
	builtText = "2026-12-31 07:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Oînk|spineshatter"] = { 0, 2, -42, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Oînk|spineshatter"] = { 0, 2, -42, 105 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Daisycow|spineshatter"] = { 2, 4, -6, 645 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 645 },
			["Oînk|spineshatter"] = { 0, 2, -42, 105 },
			["Alpacinó|spineshatter"] = { 1, 0, 13, 645 },
			["Daisyqt|spineshatter"] = { 0, 1, -5, 645 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 20, 10, -16, 733 },
			["Jääkuubik|spineshatter"] = { 15, 6, -8, 751 },
			["Crymez|thunderstrike"] = { 11, 9, 33, 906 },
			["Darcula|thunderstrike"] = { 11, 9, 33, 907 },
			["Clivv|spineshatter"] = { 6, 11, 8, 812 },
			["Daisyqt|spineshatter"] = { 6, 11, 8, 645 },
			["Dapqueue|spineshatter"] = { 6, 11, -66, 1154 },
			["Dominus|spineshatter"] = { 6, 11, -62, 1154 },
			["Elizondax|spineshatter"] = { 10, 6, -46, 993 },
			["Icehell|spineshatter"] = { 10, 6, -46, 993 },
			["Mblol|spineshatter"] = { 6, 9, -49, 739 },
			["Alpacinó|spineshatter"] = { 6, 8, -5, 645 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 823 },
			["Ilovejade|spineshatter"] = { 8, 5, 71, 966 },
			["Invinciblexx|spineshatter"] = { 8, 5, 71, 947 },
			["Dîm|spineshatter"] = { 8, 2, 120, 1127 },
			["Thedarkway|spineshatter"] = { 8, 2, 61, 1134 },
			["Guzimir|spineshatter"] = { 3, 5, -24, 739 },
			["Cbà|spineshatter"] = { 4, 3, -23, 1185 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 825 },
			["Jxnte|spineshatter"] = { 4, 3, -44, 1185 },
			["Nosoxx|thunderstrike"] = { 2, 5, -44, 907 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 825 },
			["Crabzxtrapzx|spineshatter"] = { 4, 2, 11, 957 },
			["Daisycow|spineshatter"] = { 2, 4, -6, 645 },
			["Lirmish|spineshatter"] = { 2, 4, 0, 645 },
			["Málte|spineshatter"] = { 4, 2, 4, 956 },
			["Myrtilles|spineshatter"] = { 5, 1, 42, 1127 },
			["Cræbxz|spineshatter"] = { 2, 2, -2, 922 },
			["Malté|spineshatter"] = { 2, 2, -30, 922 },
			["Nutcracky|spineshatter"] = { 3, 1, 42, 1201 },
			["Dragenxz|spineshatter"] = { 2, 1, 0, 1185 },
			["Greåzy|spineshatter"] = { 0, 3, -21, 1142 },
			["Lomius|spineshatter"] = { 2, 1, 3, 1277 },
			["Rohnipol|spineshatter"] = { 2, 1, 0, 1185 },
			["Threecrits|spineshatter"] = { 2, 1, -1, 1185 },
			["Zizzap|spineshatter"] = { 0, 3, -40, 1142 },
			["Dwt|spineshatter"] = { 1, 1, 6, 1005 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 732 },
			["Oînk|spineshatter"] = { 0, 2, -42, 105 },
			["Shadowteenx|spineshatter"] = { 1, 1, 0, 1023 },
			["Stungødx|spineshatter"] = { 2, 0, 19, 1005 },
			["Virixlol|spineshatter"] = { 2, 0, 22, 1005 },
			["Papachi|spineshatter"] = { 0, 1, -12, 929 },
		},
	},
}

