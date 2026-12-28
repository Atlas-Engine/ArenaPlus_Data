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
	built = 1798487962,
	builtText = "2026-12-28 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Phukkhislife|thunderstrike"] = { 10, 8, 1, 44 },
			["Weavex|spineshatter"] = { 3, 7, -27, 9 },
			["Zeby|spineshatter"] = { 6, 4, -76, 7 },
			["Guzimir|spineshatter"] = { 2, 1, 8, 52 },
			["Mblol|spineshatter"] = { 2, 1, -2, 53 },
			["Lôlgroundit|spineshatter"] = { 1, 1, 0, 6 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 14, 4, 82, 53 },
			["Nimmsi|thunderstrike"] = { 10, 8, -3, 75 },
			["Phukkhislife|thunderstrike"] = { 10, 8, 1, 44 },
			["Elizondax|spineshatter"] = { 9, 7, -69, 91 },
			["Luxani|spineshatter"] = { 3, 7, -30, 81 },
			["Weavex|spineshatter"] = { 3, 7, -27, 9 },
			["Zeby|spineshatter"] = { 6, 4, -76, 7 },
			["Fbiopenop|spineshatter"] = { 8, 1, 89, 103 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 164 },
			["Abyzctrl|spineshatter"] = { 4, 4, -16, 60 },
			["Icehell|spineshatter"] = { 4, 4, -59, 164 },
			["Lôlgroundit|spineshatter"] = { 4, 4, -2, 6 },
			["Nutcracky|spineshatter"] = { 4, 4, 13, 149 },
			["Quernx|spineshatter"] = { 4, 4, -2, 133 },
			["Guzimir|spineshatter"] = { 2, 1, 8, 52 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 14, 4, 82, 53 },
			["Nimmsi|thunderstrike"] = { 10, 8, -3, 75 },
			["Phukkhislife|thunderstrike"] = { 10, 8, 1, 44 },
			["Elizondax|spineshatter"] = { 9, 7, -69, 91 },
			["Fbiopenop|spineshatter"] = { 12, 3, 110, 103 },
			["Luxani|spineshatter"] = { 3, 7, -30, 81 },
			["Weavex|spineshatter"] = { 3, 7, -27, 9 },
			["Zeby|spineshatter"] = { 6, 4, -76, 7 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 164 },
			["Abyzctrl|spineshatter"] = { 4, 4, -16, 60 },
			["Icehell|spineshatter"] = { 4, 4, -59, 164 },
			["Lôlgroundit|spineshatter"] = { 4, 4, -2, 6 },
			["Nutcracky|spineshatter"] = { 4, 4, 13, 149 },
			["Quernx|spineshatter"] = { 4, 4, -2, 133 },
			["Guzimir|spineshatter"] = { 2, 1, 8, 52 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 14, 4, 82, 53 },
			["Nimmsi|thunderstrike"] = { 10, 8, -3, 75 },
			["Phukkhislife|thunderstrike"] = { 10, 8, 1, 44 },
			["Elizondax|spineshatter"] = { 9, 7, -69, 91 },
			["Fbiopenop|spineshatter"] = { 12, 3, 110, 103 },
			["Luxani|spineshatter"] = { 3, 7, -30, 81 },
			["Weavex|spineshatter"] = { 3, 7, -27, 9 },
			["Zeby|spineshatter"] = { 6, 4, -76, 7 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 164 },
			["Abyzctrl|spineshatter"] = { 4, 4, -16, 60 },
			["Icehell|spineshatter"] = { 4, 4, -59, 164 },
			["Lôlgroundit|spineshatter"] = { 4, 4, -2, 6 },
			["Nutcracky|spineshatter"] = { 4, 4, 13, 149 },
			["Quernx|spineshatter"] = { 4, 4, -2, 133 },
			["Guzimir|spineshatter"] = { 2, 1, 8, 52 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 36, 28, 228, 103 },
			["Mblol|spineshatter"] = { 38, 23, 109, 53 },
			["Quernx|spineshatter"] = { 31, 22, 8, 133 },
			["Stupidänimal|spineshatter"] = { 27, 18, 17, 1254 },
			["Jäädotx|spineshatter"] = { 17, 24, 90, 1113 },
			["Elizondax|spineshatter"] = { 27, 9, -40, 91 },
			["Guzimir|spineshatter"] = { 13, 14, 53, 52 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 1403 },
			["Icehell|spineshatter"] = { 13, 6, -61, 164 },
			["Nimmsi|thunderstrike"] = { 10, 8, -3, 75 },
			["Phukkhislife|thunderstrike"] = { 10, 8, 1, 44 },
			["Luxani|spineshatter"] = { 3, 7, -30, 81 },
			["Mykaratist|spineshatter"] = { 8, 2, 136, 1064 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 1064 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 1424 },
			["Weavex|spineshatter"] = { 3, 7, -27, 9 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 1424 },
			["Zeby|spineshatter"] = { 6, 4, -76, 7 },
			["Corness|thunderstrike"] = { 2, 7, -5, 1385 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 164 },
			["Abyzctrl|spineshatter"] = { 4, 4, -16, 60 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 1373 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 1376 },
			["Lôlgroundit|spineshatter"] = { 4, 4, -2, 6 },
			["Milevabog|spineshatter"] = { 3, 5, -31, 1377 },
			["Nutcracky|spineshatter"] = { 4, 4, 13, 149 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 1244 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 1244 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 1424 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 1244 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 1265 },
		},
	},
}

