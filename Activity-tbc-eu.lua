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
	built = 1798433960,
	builtText = "2026-12-27 11:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Mykaratist|spineshatter"] = { 8, 2, 136, 164 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 164 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 16, 20, 34, 250 },
			["Jäädotx|spineshatter"] = { 16, 20, 125, 213 },
			["Quernx|spineshatter"] = { 17, 12, 3, 355 },
			["Stupidänimal|spineshatter"] = { 17, 12, 8, 354 },
			["Guzimir|spineshatter"] = { 11, 13, 45, 232 },
			["Mblol|spineshatter"] = { 11, 13, 0, 232 },
			["Mykaratist|spineshatter"] = { 8, 2, 136, 164 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 164 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 344 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 344 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 344 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 32, 27, 207, 250 },
			["Mblol|spineshatter"] = { 26, 19, 33, 232 },
			["Quernx|spineshatter"] = { 27, 18, 10, 355 },
			["Stupidänimal|spineshatter"] = { 27, 18, 17, 354 },
			["Jäädotx|spineshatter"] = { 17, 24, 90, 213 },
			["Guzimir|spineshatter"] = { 11, 13, 45, 232 },
			["Corness|thunderstrike"] = { 7, 16, -27, 485 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 503 },
			["Clivv|spineshatter"] = { 6, 14, -86, 553 },
			["Daisyqt|spineshatter"] = { 6, 14, -86, 552 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 506 },
			["Icehell|spineshatter"] = { 18, 2, 29, 506 },
			["Nosoxx|thunderstrike"] = { 13, 7, 69, 598 },
			["Tchiin|thunderstrike"] = { 13, 7, 57, 598 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 563 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 563 },
			["Milevabog|spineshatter"] = { 3, 8, -65, 477 },
			["Mykaratist|spineshatter"] = { 8, 2, 136, 164 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 164 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 524 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 524 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 473 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 476 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 344 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 344 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 524 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 655 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 344 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 365 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 32, 27, 207, 250 },
			["Mblol|spineshatter"] = { 26, 19, 33, 232 },
			["Quernx|spineshatter"] = { 27, 18, 10, 355 },
			["Stupidänimal|spineshatter"] = { 27, 18, 17, 354 },
			["Jäädotx|spineshatter"] = { 17, 24, 90, 213 },
			["Guzimir|spineshatter"] = { 11, 13, 45, 232 },
			["Corness|thunderstrike"] = { 7, 16, -27, 485 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 503 },
			["Clivv|spineshatter"] = { 6, 14, -86, 553 },
			["Daisyqt|spineshatter"] = { 6, 14, -86, 552 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 506 },
			["Icehell|spineshatter"] = { 18, 2, 29, 506 },
			["Nosoxx|thunderstrike"] = { 13, 7, 69, 598 },
			["Tchiin|thunderstrike"] = { 13, 7, 57, 598 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 563 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 563 },
			["Milevabog|spineshatter"] = { 3, 8, -65, 477 },
			["Mykaratist|spineshatter"] = { 8, 2, 136, 164 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 164 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 524 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 524 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 473 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 476 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 344 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 344 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 524 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 655 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 344 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 365 },
		},
	},
}

