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
	built = 1797472763,
	builtText = "2026-12-16 08:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 9, 10, 15, 177 },
			["Clivv|spineshatter"] = { 10, 9, 27, 132 },
			["Daisyqt|spineshatter"] = { 10, 9, 27, 134 },
			["Geilegrânny|spineshatter"] = { 8, 9, -46, 165 },
			["Casperle|spineshatter"] = { 8, 2, 39, 96 },
			["Koeter|spineshatter"] = { 8, 2, 21, 110 },
			["Furrywurry|spineshatter"] = { 2, 3, 4, 125 },
			["Henchlex|spineshatter"] = { 2, 3, -6, 125 },
			["Dadincoffin|thunderstrike"] = { 0, 1, -4, 108 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 11, 11, -71, 198 },
			["Brubru|spineshatter"] = { 10, 11, 4, 177 },
			["Clivv|spineshatter"] = { 10, 9, 27, 132 },
			["Daisyqt|spineshatter"] = { 10, 9, 27, 134 },
			["Geilegrânny|spineshatter"] = { 8, 9, -46, 165 },
			["Bananagram|spineshatter"] = { 10, 6, 30, 183 },
			["Jaguár|spineshatter"] = { 10, 6, 23, 183 },
			["Aespo|spineshatter"] = { 7, 3, -30, 246 },
			["Casperle|spineshatter"] = { 8, 2, 39, 96 },
			["Koeter|spineshatter"] = { 8, 2, 21, 110 },
			["Sunodaix|spineshatter"] = { 7, 3, 7, 246 },
			["Nosoxx|thunderstrike"] = { 5, 4, 20, 353 },
			["Sonickan|thunderstrike"] = { 5, 4, 17, 347 },
			["Nutcracky|spineshatter"] = { 4, 2, 10, 348 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 338 },
			["Furrywurry|spineshatter"] = { 2, 3, 4, 125 },
			["Henchlex|spineshatter"] = { 2, 3, -6, 125 },
			["Dadincoffin|thunderstrike"] = { 0, 1, -4, 108 },
			["Lôlgroundit|spineshatter"] = { 0, 1, -11, 261 },
			["Skullords|spineshatter"] = { 1, 0, 10, 345 },
			["Tomatohead|spineshatter"] = { 0, 1, -19, 254 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 12, 11, -62, 198 },
			["Brubru|spineshatter"] = { 10, 12, -8, 177 },
			["Clivv|spineshatter"] = { 10, 9, 27, 132 },
			["Daisyqt|spineshatter"] = { 10, 9, 27, 134 },
			["Geilegrânny|spineshatter"] = { 8, 9, -46, 165 },
			["Bananagram|spineshatter"] = { 10, 6, 30, 183 },
			["Jaguár|spineshatter"] = { 10, 6, 23, 183 },
			["Aespo|spineshatter"] = { 7, 3, -30, 246 },
			["Casperle|spineshatter"] = { 8, 2, 39, 96 },
			["Koeter|spineshatter"] = { 8, 2, 21, 110 },
			["Sunodaix|spineshatter"] = { 7, 3, 7, 246 },
			["Nosoxx|thunderstrike"] = { 5, 4, 20, 353 },
			["Sonickan|thunderstrike"] = { 5, 4, 17, 347 },
			["Nutcracky|spineshatter"] = { 5, 3, 9, 348 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 338 },
			["Furrywurry|spineshatter"] = { 2, 3, 4, 125 },
			["Henchlex|spineshatter"] = { 2, 3, -6, 125 },
			["Kugellblitz|spineshatter"] = { 1, 1, -5, 552 },
			["Lôlgroundit|spineshatter"] = { 0, 2, -28, 261 },
			["Dadincoffin|thunderstrike"] = { 0, 1, -4, 108 },
			["Skullords|spineshatter"] = { 1, 0, 10, 345 },
			["Tomatohead|spineshatter"] = { 0, 1, -19, 254 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 565 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 19, 16, -28, 177 },
			["Izabelyrg|spineshatter"] = { 12, 11, -62, 198 },
			["Clivv|spineshatter"] = { 10, 9, 27, 132 },
			["Daisyqt|spineshatter"] = { 10, 9, 27, 134 },
			["Geilegrânny|spineshatter"] = { 8, 9, -46, 165 },
			["Bananagram|spineshatter"] = { 10, 6, 30, 183 },
			["Jaguár|spineshatter"] = { 10, 6, 23, 183 },
			["Aespo|spineshatter"] = { 7, 3, -30, 246 },
			["Casperle|spineshatter"] = { 8, 2, 39, 96 },
			["Koeter|spineshatter"] = { 8, 2, 21, 110 },
			["Mdmaxlockx|spineshatter"] = { 8, 2, 8, 1425 },
			["Sunodaix|spineshatter"] = { 7, 3, 7, 246 },
			["Nosoxx|thunderstrike"] = { 5, 4, 20, 353 },
			["Sonickan|thunderstrike"] = { 5, 4, 17, 347 },
			["Nutcracky|spineshatter"] = { 5, 3, 9, 348 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 338 },
			["Furrywurry|spineshatter"] = { 2, 3, 4, 125 },
			["Henchlex|spineshatter"] = { 2, 3, -6, 125 },
			["Kugellblitz|spineshatter"] = { 1, 1, -5, 552 },
			["Lôlgroundit|spineshatter"] = { 0, 2, -28, 261 },
			["Dadincoffin|thunderstrike"] = { 0, 1, -4, 108 },
			["Skullords|spineshatter"] = { 1, 0, 10, 345 },
			["Tomatohead|spineshatter"] = { 0, 1, -19, 254 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 565 },
		},
	},
}

