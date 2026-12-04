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
	built = 1796356763,
	builtText = "2026-12-03 10:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Iggysmalls|spineshatter"] = { 7, 3, 28, 155 },
			["Riotx|spineshatter"] = { 7, 3, 19, 155 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 15, 15, 6, 254 },
			["Daisyqt|spineshatter"] = { 15, 15, 6, 228 },
			["Crazymonkeyx|spineshatter"] = { 15, 6, 51, 285 },
			["Shadowteenx|spineshatter"] = { 15, 6, 59, 325 },
			["Amahasala|spineshatter"] = { 9, 10, 18, 273 },
			["Nudl|spineshatter"] = { 9, 10, -2, 275 },
			["Mblol|spineshatter"] = { 10, 5, -53, 185 },
			["Notagainqt|spineshatter"] = { 10, 5, -53, 182 },
			["Iggysmalls|spineshatter"] = { 7, 3, 28, 155 },
			["Ilovejade|spineshatter"] = { 7, 3, -39, 344 },
			["Invinciblexx|spineshatter"] = { 7, 3, -39, 343 },
			["Orcabrina|spineshatter"] = { 2, 8, -36, 182 },
			["Riotx|spineshatter"] = { 7, 3, 19, 155 },
			["Sustanøn|spineshatter"] = { 2, 8, -37, 182 },
			["Itsrng|spineshatter"] = { 4, 5, -15, 285 },
			["Hanmeimei|spineshatter"] = { 3, 3, -9, 285 },
			["Enlightmee|spineshatter"] = { 1, 2, -45, 285 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 21, 85, 254 },
			["Daisyqt|spineshatter"] = { 25, 21, 85, 228 },
			["Crazymonkeyx|spineshatter"] = { 15, 6, 51, 285 },
			["Shadowteenx|spineshatter"] = { 15, 6, 59, 325 },
			["Amahasala|spineshatter"] = { 9, 10, 18, 273 },
			["Nudl|spineshatter"] = { 9, 10, -2, 275 },
			["Xiaohong|spineshatter"] = { 13, 5, 67, 465 },
			["Itsrng|spineshatter"] = { 8, 8, 17, 285 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 465 },
			["Mblol|spineshatter"] = { 10, 5, -53, 185 },
			["Notagainqt|spineshatter"] = { 10, 5, -53, 182 },
			["Nutcracky|spineshatter"] = { 4, 7, -24, 384 },
			["Alisanne|spineshatter"] = { 6, 4, 44, 370 },
			["Iggysmalls|spineshatter"] = { 7, 3, 28, 155 },
			["Ilovejade|spineshatter"] = { 7, 3, -39, 344 },
			["Invinciblexx|spineshatter"] = { 7, 3, -39, 343 },
			["Orcabrina|spineshatter"] = { 2, 8, -36, 182 },
			["Riotx|spineshatter"] = { 7, 3, 19, 155 },
			["Sheezlong|spineshatter"] = { 6, 4, 44, 370 },
			["Sustanøn|spineshatter"] = { 2, 8, -37, 182 },
			["Agaj|thunderstrike"] = { 5, 3, -22, 583 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 465 },
			["Wushen|spineshatter"] = { 3, 5, -55, 465 },
			["Zapahsexa|thunderstrike"] = { 5, 3, -22, 584 },
			["Hanmeimei|spineshatter"] = { 3, 3, -9, 285 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 465 },
			["Takbirlol|spineshatter"] = { 3, 3, -15, 415 },
			["Enlightmee|spineshatter"] = { 1, 2, -45, 285 },
			["Szh|spineshatter"] = { 3, 0, 21, 645 },
			["Thadoraa|spineshatter"] = { 3, 0, 22, 645 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 21, 85, 254 },
			["Daisyqt|spineshatter"] = { 25, 21, 85, 228 },
			["Crazymonkeyx|spineshatter"] = { 15, 6, 51, 285 },
			["Shadowteenx|spineshatter"] = { 15, 6, 59, 325 },
			["Amahasala|spineshatter"] = { 9, 10, 18, 273 },
			["Nudl|spineshatter"] = { 9, 10, -2, 275 },
			["Xiaohong|spineshatter"] = { 13, 5, 67, 465 },
			["Itsrng|spineshatter"] = { 8, 8, 17, 285 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 465 },
			["Mblol|spineshatter"] = { 10, 5, -53, 185 },
			["Notagainqt|spineshatter"] = { 10, 5, -53, 182 },
			["Nutcracky|spineshatter"] = { 4, 7, -24, 384 },
			["Alisanne|spineshatter"] = { 6, 4, 44, 370 },
			["Iggysmalls|spineshatter"] = { 7, 3, 28, 155 },
			["Ilovejade|spineshatter"] = { 7, 3, -39, 344 },
			["Invinciblexx|spineshatter"] = { 7, 3, -39, 343 },
			["Orcabrina|spineshatter"] = { 2, 8, -36, 182 },
			["Riotx|spineshatter"] = { 7, 3, 19, 155 },
			["Sheezlong|spineshatter"] = { 6, 4, 44, 370 },
			["Sustanøn|spineshatter"] = { 2, 8, -37, 182 },
			["Agaj|thunderstrike"] = { 5, 3, -22, 583 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 465 },
			["Wushen|spineshatter"] = { 3, 5, -55, 465 },
			["Zapahsexa|thunderstrike"] = { 5, 3, -22, 584 },
			["Hanmeimei|spineshatter"] = { 3, 3, -9, 285 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 465 },
			["Takbirlol|spineshatter"] = { 3, 3, -15, 415 },
			["Enlightmee|spineshatter"] = { 1, 2, -45, 285 },
			["Szh|spineshatter"] = { 3, 0, 21, 645 },
			["Thadoraa|spineshatter"] = { 3, 0, 22, 645 },
			["Léxington|spineshatter"] = { 2, 0, 13, 735 },
			["Tiffster|spineshatter"] = { 2, 0, 15, 735 },
		},
	},
}

