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
	built = 1798444758,
	builtText = "2026-12-28 02:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mykaratist|spineshatter"] = { 8, 2, 136, 344 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 344 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 24, 25, 118, 430 },
			["Quernx|spineshatter"] = { 27, 18, 10, 535 },
			["Stupidänimal|spineshatter"] = { 27, 18, 17, 534 },
			["Mblol|spineshatter"] = { 24, 19, 27, 412 },
			["Jäädotx|spineshatter"] = { 17, 24, 90, 393 },
			["Guzimir|spineshatter"] = { 11, 13, 45, 412 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 683 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 686 },
			["Icehell|spineshatter"] = { 9, 2, -2, 686 },
			["Mykaratist|spineshatter"] = { 8, 2, 136, 344 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 344 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 704 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 704 },
			["Corness|thunderstrike"] = { 2, 7, -5, 665 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 653 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 656 },
			["Milevabog|spineshatter"] = { 3, 5, -31, 657 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 524 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 524 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 704 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 524 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 545 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 32, 27, 207, 430 },
			["Mblol|spineshatter"] = { 26, 19, 33, 412 },
			["Quernx|spineshatter"] = { 27, 18, 10, 535 },
			["Stupidänimal|spineshatter"] = { 27, 18, 17, 534 },
			["Jäädotx|spineshatter"] = { 17, 24, 90, 393 },
			["Guzimir|spineshatter"] = { 11, 13, 45, 412 },
			["Corness|thunderstrike"] = { 7, 16, -27, 665 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 683 },
			["Clivv|spineshatter"] = { 6, 14, -86, 733 },
			["Daisyqt|spineshatter"] = { 6, 14, -86, 732 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 686 },
			["Icehell|spineshatter"] = { 18, 2, 29, 686 },
			["Nosoxx|thunderstrike"] = { 13, 7, 69, 778 },
			["Tchiin|thunderstrike"] = { 13, 7, 57, 778 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 743 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 743 },
			["Milevabog|spineshatter"] = { 3, 8, -65, 657 },
			["Mykaratist|spineshatter"] = { 8, 2, 136, 344 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 344 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 704 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 704 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 653 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 656 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 524 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 524 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 704 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 835 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 524 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 545 },
		},
	},
}

