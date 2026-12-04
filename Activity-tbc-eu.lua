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
	built = 1796396359,
	builtText = "2026-12-04 09:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Notagainqt|spineshatter"] = { 3, 1, -23, 55 },
			["Brubru|spineshatter"] = { 0, 1, -15, 45 },
			["Lorsh|spineshatter"] = { 0, 1, -16, 45 },
			["Mblol|spineshatter"] = { 0, 1, -23, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Notagainqt|spineshatter"] = { 3, 1, -23, 55 },
			["Brubru|spineshatter"] = { 0, 1, -15, 45 },
			["Lorsh|spineshatter"] = { 0, 1, -16, 45 },
			["Mblol|spineshatter"] = { 0, 1, -23, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Notagainqt|spineshatter"] = { 3, 1, -23, 55 },
			["Brubru|spineshatter"] = { 0, 1, -15, 45 },
			["Lorsh|spineshatter"] = { 0, 1, -16, 45 },
			["Mblol|spineshatter"] = { 0, 1, -23, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Notagainqt|spineshatter"] = { 3, 1, -23, 55 },
			["Brubru|spineshatter"] = { 0, 1, -15, 45 },
			["Lorsh|spineshatter"] = { 0, 1, -16, 45 },
			["Mblol|spineshatter"] = { 0, 1, -23, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 21, 85, 914 },
			["Daisyqt|spineshatter"] = { 25, 21, 85, 888 },
			["Crazymonkeyx|spineshatter"] = { 15, 6, 51, 945 },
			["Shadowteenx|spineshatter"] = { 15, 6, 59, 985 },
			["Amahasala|spineshatter"] = { 9, 10, 18, 933 },
			["Notagainqt|spineshatter"] = { 13, 6, -76, 55 },
			["Nudl|spineshatter"] = { 9, 10, -2, 934 },
			["Xiaohong|spineshatter"] = { 13, 5, 67, 1125 },
			["Itsrng|spineshatter"] = { 8, 8, 17, 945 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 1125 },
			["Mblol|spineshatter"] = { 10, 6, -76, 45 },
			["Nutcracky|spineshatter"] = { 4, 7, -24, 1044 },
			["Alisanne|spineshatter"] = { 6, 4, 44, 1030 },
			["Iggysmalls|spineshatter"] = { 7, 3, 28, 815 },
			["Ilovejade|spineshatter"] = { 7, 3, -39, 1004 },
			["Invinciblexx|spineshatter"] = { 7, 3, -39, 1003 },
			["Orcabrina|spineshatter"] = { 2, 8, -36, 842 },
			["Riotx|spineshatter"] = { 7, 3, 19, 815 },
			["Sheezlong|spineshatter"] = { 6, 4, 44, 1030 },
			["Sustanøn|spineshatter"] = { 2, 8, -37, 842 },
			["Agaj|thunderstrike"] = { 5, 3, -22, 1243 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 1125 },
			["Wushen|spineshatter"] = { 3, 5, -55, 1125 },
			["Zapahsexa|thunderstrike"] = { 5, 3, -22, 1244 },
			["Hanmeimei|spineshatter"] = { 3, 3, -9, 945 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 1125 },
			["Takbirlol|spineshatter"] = { 3, 3, -15, 1074 },
			["Enlightmee|spineshatter"] = { 1, 2, -45, 945 },
			["Szh|spineshatter"] = { 3, 0, 21, 1305 },
			["Thadoraa|spineshatter"] = { 3, 0, 22, 1305 },
			["Léxington|spineshatter"] = { 2, 0, 13, 1395 },
			["Tiffster|spineshatter"] = { 2, 0, 15, 1395 },
			["Brubru|spineshatter"] = { 0, 1, -15, 45 },
			["Lorsh|spineshatter"] = { 0, 1, -16, 45 },
		},
	},
}

