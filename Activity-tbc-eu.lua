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
	built = 1796403572,
	builtText = "2026-12-04 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Notagainqt|spineshatter"] = { 10, 0, 14, 57 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Notagainqt|spineshatter"] = { 13, 1, -9, 57 },
			["Darkmid|spineshatter"] = { 0, 4, -40, 86 },
			["Brubru|spineshatter"] = { 0, 1, -15, 166 },
			["Lorsh|spineshatter"] = { 0, 1, -16, 166 },
			["Mblol|spineshatter"] = { 0, 1, -23, 166 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Notagainqt|spineshatter"] = { 13, 1, -9, 57 },
			["Darkmid|spineshatter"] = { 0, 4, -40, 86 },
			["Brubru|spineshatter"] = { 0, 1, -15, 166 },
			["Lorsh|spineshatter"] = { 0, 1, -16, 166 },
			["Mblol|spineshatter"] = { 0, 1, -23, 166 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Notagainqt|spineshatter"] = { 13, 1, -9, 57 },
			["Darkmid|spineshatter"] = { 0, 4, -40, 86 },
			["Brubru|spineshatter"] = { 0, 1, -15, 166 },
			["Lorsh|spineshatter"] = { 0, 1, -16, 166 },
			["Mblol|spineshatter"] = { 0, 1, -23, 166 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 21, 85, 1034 },
			["Daisyqt|spineshatter"] = { 25, 21, 85, 1008 },
			["Notagainqt|spineshatter"] = { 23, 6, -62, 57 },
			["Crazymonkeyx|spineshatter"] = { 15, 6, 51, 1066 },
			["Shadowteenx|spineshatter"] = { 15, 6, 59, 1106 },
			["Amahasala|spineshatter"] = { 9, 10, 18, 1054 },
			["Nudl|spineshatter"] = { 9, 10, -2, 1055 },
			["Xiaohong|spineshatter"] = { 13, 5, 67, 1246 },
			["Itsrng|spineshatter"] = { 8, 8, 17, 1066 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 1246 },
			["Mblol|spineshatter"] = { 10, 6, -76, 166 },
			["Nutcracky|spineshatter"] = { 4, 7, -24, 1164 },
			["Alisanne|spineshatter"] = { 6, 4, 44, 1150 },
			["Iggysmalls|spineshatter"] = { 7, 3, 28, 935 },
			["Ilovejade|spineshatter"] = { 7, 3, -39, 1124 },
			["Invinciblexx|spineshatter"] = { 7, 3, -39, 1123 },
			["Orcabrina|spineshatter"] = { 2, 8, -36, 962 },
			["Riotx|spineshatter"] = { 7, 3, 19, 935 },
			["Sheezlong|spineshatter"] = { 6, 4, 44, 1150 },
			["Sustanøn|spineshatter"] = { 2, 8, -37, 962 },
			["Agaj|thunderstrike"] = { 5, 3, -22, 1363 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 1246 },
			["Wushen|spineshatter"] = { 3, 5, -55, 1246 },
			["Zapahsexa|thunderstrike"] = { 5, 3, -22, 1364 },
			["Hanmeimei|spineshatter"] = { 3, 3, -9, 1066 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 1246 },
			["Takbirlol|spineshatter"] = { 3, 3, -15, 1195 },
			["Darkmid|spineshatter"] = { 0, 4, -40, 86 },
			["Enlightmee|spineshatter"] = { 1, 2, -45, 1066 },
			["Szh|spineshatter"] = { 3, 0, 21, 1426 },
			["Thadoraa|spineshatter"] = { 3, 0, 22, 1426 },
			["Brubru|spineshatter"] = { 0, 1, -15, 166 },
			["Lorsh|spineshatter"] = { 0, 1, -16, 166 },
		},
	},
}

