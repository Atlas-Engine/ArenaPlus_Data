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
	built = 1798451957,
	builtText = "2026-12-28 04:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 16, 20, 34, 550 },
			["Jäädotx|spineshatter"] = { 16, 20, 125, 513 },
			["Quernx|spineshatter"] = { 17, 12, 3, 655 },
			["Stupidänimal|spineshatter"] = { 17, 12, 8, 654 },
			["Guzimir|spineshatter"] = { 11, 13, 45, 532 },
			["Mblol|spineshatter"] = { 11, 13, 0, 532 },
			["Mykaratist|spineshatter"] = { 8, 2, 136, 464 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 464 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 644 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 644 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 644 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 665 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 32, 27, 207, 550 },
			["Mblol|spineshatter"] = { 26, 19, 33, 532 },
			["Quernx|spineshatter"] = { 27, 18, 10, 655 },
			["Stupidänimal|spineshatter"] = { 27, 18, 17, 654 },
			["Jäädotx|spineshatter"] = { 17, 24, 90, 513 },
			["Guzimir|spineshatter"] = { 11, 13, 45, 532 },
			["Corness|thunderstrike"] = { 7, 16, -27, 785 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 803 },
			["Clivv|spineshatter"] = { 6, 14, -86, 853 },
			["Daisyqt|spineshatter"] = { 6, 14, -86, 852 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 806 },
			["Icehell|spineshatter"] = { 18, 2, 29, 806 },
			["Nosoxx|thunderstrike"] = { 13, 7, 69, 898 },
			["Tchiin|thunderstrike"] = { 13, 7, 57, 898 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 863 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 863 },
			["Milevabog|spineshatter"] = { 3, 8, -65, 777 },
			["Mykaratist|spineshatter"] = { 8, 2, 136, 464 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 464 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 824 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 824 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 773 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 776 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 644 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 644 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 824 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 955 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 644 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 665 },
		},
	},
}

