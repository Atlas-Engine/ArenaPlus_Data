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
	built = 1797541158,
	builtText = "2026-12-17 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 9, 1, 71, 45 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 6 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 45 },
			["Zizzap|spineshatter"] = { 1, 4, -48, 45 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 45 },
			["Carrado|spineshatter"] = { 2, 1, -8, 45 },
			["Xexxi|spineshatter"] = { 2, 1, 8, 45 },
			["Kiirbylølz|thunderstrike"] = { 2, 0, 33, 45 },
			["Sonickan|thunderstrike"] = { 0, 2, -16, 45 },
			["Orcabrina|spineshatter"] = { 0, 1, -11, 45 },
			["Palabola|spineshatter"] = { 0, 1, -6, 45 },
			["Sustanøn|spineshatter"] = { 0, 1, -11, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 9, 1, 71, 45 },
			["Pinkwidow|spineshatter"] = { 9, 1, 38, 84 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 6 },
			["Nimmsi|thunderstrike"] = { 5, 0, 26, 133 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 45 },
			["Zizzap|spineshatter"] = { 1, 4, -48, 45 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 45 },
			["Carrado|spineshatter"] = { 2, 1, -8, 45 },
			["Xexxi|spineshatter"] = { 2, 1, 8, 45 },
			["Kiirbylølz|thunderstrike"] = { 2, 0, 33, 45 },
			["Sonickan|thunderstrike"] = { 0, 2, -16, 45 },
			["Orcabrina|spineshatter"] = { 0, 1, -11, 45 },
			["Palabola|spineshatter"] = { 0, 1, -6, 45 },
			["Sustanøn|spineshatter"] = { 0, 1, -11, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Eterminator|thunderstrike"] = { 14, 4, 68, 206 },
			["Skullords|spineshatter"] = { 7, 6, -63, 225 },
			["Mblol|spineshatter"] = { 9, 1, 71, 45 },
			["Pinkwidow|spineshatter"] = { 9, 1, 38, 84 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 6 },
			["Nimmsi|thunderstrike"] = { 5, 0, 26, 133 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 45 },
			["Zizzap|spineshatter"] = { 1, 4, -48, 45 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 45 },
			["Carrado|spineshatter"] = { 2, 1, -8, 45 },
			["Xexxi|spineshatter"] = { 2, 1, 8, 45 },
			["Elmiclo|spineshatter"] = { 2, 0, 12, 327 },
			["Kiirbylølz|thunderstrike"] = { 2, 0, 33, 45 },
			["Sonickan|thunderstrike"] = { 0, 2, -16, 45 },
			["Swob|spineshatter"] = { 2, 0, 12, 327 },
			["Lafaro|thunderstrike"] = { 0, 1, -14, 210 },
			["Orcabrina|spineshatter"] = { 0, 1, -11, 45 },
			["Palabola|spineshatter"] = { 0, 1, -6, 45 },
			["Sustanøn|spineshatter"] = { 0, 1, -11, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Eterminator|thunderstrike"] = { 14, 4, 68, 206 },
			["Skullords|spineshatter"] = { 7, 6, -63, 225 },
			["Mblol|spineshatter"] = { 9, 1, 71, 45 },
			["Pinkwidow|spineshatter"] = { 9, 1, 38, 84 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 6 },
			["Nimmsi|thunderstrike"] = { 5, 0, 26, 133 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 45 },
			["Zizzap|spineshatter"] = { 1, 4, -48, 45 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 45 },
			["Carrado|spineshatter"] = { 2, 1, -8, 45 },
			["Xexxi|spineshatter"] = { 2, 1, 8, 45 },
			["Elmiclo|spineshatter"] = { 2, 0, 12, 327 },
			["Kiirbylølz|thunderstrike"] = { 2, 0, 33, 45 },
			["Sonickan|thunderstrike"] = { 0, 2, -16, 45 },
			["Swob|spineshatter"] = { 2, 0, 12, 327 },
			["Cyklarn|spineshatter"] = { 0, 1, -6, 405 },
			["Lafaro|thunderstrike"] = { 0, 1, -14, 210 },
			["Orcabrina|spineshatter"] = { 0, 1, -11, 45 },
			["Palabola|spineshatter"] = { 0, 1, -6, 45 },
			["Queueterror|spineshatter"] = { 1, 0, 5, 480 },
			["Quzy|spineshatter"] = { 1, 0, 5, 472 },
			["Shifting|spineshatter"] = { 0, 1, -4, 405 },
			["Sustanøn|spineshatter"] = { 0, 1, -11, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 9, 10, 15, 1317 },
			["Clivv|spineshatter"] = { 10, 9, 27, 1272 },
			["Daisyqt|spineshatter"] = { 10, 9, 27, 1274 },
			["Eterminator|thunderstrike"] = { 14, 4, 68, 206 },
			["Geilegrânny|spineshatter"] = { 8, 9, -46, 1305 },
			["Bananagram|spineshatter"] = { 10, 6, 30, 1323 },
			["Jaguár|spineshatter"] = { 10, 6, 23, 1323 },
			["Skullords|spineshatter"] = { 7, 6, -63, 225 },
			["Aespo|spineshatter"] = { 7, 3, -30, 1386 },
			["Casperle|spineshatter"] = { 8, 2, 39, 1236 },
			["Koeter|spineshatter"] = { 8, 2, 21, 1250 },
			["Mblol|spineshatter"] = { 9, 1, 71, 45 },
			["Pinkwidow|spineshatter"] = { 9, 1, 38, 84 },
			["Sunodaix|spineshatter"] = { 7, 3, 7, 1386 },
			["Izabelyrg|spineshatter"] = { 5, 4, -8, 1338 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 6 },
			["Furrywurry|spineshatter"] = { 2, 3, 4, 1265 },
			["Henchlex|spineshatter"] = { 2, 3, -6, 1265 },
			["Nimmsi|thunderstrike"] = { 5, 0, 26, 133 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 45 },
			["Zizzap|spineshatter"] = { 1, 4, -48, 45 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 45 },
			["Carrado|spineshatter"] = { 2, 1, -8, 45 },
			["Xexxi|spineshatter"] = { 2, 1, 8, 45 },
			["Elmiclo|spineshatter"] = { 2, 0, 12, 327 },
			["Kiirbylølz|thunderstrike"] = { 2, 0, 33, 45 },
			["Sonickan|thunderstrike"] = { 0, 2, -16, 45 },
			["Swob|spineshatter"] = { 2, 0, 12, 327 },
			["Cyklarn|spineshatter"] = { 0, 1, -6, 405 },
			["Dadincoffin|thunderstrike"] = { 0, 1, -4, 1248 },
			["Dungdang|thunderstrike"] = { 0, 1, -4, 1125 },
			["Lafaro|thunderstrike"] = { 0, 1, -14, 210 },
			["Lôlgroundit|spineshatter"] = { 0, 1, -11, 1401 },
			["Orcabrina|spineshatter"] = { 0, 1, -11, 45 },
			["Palabola|spineshatter"] = { 0, 1, -6, 45 },
			["Queueterror|spineshatter"] = { 1, 0, 5, 480 },
			["Quzy|spineshatter"] = { 1, 0, 5, 472 },
			["Shifting|spineshatter"] = { 0, 1, -4, 405 },
			["Sustanøn|spineshatter"] = { 0, 1, -11, 45 },
			["Tomatohead|spineshatter"] = { 0, 1, -19, 1394 },
		},
	},
}

