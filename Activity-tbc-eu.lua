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
	built = 1796860764,
	builtText = "2026-12-09 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 15, 11, 1, 20 },
			["Kugellblitz|spineshatter"] = { 15, 11, 9, 24 },
			["Orcabrina|spineshatter"] = { 7, 12, -50, 24 },
			["Sustanøn|spineshatter"] = { 7, 12, -50, 24 },
			["Hurtie|spineshatter"] = { 10, 5, 32, 45 },
			["Zanven|spineshatter"] = { 10, 5, 32, 45 },
			["Invinciblexx|spineshatter"] = { 1, 0, 4, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 15, 11, 1, 20 },
			["Kugellblitz|spineshatter"] = { 15, 11, 9, 24 },
			["Orcabrina|spineshatter"] = { 7, 12, -50, 24 },
			["Sustanøn|spineshatter"] = { 7, 12, -50, 24 },
			["Forksache|spineshatter"] = { 11, 6, 62, 137 },
			["Nennx|spineshatter"] = { 11, 6, 74, 134 },
			["Skullords|spineshatter"] = { 6, 11, 7, 86 },
			["Tomatohead|spineshatter"] = { 14, 2, -16, 148 },
			["Hurtie|spineshatter"] = { 10, 5, 32, 45 },
			["Zanven|spineshatter"] = { 10, 5, 32, 45 },
			["Darkmid|spineshatter"] = { 10, 2, 56, 147 },
			["Izabelyrg|spineshatter"] = { 7, 5, 3, 129 },
			["Pinkwidow|spineshatter"] = { 7, 5, -20, 148 },
			["Aespo|spineshatter"] = { 5, 6, -110, 150 },
			["Enhbeastx|spineshatter"] = { 3, 6, -31, 163 },
			["Nosoxx|thunderstrike"] = { 3, 6, -26, 172 },
			["Nutcracky|spineshatter"] = { 3, 6, -28, 165 },
			["Sonickan|thunderstrike"] = { 3, 6, -26, 169 },
			["Mfkaxx|spineshatter"] = { 2, 0, 15, 152 },
			["Ilovejade|spineshatter"] = { 1, 0, 4, 110 },
			["Invinciblexx|spineshatter"] = { 1, 0, 4, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 23, 12, 42, 20 },
			["Kugellblitz|spineshatter"] = { 23, 12, 54, 24 },
			["Skullords|spineshatter"] = { 9, 16, -25, 86 },
			["Forksache|spineshatter"] = { 12, 9, 42, 137 },
			["Nennx|spineshatter"] = { 12, 9, 57, 134 },
			["Orcabrina|spineshatter"] = { 7, 12, -50, 24 },
			["Sustanøn|spineshatter"] = { 7, 12, -50, 24 },
			["Tomatohead|spineshatter"] = { 14, 2, -16, 148 },
			["Hurtie|spineshatter"] = { 10, 5, 32, 45 },
			["Izabelyrg|spineshatter"] = { 7, 8, -50, 129 },
			["Zanven|spineshatter"] = { 10, 5, 32, 45 },
			["Nosoxx|thunderstrike"] = { 7, 6, 20, 172 },
			["Sonickan|thunderstrike"] = { 7, 6, 20, 169 },
			["Darkmid|spineshatter"] = { 10, 2, 56, 147 },
			["Pinkwidow|spineshatter"] = { 7, 5, -20, 148 },
			["Aespo|spineshatter"] = { 5, 6, -110, 150 },
			["Enhbeastx|spineshatter"] = { 3, 6, -31, 163 },
			["Nutcracky|spineshatter"] = { 3, 6, -28, 165 },
			["Panicspank|spineshatter"] = { 3, 5, -34, 225 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 152 },
			["Milevabog|spineshatter"] = { 0, 3, -42, 225 },
			["Ilovejade|spineshatter"] = { 1, 0, 4, 110 },
			["Invinciblexx|spineshatter"] = { 1, 0, 4, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 23, 12, 42, 20 },
			["Kugellblitz|spineshatter"] = { 23, 12, 54, 24 },
			["Skullords|spineshatter"] = { 9, 16, -25, 86 },
			["Forksache|spineshatter"] = { 12, 9, 42, 137 },
			["Nennx|spineshatter"] = { 12, 9, 57, 134 },
			["Orcabrina|spineshatter"] = { 7, 12, -50, 24 },
			["Sustanøn|spineshatter"] = { 7, 12, -50, 24 },
			["Tomatohead|spineshatter"] = { 14, 2, -16, 148 },
			["Hurtie|spineshatter"] = { 10, 5, 32, 45 },
			["Izabelyrg|spineshatter"] = { 7, 8, -50, 129 },
			["Zanven|spineshatter"] = { 10, 5, 32, 45 },
			["Nosoxx|thunderstrike"] = { 7, 6, 20, 172 },
			["Sonickan|thunderstrike"] = { 7, 6, 20, 169 },
			["Darkmid|spineshatter"] = { 10, 2, 56, 147 },
			["Pinkwidow|spineshatter"] = { 7, 5, -20, 148 },
			["Aespo|spineshatter"] = { 5, 6, -110, 150 },
			["Enhbeastx|spineshatter"] = { 3, 6, -31, 163 },
			["Nutcracky|spineshatter"] = { 3, 6, -28, 165 },
			["Panicspank|spineshatter"] = { 3, 5, -34, 225 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 152 },
			["Milevabog|spineshatter"] = { 0, 3, -42, 225 },
			["Ilovejade|spineshatter"] = { 1, 0, 4, 110 },
			["Invinciblexx|spineshatter"] = { 1, 0, 4, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 23, 12, 42, 20 },
			["Kugellblitz|spineshatter"] = { 23, 12, 54, 24 },
			["Skullords|spineshatter"] = { 9, 16, -25, 86 },
			["Forksache|spineshatter"] = { 12, 9, 42, 137 },
			["Nennx|spineshatter"] = { 12, 9, 57, 134 },
			["Orcabrina|spineshatter"] = { 7, 12, -50, 24 },
			["Sustanøn|spineshatter"] = { 7, 12, -50, 24 },
			["Tomatohead|spineshatter"] = { 14, 2, -16, 148 },
			["Hurtie|spineshatter"] = { 10, 5, 32, 45 },
			["Izabelyrg|spineshatter"] = { 7, 8, -50, 129 },
			["Zanven|spineshatter"] = { 10, 5, 32, 45 },
			["Nosoxx|thunderstrike"] = { 7, 6, 20, 172 },
			["Sonickan|thunderstrike"] = { 7, 6, 20, 169 },
			["Darkmid|spineshatter"] = { 10, 2, 56, 147 },
			["Pinkwidow|spineshatter"] = { 7, 5, -20, 148 },
			["Aespo|spineshatter"] = { 5, 6, -110, 150 },
			["Enhbeastx|spineshatter"] = { 3, 6, -31, 163 },
			["Nutcracky|spineshatter"] = { 3, 6, -28, 165 },
			["Panicspank|spineshatter"] = { 3, 5, -34, 225 },
			["Clivv|spineshatter"] = { 1, 4, 5, 1438 },
			["Daisyqt|spineshatter"] = { 1, 4, 5, 1438 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 152 },
			["Milevabog|spineshatter"] = { 0, 3, -42, 225 },
			["Ilovejade|spineshatter"] = { 1, 0, 4, 110 },
			["Invinciblexx|spineshatter"] = { 1, 0, 4, 45 },
		},
	},
}

