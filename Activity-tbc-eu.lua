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
	built = 1798426760,
	builtText = "2026-12-27 09:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Mykaratist|spineshatter"] = { 8, 2, 136, 44 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 44 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Guzimir|spineshatter"] = { 7, 10, 29, 112 },
			["Mblol|spineshatter"] = { 7, 10, 1, 112 },
			["Mykaratist|spineshatter"] = { 8, 2, 136, 44 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 44 },
			["Fbiopenop|spineshatter"] = { 3, 6, -16, 130 },
			["Jäädotx|spineshatter"] = { 3, 6, -4, 93 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 16, 20, 34, 130 },
			["Jäädotx|spineshatter"] = { 16, 20, 125, 93 },
			["Quernx|spineshatter"] = { 17, 12, 3, 235 },
			["Stupidänimal|spineshatter"] = { 17, 12, 8, 234 },
			["Guzimir|spineshatter"] = { 11, 13, 45, 112 },
			["Mblol|spineshatter"] = { 11, 13, 0, 112 },
			["Mykaratist|spineshatter"] = { 8, 2, 136, 44 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 44 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 353 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 356 },
			["Milevabog|spineshatter"] = { 3, 5, -31, 357 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 224 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 224 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 224 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 245 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 32, 27, 207, 130 },
			["Mblol|spineshatter"] = { 26, 19, 33, 112 },
			["Quernx|spineshatter"] = { 27, 18, 10, 235 },
			["Stupidänimal|spineshatter"] = { 27, 18, 17, 234 },
			["Jäädotx|spineshatter"] = { 17, 24, 90, 93 },
			["Guzimir|spineshatter"] = { 11, 13, 45, 112 },
			["Corness|thunderstrike"] = { 7, 16, -27, 365 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 383 },
			["Clivv|spineshatter"] = { 6, 14, -86, 433 },
			["Daisyqt|spineshatter"] = { 6, 14, -86, 432 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 386 },
			["Icehell|spineshatter"] = { 18, 2, 29, 386 },
			["Nosoxx|thunderstrike"] = { 13, 7, 69, 478 },
			["Tchiin|thunderstrike"] = { 13, 7, 57, 478 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 443 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 443 },
			["Milevabog|spineshatter"] = { 3, 8, -65, 357 },
			["Mykaratist|spineshatter"] = { 8, 2, 136, 44 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 44 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 404 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 404 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 353 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 356 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 224 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 224 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 404 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 535 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 224 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 245 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 32, 27, 207, 130 },
			["Mblol|spineshatter"] = { 26, 19, 33, 112 },
			["Quernx|spineshatter"] = { 27, 18, 10, 235 },
			["Stupidänimal|spineshatter"] = { 27, 18, 17, 234 },
			["Jäädotx|spineshatter"] = { 17, 24, 90, 93 },
			["Guzimir|spineshatter"] = { 11, 13, 45, 112 },
			["Corness|thunderstrike"] = { 7, 16, -27, 365 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 383 },
			["Clivv|spineshatter"] = { 6, 14, -86, 433 },
			["Daisyqt|spineshatter"] = { 6, 14, -86, 432 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 386 },
			["Icehell|spineshatter"] = { 18, 2, 29, 386 },
			["Nosoxx|thunderstrike"] = { 13, 7, 69, 478 },
			["Tchiin|thunderstrike"] = { 13, 7, 57, 478 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 443 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 443 },
			["Milevabog|spineshatter"] = { 3, 8, -65, 357 },
			["Mykaratist|spineshatter"] = { 8, 2, 136, 44 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 44 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 404 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 404 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 353 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 356 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 224 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 224 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 404 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 535 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 224 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 245 },
		},
	},
}

