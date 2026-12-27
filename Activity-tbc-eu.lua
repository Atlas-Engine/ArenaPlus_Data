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
	built = 1798408756,
	builtText = "2026-12-27 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 53 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 56 },
			["Milevabog|spineshatter"] = { 3, 5, -31, 57 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 7, 16, -27, 65 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 83 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 86 },
			["Clivv|spineshatter"] = { 5, 14, -92, 133 },
			["Daisyqt|spineshatter"] = { 5, 14, -92, 132 },
			["Mblol|spineshatter"] = { 13, 6, 27, 104 },
			["Quernx|spineshatter"] = { 10, 6, 7, 104 },
			["Stupidänimal|spineshatter"] = { 10, 6, 9, 104 },
			["Fbiopenop|spineshatter"] = { 8, 5, 84, 104 },
			["Nosoxx|thunderstrike"] = { 8, 5, 60, 178 },
			["Tchiin|thunderstrike"] = { 8, 5, 51, 178 },
			["Icehell|spineshatter"] = { 9, 2, -2, 86 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 104 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 104 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 53 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 56 },
			["Kiirbylølz|thunderstrike"] = { 3, 5, -1, 143 },
			["Milevabog|spineshatter"] = { 3, 5, -31, 57 },
			["Skillexe|thunderstrike"] = { 3, 5, -4, 143 },
			["Jäädotx|spineshatter"] = { 1, 4, -35, 104 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 104 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 7, 16, -27, 65 },
			["Fbiopenop|spineshatter"] = { 16, 7, 173, 104 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 83 },
			["Mblol|spineshatter"] = { 15, 6, 33, 104 },
			["Clivv|spineshatter"] = { 6, 14, -86, 133 },
			["Daisyqt|spineshatter"] = { 6, 14, -86, 132 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 86 },
			["Icehell|spineshatter"] = { 18, 2, 29, 86 },
			["Nosoxx|thunderstrike"] = { 13, 7, 69, 178 },
			["Tchiin|thunderstrike"] = { 13, 7, 57, 178 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 143 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 143 },
			["Quernx|spineshatter"] = { 10, 6, 7, 104 },
			["Stupidänimal|spineshatter"] = { 10, 6, 9, 104 },
			["Milevabog|spineshatter"] = { 3, 8, -65, 57 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 104 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 104 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 53 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 56 },
			["Jäädotx|spineshatter"] = { 1, 4, -35, 104 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 104 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 235 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 7, 16, -27, 65 },
			["Fbiopenop|spineshatter"] = { 16, 7, 173, 104 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 83 },
			["Mblol|spineshatter"] = { 15, 6, 33, 104 },
			["Clivv|spineshatter"] = { 6, 14, -86, 133 },
			["Daisyqt|spineshatter"] = { 6, 14, -86, 132 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 86 },
			["Icehell|spineshatter"] = { 18, 2, 29, 86 },
			["Nosoxx|thunderstrike"] = { 13, 7, 69, 178 },
			["Tchiin|thunderstrike"] = { 13, 7, 57, 178 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 143 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 143 },
			["Quernx|spineshatter"] = { 10, 6, 7, 104 },
			["Stupidänimal|spineshatter"] = { 10, 6, 9, 104 },
			["Milevabog|spineshatter"] = { 3, 8, -65, 57 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 104 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 104 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 53 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 56 },
			["Jäädotx|spineshatter"] = { 1, 4, -35, 104 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 104 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 235 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 22, 29, 29, 65 },
			["Grimroll|thunderstrike"] = { 22, 29, 35, 83 },
			["Clivv|spineshatter"] = { 23, 18, -6, 133 },
			["Daisyqt|spineshatter"] = { 23, 18, -6, 132 },
			["Fbiopenop|spineshatter"] = { 16, 7, 173, 104 },
			["Mblol|spineshatter"] = { 15, 6, 33, 104 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 86 },
			["Icehell|spineshatter"] = { 18, 2, 29, 86 },
			["Nosoxx|thunderstrike"] = { 13, 7, 69, 178 },
			["Tchiin|thunderstrike"] = { 13, 7, 57, 178 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 143 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 143 },
			["Quernx|spineshatter"] = { 10, 6, 7, 104 },
			["Stupidänimal|spineshatter"] = { 10, 6, 9, 104 },
			["Milevabog|spineshatter"] = { 3, 8, -65, 57 },
			["Elumge|spineshatter"] = { 6, 4, -8, 1352 },
			["Intent|spineshatter"] = { 6, 4, 1, 1352 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 104 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 104 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 53 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 56 },
			["Crowxx|spineshatter"] = { 0, 5, -90, 1364 },
			["Jäädotx|spineshatter"] = { 1, 4, -35, 104 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 104 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 235 },
			["Izabelyrg|spineshatter"] = { 1, 0, 19, 1364 },
		},
	},
}

