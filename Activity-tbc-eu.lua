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
	built = 1798419559,
	builtText = "2026-12-27 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 3, 6, -16, 10 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 16, 20, 34, 10 },
			["Quernx|spineshatter"] = { 17, 12, 3, 115 },
			["Stupidänimal|spineshatter"] = { 17, 12, 8, 114 },
			["Jäädotx|spineshatter"] = { 13, 14, 129, 104 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 104 },
			["Guzimir|spineshatter"] = { 4, 3, 16, 104 },
			["Mblol|spineshatter"] = { 4, 3, -1, 104 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 104 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 104 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 125 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 24, 25, 118, 10 },
			["Quernx|spineshatter"] = { 27, 18, 10, 115 },
			["Stupidänimal|spineshatter"] = { 27, 18, 17, 114 },
			["Jäädotx|spineshatter"] = { 14, 18, 94, 104 },
			["Mblol|spineshatter"] = { 17, 9, 26, 104 },
			["Corness|thunderstrike"] = { 7, 16, -27, 245 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 263 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 266 },
			["Clivv|spineshatter"] = { 5, 14, -92, 313 },
			["Daisyqt|spineshatter"] = { 5, 14, -92, 312 },
			["Nosoxx|thunderstrike"] = { 8, 5, 60, 358 },
			["Tchiin|thunderstrike"] = { 8, 5, 51, 358 },
			["Icehell|spineshatter"] = { 9, 2, -2, 266 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 284 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 284 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 233 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 236 },
			["Kiirbylølz|thunderstrike"] = { 3, 5, -1, 323 },
			["Milevabog|spineshatter"] = { 3, 5, -31, 237 },
			["Skillexe|thunderstrike"] = { 3, 5, -4, 323 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 104 },
			["Guzimir|spineshatter"] = { 4, 3, 16, 104 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 104 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 284 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 104 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 125 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 32, 27, 207, 10 },
			["Quernx|spineshatter"] = { 27, 18, 10, 115 },
			["Stupidänimal|spineshatter"] = { 27, 18, 17, 114 },
			["Jäädotx|spineshatter"] = { 14, 18, 94, 104 },
			["Mblol|spineshatter"] = { 19, 9, 32, 104 },
			["Corness|thunderstrike"] = { 7, 16, -27, 245 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 263 },
			["Clivv|spineshatter"] = { 6, 14, -86, 313 },
			["Daisyqt|spineshatter"] = { 6, 14, -86, 312 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 266 },
			["Icehell|spineshatter"] = { 18, 2, 29, 266 },
			["Nosoxx|thunderstrike"] = { 13, 7, 69, 358 },
			["Tchiin|thunderstrike"] = { 13, 7, 57, 358 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 323 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 323 },
			["Milevabog|spineshatter"] = { 3, 8, -65, 237 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 284 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 284 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 233 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 236 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 104 },
			["Guzimir|spineshatter"] = { 4, 3, 16, 104 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 104 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 284 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 415 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 104 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 125 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 32, 27, 207, 10 },
			["Quernx|spineshatter"] = { 27, 18, 10, 115 },
			["Stupidänimal|spineshatter"] = { 27, 18, 17, 114 },
			["Jäädotx|spineshatter"] = { 14, 18, 94, 104 },
			["Mblol|spineshatter"] = { 19, 9, 32, 104 },
			["Corness|thunderstrike"] = { 7, 16, -27, 245 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 263 },
			["Clivv|spineshatter"] = { 6, 14, -86, 313 },
			["Daisyqt|spineshatter"] = { 6, 14, -86, 312 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 266 },
			["Icehell|spineshatter"] = { 18, 2, 29, 266 },
			["Nosoxx|thunderstrike"] = { 13, 7, 69, 358 },
			["Tchiin|thunderstrike"] = { 13, 7, 57, 358 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 323 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 323 },
			["Milevabog|spineshatter"] = { 3, 8, -65, 237 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 284 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 284 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 233 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 236 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 104 },
			["Guzimir|spineshatter"] = { 4, 3, 16, 104 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 104 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 284 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 415 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 104 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 125 },
		},
	},
}

