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
	built = 1798437559,
	builtText = "2026-12-28 12:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Guzimir|spineshatter"] = { 7, 10, 29, 292 },
			["Mblol|spineshatter"] = { 7, 10, 1, 292 },
			["Mykaratist|spineshatter"] = { 8, 2, 136, 224 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 224 },
			["Fbiopenop|spineshatter"] = { 3, 6, -16, 310 },
			["Jäädotx|spineshatter"] = { 3, 6, -4, 273 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 30, 27, 191, 310 },
			["Quernx|spineshatter"] = { 27, 18, 10, 415 },
			["Stupidänimal|spineshatter"] = { 27, 18, 17, 414 },
			["Mblol|spineshatter"] = { 24, 19, 27, 292 },
			["Jäädotx|spineshatter"] = { 17, 24, 90, 273 },
			["Guzimir|spineshatter"] = { 11, 13, 45, 292 },
			["Corness|thunderstrike"] = { 7, 16, -27, 545 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 563 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 566 },
			["Icehell|spineshatter"] = { 18, 2, 29, 566 },
			["Clivv|spineshatter"] = { 5, 14, -92, 613 },
			["Daisyqt|spineshatter"] = { 5, 14, -92, 612 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 623 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 623 },
			["Nosoxx|thunderstrike"] = { 8, 5, 60, 658 },
			["Tchiin|thunderstrike"] = { 8, 5, 51, 658 },
			["Milevabog|spineshatter"] = { 3, 8, -65, 537 },
			["Mykaratist|spineshatter"] = { 8, 2, 136, 224 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 224 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 584 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 584 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 533 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 536 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 404 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 404 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 584 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 715 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 404 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 425 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 32, 27, 207, 310 },
			["Mblol|spineshatter"] = { 26, 19, 33, 292 },
			["Quernx|spineshatter"] = { 27, 18, 10, 415 },
			["Stupidänimal|spineshatter"] = { 27, 18, 17, 414 },
			["Jäädotx|spineshatter"] = { 17, 24, 90, 273 },
			["Guzimir|spineshatter"] = { 11, 13, 45, 292 },
			["Corness|thunderstrike"] = { 7, 16, -27, 545 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 563 },
			["Clivv|spineshatter"] = { 6, 14, -86, 613 },
			["Daisyqt|spineshatter"] = { 6, 14, -86, 612 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 566 },
			["Icehell|spineshatter"] = { 18, 2, 29, 566 },
			["Nosoxx|thunderstrike"] = { 13, 7, 69, 658 },
			["Tchiin|thunderstrike"] = { 13, 7, 57, 658 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 623 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 623 },
			["Milevabog|spineshatter"] = { 3, 8, -65, 537 },
			["Mykaratist|spineshatter"] = { 8, 2, 136, 224 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 224 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 584 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 584 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 533 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 536 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 404 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 404 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 584 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 715 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 404 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 425 },
		},
	},
}

