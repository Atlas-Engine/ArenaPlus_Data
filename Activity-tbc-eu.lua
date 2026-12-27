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
	built = 1798401562,
	builtText = "2026-12-27 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 5, 14, -92, 14 },
			["Daisyqt|spineshatter"] = { 5, 14, -92, 12 },
			["Corness|thunderstrike"] = { 5, 9, -22, 35 },
			["Nosoxx|thunderstrike"] = { 8, 5, 60, 58 },
			["Tchiin|thunderstrike"] = { 8, 5, 51, 58 },
			["Kiirbylølz|thunderstrike"] = { 3, 5, -1, 23 },
			["Skillexe|thunderstrike"] = { 3, 5, -4, 23 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 6, 14, -86, 14 },
			["Daisyqt|spineshatter"] = { 6, 14, -86, 12 },
			["Nosoxx|thunderstrike"] = { 13, 7, 69, 58 },
			["Tchiin|thunderstrike"] = { 13, 7, 57, 58 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 23 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 23 },
			["Corness|thunderstrike"] = { 5, 9, -22, 35 },
			["Fbiopenop|spineshatter"] = { 8, 2, 89, 106 },
			["Icehell|spineshatter"] = { 9, 0, 31, 83 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 115 },
			["Milevabog|spineshatter"] = { 0, 3, -34, 64 },
			["Mblol|spineshatter"] = { 2, 0, 6, 164 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 6, 14, -86, 14 },
			["Daisyqt|spineshatter"] = { 6, 14, -86, 12 },
			["Nosoxx|thunderstrike"] = { 13, 7, 69, 58 },
			["Tchiin|thunderstrike"] = { 13, 7, 57, 58 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 23 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 23 },
			["Corness|thunderstrike"] = { 5, 9, -22, 35 },
			["Fbiopenop|spineshatter"] = { 8, 2, 89, 106 },
			["Icehell|spineshatter"] = { 9, 0, 31, 83 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 115 },
			["Milevabog|spineshatter"] = { 0, 3, -34, 64 },
			["Mblol|spineshatter"] = { 2, 0, 6, 164 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 6, 14, -86, 14 },
			["Daisyqt|spineshatter"] = { 6, 14, -86, 12 },
			["Nosoxx|thunderstrike"] = { 13, 7, 69, 58 },
			["Tchiin|thunderstrike"] = { 13, 7, 57, 58 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 23 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 23 },
			["Corness|thunderstrike"] = { 5, 9, -22, 35 },
			["Fbiopenop|spineshatter"] = { 8, 2, 89, 106 },
			["Icehell|spineshatter"] = { 9, 0, 31, 83 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 115 },
			["Milevabog|spineshatter"] = { 0, 3, -34, 64 },
			["Mblol|spineshatter"] = { 2, 0, 6, 164 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 32, 33, 32, 35 },
			["Clivv|spineshatter"] = { 30, 25, -9, 14 },
			["Daisyqt|spineshatter"] = { 30, 25, -9, 12 },
			["Grimroll|thunderstrike"] = { 27, 24, 69, 1190 },
			["Kiirbylølz|thunderstrike"] = { 14, 15, 37, 23 },
			["Skillexe|thunderstrike"] = { 14, 15, 17, 23 },
			["Nosoxx|thunderstrike"] = { 13, 7, 69, 58 },
			["Tchiin|thunderstrike"] = { 13, 7, 57, 58 },
			["Bernadotte|thunderstrike"] = { 6, 8, -12, 1416 },
			["Milevabog|spineshatter"] = { 5, 9, -46, 64 },
			["Monstertilin|thunderstrike"] = { 6, 8, -12, 1416 },
			["Ggnextdisc|spineshatter"] = { 5, 6, -33, 1413 },
			["Elumge|spineshatter"] = { 6, 4, -8, 1233 },
			["Fbiopenop|spineshatter"] = { 8, 2, 89, 106 },
			["Intent|spineshatter"] = { 6, 4, 1, 1233 },
			["Xiaohong|spineshatter"] = { 4, 6, -7, 1418 },
			["Alisanne|spineshatter"] = { 8, 1, 35, 1405 },
			["Ggs|spineshatter"] = { 5, 4, -11, 1424 },
			["Icehell|spineshatter"] = { 9, 0, 31, 83 },
			["Izabelyrg|spineshatter"] = { 3, 6, -32, 1244 },
			["Sheezlong|spineshatter"] = { 8, 1, 35, 1404 },
			["Crowxx|spineshatter"] = { 0, 5, -90, 1244 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 115 },
			["Darkmid|spineshatter"] = { 0, 3, -46, 1354 },
			["Mblol|spineshatter"] = { 3, 0, 12, 164 },
			["Bloodgar|thunderstrike"] = { 1, 1, -4, 1424 },
			["Brubru|spineshatter"] = { 1, 1, 0, 1424 },
			["Lolish|spineshatter"] = { 1, 1, 10, 1424 },
		},
	},
}

