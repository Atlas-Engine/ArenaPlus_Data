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
	built = 1798430358,
	builtText = "2026-12-27 10:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Guzimir|spineshatter"] = { 7, 10, 29, 172 },
			["Mblol|spineshatter"] = { 7, 10, 1, 172 },
			["Mykaratist|spineshatter"] = { 8, 2, 136, 104 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 104 },
			["Jäädotx|spineshatter"] = { 3, 6, -4, 153 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 16, 20, 34, 190 },
			["Jäädotx|spineshatter"] = { 16, 20, 125, 153 },
			["Quernx|spineshatter"] = { 17, 12, 3, 295 },
			["Stupidänimal|spineshatter"] = { 17, 12, 8, 294 },
			["Guzimir|spineshatter"] = { 11, 13, 45, 172 },
			["Mblol|spineshatter"] = { 11, 13, 0, 172 },
			["Mykaratist|spineshatter"] = { 8, 2, 136, 104 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 104 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 284 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 284 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 284 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 305 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 32, 27, 207, 190 },
			["Mblol|spineshatter"] = { 26, 19, 33, 172 },
			["Quernx|spineshatter"] = { 27, 18, 10, 295 },
			["Stupidänimal|spineshatter"] = { 27, 18, 17, 294 },
			["Jäädotx|spineshatter"] = { 17, 24, 90, 153 },
			["Guzimir|spineshatter"] = { 11, 13, 45, 172 },
			["Corness|thunderstrike"] = { 7, 16, -27, 425 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 443 },
			["Clivv|spineshatter"] = { 6, 14, -86, 493 },
			["Daisyqt|spineshatter"] = { 6, 14, -86, 492 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 446 },
			["Icehell|spineshatter"] = { 18, 2, 29, 446 },
			["Nosoxx|thunderstrike"] = { 13, 7, 69, 538 },
			["Tchiin|thunderstrike"] = { 13, 7, 57, 538 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 503 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 503 },
			["Milevabog|spineshatter"] = { 3, 8, -65, 417 },
			["Mykaratist|spineshatter"] = { 8, 2, 136, 104 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 104 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 464 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 464 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 413 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 416 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 284 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 284 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 464 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 595 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 284 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 305 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 32, 27, 207, 190 },
			["Mblol|spineshatter"] = { 26, 19, 33, 172 },
			["Quernx|spineshatter"] = { 27, 18, 10, 295 },
			["Stupidänimal|spineshatter"] = { 27, 18, 17, 294 },
			["Jäädotx|spineshatter"] = { 17, 24, 90, 153 },
			["Guzimir|spineshatter"] = { 11, 13, 45, 172 },
			["Corness|thunderstrike"] = { 7, 16, -27, 425 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 443 },
			["Clivv|spineshatter"] = { 6, 14, -86, 493 },
			["Daisyqt|spineshatter"] = { 6, 14, -86, 492 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 446 },
			["Icehell|spineshatter"] = { 18, 2, 29, 446 },
			["Nosoxx|thunderstrike"] = { 13, 7, 69, 538 },
			["Tchiin|thunderstrike"] = { 13, 7, 57, 538 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 503 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 503 },
			["Milevabog|spineshatter"] = { 3, 8, -65, 417 },
			["Mykaratist|spineshatter"] = { 8, 2, 136, 104 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 104 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 464 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 464 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 413 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 416 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 284 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 284 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 464 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 595 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 284 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 305 },
		},
	},
}

