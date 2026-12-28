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
	built = 1798459161,
	builtText = "2026-12-28 06:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Guzimir|spineshatter"] = { 7, 10, 29, 652 },
			["Mblol|spineshatter"] = { 7, 10, 1, 652 },
			["Mykaratist|spineshatter"] = { 8, 2, 136, 584 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 584 },
			["Fbiopenop|spineshatter"] = { 3, 6, -16, 670 },
			["Jäädotx|spineshatter"] = { 3, 6, -4, 633 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 32, 27, 207, 670 },
			["Mblol|spineshatter"] = { 26, 19, 33, 652 },
			["Quernx|spineshatter"] = { 27, 18, 10, 775 },
			["Stupidänimal|spineshatter"] = { 27, 18, 17, 774 },
			["Jäädotx|spineshatter"] = { 17, 24, 90, 633 },
			["Guzimir|spineshatter"] = { 11, 13, 45, 652 },
			["Corness|thunderstrike"] = { 7, 16, -27, 905 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 923 },
			["Clivv|spineshatter"] = { 6, 14, -86, 973 },
			["Daisyqt|spineshatter"] = { 6, 14, -86, 972 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 926 },
			["Icehell|spineshatter"] = { 18, 2, 29, 926 },
			["Nosoxx|thunderstrike"] = { 13, 7, 69, 1018 },
			["Tchiin|thunderstrike"] = { 13, 7, 57, 1018 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 983 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 983 },
			["Milevabog|spineshatter"] = { 3, 8, -65, 897 },
			["Mykaratist|spineshatter"] = { 8, 2, 136, 584 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 584 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 944 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 944 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 893 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 896 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 764 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 764 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 944 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 1075 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 764 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 785 },
		},
	},
}

