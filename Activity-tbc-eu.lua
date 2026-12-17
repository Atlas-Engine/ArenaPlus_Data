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
	built = 1797465559,
	builtText = "2026-12-16 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 9, 10, 15, 57 },
			["Clivv|spineshatter"] = { 10, 9, 27, 12 },
			["Daisyqt|spineshatter"] = { 10, 9, 27, 14 },
			["Geilegrânny|spineshatter"] = { 8, 9, -46, 45 },
			["Casperle|spineshatter"] = { 2, 1, 5, 45 },
			["Koeter|spineshatter"] = { 2, 1, -1, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 9, 10, 15, 57 },
			["Clivv|spineshatter"] = { 10, 9, 27, 12 },
			["Daisyqt|spineshatter"] = { 10, 9, 27, 14 },
			["Geilegrânny|spineshatter"] = { 8, 9, -46, 45 },
			["Bananagram|spineshatter"] = { 10, 6, 30, 63 },
			["Jaguár|spineshatter"] = { 10, 6, 23, 63 },
			["Aespo|spineshatter"] = { 7, 3, -30, 126 },
			["Sunodaix|spineshatter"] = { 7, 3, 7, 126 },
			["Izabelyrg|spineshatter"] = { 5, 4, -8, 78 },
			["Casperle|spineshatter"] = { 2, 1, 5, 45 },
			["Koeter|spineshatter"] = { 2, 1, -1, 45 },
			["Lôlgroundit|spineshatter"] = { 0, 1, -11, 141 },
			["Tomatohead|spineshatter"] = { 0, 1, -19, 134 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 11, 11, -71, 78 },
			["Brubru|spineshatter"] = { 10, 11, 4, 57 },
			["Clivv|spineshatter"] = { 10, 9, 27, 12 },
			["Daisyqt|spineshatter"] = { 10, 9, 27, 14 },
			["Geilegrânny|spineshatter"] = { 8, 9, -46, 45 },
			["Bananagram|spineshatter"] = { 10, 6, 30, 63 },
			["Jaguár|spineshatter"] = { 10, 6, 23, 63 },
			["Aespo|spineshatter"] = { 7, 3, -30, 126 },
			["Sunodaix|spineshatter"] = { 7, 3, 7, 126 },
			["Nosoxx|thunderstrike"] = { 5, 4, 20, 233 },
			["Sonickan|thunderstrike"] = { 5, 4, 17, 227 },
			["Nutcracky|spineshatter"] = { 4, 2, 10, 227 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 218 },
			["Casperle|spineshatter"] = { 2, 1, 5, 45 },
			["Koeter|spineshatter"] = { 2, 1, -1, 45 },
			["Lôlgroundit|spineshatter"] = { 0, 1, -11, 141 },
			["Skullords|spineshatter"] = { 1, 0, 10, 225 },
			["Tomatohead|spineshatter"] = { 0, 1, -19, 134 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 12, 11, -62, 78 },
			["Brubru|spineshatter"] = { 10, 12, -8, 57 },
			["Clivv|spineshatter"] = { 10, 9, 27, 12 },
			["Daisyqt|spineshatter"] = { 10, 9, 27, 14 },
			["Geilegrânny|spineshatter"] = { 8, 9, -46, 45 },
			["Bananagram|spineshatter"] = { 10, 6, 30, 63 },
			["Jaguár|spineshatter"] = { 10, 6, 23, 63 },
			["Aespo|spineshatter"] = { 7, 3, -30, 126 },
			["Sunodaix|spineshatter"] = { 7, 3, 7, 126 },
			["Nosoxx|thunderstrike"] = { 5, 4, 20, 233 },
			["Sonickan|thunderstrike"] = { 5, 4, 17, 227 },
			["Nutcracky|spineshatter"] = { 5, 3, 9, 227 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 218 },
			["Casperle|spineshatter"] = { 2, 1, 5, 45 },
			["Koeter|spineshatter"] = { 2, 1, -1, 45 },
			["Kugellblitz|spineshatter"] = { 1, 1, -5, 432 },
			["Lôlgroundit|spineshatter"] = { 0, 2, -28, 141 },
			["Skullords|spineshatter"] = { 1, 0, 10, 225 },
			["Tomatohead|spineshatter"] = { 0, 1, -19, 134 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 445 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 27, 19, -16, 57 },
			["Izabelyrg|spineshatter"] = { 15, 13, -65, 78 },
			["Clivv|spineshatter"] = { 14, 12, 61, 12 },
			["Daisyqt|spineshatter"] = { 14, 12, 61, 14 },
			["Geilegrânny|spineshatter"] = { 8, 9, -46, 45 },
			["Bananagram|spineshatter"] = { 10, 6, 30, 63 },
			["Jaguár|spineshatter"] = { 10, 6, 23, 63 },
			["Aespo|spineshatter"] = { 7, 3, -30, 126 },
			["Mdmaxlockx|spineshatter"] = { 8, 2, 8, 1305 },
			["Sunodaix|spineshatter"] = { 7, 3, 7, 126 },
			["Nosoxx|thunderstrike"] = { 5, 4, 20, 233 },
			["Sonickan|thunderstrike"] = { 5, 4, 17, 227 },
			["Nutcracky|spineshatter"] = { 5, 3, 9, 227 },
			["Sprö|spineshatter"] = { 4, 2, 7, 1420 },
			["ßéstcømp|spineshatter"] = { 4, 2, 1, 1420 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 218 },
			["Sákuråßurst|spineshatter"] = { 4, 0, 0, 1404 },
			["Casperle|spineshatter"] = { 2, 1, 5, 45 },
			["Koeter|spineshatter"] = { 2, 1, -1, 45 },
			["Lôlgroundit|spineshatter"] = { 1, 2, -21, 141 },
			["Kugellblitz|spineshatter"] = { 1, 1, -5, 432 },
			["Skullords|spineshatter"] = { 1, 0, 10, 225 },
			["Tomatohead|spineshatter"] = { 0, 1, -19, 134 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 445 },
		},
	},
}

