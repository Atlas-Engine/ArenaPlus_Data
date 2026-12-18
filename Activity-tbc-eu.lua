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
	built = 1797620362,
	builtText = "2026-12-18 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 5, 4, -31, 12 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 5, 4, -31, 12 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 7, 5, -38, 12 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 7, 5, -38, 12 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 16, 47, 1159 },
			["Daisyqt|spineshatter"] = { 19, 16, 47, 1155 },
			["Hurtie|spineshatter"] = { 16, 11, 38, 1094 },
			["Palabola|spineshatter"] = { 20, 7, 177, 1185 },
			["Zanven|spineshatter"] = { 16, 11, 38, 1094 },
			["Darkmid|spineshatter"] = { 20, 6, 86, 1196 },
			["Mblol|spineshatter"] = { 12, 12, -23, 1119 },
			["Orcabrina|spineshatter"] = { 7, 14, -114, 1247 },
			["Sustanøn|spineshatter"] = { 7, 14, -114, 1247 },
			["Carrado|spineshatter"] = { 10, 10, -64, 1296 },
			["Xexxi|spineshatter"] = { 10, 10, 29, 1294 },
			["Izabelyrg|spineshatter"] = { 10, 7, 11, 1185 },
			["Bananagram|spineshatter"] = { 6, 7, -15, 1250 },
			["Jaguár|spineshatter"] = { 6, 7, -18, 1249 },
			["Skullords|spineshatter"] = { 7, 5, -38, 12 },
			["Iogaila|spineshatter"] = { 8, 3, 27, 1256 },
			["Alisanne|spineshatter"] = { 9, 1, 66, 1258 },
			["Pinkwidow|spineshatter"] = { 9, 1, 38, 1404 },
			["Sheezlong|spineshatter"] = { 9, 1, 66, 1258 },
			["Elmiclo|spineshatter"] = { 3, 6, -31, 1205 },
			["Kiirbylølz|thunderstrike"] = { 5, 4, 57, 1242 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 1326 },
			["Swob|spineshatter"] = { 3, 6, -31, 1205 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 1065 },
			["Riotx|spineshatter"] = { 5, 3, -8, 1108 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 1104 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 1051 },
			["Zizzap|spineshatter"] = { 3, 4, -25, 1319 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 1365 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 1365 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 1284 },
			["Oldp|spineshatter"] = { 2, 2, -1, 1185 },
			["Sonickan|thunderstrike"] = { 0, 3, -25, 1185 },
			["Instantv|spineshatter"] = { 2, 0, 6, 1185 },
		},
	},
}

