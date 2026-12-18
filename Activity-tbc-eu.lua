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
	built = 1797566360,
	builtText = "2026-12-17 10:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 165 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 151 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Daisyqt|spineshatter"] = { 19, 16, 47, 255 },
			["Hurtie|spineshatter"] = { 16, 11, 38, 194 },
			["Zanven|spineshatter"] = { 16, 11, 38, 194 },
			["Darkmid|spineshatter"] = { 20, 6, 86, 296 },
			["Palabola|spineshatter"] = { 20, 6, 183, 285 },
			["Clivv|spineshatter"] = { 11, 13, -19, 259 },
			["Orcabrina|spineshatter"] = { 7, 13, -103, 347 },
			["Sustanøn|spineshatter"] = { 7, 13, -103, 347 },
			["Izabelyrg|spineshatter"] = { 10, 7, 11, 285 },
			["Mblol|spineshatter"] = { 3, 11, -94, 219 },
			["Bananagram|spineshatter"] = { 6, 7, -15, 350 },
			["Jaguár|spineshatter"] = { 6, 7, -18, 349 },
			["Iogaila|spineshatter"] = { 8, 3, 27, 356 },
			["Alisanne|spineshatter"] = { 9, 1, 66, 358 },
			["Sheezlong|spineshatter"] = { 9, 1, 66, 358 },
			["Elmiclo|spineshatter"] = { 3, 6, -31, 305 },
			["Swob|spineshatter"] = { 3, 6, -31, 305 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 165 },
			["Riotx|spineshatter"] = { 5, 3, -8, 208 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 204 },
			["Kiirbylølz|thunderstrike"] = { 3, 4, 24, 342 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 151 },
			["Oldp|spineshatter"] = { 2, 2, -1, 285 },
			["Instantv|spineshatter"] = { 2, 0, 6, 285 },
			["Sonickan|thunderstrike"] = { 0, 1, -9, 285 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 16, 47, 259 },
			["Daisyqt|spineshatter"] = { 19, 16, 47, 255 },
			["Hurtie|spineshatter"] = { 16, 11, 38, 194 },
			["Palabola|spineshatter"] = { 20, 7, 177, 285 },
			["Zanven|spineshatter"] = { 16, 11, 38, 194 },
			["Darkmid|spineshatter"] = { 20, 6, 86, 296 },
			["Mblol|spineshatter"] = { 12, 12, -23, 219 },
			["Orcabrina|spineshatter"] = { 7, 14, -114, 347 },
			["Sustanøn|spineshatter"] = { 7, 14, -114, 347 },
			["Carrado|spineshatter"] = { 10, 10, -64, 396 },
			["Xexxi|spineshatter"] = { 10, 10, 29, 394 },
			["Eterminator|thunderstrike"] = { 14, 4, 68, 626 },
			["Izabelyrg|spineshatter"] = { 10, 7, 11, 285 },
			["Bananagram|spineshatter"] = { 6, 7, -15, 350 },
			["Jaguár|spineshatter"] = { 6, 7, -18, 349 },
			["Skullords|spineshatter"] = { 7, 6, -63, 645 },
			["Iogaila|spineshatter"] = { 8, 3, 27, 356 },
			["Alisanne|spineshatter"] = { 9, 1, 66, 358 },
			["Pinkwidow|spineshatter"] = { 9, 1, 38, 504 },
			["Sheezlong|spineshatter"] = { 9, 1, 66, 358 },
			["Elmiclo|spineshatter"] = { 3, 6, -31, 305 },
			["Kiirbylølz|thunderstrike"] = { 5, 4, 57, 342 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 426 },
			["Swob|spineshatter"] = { 3, 6, -31, 305 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 165 },
			["Riotx|spineshatter"] = { 5, 3, -8, 208 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 204 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 151 },
			["Zizzap|spineshatter"] = { 3, 4, -25, 419 },
			["Nimmsi|thunderstrike"] = { 5, 0, 26, 553 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 465 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 465 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 384 },
			["Oldp|spineshatter"] = { 2, 2, -1, 285 },
			["Sonickan|thunderstrike"] = { 0, 3, -25, 285 },
			["Instantv|spineshatter"] = { 2, 0, 6, 285 },
			["Lafaro|thunderstrike"] = { 0, 1, -14, 630 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 16, 47, 259 },
			["Daisyqt|spineshatter"] = { 19, 16, 47, 255 },
			["Hurtie|spineshatter"] = { 16, 11, 38, 194 },
			["Palabola|spineshatter"] = { 20, 7, 177, 285 },
			["Zanven|spineshatter"] = { 16, 11, 38, 194 },
			["Darkmid|spineshatter"] = { 20, 6, 86, 296 },
			["Mblol|spineshatter"] = { 12, 12, -23, 219 },
			["Orcabrina|spineshatter"] = { 7, 14, -114, 347 },
			["Sustanøn|spineshatter"] = { 7, 14, -114, 347 },
			["Carrado|spineshatter"] = { 10, 10, -64, 396 },
			["Xexxi|spineshatter"] = { 10, 10, 29, 394 },
			["Eterminator|thunderstrike"] = { 14, 4, 68, 626 },
			["Izabelyrg|spineshatter"] = { 10, 7, 11, 285 },
			["Bananagram|spineshatter"] = { 6, 7, -15, 350 },
			["Jaguár|spineshatter"] = { 6, 7, -18, 349 },
			["Skullords|spineshatter"] = { 7, 6, -63, 645 },
			["Elmiclo|spineshatter"] = { 5, 6, -19, 305 },
			["Iogaila|spineshatter"] = { 8, 3, 27, 356 },
			["Swob|spineshatter"] = { 5, 6, -19, 305 },
			["Alisanne|spineshatter"] = { 9, 1, 66, 358 },
			["Pinkwidow|spineshatter"] = { 9, 1, 38, 504 },
			["Sheezlong|spineshatter"] = { 9, 1, 66, 358 },
			["Kiirbylølz|thunderstrike"] = { 5, 4, 57, 342 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 426 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 165 },
			["Riotx|spineshatter"] = { 5, 3, -8, 208 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 204 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 151 },
			["Zizzap|spineshatter"] = { 3, 4, -25, 419 },
			["Nimmsi|thunderstrike"] = { 5, 0, 26, 553 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 465 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 465 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 384 },
			["Oldp|spineshatter"] = { 2, 2, -1, 285 },
			["Sonickan|thunderstrike"] = { 0, 3, -25, 285 },
			["Instantv|spineshatter"] = { 2, 0, 6, 285 },
			["Cyklarn|spineshatter"] = { 0, 1, -6, 825 },
			["Lafaro|thunderstrike"] = { 0, 1, -14, 630 },
			["Queueterror|spineshatter"] = { 1, 0, 5, 900 },
			["Quzy|spineshatter"] = { 1, 0, 5, 892 },
			["Shifting|spineshatter"] = { 0, 1, -4, 825 },
		},
	},
}

