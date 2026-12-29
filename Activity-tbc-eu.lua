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
	built = 1798527557,
	builtText = "2026-12-29 01:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 8, 15, -52, 310 },
			["Daisyqt|spineshatter"] = { 8, 15, -52, 297 },
			["Fbiopenop|spineshatter"] = { 12, 7, 14, 317 },
			["Mblol|spineshatter"] = { 12, 7, -5, 317 },
			["Пиноккио|anniversary"] = { 11, 8, 25, 315 },
			["Сократ|anniversary"] = { 11, 8, 25, 316 },
			["Noope|spineshatter"] = { 8, 10, 68, 348 },
			["Zeby|spineshatter"] = { 8, 8, -34, 347 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 29, 0, 310 },
			["Daisyqt|spineshatter"] = { 25, 29, 0, 297 },
			["Quzy|spineshatter"] = { 28, 20, -129, 451 },
			["Пиноккио|anniversary"] = { 23, 19, -18, 315 },
			["Сократ|anniversary"] = { 23, 19, -18, 316 },
			["Mblol|spineshatter"] = { 24, 15, -11, 317 },
			["Zeby|spineshatter"] = { 21, 17, -155, 347 },
			["Noope|spineshatter"] = { 15, 13, 196, 348 },
			["Crazybloom|spineshatter"] = { 15, 6, 203, 516 },
			["Guzimir|spineshatter"] = { 12, 8, 51, 451 },
			["Darkmid|spineshatter"] = { 7, 12, -73, 526 },
			["Fbiopenop|spineshatter"] = { 12, 7, 14, 317 },
			["Mdmaxlockx|spineshatter"] = { 7, 11, -48, 644 },
			["Phukkhislife|thunderstrike"] = { 10, 8, 1, 704 },
			["Queterror|spineshatter"] = { 9, 7, 4, 451 },
			["Imgæy|spineshatter"] = { 7, 6, -16, 574 },
			["Nosoxx|thunderstrike"] = { 7, 6, 22, 644 },
			["Primár|spineshatter"] = { 7, 6, -13, 574 },
			["Tchiin|thunderstrike"] = { 7, 6, 16, 644 },
			["Iogaila|spineshatter"] = { 4, 6, -13, 555 },
			["Mymétis|spineshatter"] = { 8, 2, 47, 644 },
			["Nutcracky|spineshatter"] = { 2, 8, -66, 464 },
			["Pearon|spineshatter"] = { 6, 4, 19, 380 },
			["Spartanvx|spineshatter"] = { 4, 6, -46, 464 },
			["Stupidänimal|spineshatter"] = { 6, 4, -23, 501 },
			["Tìes|spineshatter"] = { 6, 4, -6, 491 },
			["Togt|spineshatter"] = { 6, 4, 19, 379 },
			["Weavex|spineshatter"] = { 3, 7, -27, 669 },
			["Matteex|spineshatter"] = { 5, 4, 33, 518 },
			["Abyzctrl|spineshatter"] = { 4, 4, -16, 720 },
			["Icehell|spineshatter"] = { 5, 3, -10, 644 },
			["Scratm|spineshatter"] = { 3, 5, -66, 644 },
			["Amadeeus|spineshatter"] = { 2, 5, -32, 464 },
			["Batsingo|spineshatter"] = { 2, 5, -20, 464 },
			["Enhbeastx|spineshatter"] = { 3, 4, 1, 405 },
			["Chimas|spineshatter"] = { 0, 5, 0, 483 },
			["Koeter|spineshatter"] = { 3, 0, 18, 650 },
			["Tamár|spineshatter"] = { 3, 0, 19, 650 },
			["Lôlgroundit|spineshatter"] = { 1, 1, 0, 666 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 29, 0, 310 },
			["Daisyqt|spineshatter"] = { 25, 29, 0, 297 },
			["Mblol|spineshatter"] = { 36, 18, 73, 317 },
			["Quzy|spineshatter"] = { 28, 20, -129, 451 },
			["Пиноккио|anniversary"] = { 23, 19, -18, 315 },
			["Сократ|anniversary"] = { 23, 19, -18, 316 },
			["Zeby|spineshatter"] = { 21, 17, -155, 347 },
			["Fbiopenop|spineshatter"] = { 24, 10, 124, 317 },
			["Noope|spineshatter"] = { 15, 13, 196, 348 },
			["Crazybloom|spineshatter"] = { 15, 6, 203, 516 },
			["Guzimir|spineshatter"] = { 12, 8, 51, 451 },
			["Darkmid|spineshatter"] = { 7, 12, -73, 526 },
			["Mdmaxlockx|spineshatter"] = { 7, 11, -48, 644 },
			["Nimmsi|thunderstrike"] = { 10, 8, -3, 735 },
			["Nutcracky|spineshatter"] = { 6, 12, -53, 464 },
			["Phukkhislife|thunderstrike"] = { 10, 8, 1, 704 },
			["Elizondax|spineshatter"] = { 9, 7, -69, 750 },
			["Icehell|spineshatter"] = { 9, 7, -69, 644 },
			["Queterror|spineshatter"] = { 9, 7, 4, 451 },
			["Imgæy|spineshatter"] = { 7, 6, -16, 574 },
			["Nosoxx|thunderstrike"] = { 7, 6, 22, 644 },
			["Primár|spineshatter"] = { 7, 6, -13, 574 },
			["Tchiin|thunderstrike"] = { 7, 6, 16, 644 },
			["Iogaila|spineshatter"] = { 4, 6, -13, 555 },
			["Luxani|spineshatter"] = { 3, 7, -30, 741 },
			["Mymétis|spineshatter"] = { 8, 2, 47, 644 },
			["Pearon|spineshatter"] = { 6, 4, 19, 380 },
			["Spartanvx|spineshatter"] = { 4, 6, -46, 464 },
			["Stupidänimal|spineshatter"] = { 6, 4, -23, 501 },
			["Tìes|spineshatter"] = { 6, 4, -6, 491 },
			["Togt|spineshatter"] = { 6, 4, 19, 379 },
			["Weavex|spineshatter"] = { 3, 7, -27, 669 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 824 },
			["Matteex|spineshatter"] = { 5, 4, 33, 518 },
			["Abyzctrl|spineshatter"] = { 4, 4, -16, 720 },
			["Lôlgroundit|spineshatter"] = { 4, 4, -2, 666 },
			["Quernx|spineshatter"] = { 4, 4, -2, 793 },
			["Scratm|spineshatter"] = { 3, 5, -66, 644 },
			["Amadeeus|spineshatter"] = { 2, 5, -32, 464 },
			["Batsingo|spineshatter"] = { 2, 5, -20, 464 },
			["Enhbeastx|spineshatter"] = { 3, 4, 1, 405 },
			["Chimas|spineshatter"] = { 0, 5, 0, 483 },
			["Koeter|spineshatter"] = { 3, 0, 18, 650 },
			["Tamár|spineshatter"] = { 3, 0, 19, 650 },
		},
	},
}

