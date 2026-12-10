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
	built = 1796882361,
	builtText = "2026-12-10 12:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 23, 12, 42, 380 },
			["Kugellblitz|spineshatter"] = { 23, 12, 54, 384 },
			["Skullords|spineshatter"] = { 9, 16, -25, 446 },
			["Forksache|spineshatter"] = { 12, 9, 42, 497 },
			["Nennx|spineshatter"] = { 12, 9, 57, 494 },
			["Orcabrina|spineshatter"] = { 7, 12, -50, 384 },
			["Sustanøn|spineshatter"] = { 7, 12, -50, 384 },
			["Tomatohead|spineshatter"] = { 14, 2, -16, 508 },
			["Hurtie|spineshatter"] = { 10, 5, 32, 405 },
			["Izabelyrg|spineshatter"] = { 7, 8, -50, 488 },
			["Zanven|spineshatter"] = { 10, 5, 32, 405 },
			["Nosoxx|thunderstrike"] = { 7, 6, 20, 532 },
			["Sonickan|thunderstrike"] = { 7, 6, 20, 529 },
			["Darkmid|spineshatter"] = { 10, 2, 56, 507 },
			["Pinkwidow|spineshatter"] = { 7, 5, -20, 508 },
			["Aespo|spineshatter"] = { 5, 6, -110, 510 },
			["Enhbeastx|spineshatter"] = { 3, 6, -31, 523 },
			["Nutcracky|spineshatter"] = { 3, 6, -28, 525 },
			["Panicspank|spineshatter"] = { 3, 5, -34, 585 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 512 },
			["Milevabog|spineshatter"] = { 0, 3, -42, 585 },
			["Ilovejade|spineshatter"] = { 1, 0, 4, 470 },
			["Invinciblexx|spineshatter"] = { 1, 0, 4, 405 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 23, 12, 42, 380 },
			["Kugellblitz|spineshatter"] = { 23, 12, 54, 384 },
			["Skullords|spineshatter"] = { 9, 16, -25, 446 },
			["Forksache|spineshatter"] = { 12, 9, 42, 497 },
			["Nennx|spineshatter"] = { 12, 9, 57, 494 },
			["Orcabrina|spineshatter"] = { 7, 12, -50, 384 },
			["Sustanøn|spineshatter"] = { 7, 12, -50, 384 },
			["Tomatohead|spineshatter"] = { 14, 2, -16, 508 },
			["Hurtie|spineshatter"] = { 10, 5, 32, 405 },
			["Izabelyrg|spineshatter"] = { 7, 8, -50, 488 },
			["Zanven|spineshatter"] = { 10, 5, 32, 405 },
			["Nosoxx|thunderstrike"] = { 7, 6, 20, 532 },
			["Sonickan|thunderstrike"] = { 7, 6, 20, 529 },
			["Darkmid|spineshatter"] = { 10, 2, 56, 507 },
			["Pinkwidow|spineshatter"] = { 7, 5, -20, 508 },
			["Aespo|spineshatter"] = { 5, 6, -110, 510 },
			["Enhbeastx|spineshatter"] = { 3, 6, -31, 523 },
			["Nutcracky|spineshatter"] = { 3, 6, -28, 525 },
			["Panicspank|spineshatter"] = { 3, 5, -34, 585 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 512 },
			["Milevabog|spineshatter"] = { 0, 3, -42, 585 },
			["Ilovejade|spineshatter"] = { 1, 0, 4, 470 },
			["Invinciblexx|spineshatter"] = { 1, 0, 4, 405 },
		},
	},
}

