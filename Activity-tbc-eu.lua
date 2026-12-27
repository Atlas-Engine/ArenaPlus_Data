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
	built = 1798405158,
	builtText = "2026-12-27 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Grimroll|thunderstrike"] = { 7, 16, -25, 23 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 26 },
			["Mblol|spineshatter"] = { 13, 6, 27, 44 },
			["Quernx|spineshatter"] = { 10, 6, 7, 44 },
			["Stupidänimal|spineshatter"] = { 10, 6, 9, 44 },
			["Fbiopenop|spineshatter"] = { 8, 5, 84, 44 },
			["Icehell|spineshatter"] = { 9, 2, -2, 26 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 44 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 44 },
			["Corness|thunderstrike"] = { 2, 7, -5, 5 },
			["Jäädotx|spineshatter"] = { 1, 4, -35, 44 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 44 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 7, 16, -27, 5 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 23 },
			["Fbiopenop|spineshatter"] = { 14, 7, 157, 44 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 26 },
			["Icehell|spineshatter"] = { 18, 2, 29, 26 },
			["Clivv|spineshatter"] = { 5, 14, -92, 73 },
			["Daisyqt|spineshatter"] = { 5, 14, -92, 72 },
			["Mblol|spineshatter"] = { 13, 6, 27, 44 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 83 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 83 },
			["Quernx|spineshatter"] = { 10, 6, 7, 44 },
			["Stupidänimal|spineshatter"] = { 10, 6, 9, 44 },
			["Nosoxx|thunderstrike"] = { 8, 5, 60, 118 },
			["Tchiin|thunderstrike"] = { 8, 5, 51, 118 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 44 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 44 },
			["Jäädotx|spineshatter"] = { 1, 4, -35, 44 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 44 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 175 },
			["Milevabog|spineshatter"] = { 0, 3, -34, 124 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 7, 16, -27, 5 },
			["Fbiopenop|spineshatter"] = { 16, 7, 173, 44 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 23 },
			["Mblol|spineshatter"] = { 15, 6, 33, 44 },
			["Clivv|spineshatter"] = { 6, 14, -86, 73 },
			["Daisyqt|spineshatter"] = { 6, 14, -86, 72 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 26 },
			["Icehell|spineshatter"] = { 18, 2, 29, 26 },
			["Nosoxx|thunderstrike"] = { 13, 7, 69, 118 },
			["Tchiin|thunderstrike"] = { 13, 7, 57, 118 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 83 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 83 },
			["Quernx|spineshatter"] = { 10, 6, 7, 44 },
			["Stupidänimal|spineshatter"] = { 10, 6, 9, 44 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 44 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 44 },
			["Jäädotx|spineshatter"] = { 1, 4, -35, 44 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 44 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 175 },
			["Milevabog|spineshatter"] = { 0, 3, -34, 124 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 7, 16, -27, 5 },
			["Fbiopenop|spineshatter"] = { 16, 7, 173, 44 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 23 },
			["Mblol|spineshatter"] = { 15, 6, 33, 44 },
			["Clivv|spineshatter"] = { 6, 14, -86, 73 },
			["Daisyqt|spineshatter"] = { 6, 14, -86, 72 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 26 },
			["Icehell|spineshatter"] = { 18, 2, 29, 26 },
			["Nosoxx|thunderstrike"] = { 13, 7, 69, 118 },
			["Tchiin|thunderstrike"] = { 13, 7, 57, 118 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 83 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 83 },
			["Quernx|spineshatter"] = { 10, 6, 7, 44 },
			["Stupidänimal|spineshatter"] = { 10, 6, 9, 44 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 44 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 44 },
			["Jäädotx|spineshatter"] = { 1, 4, -35, 44 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 44 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 175 },
			["Milevabog|spineshatter"] = { 0, 3, -34, 124 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 22, 29, 29, 5 },
			["Grimroll|thunderstrike"] = { 22, 29, 35, 23 },
			["Clivv|spineshatter"] = { 23, 18, -6, 73 },
			["Daisyqt|spineshatter"] = { 23, 18, -6, 72 },
			["Fbiopenop|spineshatter"] = { 16, 7, 173, 44 },
			["Mblol|spineshatter"] = { 15, 6, 33, 44 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 26 },
			["Icehell|spineshatter"] = { 18, 2, 29, 26 },
			["Nosoxx|thunderstrike"] = { 13, 7, 69, 118 },
			["Tchiin|thunderstrike"] = { 13, 7, 57, 118 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 83 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 83 },
			["Quernx|spineshatter"] = { 10, 6, 7, 44 },
			["Stupidänimal|spineshatter"] = { 10, 6, 9, 44 },
			["Elumge|spineshatter"] = { 6, 4, -8, 1292 },
			["Intent|spineshatter"] = { 6, 4, 1, 1292 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 44 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 44 },
			["Crowxx|spineshatter"] = { 0, 5, -90, 1304 },
			["Jäädotx|spineshatter"] = { 1, 4, -35, 44 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 44 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 175 },
			["Darkmid|spineshatter"] = { 0, 3, -46, 1414 },
			["Milevabog|spineshatter"] = { 0, 3, -34, 124 },
			["Izabelyrg|spineshatter"] = { 1, 0, 19, 1304 },
		},
	},
}

