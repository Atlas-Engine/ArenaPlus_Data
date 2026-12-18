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
	built = 1797616762,
	builtText = "2026-12-18 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 2, 1, -7, 225 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 2, 1, -7, 225 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 16, 47, 1099 },
			["Daisyqt|spineshatter"] = { 19, 16, 47, 1095 },
			["Hurtie|spineshatter"] = { 16, 11, 38, 1034 },
			["Palabola|spineshatter"] = { 20, 7, 177, 1125 },
			["Zanven|spineshatter"] = { 16, 11, 38, 1034 },
			["Darkmid|spineshatter"] = { 20, 6, 86, 1136 },
			["Mblol|spineshatter"] = { 12, 12, -23, 1059 },
			["Orcabrina|spineshatter"] = { 7, 14, -114, 1187 },
			["Sustanøn|spineshatter"] = { 7, 14, -114, 1187 },
			["Carrado|spineshatter"] = { 10, 10, -64, 1236 },
			["Xexxi|spineshatter"] = { 10, 10, 29, 1234 },
			["Izabelyrg|spineshatter"] = { 10, 7, 11, 1125 },
			["Bananagram|spineshatter"] = { 6, 7, -15, 1190 },
			["Jaguár|spineshatter"] = { 6, 7, -18, 1189 },
			["Iogaila|spineshatter"] = { 8, 3, 27, 1196 },
			["Alisanne|spineshatter"] = { 9, 1, 66, 1198 },
			["Pinkwidow|spineshatter"] = { 9, 1, 38, 1344 },
			["Sheezlong|spineshatter"] = { 9, 1, 66, 1198 },
			["Elmiclo|spineshatter"] = { 3, 6, -31, 1145 },
			["Kiirbylølz|thunderstrike"] = { 5, 4, 57, 1182 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 1266 },
			["Swob|spineshatter"] = { 3, 6, -31, 1145 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 1005 },
			["Riotx|spineshatter"] = { 5, 3, -8, 1048 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 1044 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 991 },
			["Zizzap|spineshatter"] = { 3, 4, -25, 1259 },
			["Nimmsi|thunderstrike"] = { 5, 0, 26, 1393 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 1305 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 1305 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 1224 },
			["Oldp|spineshatter"] = { 2, 2, -1, 1125 },
			["Skullords|spineshatter"] = { 2, 1, -7, 225 },
			["Sonickan|thunderstrike"] = { 0, 3, -25, 1125 },
			["Instantv|spineshatter"] = { 2, 0, 6, 1125 },
		},
	},
}

