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
	built = 1798480763,
	builtText = "2026-12-28 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 7, 3, 26, 44 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 44 },
			["Elizondax|spineshatter"] = { 4, 4, -59, 44 },
			["Icehell|spineshatter"] = { 4, 4, -59, 44 },
			["Nutcracky|spineshatter"] = { 4, 4, 13, 29 },
			["Lôlgroundit|spineshatter"] = { 3, 3, -2, 44 },
			["Fbiopenop|spineshatter"] = { 3, 1, 23, 44 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 7, 3, 44, 44 },
			["Mblol|spineshatter"] = { 7, 3, 26, 44 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 44 },
			["Elizondax|spineshatter"] = { 4, 4, -59, 44 },
			["Icehell|spineshatter"] = { 4, 4, -59, 44 },
			["Nutcracky|spineshatter"] = { 4, 4, 13, 29 },
			["Lôlgroundit|spineshatter"] = { 3, 3, -2, 44 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 7, 3, 44, 44 },
			["Mblol|spineshatter"] = { 7, 3, 26, 44 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 44 },
			["Elizondax|spineshatter"] = { 4, 4, -59, 44 },
			["Icehell|spineshatter"] = { 4, 4, -59, 44 },
			["Nutcracky|spineshatter"] = { 4, 4, 13, 29 },
			["Lôlgroundit|spineshatter"] = { 3, 3, -2, 44 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 7, 3, 44, 44 },
			["Mblol|spineshatter"] = { 7, 3, 26, 44 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 44 },
			["Elizondax|spineshatter"] = { 4, 4, -59, 44 },
			["Icehell|spineshatter"] = { 4, 4, -59, 44 },
			["Nutcracky|spineshatter"] = { 4, 4, 13, 29 },
			["Lôlgroundit|spineshatter"] = { 3, 3, -2, 44 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 37, 30, 235, 44 },
			["Mblol|spineshatter"] = { 31, 22, 53, 44 },
			["Quernx|spineshatter"] = { 27, 18, 10, 1135 },
			["Stupidänimal|spineshatter"] = { 27, 18, 17, 1134 },
			["Jäädotx|spineshatter"] = { 17, 24, 90, 993 },
			["Elizondax|spineshatter"] = { 22, 6, -30, 44 },
			["Icehell|spineshatter"] = { 22, 6, -30, 44 },
			["Guzimir|spineshatter"] = { 11, 13, 45, 1012 },
			["Corness|thunderstrike"] = { 7, 16, -27, 1265 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 1283 },
			["Clivv|spineshatter"] = { 5, 14, -92, 1334 },
			["Daisyqt|spineshatter"] = { 5, 14, -92, 1332 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 1343 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 1343 },
			["Nosoxx|thunderstrike"] = { 8, 5, 60, 1378 },
			["Tchiin|thunderstrike"] = { 8, 5, 51, 1378 },
			["Milevabog|spineshatter"] = { 3, 8, -65, 1257 },
			["Mykaratist|spineshatter"] = { 8, 2, 136, 944 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 944 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 1304 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 1304 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 44 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 1253 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 1256 },
			["Nutcracky|spineshatter"] = { 4, 4, 13, 29 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 1124 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 1124 },
			["Lôlgroundit|spineshatter"] = { 3, 3, -2, 44 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 1304 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 1435 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 1124 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 1145 },
		},
	},
}

