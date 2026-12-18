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
	built = 1797627562,
	builtText = "2026-12-18 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 15, 2, 73, 45 },
			["Thadoraa|spineshatter"] = { 15, 2, 99, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 15, 2, 73, 45 },
			["Thadoraa|spineshatter"] = { 15, 2, 99, 45 },
			["Skullords|spineshatter"] = { 5, 5, -42, 121 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 15, 2, 73, 45 },
			["Thadoraa|spineshatter"] = { 15, 2, 99, 45 },
			["Skullords|spineshatter"] = { 5, 5, -42, 121 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 15, 2, 73, 45 },
			["Thadoraa|spineshatter"] = { 15, 2, 99, 45 },
			["Skullords|spineshatter"] = { 7, 6, -49, 121 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 16, 47, 1279 },
			["Daisyqt|spineshatter"] = { 19, 16, 47, 1275 },
			["Mblol|spineshatter"] = { 18, 13, -21, 45 },
			["Hurtie|spineshatter"] = { 16, 11, 38, 1214 },
			["Zanven|spineshatter"] = { 16, 11, 38, 1214 },
			["Darkmid|spineshatter"] = { 20, 6, 86, 1316 },
			["Palabola|spineshatter"] = { 20, 6, 183, 1305 },
			["Orcabrina|spineshatter"] = { 7, 13, -103, 1367 },
			["Sustanøn|spineshatter"] = { 7, 13, -103, 1367 },
			["Carrado|spineshatter"] = { 8, 9, -56, 1416 },
			["Izabelyrg|spineshatter"] = { 10, 7, 11, 1305 },
			["Thadoraa|spineshatter"] = { 15, 2, 99, 45 },
			["Xexxi|spineshatter"] = { 8, 9, 21, 1414 },
			["Bananagram|spineshatter"] = { 6, 7, -15, 1370 },
			["Jaguár|spineshatter"] = { 6, 7, -18, 1369 },
			["Skullords|spineshatter"] = { 7, 6, -49, 121 },
			["Iogaila|spineshatter"] = { 8, 3, 27, 1376 },
			["Alisanne|spineshatter"] = { 9, 1, 66, 1378 },
			["Sheezlong|spineshatter"] = { 9, 1, 66, 1378 },
			["Elmiclo|spineshatter"] = { 3, 6, -31, 1325 },
			["Swob|spineshatter"] = { 3, 6, -31, 1325 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 1185 },
			["Riotx|spineshatter"] = { 5, 3, -8, 1228 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 1224 },
			["Kiirbylølz|thunderstrike"] = { 3, 4, 24, 1362 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 1171 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 1404 },
			["Oldp|spineshatter"] = { 2, 2, -1, 1305 },
			["Instantv|spineshatter"] = { 2, 0, 6, 1305 },
			["Zizzap|spineshatter"] = { 2, 0, 23, 1439 },
		},
	},
}

