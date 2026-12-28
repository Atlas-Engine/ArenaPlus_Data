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
	built = 1798462763,
	builtText = "2026-12-28 07:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Guzimir|spineshatter"] = { 7, 10, 29, 712 },
			["Mblol|spineshatter"] = { 7, 10, 1, 712 },
			["Mykaratist|spineshatter"] = { 8, 2, 136, 644 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 644 },
			["Jäädotx|spineshatter"] = { 3, 6, -4, 693 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 32, 27, 207, 730 },
			["Mblol|spineshatter"] = { 26, 19, 33, 712 },
			["Quernx|spineshatter"] = { 27, 18, 10, 835 },
			["Stupidänimal|spineshatter"] = { 27, 18, 17, 834 },
			["Jäädotx|spineshatter"] = { 17, 24, 90, 693 },
			["Guzimir|spineshatter"] = { 11, 13, 45, 712 },
			["Corness|thunderstrike"] = { 7, 16, -27, 965 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 983 },
			["Clivv|spineshatter"] = { 6, 14, -86, 1034 },
			["Daisyqt|spineshatter"] = { 6, 14, -86, 1032 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 986 },
			["Icehell|spineshatter"] = { 18, 2, 29, 986 },
			["Nosoxx|thunderstrike"] = { 13, 7, 69, 1078 },
			["Tchiin|thunderstrike"] = { 13, 7, 57, 1078 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 1043 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 1043 },
			["Milevabog|spineshatter"] = { 3, 8, -65, 957 },
			["Mykaratist|spineshatter"] = { 8, 2, 136, 644 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 644 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 1004 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 1004 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 953 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 956 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 824 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 824 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 1004 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 1135 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 824 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 845 },
		},
	},
}

