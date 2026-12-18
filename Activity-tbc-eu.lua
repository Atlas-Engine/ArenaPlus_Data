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
	built = 1797609559,
	builtText = "2026-12-18 10:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 2, 1, -7, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 2, 1, -7, 105 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 2, 1, -7, 105 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 16, 47, 979 },
			["Daisyqt|spineshatter"] = { 19, 16, 47, 975 },
			["Hurtie|spineshatter"] = { 16, 11, 38, 914 },
			["Palabola|spineshatter"] = { 20, 7, 177, 1005 },
			["Zanven|spineshatter"] = { 16, 11, 38, 914 },
			["Darkmid|spineshatter"] = { 20, 6, 86, 1016 },
			["Mblol|spineshatter"] = { 12, 12, -23, 939 },
			["Orcabrina|spineshatter"] = { 7, 14, -114, 1067 },
			["Sustanøn|spineshatter"] = { 7, 14, -114, 1067 },
			["Carrado|spineshatter"] = { 10, 10, -64, 1116 },
			["Xexxi|spineshatter"] = { 10, 10, 29, 1114 },
			["Eterminator|thunderstrike"] = { 14, 4, 68, 1346 },
			["Izabelyrg|spineshatter"] = { 10, 7, 11, 1005 },
			["Skullords|spineshatter"] = { 9, 7, -70, 105 },
			["Bananagram|spineshatter"] = { 6, 7, -15, 1070 },
			["Jaguár|spineshatter"] = { 6, 7, -18, 1069 },
			["Iogaila|spineshatter"] = { 8, 3, 27, 1076 },
			["Alisanne|spineshatter"] = { 9, 1, 66, 1078 },
			["Pinkwidow|spineshatter"] = { 9, 1, 38, 1224 },
			["Sheezlong|spineshatter"] = { 9, 1, 66, 1078 },
			["Elmiclo|spineshatter"] = { 3, 6, -31, 1025 },
			["Kiirbylølz|thunderstrike"] = { 5, 4, 57, 1062 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 1146 },
			["Swob|spineshatter"] = { 3, 6, -31, 1025 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 885 },
			["Riotx|spineshatter"] = { 5, 3, -8, 928 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 924 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 871 },
			["Zizzap|spineshatter"] = { 3, 4, -25, 1139 },
			["Nimmsi|thunderstrike"] = { 5, 0, 26, 1273 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 1185 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 1185 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 1104 },
			["Oldp|spineshatter"] = { 2, 2, -1, 1005 },
			["Sonickan|thunderstrike"] = { 0, 3, -25, 1005 },
			["Instantv|spineshatter"] = { 2, 0, 6, 1005 },
			["Lafaro|thunderstrike"] = { 0, 1, -14, 1350 },
		},
	},
}

