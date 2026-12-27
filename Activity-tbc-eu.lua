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
	built = 1798394364,
	builtText = "2026-12-27 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Nosoxx|thunderstrike"] = { 5, 2, 9, 44 },
			["Tchiin|thunderstrike"] = { 5, 2, 6, 44 },
			["Fbiopenop|spineshatter"] = { 2, 0, 16, 44 },
			["Mblol|spineshatter"] = { 2, 0, 6, 44 },
			["Clivv|spineshatter"] = { 1, 0, 6, 44 },
			["Daisyqt|spineshatter"] = { 1, 0, 6, 44 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Nosoxx|thunderstrike"] = { 5, 2, 9, 44 },
			["Tchiin|thunderstrike"] = { 5, 2, 6, 44 },
			["Fbiopenop|spineshatter"] = { 2, 0, 16, 44 },
			["Mblol|spineshatter"] = { 2, 0, 6, 44 },
			["Clivv|spineshatter"] = { 1, 0, 6, 44 },
			["Daisyqt|spineshatter"] = { 1, 0, 6, 44 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Nosoxx|thunderstrike"] = { 5, 2, 9, 44 },
			["Tchiin|thunderstrike"] = { 5, 2, 6, 44 },
			["Fbiopenop|spineshatter"] = { 2, 0, 16, 44 },
			["Mblol|spineshatter"] = { 2, 0, 6, 44 },
			["Clivv|spineshatter"] = { 1, 0, 6, 44 },
			["Daisyqt|spineshatter"] = { 1, 0, 6, 44 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Nosoxx|thunderstrike"] = { 5, 2, 9, 44 },
			["Tchiin|thunderstrike"] = { 5, 2, 6, 44 },
			["Fbiopenop|spineshatter"] = { 2, 0, 16, 44 },
			["Mblol|spineshatter"] = { 2, 0, 6, 44 },
			["Clivv|spineshatter"] = { 1, 0, 6, 44 },
			["Daisyqt|spineshatter"] = { 1, 0, 6, 44 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 27, 24, 54, 1067 },
			["Grimroll|thunderstrike"] = { 27, 24, 69, 1070 },
			["Clivv|spineshatter"] = { 25, 11, 83, 44 },
			["Daisyqt|spineshatter"] = { 25, 11, 83, 44 },
			["Nosoxx|thunderstrike"] = { 13, 10, -27, 44 },
			["Tchiin|thunderstrike"] = { 13, 10, -53, 44 },
			["Bernadotte|thunderstrike"] = { 6, 8, -12, 1296 },
			["Monstertilin|thunderstrike"] = { 6, 8, -12, 1296 },
			["Kiirbylølz|thunderstrike"] = { 6, 6, 9, 1315 },
			["Skillexe|thunderstrike"] = { 6, 6, -2, 1315 },
			["Ggnextdisc|spineshatter"] = { 5, 6, -33, 1293 },
			["Milevabog|spineshatter"] = { 5, 6, -12, 1294 },
			["Elumge|spineshatter"] = { 6, 4, -8, 1113 },
			["Intent|spineshatter"] = { 6, 4, 1, 1113 },
			["Xiaohong|spineshatter"] = { 4, 6, -7, 1298 },
			["Alisanne|spineshatter"] = { 8, 1, 35, 1285 },
			["Ggs|spineshatter"] = { 5, 4, -11, 1304 },
			["Hanmeimei|spineshatter"] = { 6, 3, 4, 1351 },
			["Izabelyrg|spineshatter"] = { 3, 6, -32, 1124 },
			["Sheezlong|spineshatter"] = { 8, 1, 35, 1284 },
			["Trongodx|spineshatter"] = { 6, 3, 9, 1351 },
			["Crowxx|spineshatter"] = { 0, 5, -90, 1124 },
			["Darkmid|spineshatter"] = { 0, 3, -46, 1234 },
			["Elizondax|spineshatter"] = { 3, 0, 3, 1383 },
			["Icehell|spineshatter"] = { 3, 0, 3, 1383 },
			["Mblol|spineshatter"] = { 3, 0, 12, 44 },
			["Bloodgar|thunderstrike"] = { 1, 1, -4, 1304 },
			["Brubru|spineshatter"] = { 1, 1, 0, 1304 },
			["Doko|spineshatter"] = { 2, 0, 21, 1330 },
			["Fbiopenop|spineshatter"] = { 2, 0, 16, 44 },
			["Lolish|spineshatter"] = { 1, 1, 10, 1304 },
			["Walida|spineshatter"] = { 2, 0, 21, 1330 },
		},
	},
}

