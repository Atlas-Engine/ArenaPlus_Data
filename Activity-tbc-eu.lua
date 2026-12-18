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
	built = 1797562762,
	builtText = "2026-12-17 09:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Hurtie|spineshatter"] = { 8, 6, 8, 134 },
			["Zanven|spineshatter"] = { 8, 6, 8, 134 },
			["Mblol|spineshatter"] = { 2, 8, -60, 159 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 105 },
			["Riotx|spineshatter"] = { 5, 3, -8, 148 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 144 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 91 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 16, 47, 199 },
			["Daisyqt|spineshatter"] = { 19, 16, 47, 195 },
			["Hurtie|spineshatter"] = { 16, 11, 38, 134 },
			["Zanven|spineshatter"] = { 16, 11, 38, 134 },
			["Darkmid|spineshatter"] = { 20, 6, 86, 236 },
			["Palabola|spineshatter"] = { 20, 6, 183, 225 },
			["Orcabrina|spineshatter"] = { 7, 13, -103, 287 },
			["Sustanøn|spineshatter"] = { 7, 13, -103, 287 },
			["Carrado|spineshatter"] = { 8, 9, -56, 336 },
			["Izabelyrg|spineshatter"] = { 10, 7, 11, 225 },
			["Xexxi|spineshatter"] = { 8, 9, 21, 334 },
			["Mblol|spineshatter"] = { 3, 11, -94, 159 },
			["Bananagram|spineshatter"] = { 6, 7, -15, 290 },
			["Jaguár|spineshatter"] = { 6, 7, -18, 289 },
			["Iogaila|spineshatter"] = { 8, 3, 27, 296 },
			["Alisanne|spineshatter"] = { 9, 1, 66, 298 },
			["Sheezlong|spineshatter"] = { 9, 1, 66, 298 },
			["Elmiclo|spineshatter"] = { 3, 6, -31, 245 },
			["Swob|spineshatter"] = { 3, 6, -31, 245 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 105 },
			["Riotx|spineshatter"] = { 5, 3, -8, 148 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 144 },
			["Kiirbylølz|thunderstrike"] = { 3, 4, 24, 282 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 91 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 324 },
			["Oldp|spineshatter"] = { 2, 2, -1, 225 },
			["Instantv|spineshatter"] = { 2, 0, 6, 225 },
			["Zizzap|spineshatter"] = { 2, 0, 23, 359 },
			["Sonickan|thunderstrike"] = { 0, 1, -9, 225 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 16, 47, 199 },
			["Daisyqt|spineshatter"] = { 19, 16, 47, 195 },
			["Hurtie|spineshatter"] = { 16, 11, 38, 134 },
			["Palabola|spineshatter"] = { 20, 7, 177, 225 },
			["Zanven|spineshatter"] = { 16, 11, 38, 134 },
			["Darkmid|spineshatter"] = { 20, 6, 86, 236 },
			["Mblol|spineshatter"] = { 12, 12, -23, 159 },
			["Orcabrina|spineshatter"] = { 7, 14, -114, 287 },
			["Sustanøn|spineshatter"] = { 7, 14, -114, 287 },
			["Carrado|spineshatter"] = { 10, 10, -64, 336 },
			["Xexxi|spineshatter"] = { 10, 10, 29, 334 },
			["Eterminator|thunderstrike"] = { 14, 4, 68, 566 },
			["Izabelyrg|spineshatter"] = { 10, 7, 11, 225 },
			["Bananagram|spineshatter"] = { 6, 7, -15, 290 },
			["Jaguár|spineshatter"] = { 6, 7, -18, 289 },
			["Skullords|spineshatter"] = { 7, 6, -63, 585 },
			["Elmiclo|spineshatter"] = { 5, 6, -19, 245 },
			["Iogaila|spineshatter"] = { 8, 3, 27, 296 },
			["Swob|spineshatter"] = { 5, 6, -19, 245 },
			["Alisanne|spineshatter"] = { 9, 1, 66, 298 },
			["Pinkwidow|spineshatter"] = { 9, 1, 38, 444 },
			["Sheezlong|spineshatter"] = { 9, 1, 66, 298 },
			["Kiirbylølz|thunderstrike"] = { 5, 4, 57, 282 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 366 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 105 },
			["Riotx|spineshatter"] = { 5, 3, -8, 148 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 144 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 91 },
			["Zizzap|spineshatter"] = { 3, 4, -25, 359 },
			["Nimmsi|thunderstrike"] = { 5, 0, 26, 493 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 405 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 405 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 324 },
			["Oldp|spineshatter"] = { 2, 2, -1, 225 },
			["Sonickan|thunderstrike"] = { 0, 3, -25, 225 },
			["Instantv|spineshatter"] = { 2, 0, 6, 225 },
			["Lafaro|thunderstrike"] = { 0, 1, -14, 570 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 16, 47, 199 },
			["Daisyqt|spineshatter"] = { 19, 16, 47, 195 },
			["Hurtie|spineshatter"] = { 16, 11, 38, 134 },
			["Palabola|spineshatter"] = { 20, 7, 177, 225 },
			["Zanven|spineshatter"] = { 16, 11, 38, 134 },
			["Darkmid|spineshatter"] = { 20, 6, 86, 236 },
			["Mblol|spineshatter"] = { 12, 12, -23, 159 },
			["Orcabrina|spineshatter"] = { 7, 14, -114, 287 },
			["Sustanøn|spineshatter"] = { 7, 14, -114, 287 },
			["Carrado|spineshatter"] = { 10, 10, -64, 336 },
			["Xexxi|spineshatter"] = { 10, 10, 29, 334 },
			["Eterminator|thunderstrike"] = { 14, 4, 68, 566 },
			["Izabelyrg|spineshatter"] = { 10, 7, 11, 225 },
			["Bananagram|spineshatter"] = { 6, 7, -15, 290 },
			["Jaguár|spineshatter"] = { 6, 7, -18, 289 },
			["Skullords|spineshatter"] = { 7, 6, -63, 585 },
			["Elmiclo|spineshatter"] = { 5, 6, -19, 245 },
			["Iogaila|spineshatter"] = { 8, 3, 27, 296 },
			["Swob|spineshatter"] = { 5, 6, -19, 245 },
			["Alisanne|spineshatter"] = { 9, 1, 66, 298 },
			["Pinkwidow|spineshatter"] = { 9, 1, 38, 444 },
			["Sheezlong|spineshatter"] = { 9, 1, 66, 298 },
			["Kiirbylølz|thunderstrike"] = { 5, 4, 57, 282 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 366 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 105 },
			["Riotx|spineshatter"] = { 5, 3, -8, 148 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 144 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 91 },
			["Zizzap|spineshatter"] = { 3, 4, -25, 359 },
			["Nimmsi|thunderstrike"] = { 5, 0, 26, 493 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 405 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 405 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 324 },
			["Oldp|spineshatter"] = { 2, 2, -1, 225 },
			["Sonickan|thunderstrike"] = { 0, 3, -25, 225 },
			["Instantv|spineshatter"] = { 2, 0, 6, 225 },
			["Cyklarn|spineshatter"] = { 0, 1, -6, 765 },
			["Lafaro|thunderstrike"] = { 0, 1, -14, 570 },
			["Queueterror|spineshatter"] = { 1, 0, 5, 840 },
			["Quzy|spineshatter"] = { 1, 0, 5, 832 },
			["Shifting|spineshatter"] = { 0, 1, -4, 765 },
		},
	},
}

