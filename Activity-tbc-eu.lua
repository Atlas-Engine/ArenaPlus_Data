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
	built = 1796389162,
	builtText = "2026-12-04 07:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Iggysmalls|spineshatter"] = { 7, 3, 28, 695 },
			["Riotx|spineshatter"] = { 7, 3, 19, 695 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 21, 85, 794 },
			["Daisyqt|spineshatter"] = { 25, 21, 85, 768 },
			["Crazymonkeyx|spineshatter"] = { 15, 6, 51, 825 },
			["Shadowteenx|spineshatter"] = { 15, 6, 59, 865 },
			["Amahasala|spineshatter"] = { 9, 10, 18, 813 },
			["Nudl|spineshatter"] = { 9, 10, -2, 815 },
			["Xiaohong|spineshatter"] = { 13, 5, 67, 1005 },
			["Itsrng|spineshatter"] = { 8, 8, 17, 825 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 1005 },
			["Mblol|spineshatter"] = { 10, 5, -53, 725 },
			["Notagainqt|spineshatter"] = { 10, 5, -53, 722 },
			["Nutcracky|spineshatter"] = { 4, 7, -24, 924 },
			["Alisanne|spineshatter"] = { 6, 4, 44, 910 },
			["Iggysmalls|spineshatter"] = { 7, 3, 28, 695 },
			["Ilovejade|spineshatter"] = { 7, 3, -39, 884 },
			["Invinciblexx|spineshatter"] = { 7, 3, -39, 883 },
			["Orcabrina|spineshatter"] = { 2, 8, -36, 722 },
			["Riotx|spineshatter"] = { 7, 3, 19, 695 },
			["Sheezlong|spineshatter"] = { 6, 4, 44, 910 },
			["Sustanøn|spineshatter"] = { 2, 8, -37, 722 },
			["Agaj|thunderstrike"] = { 5, 3, -22, 1123 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 1005 },
			["Wushen|spineshatter"] = { 3, 5, -55, 1005 },
			["Zapahsexa|thunderstrike"] = { 5, 3, -22, 1124 },
			["Hanmeimei|spineshatter"] = { 3, 3, -9, 825 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 1005 },
			["Takbirlol|spineshatter"] = { 3, 3, -15, 955 },
			["Enlightmee|spineshatter"] = { 1, 2, -45, 825 },
			["Szh|spineshatter"] = { 3, 0, 21, 1185 },
			["Thadoraa|spineshatter"] = { 3, 0, 22, 1185 },
			["Léxington|spineshatter"] = { 2, 0, 13, 1275 },
			["Tiffster|spineshatter"] = { 2, 0, 15, 1275 },
		},
	},
}

