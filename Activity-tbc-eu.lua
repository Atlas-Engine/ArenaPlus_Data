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
	built = 1797483557,
	builtText = "2026-12-16 11:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Dungdang|thunderstrike"] = { 0, 1, -4, 165 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 9, 10, 15, 357 },
			["Clivv|spineshatter"] = { 10, 9, 27, 312 },
			["Daisyqt|spineshatter"] = { 10, 9, 27, 313 },
			["Geilegrânny|spineshatter"] = { 8, 9, -46, 345 },
			["Casperle|spineshatter"] = { 8, 2, 39, 276 },
			["Koeter|spineshatter"] = { 8, 2, 21, 290 },
			["Furrywurry|spineshatter"] = { 2, 3, 4, 305 },
			["Henchlex|spineshatter"] = { 2, 3, -6, 305 },
			["Dadincoffin|thunderstrike"] = { 0, 1, -4, 288 },
			["Dungdang|thunderstrike"] = { 0, 1, -4, 165 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 12, 11, -62, 378 },
			["Brubru|spineshatter"] = { 10, 11, 4, 357 },
			["Clivv|spineshatter"] = { 10, 9, 27, 312 },
			["Daisyqt|spineshatter"] = { 10, 9, 27, 313 },
			["Geilegrânny|spineshatter"] = { 8, 9, -46, 345 },
			["Bananagram|spineshatter"] = { 10, 6, 30, 363 },
			["Jaguár|spineshatter"] = { 10, 6, 23, 363 },
			["Aespo|spineshatter"] = { 7, 3, -30, 426 },
			["Casperle|spineshatter"] = { 8, 2, 39, 276 },
			["Koeter|spineshatter"] = { 8, 2, 21, 290 },
			["Sunodaix|spineshatter"] = { 7, 3, 7, 426 },
			["Nosoxx|thunderstrike"] = { 5, 4, 20, 533 },
			["Sonickan|thunderstrike"] = { 5, 4, 17, 527 },
			["Nutcracky|spineshatter"] = { 4, 2, 10, 527 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 518 },
			["Furrywurry|spineshatter"] = { 2, 3, 4, 305 },
			["Henchlex|spineshatter"] = { 2, 3, -6, 305 },
			["Dadincoffin|thunderstrike"] = { 0, 1, -4, 288 },
			["Dungdang|thunderstrike"] = { 0, 1, -4, 165 },
			["Lôlgroundit|spineshatter"] = { 0, 1, -11, 441 },
			["Skullords|spineshatter"] = { 1, 0, 10, 525 },
			["Tomatohead|spineshatter"] = { 0, 1, -19, 434 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 16, 16, -34, 357 },
			["Izabelyrg|spineshatter"] = { 12, 11, -62, 378 },
			["Clivv|spineshatter"] = { 10, 9, 27, 312 },
			["Daisyqt|spineshatter"] = { 10, 9, 27, 313 },
			["Geilegrânny|spineshatter"] = { 8, 9, -46, 345 },
			["Bananagram|spineshatter"] = { 10, 6, 30, 363 },
			["Jaguár|spineshatter"] = { 10, 6, 23, 363 },
			["Aespo|spineshatter"] = { 7, 3, -30, 426 },
			["Casperle|spineshatter"] = { 8, 2, 39, 276 },
			["Koeter|spineshatter"] = { 8, 2, 21, 290 },
			["Sunodaix|spineshatter"] = { 7, 3, 7, 426 },
			["Nosoxx|thunderstrike"] = { 5, 4, 20, 533 },
			["Sonickan|thunderstrike"] = { 5, 4, 17, 527 },
			["Nutcracky|spineshatter"] = { 5, 3, 9, 527 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 518 },
			["Furrywurry|spineshatter"] = { 2, 3, 4, 305 },
			["Henchlex|spineshatter"] = { 2, 3, -6, 305 },
			["Kugellblitz|spineshatter"] = { 1, 1, -5, 732 },
			["Lôlgroundit|spineshatter"] = { 0, 2, -28, 441 },
			["Dadincoffin|thunderstrike"] = { 0, 1, -4, 288 },
			["Dungdang|thunderstrike"] = { 0, 1, -4, 165 },
			["Skullords|spineshatter"] = { 1, 0, 10, 525 },
			["Tomatohead|spineshatter"] = { 0, 1, -19, 434 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 745 },
		},
	},
}

