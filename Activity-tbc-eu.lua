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
	built = 1797487155,
	builtText = "2026-12-17 12:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Casperle|spineshatter"] = { 6, 1, 34, 336 },
			["Koeter|spineshatter"] = { 6, 1, 22, 350 },
			["Dadincoffin|thunderstrike"] = { 0, 1, -4, 348 },
			["Dungdang|thunderstrike"] = { 0, 1, -4, 225 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 11, 11, -71, 438 },
			["Brubru|spineshatter"] = { 10, 11, 4, 417 },
			["Clivv|spineshatter"] = { 10, 9, 27, 372 },
			["Daisyqt|spineshatter"] = { 10, 9, 27, 373 },
			["Geilegrânny|spineshatter"] = { 8, 9, -46, 405 },
			["Bananagram|spineshatter"] = { 10, 6, 30, 423 },
			["Jaguár|spineshatter"] = { 10, 6, 23, 423 },
			["Aespo|spineshatter"] = { 7, 3, -30, 486 },
			["Casperle|spineshatter"] = { 8, 2, 39, 336 },
			["Koeter|spineshatter"] = { 8, 2, 21, 350 },
			["Sunodaix|spineshatter"] = { 7, 3, 7, 486 },
			["Nosoxx|thunderstrike"] = { 5, 4, 20, 593 },
			["Sonickan|thunderstrike"] = { 5, 4, 17, 587 },
			["Nutcracky|spineshatter"] = { 4, 2, 10, 587 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 578 },
			["Furrywurry|spineshatter"] = { 2, 3, 4, 365 },
			["Henchlex|spineshatter"] = { 2, 3, -6, 365 },
			["Dadincoffin|thunderstrike"] = { 0, 1, -4, 348 },
			["Dungdang|thunderstrike"] = { 0, 1, -4, 225 },
			["Lôlgroundit|spineshatter"] = { 0, 1, -11, 500 },
			["Skullords|spineshatter"] = { 1, 0, 10, 585 },
			["Tomatohead|spineshatter"] = { 0, 1, -19, 494 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 16, 16, -34, 417 },
			["Izabelyrg|spineshatter"] = { 12, 11, -62, 438 },
			["Clivv|spineshatter"] = { 10, 9, 27, 372 },
			["Daisyqt|spineshatter"] = { 10, 9, 27, 373 },
			["Geilegrânny|spineshatter"] = { 8, 9, -46, 405 },
			["Bananagram|spineshatter"] = { 10, 6, 30, 423 },
			["Jaguár|spineshatter"] = { 10, 6, 23, 423 },
			["Aespo|spineshatter"] = { 7, 3, -30, 486 },
			["Casperle|spineshatter"] = { 8, 2, 39, 336 },
			["Koeter|spineshatter"] = { 8, 2, 21, 350 },
			["Sunodaix|spineshatter"] = { 7, 3, 7, 486 },
			["Nosoxx|thunderstrike"] = { 5, 4, 20, 593 },
			["Sonickan|thunderstrike"] = { 5, 4, 17, 587 },
			["Nutcracky|spineshatter"] = { 5, 3, 9, 587 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 578 },
			["Furrywurry|spineshatter"] = { 2, 3, 4, 365 },
			["Henchlex|spineshatter"] = { 2, 3, -6, 365 },
			["Kugellblitz|spineshatter"] = { 1, 1, -5, 792 },
			["Lôlgroundit|spineshatter"] = { 0, 2, -28, 500 },
			["Dadincoffin|thunderstrike"] = { 0, 1, -4, 348 },
			["Dungdang|thunderstrike"] = { 0, 1, -4, 225 },
			["Skullords|spineshatter"] = { 1, 0, 10, 585 },
			["Tomatohead|spineshatter"] = { 0, 1, -19, 494 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 805 },
		},
	},
}

