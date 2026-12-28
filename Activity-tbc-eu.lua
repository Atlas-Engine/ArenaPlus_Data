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
	built = 1798441157,
	builtText = "2026-12-28 01:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Guzimir|spineshatter"] = { 7, 10, 29, 352 },
			["Mblol|spineshatter"] = { 7, 10, 1, 352 },
			["Mykaratist|spineshatter"] = { 8, 2, 136, 284 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 284 },
			["Jäädotx|spineshatter"] = { 3, 6, -4, 333 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 24, 25, 118, 370 },
			["Quernx|spineshatter"] = { 27, 18, 10, 475 },
			["Stupidänimal|spineshatter"] = { 27, 18, 17, 474 },
			["Mblol|spineshatter"] = { 24, 19, 27, 352 },
			["Jäädotx|spineshatter"] = { 17, 24, 90, 333 },
			["Guzimir|spineshatter"] = { 11, 13, 45, 352 },
			["Corness|thunderstrike"] = { 7, 16, -27, 605 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 623 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 626 },
			["Clivv|spineshatter"] = { 5, 14, -92, 673 },
			["Daisyqt|spineshatter"] = { 5, 14, -92, 672 },
			["Nosoxx|thunderstrike"] = { 8, 5, 60, 718 },
			["Tchiin|thunderstrike"] = { 8, 5, 51, 718 },
			["Icehell|spineshatter"] = { 9, 2, -2, 626 },
			["Mykaratist|spineshatter"] = { 8, 2, 136, 284 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 284 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 644 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 644 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 593 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 596 },
			["Kiirbylølz|thunderstrike"] = { 3, 5, -1, 683 },
			["Milevabog|spineshatter"] = { 3, 5, -31, 597 },
			["Skillexe|thunderstrike"] = { 3, 5, -4, 683 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 464 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 464 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 644 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 464 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 485 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 32, 27, 207, 370 },
			["Mblol|spineshatter"] = { 26, 19, 33, 352 },
			["Quernx|spineshatter"] = { 27, 18, 10, 475 },
			["Stupidänimal|spineshatter"] = { 27, 18, 17, 474 },
			["Jäädotx|spineshatter"] = { 17, 24, 90, 333 },
			["Guzimir|spineshatter"] = { 11, 13, 45, 352 },
			["Corness|thunderstrike"] = { 7, 16, -27, 605 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 623 },
			["Clivv|spineshatter"] = { 6, 14, -86, 673 },
			["Daisyqt|spineshatter"] = { 6, 14, -86, 672 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 626 },
			["Icehell|spineshatter"] = { 18, 2, 29, 626 },
			["Nosoxx|thunderstrike"] = { 13, 7, 69, 718 },
			["Tchiin|thunderstrike"] = { 13, 7, 57, 718 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 683 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 683 },
			["Milevabog|spineshatter"] = { 3, 8, -65, 597 },
			["Mykaratist|spineshatter"] = { 8, 2, 136, 284 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 284 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 644 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 644 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 593 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 596 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 464 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 464 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 644 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 775 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 464 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 485 },
		},
	},
}

