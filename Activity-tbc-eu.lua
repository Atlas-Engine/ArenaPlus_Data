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
	built = 1796349559,
	builtText = "2026-12-03 08:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Iggysmalls|spineshatter"] = { 7, 3, 28, 35 },
			["Riotx|spineshatter"] = { 7, 3, 19, 35 },
			["Vitatwø|spineshatter"] = { 4, 4, -7, 31 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 15, 15, 6, 134 },
			["Daisyqt|spineshatter"] = { 15, 15, 6, 108 },
			["Crazymonkeyx|spineshatter"] = { 15, 6, 51, 165 },
			["Amahasala|spineshatter"] = { 9, 10, 18, 153 },
			["Nudl|spineshatter"] = { 9, 10, -2, 154 },
			["Vitatwø|spineshatter"] = { 7, 12, -140, 31 },
			["Mblol|spineshatter"] = { 10, 5, -53, 65 },
			["Notagainqt|spineshatter"] = { 10, 5, -53, 62 },
			["Iggysmalls|spineshatter"] = { 7, 3, 28, 35 },
			["Orcabrina|spineshatter"] = { 2, 8, -36, 62 },
			["Riotx|spineshatter"] = { 7, 3, 19, 35 },
			["Sustanøn|spineshatter"] = { 2, 8, -37, 62 },
			["Itsrng|spineshatter"] = { 4, 5, -15, 165 },
			["Hanmeimei|spineshatter"] = { 3, 3, -9, 165 },
			["Enlightmee|spineshatter"] = { 1, 2, -45, 165 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 21, 85, 134 },
			["Daisyqt|spineshatter"] = { 25, 21, 85, 108 },
			["Crazymonkeyx|spineshatter"] = { 15, 6, 51, 165 },
			["Shadowteenx|spineshatter"] = { 15, 6, 59, 205 },
			["Amahasala|spineshatter"] = { 9, 10, 18, 153 },
			["Nudl|spineshatter"] = { 9, 10, -2, 154 },
			["Vitatwø|spineshatter"] = { 7, 12, -140, 31 },
			["Xiaohong|spineshatter"] = { 13, 5, 67, 345 },
			["Itsrng|spineshatter"] = { 8, 8, 17, 165 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 345 },
			["Mblol|spineshatter"] = { 10, 5, -53, 65 },
			["Notagainqt|spineshatter"] = { 10, 5, -53, 62 },
			["Nutcracky|spineshatter"] = { 4, 7, -24, 264 },
			["Alisanne|spineshatter"] = { 6, 4, 44, 250 },
			["Iggysmalls|spineshatter"] = { 7, 3, 28, 35 },
			["Ilovejade|spineshatter"] = { 7, 3, -39, 224 },
			["Invinciblexx|spineshatter"] = { 7, 3, -39, 223 },
			["Orcabrina|spineshatter"] = { 2, 8, -36, 62 },
			["Riotx|spineshatter"] = { 7, 3, 19, 35 },
			["Sheezlong|spineshatter"] = { 6, 4, 44, 250 },
			["Sustanøn|spineshatter"] = { 2, 8, -37, 62 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 345 },
			["Wushen|spineshatter"] = { 3, 5, -55, 345 },
			["Hanmeimei|spineshatter"] = { 3, 3, -9, 165 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 345 },
			["Takbirlol|spineshatter"] = { 3, 3, -15, 294 },
			["Enlightmee|spineshatter"] = { 1, 2, -45, 165 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 21, 85, 134 },
			["Daisyqt|spineshatter"] = { 25, 21, 85, 108 },
			["Crazymonkeyx|spineshatter"] = { 15, 6, 51, 165 },
			["Shadowteenx|spineshatter"] = { 15, 6, 59, 205 },
			["Amahasala|spineshatter"] = { 9, 10, 18, 153 },
			["Nudl|spineshatter"] = { 9, 10, -2, 154 },
			["Vitatwø|spineshatter"] = { 7, 12, -140, 31 },
			["Xiaohong|spineshatter"] = { 13, 5, 67, 345 },
			["Itsrng|spineshatter"] = { 8, 8, 17, 165 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 345 },
			["Mblol|spineshatter"] = { 10, 5, -53, 65 },
			["Notagainqt|spineshatter"] = { 10, 5, -53, 62 },
			["Nutcracky|spineshatter"] = { 4, 7, -24, 264 },
			["Alisanne|spineshatter"] = { 6, 4, 44, 250 },
			["Iggysmalls|spineshatter"] = { 7, 3, 28, 35 },
			["Ilovejade|spineshatter"] = { 7, 3, -39, 224 },
			["Invinciblexx|spineshatter"] = { 7, 3, -39, 223 },
			["Orcabrina|spineshatter"] = { 2, 8, -36, 62 },
			["Riotx|spineshatter"] = { 7, 3, 19, 35 },
			["Sheezlong|spineshatter"] = { 6, 4, 44, 250 },
			["Sustanøn|spineshatter"] = { 2, 8, -37, 62 },
			["Agaj|thunderstrike"] = { 5, 3, -22, 463 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 345 },
			["Wushen|spineshatter"] = { 3, 5, -55, 345 },
			["Zapahsexa|thunderstrike"] = { 5, 3, -22, 464 },
			["Hanmeimei|spineshatter"] = { 3, 3, -9, 165 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 345 },
			["Takbirlol|spineshatter"] = { 3, 3, -15, 294 },
			["Enlightmee|spineshatter"] = { 1, 2, -45, 165 },
			["Szh|spineshatter"] = { 3, 0, 21, 525 },
			["Thadoraa|spineshatter"] = { 3, 0, 22, 525 },
			["Léxington|spineshatter"] = { 2, 0, 13, 615 },
			["Tiffster|spineshatter"] = { 2, 0, 15, 615 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 21, 85, 134 },
			["Daisyqt|spineshatter"] = { 25, 21, 85, 108 },
			["Crazymonkeyx|spineshatter"] = { 15, 6, 51, 165 },
			["Shadowteenx|spineshatter"] = { 15, 6, 59, 205 },
			["Amahasala|spineshatter"] = { 9, 10, 18, 153 },
			["Nudl|spineshatter"] = { 9, 10, -2, 154 },
			["Vitatwø|spineshatter"] = { 7, 12, -140, 31 },
			["Xiaohong|spineshatter"] = { 13, 5, 67, 345 },
			["Itsrng|spineshatter"] = { 8, 8, 17, 165 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 345 },
			["Mblol|spineshatter"] = { 10, 5, -53, 65 },
			["Notagainqt|spineshatter"] = { 10, 5, -53, 62 },
			["Nutcracky|spineshatter"] = { 4, 7, -24, 264 },
			["Alisanne|spineshatter"] = { 6, 4, 44, 250 },
			["Iggysmalls|spineshatter"] = { 7, 3, 28, 35 },
			["Ilovejade|spineshatter"] = { 7, 3, -39, 224 },
			["Invinciblexx|spineshatter"] = { 7, 3, -39, 223 },
			["Orcabrina|spineshatter"] = { 2, 8, -36, 62 },
			["Riotx|spineshatter"] = { 7, 3, 19, 35 },
			["Sheezlong|spineshatter"] = { 6, 4, 44, 250 },
			["Sustanøn|spineshatter"] = { 2, 8, -37, 62 },
			["Agaj|thunderstrike"] = { 5, 3, -22, 463 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 345 },
			["Wushen|spineshatter"] = { 3, 5, -55, 345 },
			["Zapahsexa|thunderstrike"] = { 5, 3, -22, 464 },
			["Hanmeimei|spineshatter"] = { 3, 3, -9, 165 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 345 },
			["Takbirlol|spineshatter"] = { 3, 3, -15, 294 },
			["Enlightmee|spineshatter"] = { 1, 2, -45, 165 },
			["Szh|spineshatter"] = { 3, 0, 21, 525 },
			["Thadoraa|spineshatter"] = { 3, 0, 22, 525 },
			["Léxington|spineshatter"] = { 2, 0, 13, 615 },
			["Tiffster|spineshatter"] = { 2, 0, 15, 615 },
		},
	},
}

