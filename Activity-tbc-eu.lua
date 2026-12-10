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
	built = 1796864363,
	builtText = "2026-12-09 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 15, 11, 1, 80 },
			["Kugellblitz|spineshatter"] = { 15, 11, 9, 84 },
			["Orcabrina|spineshatter"] = { 7, 12, -50, 84 },
			["Sustanøn|spineshatter"] = { 7, 12, -50, 84 },
			["Skullords|spineshatter"] = { 6, 11, 7, 146 },
			["Hurtie|spineshatter"] = { 10, 5, 32, 105 },
			["Zanven|spineshatter"] = { 10, 5, 32, 105 },
			["Ilovejade|spineshatter"] = { 1, 0, 4, 170 },
			["Invinciblexx|spineshatter"] = { 1, 0, 4, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 23, 12, 42, 80 },
			["Kugellblitz|spineshatter"] = { 23, 12, 54, 84 },
			["Skullords|spineshatter"] = { 9, 16, -25, 146 },
			["Forksache|spineshatter"] = { 12, 9, 42, 197 },
			["Nennx|spineshatter"] = { 12, 9, 57, 194 },
			["Orcabrina|spineshatter"] = { 7, 12, -50, 84 },
			["Sustanøn|spineshatter"] = { 7, 12, -50, 84 },
			["Tomatohead|spineshatter"] = { 14, 2, -16, 208 },
			["Hurtie|spineshatter"] = { 10, 5, 32, 105 },
			["Izabelyrg|spineshatter"] = { 7, 8, -50, 189 },
			["Zanven|spineshatter"] = { 10, 5, 32, 105 },
			["Nosoxx|thunderstrike"] = { 7, 6, 20, 232 },
			["Sonickan|thunderstrike"] = { 7, 6, 20, 229 },
			["Darkmid|spineshatter"] = { 10, 2, 56, 207 },
			["Pinkwidow|spineshatter"] = { 7, 5, -20, 208 },
			["Aespo|spineshatter"] = { 5, 6, -110, 210 },
			["Enhbeastx|spineshatter"] = { 3, 6, -31, 223 },
			["Nutcracky|spineshatter"] = { 3, 6, -28, 225 },
			["Panicspank|spineshatter"] = { 3, 5, -34, 285 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 212 },
			["Milevabog|spineshatter"] = { 0, 3, -42, 285 },
			["Ilovejade|spineshatter"] = { 1, 0, 4, 170 },
			["Invinciblexx|spineshatter"] = { 1, 0, 4, 105 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 23, 12, 42, 80 },
			["Kugellblitz|spineshatter"] = { 23, 12, 54, 84 },
			["Skullords|spineshatter"] = { 9, 16, -25, 146 },
			["Forksache|spineshatter"] = { 12, 9, 42, 197 },
			["Nennx|spineshatter"] = { 12, 9, 57, 194 },
			["Orcabrina|spineshatter"] = { 7, 12, -50, 84 },
			["Sustanøn|spineshatter"] = { 7, 12, -50, 84 },
			["Tomatohead|spineshatter"] = { 14, 2, -16, 208 },
			["Hurtie|spineshatter"] = { 10, 5, 32, 105 },
			["Izabelyrg|spineshatter"] = { 7, 8, -50, 189 },
			["Zanven|spineshatter"] = { 10, 5, 32, 105 },
			["Nosoxx|thunderstrike"] = { 7, 6, 20, 232 },
			["Sonickan|thunderstrike"] = { 7, 6, 20, 229 },
			["Darkmid|spineshatter"] = { 10, 2, 56, 207 },
			["Pinkwidow|spineshatter"] = { 7, 5, -20, 208 },
			["Aespo|spineshatter"] = { 5, 6, -110, 210 },
			["Enhbeastx|spineshatter"] = { 3, 6, -31, 223 },
			["Nutcracky|spineshatter"] = { 3, 6, -28, 225 },
			["Panicspank|spineshatter"] = { 3, 5, -34, 285 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 212 },
			["Milevabog|spineshatter"] = { 0, 3, -42, 285 },
			["Ilovejade|spineshatter"] = { 1, 0, 4, 170 },
			["Invinciblexx|spineshatter"] = { 1, 0, 4, 105 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 23, 12, 42, 80 },
			["Kugellblitz|spineshatter"] = { 23, 12, 54, 84 },
			["Skullords|spineshatter"] = { 9, 16, -25, 146 },
			["Forksache|spineshatter"] = { 12, 9, 42, 197 },
			["Nennx|spineshatter"] = { 12, 9, 57, 194 },
			["Orcabrina|spineshatter"] = { 7, 12, -50, 84 },
			["Sustanøn|spineshatter"] = { 7, 12, -50, 84 },
			["Tomatohead|spineshatter"] = { 14, 2, -16, 208 },
			["Hurtie|spineshatter"] = { 10, 5, 32, 105 },
			["Izabelyrg|spineshatter"] = { 7, 8, -50, 189 },
			["Zanven|spineshatter"] = { 10, 5, 32, 105 },
			["Nosoxx|thunderstrike"] = { 7, 6, 20, 232 },
			["Sonickan|thunderstrike"] = { 7, 6, 20, 229 },
			["Darkmid|spineshatter"] = { 10, 2, 56, 207 },
			["Pinkwidow|spineshatter"] = { 7, 5, -20, 208 },
			["Aespo|spineshatter"] = { 5, 6, -110, 210 },
			["Enhbeastx|spineshatter"] = { 3, 6, -31, 223 },
			["Nutcracky|spineshatter"] = { 3, 6, -28, 225 },
			["Panicspank|spineshatter"] = { 3, 5, -34, 285 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 212 },
			["Milevabog|spineshatter"] = { 0, 3, -42, 285 },
			["Ilovejade|spineshatter"] = { 1, 0, 4, 170 },
			["Invinciblexx|spineshatter"] = { 1, 0, 4, 105 },
		},
	},
}

