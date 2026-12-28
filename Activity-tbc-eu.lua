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
	built = 1798415963,
	builtText = "2026-12-27 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Quernx|spineshatter"] = { 17, 12, 3, 55 },
			["Stupidänimal|spineshatter"] = { 17, 12, 8, 54 },
			["Fbiopenop|spineshatter"] = { 13, 14, 50, 44 },
			["Jäädotx|spineshatter"] = { 13, 14, 129, 44 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 44 },
			["Guzimir|spineshatter"] = { 4, 3, 16, 44 },
			["Mblol|spineshatter"] = { 4, 3, -1, 44 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 44 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 44 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Quernx|spineshatter"] = { 17, 12, 3, 55 },
			["Stupidänimal|spineshatter"] = { 17, 12, 8, 54 },
			["Fbiopenop|spineshatter"] = { 13, 14, 50, 44 },
			["Jäädotx|spineshatter"] = { 13, 14, 129, 44 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 173 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 176 },
			["Milevabog|spineshatter"] = { 3, 5, -31, 177 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 44 },
			["Guzimir|spineshatter"] = { 4, 3, 16, 44 },
			["Mblol|spineshatter"] = { 4, 3, -1, 44 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 44 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 44 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 65 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 27, 21, 207, 44 },
			["Quernx|spineshatter"] = { 27, 18, 10, 55 },
			["Stupidänimal|spineshatter"] = { 27, 18, 17, 54 },
			["Jäädotx|spineshatter"] = { 14, 18, 94, 44 },
			["Mblol|spineshatter"] = { 17, 9, 26, 44 },
			["Corness|thunderstrike"] = { 7, 16, -27, 185 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 203 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 206 },
			["Icehell|spineshatter"] = { 18, 2, 29, 206 },
			["Clivv|spineshatter"] = { 5, 14, -92, 254 },
			["Daisyqt|spineshatter"] = { 5, 14, -92, 252 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 263 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 263 },
			["Nosoxx|thunderstrike"] = { 8, 5, 60, 298 },
			["Tchiin|thunderstrike"] = { 8, 5, 51, 298 },
			["Milevabog|spineshatter"] = { 3, 8, -65, 177 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 224 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 224 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 173 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 176 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 44 },
			["Guzimir|spineshatter"] = { 4, 3, 16, 44 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 44 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 224 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 355 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 44 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 65 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 29, 21, 223, 44 },
			["Quernx|spineshatter"] = { 27, 18, 10, 55 },
			["Stupidänimal|spineshatter"] = { 27, 18, 17, 54 },
			["Jäädotx|spineshatter"] = { 14, 18, 94, 44 },
			["Mblol|spineshatter"] = { 19, 9, 32, 44 },
			["Corness|thunderstrike"] = { 7, 16, -27, 185 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 203 },
			["Clivv|spineshatter"] = { 6, 14, -86, 254 },
			["Daisyqt|spineshatter"] = { 6, 14, -86, 252 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 206 },
			["Icehell|spineshatter"] = { 18, 2, 29, 206 },
			["Nosoxx|thunderstrike"] = { 13, 7, 69, 298 },
			["Tchiin|thunderstrike"] = { 13, 7, 57, 298 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 263 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 263 },
			["Milevabog|spineshatter"] = { 3, 8, -65, 177 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 224 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 224 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 173 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 176 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 44 },
			["Guzimir|spineshatter"] = { 4, 3, 16, 44 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 44 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 224 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 355 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 44 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 65 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 29, 21, 223, 44 },
			["Quernx|spineshatter"] = { 27, 18, 10, 55 },
			["Stupidänimal|spineshatter"] = { 27, 18, 17, 54 },
			["Jäädotx|spineshatter"] = { 14, 18, 94, 44 },
			["Mblol|spineshatter"] = { 19, 9, 32, 44 },
			["Corness|thunderstrike"] = { 8, 16, -14, 185 },
			["Grimroll|thunderstrike"] = { 8, 16, -12, 203 },
			["Clivv|spineshatter"] = { 6, 14, -86, 254 },
			["Daisyqt|spineshatter"] = { 6, 14, -86, 252 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 206 },
			["Icehell|spineshatter"] = { 18, 2, 29, 206 },
			["Nosoxx|thunderstrike"] = { 13, 7, 69, 298 },
			["Tchiin|thunderstrike"] = { 13, 7, 57, 298 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 263 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 263 },
			["Milevabog|spineshatter"] = { 3, 8, -65, 177 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 224 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 224 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 173 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 176 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 44 },
			["Guzimir|spineshatter"] = { 4, 3, 16, 44 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 44 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 224 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 355 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 44 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 65 },
		},
	},
}

