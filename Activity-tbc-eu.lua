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
	built = 1796378365,
	builtText = "2026-12-04 04:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 15, 15, 6, 614 },
			["Daisyqt|spineshatter"] = { 15, 15, 6, 588 },
			["Crazymonkeyx|spineshatter"] = { 15, 6, 51, 645 },
			["Shadowteenx|spineshatter"] = { 15, 6, 59, 685 },
			["Amahasala|spineshatter"] = { 9, 10, 18, 633 },
			["Nudl|spineshatter"] = { 9, 10, -2, 635 },
			["Mblol|spineshatter"] = { 10, 5, -53, 545 },
			["Notagainqt|spineshatter"] = { 10, 5, -53, 542 },
			["Iggysmalls|spineshatter"] = { 7, 3, 28, 515 },
			["Ilovejade|spineshatter"] = { 7, 3, -39, 704 },
			["Invinciblexx|spineshatter"] = { 7, 3, -39, 703 },
			["Orcabrina|spineshatter"] = { 2, 8, -36, 542 },
			["Riotx|spineshatter"] = { 7, 3, 19, 515 },
			["Sustanøn|spineshatter"] = { 2, 8, -37, 542 },
			["Itsrng|spineshatter"] = { 4, 5, -15, 645 },
			["Hanmeimei|spineshatter"] = { 3, 3, -9, 645 },
			["Enlightmee|spineshatter"] = { 1, 2, -45, 645 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 21, 85, 614 },
			["Daisyqt|spineshatter"] = { 25, 21, 85, 588 },
			["Crazymonkeyx|spineshatter"] = { 15, 6, 51, 645 },
			["Shadowteenx|spineshatter"] = { 15, 6, 59, 685 },
			["Amahasala|spineshatter"] = { 9, 10, 18, 633 },
			["Nudl|spineshatter"] = { 9, 10, -2, 635 },
			["Xiaohong|spineshatter"] = { 13, 5, 67, 825 },
			["Itsrng|spineshatter"] = { 8, 8, 17, 645 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 825 },
			["Mblol|spineshatter"] = { 10, 5, -53, 545 },
			["Notagainqt|spineshatter"] = { 10, 5, -53, 542 },
			["Nutcracky|spineshatter"] = { 4, 7, -24, 744 },
			["Alisanne|spineshatter"] = { 6, 4, 44, 730 },
			["Iggysmalls|spineshatter"] = { 7, 3, 28, 515 },
			["Ilovejade|spineshatter"] = { 7, 3, -39, 704 },
			["Invinciblexx|spineshatter"] = { 7, 3, -39, 703 },
			["Orcabrina|spineshatter"] = { 2, 8, -36, 542 },
			["Riotx|spineshatter"] = { 7, 3, 19, 515 },
			["Sheezlong|spineshatter"] = { 6, 4, 44, 730 },
			["Sustanøn|spineshatter"] = { 2, 8, -37, 542 },
			["Agaj|thunderstrike"] = { 5, 3, -22, 943 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 825 },
			["Wushen|spineshatter"] = { 3, 5, -55, 825 },
			["Zapahsexa|thunderstrike"] = { 5, 3, -22, 944 },
			["Hanmeimei|spineshatter"] = { 3, 3, -9, 645 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 825 },
			["Takbirlol|spineshatter"] = { 3, 3, -15, 775 },
			["Enlightmee|spineshatter"] = { 1, 2, -45, 645 },
			["Szh|spineshatter"] = { 3, 0, 21, 1005 },
			["Thadoraa|spineshatter"] = { 3, 0, 22, 1005 },
			["Léxington|spineshatter"] = { 2, 0, 13, 1095 },
			["Tiffster|spineshatter"] = { 2, 0, 15, 1095 },
		},
	},
}

