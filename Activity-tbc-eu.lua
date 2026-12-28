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
	built = 1798423160,
	builtText = "2026-12-27 08:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Guzimir|spineshatter"] = { 7, 10, 29, 52 },
			["Mblol|spineshatter"] = { 7, 10, 1, 52 },
			["Jäädotx|spineshatter"] = { 3, 6, -4, 33 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 16, 20, 34, 70 },
			["Jäädotx|spineshatter"] = { 16, 20, 125, 33 },
			["Quernx|spineshatter"] = { 17, 12, 3, 175 },
			["Stupidänimal|spineshatter"] = { 17, 12, 8, 174 },
			["Guzimir|spineshatter"] = { 11, 13, 45, 52 },
			["Mblol|spineshatter"] = { 11, 13, 0, 52 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 164 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 164 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 164 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 24, 25, 118, 70 },
			["Quernx|spineshatter"] = { 27, 18, 10, 175 },
			["Stupidänimal|spineshatter"] = { 27, 18, 17, 174 },
			["Mblol|spineshatter"] = { 24, 19, 27, 52 },
			["Jäädotx|spineshatter"] = { 17, 24, 90, 33 },
			["Guzimir|spineshatter"] = { 11, 13, 45, 52 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 323 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 326 },
			["Icehell|spineshatter"] = { 9, 2, -2, 326 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 344 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 344 },
			["Corness|thunderstrike"] = { 2, 7, -5, 305 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 293 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 296 },
			["Milevabog|spineshatter"] = { 3, 5, -31, 297 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 164 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 164 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 344 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 164 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 185 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 32, 27, 207, 70 },
			["Mblol|spineshatter"] = { 26, 19, 33, 52 },
			["Quernx|spineshatter"] = { 27, 18, 10, 175 },
			["Stupidänimal|spineshatter"] = { 27, 18, 17, 174 },
			["Jäädotx|spineshatter"] = { 17, 24, 90, 33 },
			["Guzimir|spineshatter"] = { 11, 13, 45, 52 },
			["Corness|thunderstrike"] = { 7, 16, -27, 305 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 323 },
			["Clivv|spineshatter"] = { 6, 14, -86, 373 },
			["Daisyqt|spineshatter"] = { 6, 14, -86, 372 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 326 },
			["Icehell|spineshatter"] = { 18, 2, 29, 326 },
			["Nosoxx|thunderstrike"] = { 13, 7, 69, 418 },
			["Tchiin|thunderstrike"] = { 13, 7, 57, 418 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 383 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 383 },
			["Milevabog|spineshatter"] = { 3, 8, -65, 297 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 344 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 344 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 293 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 296 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 164 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 164 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 344 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 475 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 164 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 185 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 32, 27, 207, 70 },
			["Mblol|spineshatter"] = { 26, 19, 33, 52 },
			["Quernx|spineshatter"] = { 27, 18, 10, 175 },
			["Stupidänimal|spineshatter"] = { 27, 18, 17, 174 },
			["Jäädotx|spineshatter"] = { 17, 24, 90, 33 },
			["Guzimir|spineshatter"] = { 11, 13, 45, 52 },
			["Corness|thunderstrike"] = { 7, 16, -27, 305 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 323 },
			["Clivv|spineshatter"] = { 6, 14, -86, 373 },
			["Daisyqt|spineshatter"] = { 6, 14, -86, 372 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 326 },
			["Icehell|spineshatter"] = { 18, 2, 29, 326 },
			["Nosoxx|thunderstrike"] = { 13, 7, 69, 418 },
			["Tchiin|thunderstrike"] = { 13, 7, 57, 418 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 383 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 383 },
			["Milevabog|spineshatter"] = { 3, 8, -65, 297 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 344 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 344 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 293 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 296 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 164 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 164 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 344 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 475 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 164 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 185 },
		},
	},
}

