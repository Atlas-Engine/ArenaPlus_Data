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
	built = 1797623957,
	builtText = "2026-12-18 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 5, 5, -42, 61 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 7, 6, -49, 61 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 7, 6, -49, 61 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 16, 47, 1219 },
			["Daisyqt|spineshatter"] = { 19, 16, 47, 1214 },
			["Hurtie|spineshatter"] = { 16, 11, 38, 1154 },
			["Palabola|spineshatter"] = { 20, 7, 177, 1245 },
			["Zanven|spineshatter"] = { 16, 11, 38, 1154 },
			["Darkmid|spineshatter"] = { 20, 6, 86, 1256 },
			["Mblol|spineshatter"] = { 12, 12, -23, 1179 },
			["Orcabrina|spineshatter"] = { 7, 14, -114, 1307 },
			["Sustanøn|spineshatter"] = { 7, 14, -114, 1307 },
			["Carrado|spineshatter"] = { 10, 10, -64, 1356 },
			["Xexxi|spineshatter"] = { 10, 10, 29, 1354 },
			["Izabelyrg|spineshatter"] = { 10, 7, 11, 1245 },
			["Bananagram|spineshatter"] = { 6, 7, -15, 1310 },
			["Jaguár|spineshatter"] = { 6, 7, -18, 1309 },
			["Skullords|spineshatter"] = { 7, 6, -49, 61 },
			["Iogaila|spineshatter"] = { 8, 3, 27, 1316 },
			["Alisanne|spineshatter"] = { 9, 1, 66, 1318 },
			["Sheezlong|spineshatter"] = { 9, 1, 66, 1318 },
			["Elmiclo|spineshatter"] = { 3, 6, -31, 1265 },
			["Kiirbylølz|thunderstrike"] = { 5, 4, 57, 1302 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 1386 },
			["Swob|spineshatter"] = { 3, 6, -31, 1265 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 1125 },
			["Riotx|spineshatter"] = { 5, 3, -8, 1168 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 1164 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 1111 },
			["Zizzap|spineshatter"] = { 3, 4, -25, 1379 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 1425 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 1425 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 1344 },
			["Oldp|spineshatter"] = { 2, 2, -1, 1245 },
			["Sonickan|thunderstrike"] = { 0, 3, -25, 1245 },
			["Instantv|spineshatter"] = { 2, 0, 6, 1245 },
		},
	},
}

