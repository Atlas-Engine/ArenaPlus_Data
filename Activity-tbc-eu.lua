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
	built = 1798412357,
	builtText = "2026-12-27 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 5 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Grimroll|thunderstrike"] = { 7, 16, -25, 143 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 146 },
			["Mblol|spineshatter"] = { 13, 6, 27, 164 },
			["Quernx|spineshatter"] = { 10, 6, 7, 164 },
			["Stupidänimal|spineshatter"] = { 10, 6, 9, 164 },
			["Fbiopenop|spineshatter"] = { 8, 5, 84, 164 },
			["Icehell|spineshatter"] = { 9, 2, -2, 146 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 164 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 164 },
			["Corness|thunderstrike"] = { 2, 7, -5, 125 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 113 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 116 },
			["Milevabog|spineshatter"] = { 3, 5, -31, 117 },
			["Jäädotx|spineshatter"] = { 1, 4, -35, 164 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 164 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 5 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 7, 16, -27, 125 },
			["Fbiopenop|spineshatter"] = { 16, 7, 173, 164 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 143 },
			["Mblol|spineshatter"] = { 15, 6, 33, 164 },
			["Clivv|spineshatter"] = { 6, 14, -86, 193 },
			["Daisyqt|spineshatter"] = { 6, 14, -86, 192 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 146 },
			["Icehell|spineshatter"] = { 18, 2, 29, 146 },
			["Nosoxx|thunderstrike"] = { 13, 7, 69, 238 },
			["Tchiin|thunderstrike"] = { 13, 7, 57, 238 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 203 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 203 },
			["Quernx|spineshatter"] = { 10, 6, 7, 164 },
			["Stupidänimal|spineshatter"] = { 10, 6, 9, 164 },
			["Milevabog|spineshatter"] = { 3, 8, -65, 117 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 164 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 164 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 113 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 116 },
			["Jäädotx|spineshatter"] = { 1, 4, -35, 164 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 164 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 295 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 5 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 7, 16, -27, 125 },
			["Fbiopenop|spineshatter"] = { 16, 7, 173, 164 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 143 },
			["Mblol|spineshatter"] = { 15, 6, 33, 164 },
			["Clivv|spineshatter"] = { 6, 14, -86, 193 },
			["Daisyqt|spineshatter"] = { 6, 14, -86, 192 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 146 },
			["Icehell|spineshatter"] = { 18, 2, 29, 146 },
			["Nosoxx|thunderstrike"] = { 13, 7, 69, 238 },
			["Tchiin|thunderstrike"] = { 13, 7, 57, 238 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 203 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 203 },
			["Quernx|spineshatter"] = { 10, 6, 7, 164 },
			["Stupidänimal|spineshatter"] = { 10, 6, 9, 164 },
			["Milevabog|spineshatter"] = { 3, 8, -65, 117 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 164 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 164 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 113 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 116 },
			["Jäädotx|spineshatter"] = { 1, 4, -35, 164 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 164 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 295 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 5 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 22, 29, 29, 125 },
			["Grimroll|thunderstrike"] = { 22, 29, 35, 143 },
			["Clivv|spineshatter"] = { 23, 18, -6, 193 },
			["Fbiopenop|spineshatter"] = { 16, 7, 173, 164 },
			["Mblol|spineshatter"] = { 15, 6, 33, 164 },
			["Daisyqt|spineshatter"] = { 6, 14, -86, 192 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 146 },
			["Icehell|spineshatter"] = { 18, 2, 29, 146 },
			["Nosoxx|thunderstrike"] = { 13, 7, 69, 238 },
			["Tchiin|thunderstrike"] = { 13, 7, 57, 238 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 203 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 203 },
			["Quernx|spineshatter"] = { 10, 6, 7, 164 },
			["Stupidänimal|spineshatter"] = { 10, 6, 9, 164 },
			["Milevabog|spineshatter"] = { 3, 8, -65, 117 },
			["Elumge|spineshatter"] = { 6, 4, -8, 1412 },
			["Intent|spineshatter"] = { 6, 4, 1, 1412 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 164 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 164 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 113 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 116 },
			["Crowxx|spineshatter"] = { 0, 5, -90, 1424 },
			["Jäädotx|spineshatter"] = { 1, 4, -35, 164 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 164 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 295 },
			["Izabelyrg|spineshatter"] = { 1, 1, 12, 5 },
		},
	},
}

