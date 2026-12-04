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
	built = 1796345956,
	builtText = "2026-12-03 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 9, 5, -55, 5 },
			["Daisyqt|spineshatter"] = { 4, 0, 34, 48 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 15, 15, 6, 74 },
			["Daisyqt|spineshatter"] = { 15, 15, 6, 48 },
			["Crazymonkeyx|spineshatter"] = { 15, 6, 51, 105 },
			["Shadowteenx|spineshatter"] = { 15, 6, 59, 145 },
			["Amahasala|spineshatter"] = { 9, 10, 18, 93 },
			["Nudl|spineshatter"] = { 9, 10, -2, 94 },
			["Mblol|spineshatter"] = { 10, 5, -53, 5 },
			["Vitatwø|spineshatter"] = { 3, 8, -133, 105 },
			["Ilovejade|spineshatter"] = { 7, 3, -39, 164 },
			["Invinciblexx|spineshatter"] = { 7, 3, -39, 163 },
			["Itsrng|spineshatter"] = { 4, 5, -15, 105 },
			["Hanmeimei|spineshatter"] = { 3, 3, -9, 105 },
			["Enlightmee|spineshatter"] = { 1, 2, -45, 105 },
			["Notagainqt|spineshatter"] = { 1, 0, 2, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 21, 85, 74 },
			["Daisyqt|spineshatter"] = { 25, 21, 85, 48 },
			["Crazymonkeyx|spineshatter"] = { 15, 6, 51, 105 },
			["Shadowteenx|spineshatter"] = { 15, 6, 59, 145 },
			["Amahasala|spineshatter"] = { 9, 10, 18, 93 },
			["Nudl|spineshatter"] = { 9, 10, -2, 94 },
			["Xiaohong|spineshatter"] = { 13, 5, 67, 285 },
			["Itsrng|spineshatter"] = { 8, 8, 17, 105 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 285 },
			["Mblol|spineshatter"] = { 10, 5, -53, 5 },
			["Nutcracky|spineshatter"] = { 4, 7, -24, 204 },
			["Vitatwø|spineshatter"] = { 3, 8, -133, 105 },
			["Alisanne|spineshatter"] = { 6, 4, 44, 190 },
			["Ilovejade|spineshatter"] = { 7, 3, -39, 164 },
			["Invinciblexx|spineshatter"] = { 7, 3, -39, 163 },
			["Sheezlong|spineshatter"] = { 6, 4, 44, 190 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 285 },
			["Wushen|spineshatter"] = { 3, 5, -55, 285 },
			["Hanmeimei|spineshatter"] = { 3, 3, -9, 105 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 285 },
			["Takbirlol|spineshatter"] = { 3, 3, -15, 234 },
			["Enlightmee|spineshatter"] = { 1, 2, -45, 105 },
			["Notagainqt|spineshatter"] = { 1, 0, 2, 105 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 21, 85, 74 },
			["Daisyqt|spineshatter"] = { 25, 21, 85, 48 },
			["Crazymonkeyx|spineshatter"] = { 15, 6, 51, 105 },
			["Shadowteenx|spineshatter"] = { 15, 6, 59, 145 },
			["Amahasala|spineshatter"] = { 9, 10, 18, 93 },
			["Nudl|spineshatter"] = { 9, 10, -2, 94 },
			["Xiaohong|spineshatter"] = { 13, 5, 67, 285 },
			["Itsrng|spineshatter"] = { 8, 8, 17, 105 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 285 },
			["Mblol|spineshatter"] = { 10, 5, -53, 5 },
			["Nutcracky|spineshatter"] = { 4, 7, -24, 204 },
			["Vitatwø|spineshatter"] = { 3, 8, -133, 105 },
			["Alisanne|spineshatter"] = { 6, 4, 44, 190 },
			["Ilovejade|spineshatter"] = { 7, 3, -39, 164 },
			["Invinciblexx|spineshatter"] = { 7, 3, -39, 163 },
			["Sheezlong|spineshatter"] = { 6, 4, 44, 190 },
			["Agaj|thunderstrike"] = { 5, 3, -22, 403 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 285 },
			["Wushen|spineshatter"] = { 3, 5, -55, 285 },
			["Zapahsexa|thunderstrike"] = { 5, 3, -22, 404 },
			["Hanmeimei|spineshatter"] = { 3, 3, -9, 105 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 285 },
			["Takbirlol|spineshatter"] = { 3, 3, -15, 234 },
			["Enlightmee|spineshatter"] = { 1, 2, -45, 105 },
			["Szh|spineshatter"] = { 3, 0, 21, 465 },
			["Thadoraa|spineshatter"] = { 3, 0, 22, 465 },
			["Léxington|spineshatter"] = { 2, 0, 13, 555 },
			["Tiffster|spineshatter"] = { 2, 0, 15, 555 },
			["Notagainqt|spineshatter"] = { 1, 0, 2, 105 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 21, 85, 74 },
			["Daisyqt|spineshatter"] = { 25, 21, 85, 48 },
			["Crazymonkeyx|spineshatter"] = { 15, 6, 51, 105 },
			["Shadowteenx|spineshatter"] = { 15, 6, 59, 145 },
			["Amahasala|spineshatter"] = { 9, 10, 18, 93 },
			["Nudl|spineshatter"] = { 9, 10, -2, 94 },
			["Xiaohong|spineshatter"] = { 13, 5, 67, 285 },
			["Itsrng|spineshatter"] = { 8, 8, 17, 105 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 285 },
			["Mblol|spineshatter"] = { 10, 5, -53, 5 },
			["Nutcracky|spineshatter"] = { 4, 7, -24, 204 },
			["Vitatwø|spineshatter"] = { 3, 8, -133, 105 },
			["Alisanne|spineshatter"] = { 6, 4, 44, 190 },
			["Ilovejade|spineshatter"] = { 7, 3, -39, 164 },
			["Invinciblexx|spineshatter"] = { 7, 3, -39, 163 },
			["Sheezlong|spineshatter"] = { 6, 4, 44, 190 },
			["Agaj|thunderstrike"] = { 5, 3, -22, 403 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 285 },
			["Wushen|spineshatter"] = { 3, 5, -55, 285 },
			["Zapahsexa|thunderstrike"] = { 5, 3, -22, 404 },
			["Hanmeimei|spineshatter"] = { 3, 3, -9, 105 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 285 },
			["Takbirlol|spineshatter"] = { 3, 3, -15, 234 },
			["Enlightmee|spineshatter"] = { 1, 2, -45, 105 },
			["Szh|spineshatter"] = { 3, 0, 21, 465 },
			["Thadoraa|spineshatter"] = { 3, 0, 22, 465 },
			["Léxington|spineshatter"] = { 2, 0, 13, 555 },
			["Tiffster|spineshatter"] = { 2, 0, 15, 555 },
			["Notagainqt|spineshatter"] = { 1, 0, 2, 105 },
		},
	},
}

