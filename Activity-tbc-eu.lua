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
	built = 1796385561,
	builtText = "2026-12-04 06:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 9, 5, -55, 665 },
			["Notagainqt|spineshatter"] = { 9, 5, -55, 662 },
			["Iggysmalls|spineshatter"] = { 7, 3, 28, 635 },
			["Orcabrina|spineshatter"] = { 2, 8, -36, 662 },
			["Riotx|spineshatter"] = { 7, 3, 19, 635 },
			["Sustanøn|spineshatter"] = { 2, 8, -37, 662 },
			["Daisyqt|spineshatter"] = { 4, 0, 34, 708 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 21, 85, 734 },
			["Daisyqt|spineshatter"] = { 25, 21, 85, 708 },
			["Crazymonkeyx|spineshatter"] = { 15, 6, 51, 765 },
			["Shadowteenx|spineshatter"] = { 15, 6, 59, 805 },
			["Amahasala|spineshatter"] = { 9, 10, 18, 753 },
			["Nudl|spineshatter"] = { 9, 10, -2, 755 },
			["Xiaohong|spineshatter"] = { 13, 5, 67, 945 },
			["Itsrng|spineshatter"] = { 8, 8, 17, 765 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 945 },
			["Mblol|spineshatter"] = { 10, 5, -53, 665 },
			["Notagainqt|spineshatter"] = { 10, 5, -53, 662 },
			["Nutcracky|spineshatter"] = { 4, 7, -24, 864 },
			["Alisanne|spineshatter"] = { 6, 4, 44, 850 },
			["Iggysmalls|spineshatter"] = { 7, 3, 28, 635 },
			["Ilovejade|spineshatter"] = { 7, 3, -39, 824 },
			["Invinciblexx|spineshatter"] = { 7, 3, -39, 823 },
			["Orcabrina|spineshatter"] = { 2, 8, -36, 662 },
			["Riotx|spineshatter"] = { 7, 3, 19, 635 },
			["Sheezlong|spineshatter"] = { 6, 4, 44, 850 },
			["Sustanøn|spineshatter"] = { 2, 8, -37, 662 },
			["Agaj|thunderstrike"] = { 5, 3, -22, 1063 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 945 },
			["Wushen|spineshatter"] = { 3, 5, -55, 945 },
			["Zapahsexa|thunderstrike"] = { 5, 3, -22, 1064 },
			["Hanmeimei|spineshatter"] = { 3, 3, -9, 765 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 945 },
			["Takbirlol|spineshatter"] = { 3, 3, -15, 895 },
			["Enlightmee|spineshatter"] = { 1, 2, -45, 765 },
			["Szh|spineshatter"] = { 3, 0, 21, 1125 },
			["Thadoraa|spineshatter"] = { 3, 0, 22, 1125 },
			["Léxington|spineshatter"] = { 2, 0, 13, 1215 },
			["Tiffster|spineshatter"] = { 2, 0, 15, 1215 },
		},
	},
}

