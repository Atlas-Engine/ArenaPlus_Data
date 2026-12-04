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
	built = 1796342360,
	builtText = "2026-12-03 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 15, 15, 6, 14 },
			["Daisyqt|spineshatter"] = { 11, 15, -28, 45 },
			["Crazymonkeyx|spineshatter"] = { 15, 6, 51, 45 },
			["Amahasala|spineshatter"] = { 9, 10, 18, 33 },
			["Nudl|spineshatter"] = { 9, 10, -2, 35 },
			["Vitatwø|spineshatter"] = { 3, 8, -133, 45 },
			["Itsrng|spineshatter"] = { 4, 5, -15, 45 },
			["Hanmeimei|spineshatter"] = { 3, 3, -9, 45 },
			["Enlightmee|spineshatter"] = { 1, 2, -45, 45 },
			["Mblol|spineshatter"] = { 1, 0, 2, 45 },
			["Notagainqt|spineshatter"] = { 1, 0, 2, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 15, 15, 6, 14 },
			["Daisyqt|spineshatter"] = { 11, 15, -28, 45 },
			["Crazymonkeyx|spineshatter"] = { 15, 6, 51, 45 },
			["Shadowteenx|spineshatter"] = { 15, 6, 59, 85 },
			["Amahasala|spineshatter"] = { 9, 10, 18, 33 },
			["Nudl|spineshatter"] = { 9, 10, -2, 35 },
			["Vitatwø|spineshatter"] = { 3, 8, -133, 45 },
			["Alisanne|spineshatter"] = { 6, 4, 44, 130 },
			["Ilovejade|spineshatter"] = { 7, 3, -39, 104 },
			["Invinciblexx|spineshatter"] = { 7, 3, -39, 103 },
			["Nutcracky|spineshatter"] = { 4, 6, -14, 144 },
			["Sheezlong|spineshatter"] = { 6, 4, 44, 130 },
			["Itsrng|spineshatter"] = { 4, 5, -15, 45 },
			["Hanmeimei|spineshatter"] = { 3, 3, -9, 45 },
			["Takbirlol|spineshatter"] = { 3, 3, -15, 174 },
			["Enlightmee|spineshatter"] = { 1, 2, -45, 45 },
			["Mblol|spineshatter"] = { 1, 0, 2, 45 },
			["Notagainqt|spineshatter"] = { 1, 0, 2, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 21, 85, 14 },
			["Daisyqt|spineshatter"] = { 21, 21, 51, 45 },
			["Crazymonkeyx|spineshatter"] = { 15, 6, 51, 45 },
			["Shadowteenx|spineshatter"] = { 15, 6, 59, 85 },
			["Amahasala|spineshatter"] = { 9, 10, 18, 33 },
			["Nudl|spineshatter"] = { 9, 10, -2, 35 },
			["Xiaohong|spineshatter"] = { 13, 5, 67, 225 },
			["Itsrng|spineshatter"] = { 8, 8, 17, 45 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 225 },
			["Nutcracky|spineshatter"] = { 4, 7, -24, 144 },
			["Vitatwø|spineshatter"] = { 3, 8, -133, 45 },
			["Alisanne|spineshatter"] = { 6, 4, 44, 130 },
			["Ilovejade|spineshatter"] = { 7, 3, -39, 104 },
			["Invinciblexx|spineshatter"] = { 7, 3, -39, 103 },
			["Sheezlong|spineshatter"] = { 6, 4, 44, 130 },
			["Agaj|thunderstrike"] = { 5, 3, -22, 343 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 225 },
			["Wushen|spineshatter"] = { 3, 5, -55, 225 },
			["Zapahsexa|thunderstrike"] = { 5, 3, -22, 344 },
			["Hanmeimei|spineshatter"] = { 3, 3, -9, 45 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 225 },
			["Takbirlol|spineshatter"] = { 3, 3, -15, 174 },
			["Enlightmee|spineshatter"] = { 1, 2, -45, 45 },
			["Mblol|spineshatter"] = { 1, 0, 2, 45 },
			["Notagainqt|spineshatter"] = { 1, 0, 2, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 21, 85, 14 },
			["Daisyqt|spineshatter"] = { 21, 21, 51, 45 },
			["Crazymonkeyx|spineshatter"] = { 15, 6, 51, 45 },
			["Shadowteenx|spineshatter"] = { 15, 6, 59, 85 },
			["Amahasala|spineshatter"] = { 9, 10, 18, 33 },
			["Nudl|spineshatter"] = { 9, 10, -2, 35 },
			["Xiaohong|spineshatter"] = { 13, 5, 67, 225 },
			["Itsrng|spineshatter"] = { 8, 8, 17, 45 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 225 },
			["Nutcracky|spineshatter"] = { 4, 7, -24, 144 },
			["Vitatwø|spineshatter"] = { 3, 8, -133, 45 },
			["Alisanne|spineshatter"] = { 6, 4, 44, 130 },
			["Ilovejade|spineshatter"] = { 7, 3, -39, 104 },
			["Invinciblexx|spineshatter"] = { 7, 3, -39, 103 },
			["Sheezlong|spineshatter"] = { 6, 4, 44, 130 },
			["Agaj|thunderstrike"] = { 5, 3, -22, 343 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 225 },
			["Wushen|spineshatter"] = { 3, 5, -55, 225 },
			["Zapahsexa|thunderstrike"] = { 5, 3, -22, 344 },
			["Hanmeimei|spineshatter"] = { 3, 3, -9, 45 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 225 },
			["Takbirlol|spineshatter"] = { 3, 3, -15, 174 },
			["Enlightmee|spineshatter"] = { 1, 2, -45, 45 },
			["Szh|spineshatter"] = { 3, 0, 21, 405 },
			["Thadoraa|spineshatter"] = { 3, 0, 22, 405 },
			["Léxington|spineshatter"] = { 2, 0, 13, 495 },
			["Tiffster|spineshatter"] = { 2, 0, 15, 495 },
			["Mblol|spineshatter"] = { 1, 0, 2, 45 },
			["Notagainqt|spineshatter"] = { 1, 0, 2, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 28, 28, 55, 14 },
			["Daisyqt|spineshatter"] = { 24, 28, 20, 45 },
			["Crazymonkeyx|spineshatter"] = { 15, 6, 51, 45 },
			["Shadowteenx|spineshatter"] = { 15, 6, 59, 85 },
			["Amahasala|spineshatter"] = { 9, 10, 18, 33 },
			["Nudl|spineshatter"] = { 9, 10, -2, 35 },
			["Xiaohong|spineshatter"] = { 13, 5, 67, 225 },
			["Itsrng|spineshatter"] = { 8, 8, 17, 45 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 225 },
			["Hurtie|spineshatter"] = { 9, 2, 37, 1416 },
			["Nutcracky|spineshatter"] = { 4, 7, -24, 144 },
			["Vitatwø|spineshatter"] = { 3, 8, -133, 45 },
			["Zanven|spineshatter"] = { 9, 2, 34, 1416 },
			["Alisanne|spineshatter"] = { 6, 4, 44, 130 },
			["Ilovejade|spineshatter"] = { 7, 3, -39, 104 },
			["Invinciblexx|spineshatter"] = { 7, 3, -39, 103 },
			["Sheezlong|spineshatter"] = { 6, 4, 44, 130 },
			["Agaj|thunderstrike"] = { 5, 3, -22, 343 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 225 },
			["Wushen|spineshatter"] = { 3, 5, -55, 225 },
			["Zapahsexa|thunderstrike"] = { 5, 3, -22, 344 },
			["Hanmeimei|spineshatter"] = { 3, 3, -9, 45 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 225 },
			["Takbirlol|spineshatter"] = { 3, 3, -15, 174 },
			["Enlightmee|spineshatter"] = { 1, 2, -45, 45 },
			["Szh|spineshatter"] = { 3, 0, 21, 405 },
			["Thadoraa|spineshatter"] = { 3, 0, 22, 405 },
			["Léxington|spineshatter"] = { 2, 0, 13, 495 },
			["Tiffster|spineshatter"] = { 2, 0, 15, 495 },
			["Mblol|spineshatter"] = { 1, 0, 2, 45 },
			["Notagainqt|spineshatter"] = { 1, 0, 2, 45 },
		},
	},
}

