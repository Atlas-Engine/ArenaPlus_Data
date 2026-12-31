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
	built = 1798682358,
	builtText = "2026-12-30 08:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 20, 10, -16, 73 },
			["Jääkuubik|spineshatter"] = { 15, 6, -8, 91 },
			["Clivv|spineshatter"] = { 6, 11, 8, 152 },
			["Daisyqt|spineshatter"] = { 6, 10, 13, 153 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 163 },
			["Alpacinó|spineshatter"] = { 5, 8, -18, 165 },
			["Guzimir|spineshatter"] = { 3, 5, -24, 79 },
			["Mblol|spineshatter"] = { 3, 5, -22, 79 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 165 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 165 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 72 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 20, 10, -16, 73 },
			["Jääkuubik|spineshatter"] = { 15, 6, -8, 91 },
			["Crymez|thunderstrike"] = { 11, 9, 33, 246 },
			["Darcula|thunderstrike"] = { 11, 9, 33, 247 },
			["Clivv|spineshatter"] = { 6, 11, 8, 152 },
			["Daisyqt|spineshatter"] = { 6, 10, 13, 153 },
			["Mblol|spineshatter"] = { 6, 9, -49, 79 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 163 },
			["Alpacinó|spineshatter"] = { 5, 8, -18, 165 },
			["Elizondax|spineshatter"] = { 6, 2, -21, 333 },
			["Guzimir|spineshatter"] = { 3, 5, -24, 79 },
			["Icehell|spineshatter"] = { 6, 2, -21, 333 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 165 },
			["Ilovejade|spineshatter"] = { 3, 4, 20, 306 },
			["Invinciblexx|spineshatter"] = { 3, 4, 20, 287 },
			["Nosoxx|thunderstrike"] = { 2, 5, -44, 247 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 165 },
			["Crabzxtrapzx|spineshatter"] = { 4, 2, 11, 297 },
			["Málte|spineshatter"] = { 4, 2, 4, 296 },
			["Cræbxz|spineshatter"] = { 2, 2, -2, 262 },
			["Malté|spineshatter"] = { 2, 2, -30, 262 },
			["Dwt|spineshatter"] = { 1, 1, 6, 345 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 72 },
			["Stungødx|spineshatter"] = { 2, 0, 19, 345 },
			["Virixlol|spineshatter"] = { 2, 0, 22, 345 },
			["Papachi|spineshatter"] = { 0, 1, -12, 269 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 20, 10, -16, 73 },
			["Jääkuubik|spineshatter"] = { 15, 6, -8, 91 },
			["Crymez|thunderstrike"] = { 11, 9, 33, 246 },
			["Darcula|thunderstrike"] = { 11, 9, 33, 247 },
			["Clivv|spineshatter"] = { 6, 11, 8, 152 },
			["Dapqueue|spineshatter"] = { 6, 11, -66, 494 },
			["Dominus|spineshatter"] = { 6, 11, -62, 494 },
			["Daisyqt|spineshatter"] = { 6, 10, 13, 153 },
			["Elizondax|spineshatter"] = { 10, 6, -46, 333 },
			["Icehell|spineshatter"] = { 10, 6, -46, 333 },
			["Mblol|spineshatter"] = { 6, 9, -49, 79 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 163 },
			["Alpacinó|spineshatter"] = { 5, 8, -18, 165 },
			["Ilovejade|spineshatter"] = { 8, 5, 71, 306 },
			["Invinciblexx|spineshatter"] = { 8, 5, 71, 287 },
			["Dîm|spineshatter"] = { 8, 2, 120, 467 },
			["Thedarkway|spineshatter"] = { 8, 2, 61, 474 },
			["Guzimir|spineshatter"] = { 3, 5, -24, 79 },
			["Cbà|spineshatter"] = { 4, 3, -23, 525 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 165 },
			["Jxnte|spineshatter"] = { 4, 3, -44, 525 },
			["Nosoxx|thunderstrike"] = { 2, 5, -44, 247 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 165 },
			["Crabzxtrapzx|spineshatter"] = { 4, 2, 11, 297 },
			["Málte|spineshatter"] = { 4, 2, 4, 296 },
			["Myrtilles|spineshatter"] = { 5, 1, 42, 468 },
			["Cræbxz|spineshatter"] = { 2, 2, -2, 262 },
			["Malté|spineshatter"] = { 2, 2, -30, 262 },
			["Nutcracky|spineshatter"] = { 3, 1, 42, 541 },
			["Dragenxz|spineshatter"] = { 2, 1, 0, 525 },
			["Greåzy|spineshatter"] = { 0, 3, -21, 482 },
			["Lomius|spineshatter"] = { 2, 1, 3, 617 },
			["Rohnipol|spineshatter"] = { 2, 1, 0, 525 },
			["Threecrits|spineshatter"] = { 2, 1, -1, 525 },
			["Zizzap|spineshatter"] = { 0, 3, -40, 483 },
			["Dwt|spineshatter"] = { 1, 1, 6, 345 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 72 },
			["Shadowteenx|spineshatter"] = { 1, 1, 0, 363 },
			["Stungødx|spineshatter"] = { 2, 0, 19, 345 },
			["Virixlol|spineshatter"] = { 2, 0, 22, 345 },
			["Papachi|spineshatter"] = { 0, 1, -12, 269 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 29, 17, -34, 73 },
			["Jääkuubik|spineshatter"] = { 24, 13, -26, 91 },
			["Mblol|spineshatter"] = { 18, 19, -43, 79 },
			["Guzimir|spineshatter"] = { 11, 14, -25, 79 },
			["Crymez|thunderstrike"] = { 11, 9, 33, 246 },
			["Darcula|thunderstrike"] = { 11, 9, 33, 247 },
			["Clivv|spineshatter"] = { 6, 11, 8, 152 },
			["Dapqueue|spineshatter"] = { 6, 11, -66, 494 },
			["Dominus|spineshatter"] = { 6, 11, -62, 494 },
			["Daisyqt|spineshatter"] = { 6, 10, 13, 153 },
			["Elizondax|spineshatter"] = { 10, 6, -46, 333 },
			["Icehell|spineshatter"] = { 10, 6, -46, 333 },
			["Fenxyo|spineshatter"] = { 6, 8, -20, 163 },
			["Alpacinó|spineshatter"] = { 5, 8, -18, 165 },
			["Ilovejade|spineshatter"] = { 8, 5, 71, 306 },
			["Invinciblexx|spineshatter"] = { 8, 5, 71, 287 },
			["Dîm|spineshatter"] = { 8, 2, 120, 467 },
			["Thedarkway|spineshatter"] = { 8, 2, 61, 474 },
			["Cbà|spineshatter"] = { 4, 3, -23, 525 },
			["Crabzx|spineshatter"] = { 6, 1, 48, 165 },
			["Jxnte|spineshatter"] = { 4, 3, -44, 525 },
			["Nosoxx|thunderstrike"] = { 2, 5, -44, 247 },
			["Tbchypè|spineshatter"] = { 6, 1, 39, 165 },
			["Crabzxtrapzx|spineshatter"] = { 4, 2, 11, 297 },
			["Málte|spineshatter"] = { 4, 2, 4, 296 },
			["Myrtilles|spineshatter"] = { 5, 1, 42, 468 },
			["Cræbxz|spineshatter"] = { 2, 2, -2, 262 },
			["Hxtr|spineshatter"] = { 1, 3, -34, 1425 },
			["Malté|spineshatter"] = { 2, 2, -30, 262 },
			["Nutcracky|spineshatter"] = { 3, 1, 42, 541 },
			["Wraîth|spineshatter"] = { 1, 3, -28, 1425 },
			["Dragenxz|spineshatter"] = { 2, 1, 0, 525 },
			["Greåzy|spineshatter"] = { 0, 3, -21, 482 },
			["Lomius|spineshatter"] = { 2, 1, 3, 617 },
			["Rohnipol|spineshatter"] = { 2, 1, 0, 525 },
			["Threecrits|spineshatter"] = { 2, 1, -1, 525 },
			["Zizzap|spineshatter"] = { 0, 3, -40, 483 },
			["Dwt|spineshatter"] = { 1, 1, 6, 345 },
			["Jäädotx|spineshatter"] = { 2, 0, 27, 72 },
			["Shadowteenx|spineshatter"] = { 1, 1, 0, 363 },
			["Stungødx|spineshatter"] = { 2, 0, 19, 345 },
			["Virixlol|spineshatter"] = { 2, 0, 22, 345 },
			["Papachi|spineshatter"] = { 0, 1, -12, 269 },
		},
		[3] = {
			["Brucilla|spineshatter"] = { 0, 1, -15, 1425 },
		},
	},
}

