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
	built = 1798397956,
	builtText = "2026-12-27 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Icehell|spineshatter"] = { 9, 0, 31, 23 },
			["Kiirbylølz|thunderstrike"] = { 5, 4, 29, 15 },
			["Skillexe|thunderstrike"] = { 5, 4, 23, 41 },
			["Fbiopenop|spineshatter"] = { 6, 2, 73, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 8, 2, 89, 46 },
			["Icehell|spineshatter"] = { 9, 0, 31, 23 },
			["Kiirbylølz|thunderstrike"] = { 5, 4, 29, 15 },
			["Skillexe|thunderstrike"] = { 5, 4, 23, 41 },
			["Nosoxx|thunderstrike"] = { 5, 2, 9, 104 },
			["Tchiin|thunderstrike"] = { 5, 2, 6, 104 },
			["Mblol|spineshatter"] = { 2, 0, 6, 104 },
			["Clivv|spineshatter"] = { 1, 0, 6, 104 },
			["Daisyqt|spineshatter"] = { 1, 0, 6, 104 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 8, 2, 89, 46 },
			["Icehell|spineshatter"] = { 9, 0, 31, 23 },
			["Kiirbylølz|thunderstrike"] = { 5, 4, 29, 15 },
			["Skillexe|thunderstrike"] = { 5, 4, 23, 41 },
			["Nosoxx|thunderstrike"] = { 5, 2, 9, 104 },
			["Tchiin|thunderstrike"] = { 5, 2, 6, 104 },
			["Mblol|spineshatter"] = { 2, 0, 6, 104 },
			["Clivv|spineshatter"] = { 1, 0, 6, 104 },
			["Daisyqt|spineshatter"] = { 1, 0, 6, 104 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 8, 2, 89, 46 },
			["Icehell|spineshatter"] = { 9, 0, 31, 23 },
			["Kiirbylølz|thunderstrike"] = { 5, 4, 29, 15 },
			["Skillexe|thunderstrike"] = { 5, 4, 23, 41 },
			["Nosoxx|thunderstrike"] = { 5, 2, 9, 104 },
			["Tchiin|thunderstrike"] = { 5, 2, 6, 104 },
			["Mblol|spineshatter"] = { 2, 0, 6, 104 },
			["Clivv|spineshatter"] = { 1, 0, 6, 104 },
			["Daisyqt|spineshatter"] = { 1, 0, 6, 104 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 27, 24, 54, 1127 },
			["Grimroll|thunderstrike"] = { 27, 24, 69, 1130 },
			["Clivv|spineshatter"] = { 25, 11, 83, 104 },
			["Daisyqt|spineshatter"] = { 25, 11, 83, 104 },
			["Nosoxx|thunderstrike"] = { 13, 10, -27, 104 },
			["Tchiin|thunderstrike"] = { 13, 10, -53, 104 },
			["Kiirbylølz|thunderstrike"] = { 11, 10, 38, 15 },
			["Skillexe|thunderstrike"] = { 11, 10, 21, 41 },
			["Bernadotte|thunderstrike"] = { 6, 8, -12, 1356 },
			["Monstertilin|thunderstrike"] = { 6, 8, -12, 1356 },
			["Ggnextdisc|spineshatter"] = { 5, 6, -33, 1353 },
			["Milevabog|spineshatter"] = { 5, 6, -12, 1353 },
			["Elumge|spineshatter"] = { 6, 4, -8, 1172 },
			["Fbiopenop|spineshatter"] = { 8, 2, 89, 46 },
			["Intent|spineshatter"] = { 6, 4, 1, 1172 },
			["Xiaohong|spineshatter"] = { 4, 6, -7, 1358 },
			["Alisanne|spineshatter"] = { 8, 1, 35, 1344 },
			["Ggs|spineshatter"] = { 5, 4, -11, 1364 },
			["Hanmeimei|spineshatter"] = { 6, 3, 4, 1410 },
			["Icehell|spineshatter"] = { 9, 0, 31, 23 },
			["Izabelyrg|spineshatter"] = { 3, 6, -32, 1184 },
			["Sheezlong|spineshatter"] = { 8, 1, 35, 1344 },
			["Trongodx|spineshatter"] = { 6, 3, 9, 1411 },
			["Crowxx|spineshatter"] = { 0, 5, -90, 1184 },
			["Darkmid|spineshatter"] = { 0, 3, -46, 1294 },
			["Mblol|spineshatter"] = { 3, 0, 12, 104 },
			["Bloodgar|thunderstrike"] = { 1, 1, -4, 1364 },
			["Brubru|spineshatter"] = { 1, 1, 0, 1364 },
			["Doko|spineshatter"] = { 2, 0, 21, 1390 },
			["Lolish|spineshatter"] = { 1, 1, 10, 1364 },
			["Walida|spineshatter"] = { 2, 0, 21, 1390 },
		},
	},
}

