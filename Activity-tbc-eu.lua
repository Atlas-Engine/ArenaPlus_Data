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
	built = 1796399961,
	builtText = "2026-12-04 10:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Darkmid|spineshatter"] = { 0, 4, -40, 26 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Darkmid|spineshatter"] = { 0, 4, -40, 26 },
			["Notagainqt|spineshatter"] = { 3, 1, -23, 115 },
			["Brubru|spineshatter"] = { 0, 1, -15, 105 },
			["Lorsh|spineshatter"] = { 0, 1, -16, 105 },
			["Mblol|spineshatter"] = { 0, 1, -23, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Darkmid|spineshatter"] = { 0, 4, -40, 26 },
			["Notagainqt|spineshatter"] = { 3, 1, -23, 115 },
			["Brubru|spineshatter"] = { 0, 1, -15, 105 },
			["Lorsh|spineshatter"] = { 0, 1, -16, 105 },
			["Mblol|spineshatter"] = { 0, 1, -23, 105 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Darkmid|spineshatter"] = { 0, 4, -40, 26 },
			["Notagainqt|spineshatter"] = { 3, 1, -23, 115 },
			["Brubru|spineshatter"] = { 0, 1, -15, 105 },
			["Lorsh|spineshatter"] = { 0, 1, -16, 105 },
			["Mblol|spineshatter"] = { 0, 1, -23, 105 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 21, 85, 974 },
			["Daisyqt|spineshatter"] = { 25, 21, 85, 948 },
			["Crazymonkeyx|spineshatter"] = { 15, 6, 51, 1005 },
			["Shadowteenx|spineshatter"] = { 15, 6, 59, 1045 },
			["Amahasala|spineshatter"] = { 9, 10, 18, 993 },
			["Notagainqt|spineshatter"] = { 13, 6, -76, 115 },
			["Nudl|spineshatter"] = { 9, 10, -2, 995 },
			["Xiaohong|spineshatter"] = { 13, 5, 67, 1185 },
			["Itsrng|spineshatter"] = { 8, 8, 17, 1005 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 1185 },
			["Mblol|spineshatter"] = { 10, 6, -76, 105 },
			["Nutcracky|spineshatter"] = { 4, 7, -24, 1104 },
			["Alisanne|spineshatter"] = { 6, 4, 44, 1090 },
			["Iggysmalls|spineshatter"] = { 7, 3, 28, 875 },
			["Ilovejade|spineshatter"] = { 7, 3, -39, 1064 },
			["Invinciblexx|spineshatter"] = { 7, 3, -39, 1063 },
			["Orcabrina|spineshatter"] = { 2, 8, -36, 902 },
			["Riotx|spineshatter"] = { 7, 3, 19, 875 },
			["Sheezlong|spineshatter"] = { 6, 4, 44, 1090 },
			["Sustanøn|spineshatter"] = { 2, 8, -37, 902 },
			["Agaj|thunderstrike"] = { 5, 3, -22, 1303 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 1185 },
			["Wushen|spineshatter"] = { 3, 5, -55, 1185 },
			["Zapahsexa|thunderstrike"] = { 5, 3, -22, 1304 },
			["Hanmeimei|spineshatter"] = { 3, 3, -9, 1005 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 1185 },
			["Takbirlol|spineshatter"] = { 3, 3, -15, 1135 },
			["Darkmid|spineshatter"] = { 0, 4, -40, 26 },
			["Enlightmee|spineshatter"] = { 1, 2, -45, 1005 },
			["Szh|spineshatter"] = { 3, 0, 21, 1365 },
			["Thadoraa|spineshatter"] = { 3, 0, 22, 1365 },
			["Brubru|spineshatter"] = { 0, 1, -15, 105 },
			["Lorsh|spineshatter"] = { 0, 1, -16, 105 },
		},
	},
}

