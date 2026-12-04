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
	built = 1796353157,
	builtText = "2026-12-03 09:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 9, 5, -55, 125 },
			["Notagainqt|spineshatter"] = { 9, 5, -55, 122 },
			["Iggysmalls|spineshatter"] = { 7, 3, 28, 95 },
			["Orcabrina|spineshatter"] = { 2, 8, -36, 122 },
			["Riotx|spineshatter"] = { 7, 3, 19, 95 },
			["Sustanøn|spineshatter"] = { 2, 8, -37, 122 },
			["Daisyqt|spineshatter"] = { 4, 0, 34, 168 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 15, 15, 6, 194 },
			["Daisyqt|spineshatter"] = { 15, 15, 6, 168 },
			["Crazymonkeyx|spineshatter"] = { 15, 6, 51, 225 },
			["Shadowteenx|spineshatter"] = { 15, 6, 59, 265 },
			["Amahasala|spineshatter"] = { 9, 10, 18, 213 },
			["Nudl|spineshatter"] = { 9, 10, -2, 214 },
			["Mblol|spineshatter"] = { 10, 5, -53, 125 },
			["Notagainqt|spineshatter"] = { 10, 5, -53, 122 },
			["Alisanne|spineshatter"] = { 6, 4, 44, 310 },
			["Iggysmalls|spineshatter"] = { 7, 3, 28, 95 },
			["Ilovejade|spineshatter"] = { 7, 3, -39, 284 },
			["Invinciblexx|spineshatter"] = { 7, 3, -39, 283 },
			["Nutcracky|spineshatter"] = { 4, 6, -14, 324 },
			["Orcabrina|spineshatter"] = { 2, 8, -36, 122 },
			["Riotx|spineshatter"] = { 7, 3, 19, 95 },
			["Sheezlong|spineshatter"] = { 6, 4, 44, 310 },
			["Sustanøn|spineshatter"] = { 2, 8, -37, 122 },
			["Itsrng|spineshatter"] = { 4, 5, -15, 225 },
			["Hanmeimei|spineshatter"] = { 3, 3, -9, 225 },
			["Takbirlol|spineshatter"] = { 3, 3, -15, 354 },
			["Enlightmee|spineshatter"] = { 1, 2, -45, 225 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 21, 85, 194 },
			["Daisyqt|spineshatter"] = { 25, 21, 85, 168 },
			["Crazymonkeyx|spineshatter"] = { 15, 6, 51, 225 },
			["Shadowteenx|spineshatter"] = { 15, 6, 59, 265 },
			["Amahasala|spineshatter"] = { 9, 10, 18, 213 },
			["Nudl|spineshatter"] = { 9, 10, -2, 214 },
			["Xiaohong|spineshatter"] = { 13, 5, 67, 405 },
			["Itsrng|spineshatter"] = { 8, 8, 17, 225 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 405 },
			["Mblol|spineshatter"] = { 10, 5, -53, 125 },
			["Notagainqt|spineshatter"] = { 10, 5, -53, 122 },
			["Nutcracky|spineshatter"] = { 4, 7, -24, 324 },
			["Alisanne|spineshatter"] = { 6, 4, 44, 310 },
			["Iggysmalls|spineshatter"] = { 7, 3, 28, 95 },
			["Ilovejade|spineshatter"] = { 7, 3, -39, 284 },
			["Invinciblexx|spineshatter"] = { 7, 3, -39, 283 },
			["Orcabrina|spineshatter"] = { 2, 8, -36, 122 },
			["Riotx|spineshatter"] = { 7, 3, 19, 95 },
			["Sheezlong|spineshatter"] = { 6, 4, 44, 310 },
			["Sustanøn|spineshatter"] = { 2, 8, -37, 122 },
			["Agaj|thunderstrike"] = { 5, 3, -22, 523 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 405 },
			["Wushen|spineshatter"] = { 3, 5, -55, 405 },
			["Zapahsexa|thunderstrike"] = { 5, 3, -22, 524 },
			["Hanmeimei|spineshatter"] = { 3, 3, -9, 225 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 405 },
			["Takbirlol|spineshatter"] = { 3, 3, -15, 354 },
			["Enlightmee|spineshatter"] = { 1, 2, -45, 225 },
			["Szh|spineshatter"] = { 3, 0, 21, 585 },
			["Thadoraa|spineshatter"] = { 3, 0, 22, 585 },
			["Léxington|spineshatter"] = { 2, 0, 13, 675 },
			["Tiffster|spineshatter"] = { 2, 0, 15, 675 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 21, 85, 194 },
			["Daisyqt|spineshatter"] = { 25, 21, 85, 168 },
			["Crazymonkeyx|spineshatter"] = { 15, 6, 51, 225 },
			["Shadowteenx|spineshatter"] = { 15, 6, 59, 265 },
			["Amahasala|spineshatter"] = { 9, 10, 18, 213 },
			["Nudl|spineshatter"] = { 9, 10, -2, 214 },
			["Xiaohong|spineshatter"] = { 13, 5, 67, 405 },
			["Itsrng|spineshatter"] = { 8, 8, 17, 225 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 405 },
			["Mblol|spineshatter"] = { 10, 5, -53, 125 },
			["Notagainqt|spineshatter"] = { 10, 5, -53, 122 },
			["Nutcracky|spineshatter"] = { 4, 7, -24, 324 },
			["Alisanne|spineshatter"] = { 6, 4, 44, 310 },
			["Iggysmalls|spineshatter"] = { 7, 3, 28, 95 },
			["Ilovejade|spineshatter"] = { 7, 3, -39, 284 },
			["Invinciblexx|spineshatter"] = { 7, 3, -39, 283 },
			["Orcabrina|spineshatter"] = { 2, 8, -36, 122 },
			["Riotx|spineshatter"] = { 7, 3, 19, 95 },
			["Sheezlong|spineshatter"] = { 6, 4, 44, 310 },
			["Sustanøn|spineshatter"] = { 2, 8, -37, 122 },
			["Agaj|thunderstrike"] = { 5, 3, -22, 523 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 405 },
			["Wushen|spineshatter"] = { 3, 5, -55, 405 },
			["Zapahsexa|thunderstrike"] = { 5, 3, -22, 524 },
			["Hanmeimei|spineshatter"] = { 3, 3, -9, 225 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 405 },
			["Takbirlol|spineshatter"] = { 3, 3, -15, 354 },
			["Enlightmee|spineshatter"] = { 1, 2, -45, 225 },
			["Szh|spineshatter"] = { 3, 0, 21, 585 },
			["Thadoraa|spineshatter"] = { 3, 0, 22, 585 },
			["Léxington|spineshatter"] = { 2, 0, 13, 675 },
			["Tiffster|spineshatter"] = { 2, 0, 15, 675 },
		},
	},
}

