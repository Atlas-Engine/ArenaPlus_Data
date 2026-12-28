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
	built = 1798469958,
	builtText = "2026-12-28 09:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 32, 27, 207, 850 },
			["Mblol|spineshatter"] = { 26, 19, 33, 832 },
			["Quernx|spineshatter"] = { 27, 18, 10, 955 },
			["Stupidänimal|spineshatter"] = { 27, 18, 17, 954 },
			["Jäädotx|spineshatter"] = { 17, 24, 90, 813 },
			["Guzimir|spineshatter"] = { 11, 13, 45, 832 },
			["Corness|thunderstrike"] = { 7, 16, -27, 1085 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 1103 },
			["Clivv|spineshatter"] = { 6, 14, -86, 1153 },
			["Daisyqt|spineshatter"] = { 6, 14, -86, 1152 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 1106 },
			["Icehell|spineshatter"] = { 18, 2, 29, 1106 },
			["Nosoxx|thunderstrike"] = { 13, 7, 69, 1198 },
			["Tchiin|thunderstrike"] = { 13, 7, 57, 1198 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 1163 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 1163 },
			["Milevabog|spineshatter"] = { 3, 8, -65, 1077 },
			["Mykaratist|spineshatter"] = { 8, 2, 136, 764 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 764 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 1124 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 1124 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 1073 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 1076 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 944 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 944 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 1124 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 1255 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 944 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 965 },
		},
	},
}

