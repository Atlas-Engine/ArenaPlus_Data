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
	built = 1798484361,
	builtText = "2026-12-28 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Nimmsi|thunderstrike"] = { 10, 8, -3, 15 },
			["Luxani|spineshatter"] = { 3, 7, -30, 21 },
			["Elizondax|spineshatter"] = { 5, 3, -10, 31 },
			["Fbiopenop|spineshatter"] = { 5, 0, 66, 43 },
			["Mblol|spineshatter"] = { 5, 0, 58, 37 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Nimmsi|thunderstrike"] = { 10, 8, -3, 15 },
			["Elizondax|spineshatter"] = { 9, 7, -69, 31 },
			["Fbiopenop|spineshatter"] = { 12, 3, 110, 43 },
			["Mblol|spineshatter"] = { 12, 3, 84, 37 },
			["Luxani|spineshatter"] = { 3, 7, -30, 21 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 104 },
			["Icehell|spineshatter"] = { 4, 4, -59, 104 },
			["Nutcracky|spineshatter"] = { 4, 4, 13, 89 },
			["Quernx|spineshatter"] = { 4, 4, -2, 73 },
			["Lôlgroundit|spineshatter"] = { 3, 3, -2, 104 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Nimmsi|thunderstrike"] = { 10, 8, -3, 15 },
			["Elizondax|spineshatter"] = { 9, 7, -69, 31 },
			["Fbiopenop|spineshatter"] = { 12, 3, 110, 43 },
			["Mblol|spineshatter"] = { 12, 3, 84, 37 },
			["Luxani|spineshatter"] = { 3, 7, -30, 21 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 104 },
			["Icehell|spineshatter"] = { 4, 4, -59, 104 },
			["Nutcracky|spineshatter"] = { 4, 4, 13, 89 },
			["Quernx|spineshatter"] = { 4, 4, -2, 73 },
			["Lôlgroundit|spineshatter"] = { 3, 3, -2, 104 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Nimmsi|thunderstrike"] = { 10, 8, -3, 15 },
			["Elizondax|spineshatter"] = { 9, 7, -69, 31 },
			["Fbiopenop|spineshatter"] = { 12, 3, 110, 43 },
			["Mblol|spineshatter"] = { 12, 3, 84, 37 },
			["Luxani|spineshatter"] = { 3, 7, -30, 21 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 104 },
			["Icehell|spineshatter"] = { 4, 4, -59, 104 },
			["Nutcracky|spineshatter"] = { 4, 4, 13, 89 },
			["Quernx|spineshatter"] = { 4, 4, -2, 73 },
			["Lôlgroundit|spineshatter"] = { 3, 3, -2, 104 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 36, 28, 228, 43 },
			["Mblol|spineshatter"] = { 36, 22, 111, 37 },
			["Quernx|spineshatter"] = { 31, 22, 8, 73 },
			["Stupidänimal|spineshatter"] = { 27, 18, 17, 1194 },
			["Jäädotx|spineshatter"] = { 17, 24, 90, 1053 },
			["Elizondax|spineshatter"] = { 27, 9, -40, 31 },
			["Guzimir|spineshatter"] = { 11, 13, 45, 1072 },
			["Corness|thunderstrike"] = { 7, 16, -27, 1325 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 1343 },
			["Clivv|spineshatter"] = { 5, 14, -92, 1393 },
			["Daisyqt|spineshatter"] = { 5, 14, -92, 1392 },
			["Icehell|spineshatter"] = { 13, 6, -61, 104 },
			["Nimmsi|thunderstrike"] = { 10, 8, -3, 15 },
			["Nosoxx|thunderstrike"] = { 8, 5, 60, 1438 },
			["Tchiin|thunderstrike"] = { 8, 5, 51, 1438 },
			["Luxani|spineshatter"] = { 3, 7, -30, 21 },
			["Mykaratist|spineshatter"] = { 8, 2, 136, 1004 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 1004 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 1364 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 1364 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 104 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 1313 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 1316 },
			["Kiirbylølz|thunderstrike"] = { 3, 5, -1, 1403 },
			["Milevabog|spineshatter"] = { 3, 5, -31, 1317 },
			["Nutcracky|spineshatter"] = { 4, 4, 13, 89 },
			["Skillexe|thunderstrike"] = { 3, 5, -4, 1403 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 1184 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 1184 },
			["Lôlgroundit|spineshatter"] = { 3, 3, -2, 104 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 1364 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 1184 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 1205 },
		},
	},
}

