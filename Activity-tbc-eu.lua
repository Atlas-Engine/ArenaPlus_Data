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
	built = 1797479960,
	builtText = "2026-12-16 10:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Dungdang|thunderstrike"] = { 0, 1, -4, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 9, 10, 15, 297 },
			["Clivv|spineshatter"] = { 10, 9, 27, 252 },
			["Daisyqt|spineshatter"] = { 10, 9, 27, 254 },
			["Geilegrânny|spineshatter"] = { 8, 9, -46, 285 },
			["Bananagram|spineshatter"] = { 10, 6, 30, 303 },
			["Jaguár|spineshatter"] = { 10, 6, 23, 303 },
			["Casperle|spineshatter"] = { 8, 2, 39, 216 },
			["Koeter|spineshatter"] = { 8, 2, 21, 230 },
			["Izabelyrg|spineshatter"] = { 5, 4, -8, 318 },
			["Furrywurry|spineshatter"] = { 2, 3, 4, 245 },
			["Henchlex|spineshatter"] = { 2, 3, -6, 245 },
			["Dadincoffin|thunderstrike"] = { 0, 1, -4, 228 },
			["Dungdang|thunderstrike"] = { 0, 1, -4, 105 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 12, 11, -62, 318 },
			["Brubru|spineshatter"] = { 10, 12, -8, 297 },
			["Clivv|spineshatter"] = { 10, 9, 27, 252 },
			["Daisyqt|spineshatter"] = { 10, 9, 27, 254 },
			["Geilegrânny|spineshatter"] = { 8, 9, -46, 285 },
			["Bananagram|spineshatter"] = { 10, 6, 30, 303 },
			["Jaguár|spineshatter"] = { 10, 6, 23, 303 },
			["Aespo|spineshatter"] = { 7, 3, -30, 366 },
			["Casperle|spineshatter"] = { 8, 2, 39, 216 },
			["Koeter|spineshatter"] = { 8, 2, 21, 230 },
			["Sunodaix|spineshatter"] = { 7, 3, 7, 366 },
			["Nosoxx|thunderstrike"] = { 5, 4, 20, 473 },
			["Sonickan|thunderstrike"] = { 5, 4, 17, 467 },
			["Nutcracky|spineshatter"] = { 5, 3, 9, 467 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 458 },
			["Furrywurry|spineshatter"] = { 2, 3, 4, 245 },
			["Henchlex|spineshatter"] = { 2, 3, -6, 245 },
			["Kugellblitz|spineshatter"] = { 1, 1, -5, 672 },
			["Dadincoffin|thunderstrike"] = { 0, 1, -4, 228 },
			["Dungdang|thunderstrike"] = { 0, 1, -4, 105 },
			["Lôlgroundit|spineshatter"] = { 0, 1, -11, 381 },
			["Skullords|spineshatter"] = { 1, 0, 10, 465 },
			["Tomatohead|spineshatter"] = { 0, 1, -19, 374 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 685 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 16, 16, -34, 297 },
			["Izabelyrg|spineshatter"] = { 12, 11, -62, 318 },
			["Clivv|spineshatter"] = { 10, 9, 27, 252 },
			["Daisyqt|spineshatter"] = { 10, 9, 27, 254 },
			["Geilegrânny|spineshatter"] = { 8, 9, -46, 285 },
			["Bananagram|spineshatter"] = { 10, 6, 30, 303 },
			["Jaguár|spineshatter"] = { 10, 6, 23, 303 },
			["Aespo|spineshatter"] = { 7, 3, -30, 366 },
			["Casperle|spineshatter"] = { 8, 2, 39, 216 },
			["Koeter|spineshatter"] = { 8, 2, 21, 230 },
			["Sunodaix|spineshatter"] = { 7, 3, 7, 366 },
			["Nosoxx|thunderstrike"] = { 5, 4, 20, 473 },
			["Sonickan|thunderstrike"] = { 5, 4, 17, 467 },
			["Nutcracky|spineshatter"] = { 5, 3, 9, 467 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 458 },
			["Furrywurry|spineshatter"] = { 2, 3, 4, 245 },
			["Henchlex|spineshatter"] = { 2, 3, -6, 245 },
			["Kugellblitz|spineshatter"] = { 1, 1, -5, 672 },
			["Lôlgroundit|spineshatter"] = { 0, 2, -28, 381 },
			["Dadincoffin|thunderstrike"] = { 0, 1, -4, 228 },
			["Dungdang|thunderstrike"] = { 0, 1, -4, 105 },
			["Skullords|spineshatter"] = { 1, 0, 10, 465 },
			["Tomatohead|spineshatter"] = { 0, 1, -19, 374 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 685 },
		},
	},
}

