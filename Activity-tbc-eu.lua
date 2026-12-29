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
	built = 1798541959,
	builtText = "2026-12-29 05:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 29, 0, 550 },
			["Daisyqt|spineshatter"] = { 25, 29, 0, 537 },
			["Quzy|spineshatter"] = { 28, 20, -129, 691 },
			["Пиноккио|anniversary"] = { 23, 19, -18, 555 },
			["Mblol|spineshatter"] = { 22, 13, 4, 557 },
			["Noope|spineshatter"] = { 15, 13, 196, 588 },
			["Zeby|spineshatter"] = { 15, 13, -79, 587 },
			["Сократ|anniversary"] = { 18, 10, 62, 556 },
			["Fbiopenop|spineshatter"] = { 12, 7, 14, 557 },
			["Guzimir|spineshatter"] = { 10, 7, 43, 691 },
			["Nutcracky|spineshatter"] = { 2, 8, -66, 704 },
			["Pearon|spineshatter"] = { 6, 4, 19, 620 },
			["Spartanvx|spineshatter"] = { 4, 6, -46, 704 },
			["Togt|spineshatter"] = { 6, 4, 19, 619 },
			["Amadeeus|spineshatter"] = { 2, 5, -32, 704 },
			["Batsingo|spineshatter"] = { 2, 5, -20, 704 },
			["Enhbeastx|spineshatter"] = { 3, 4, 1, 645 },
			["Queterror|spineshatter"] = { 3, 3, -14, 691 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 29, 0, 550 },
			["Daisyqt|spineshatter"] = { 25, 29, 0, 537 },
			["Mblol|spineshatter"] = { 36, 18, 73, 557 },
			["Quzy|spineshatter"] = { 28, 20, -129, 691 },
			["Пиноккио|anniversary"] = { 23, 19, -18, 555 },
			["Сократ|anniversary"] = { 23, 19, -18, 556 },
			["Zeby|spineshatter"] = { 21, 17, -155, 587 },
			["Fbiopenop|spineshatter"] = { 24, 10, 124, 557 },
			["Noope|spineshatter"] = { 15, 13, 196, 588 },
			["Crazybloom|spineshatter"] = { 15, 6, 203, 756 },
			["Guzimir|spineshatter"] = { 12, 8, 51, 691 },
			["Darkmid|spineshatter"] = { 7, 12, -73, 766 },
			["Mdmaxlockx|spineshatter"] = { 7, 11, -48, 884 },
			["Nimmsi|thunderstrike"] = { 10, 8, -3, 975 },
			["Nutcracky|spineshatter"] = { 6, 12, -53, 704 },
			["Phukkhislife|thunderstrike"] = { 10, 8, 1, 944 },
			["Elizondax|spineshatter"] = { 9, 7, -69, 990 },
			["Icehell|spineshatter"] = { 9, 7, -69, 884 },
			["Queterror|spineshatter"] = { 9, 7, 4, 691 },
			["Imgæy|spineshatter"] = { 7, 6, -16, 814 },
			["Nosoxx|thunderstrike"] = { 7, 6, 22, 884 },
			["Primár|spineshatter"] = { 7, 6, -13, 814 },
			["Tchiin|thunderstrike"] = { 7, 6, 16, 884 },
			["Iogaila|spineshatter"] = { 4, 6, -13, 795 },
			["Luxani|spineshatter"] = { 3, 7, -30, 981 },
			["Mymétis|spineshatter"] = { 8, 2, 47, 884 },
			["Pearon|spineshatter"] = { 6, 4, 19, 620 },
			["Spartanvx|spineshatter"] = { 4, 6, -46, 704 },
			["Stupidänimal|spineshatter"] = { 6, 4, -23, 741 },
			["Tìes|spineshatter"] = { 6, 4, -6, 731 },
			["Togt|spineshatter"] = { 6, 4, 19, 619 },
			["Weavex|spineshatter"] = { 3, 7, -27, 909 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 1064 },
			["Matteex|spineshatter"] = { 5, 4, 33, 759 },
			["Abyzctrl|spineshatter"] = { 4, 4, -16, 960 },
			["Lôlgroundit|spineshatter"] = { 4, 4, -2, 906 },
			["Quernx|spineshatter"] = { 4, 4, -2, 1033 },
			["Scratm|spineshatter"] = { 3, 5, -66, 884 },
			["Amadeeus|spineshatter"] = { 2, 5, -32, 704 },
			["Batsingo|spineshatter"] = { 2, 5, -20, 704 },
			["Enhbeastx|spineshatter"] = { 3, 4, 1, 645 },
			["Chimas|spineshatter"] = { 0, 5, 0, 723 },
			["Koeter|spineshatter"] = { 3, 0, 18, 890 },
			["Tamár|spineshatter"] = { 3, 0, 19, 890 },
		},
	},
}

