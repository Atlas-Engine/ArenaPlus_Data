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
	built = 1796392758,
	builtText = "2026-12-04 08:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 21, 85, 854 },
			["Daisyqt|spineshatter"] = { 25, 21, 85, 828 },
			["Crazymonkeyx|spineshatter"] = { 15, 6, 51, 885 },
			["Shadowteenx|spineshatter"] = { 15, 6, 59, 925 },
			["Amahasala|spineshatter"] = { 9, 10, 18, 873 },
			["Nudl|spineshatter"] = { 9, 10, -2, 874 },
			["Xiaohong|spineshatter"] = { 13, 5, 67, 1065 },
			["Itsrng|spineshatter"] = { 8, 8, 17, 885 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 1065 },
			["Mblol|spineshatter"] = { 10, 5, -53, 785 },
			["Notagainqt|spineshatter"] = { 10, 5, -53, 782 },
			["Nutcracky|spineshatter"] = { 4, 7, -24, 984 },
			["Alisanne|spineshatter"] = { 6, 4, 44, 970 },
			["Iggysmalls|spineshatter"] = { 7, 3, 28, 755 },
			["Ilovejade|spineshatter"] = { 7, 3, -39, 944 },
			["Invinciblexx|spineshatter"] = { 7, 3, -39, 943 },
			["Orcabrina|spineshatter"] = { 2, 8, -36, 782 },
			["Riotx|spineshatter"] = { 7, 3, 19, 755 },
			["Sheezlong|spineshatter"] = { 6, 4, 44, 970 },
			["Sustanøn|spineshatter"] = { 2, 8, -37, 782 },
			["Agaj|thunderstrike"] = { 5, 3, -22, 1183 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 1065 },
			["Wushen|spineshatter"] = { 3, 5, -55, 1065 },
			["Zapahsexa|thunderstrike"] = { 5, 3, -22, 1184 },
			["Hanmeimei|spineshatter"] = { 3, 3, -9, 885 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 1065 },
			["Takbirlol|spineshatter"] = { 3, 3, -15, 1014 },
			["Enlightmee|spineshatter"] = { 1, 2, -45, 885 },
			["Szh|spineshatter"] = { 3, 0, 21, 1245 },
			["Thadoraa|spineshatter"] = { 3, 0, 22, 1245 },
			["Léxington|spineshatter"] = { 2, 0, 13, 1335 },
			["Tiffster|spineshatter"] = { 2, 0, 15, 1335 },
		},
	},
}

