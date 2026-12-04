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
	built = 1796414361,
	builtText = "2026-12-04 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Delivers|spineshatter"] = { 6, 4, -1, 32 },
			["Lorsh|spineshatter"] = { 1, 7, -86, 35 },
			["Nutcracky|spineshatter"] = { 0, 2, -18, 12 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 13, 0, 13, 176 },
			["Lorsh|spineshatter"] = { 4, 7, -77, 35 },
			["Delivers|spineshatter"] = { 6, 4, -1, 32 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 12 },
			["Brubru|spineshatter"] = { 3, 1, -3, 76 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 165 },
			["Skullords|spineshatter"] = { 0, 2, -25, 165 },
			["Panicspank|spineshatter"] = { 0, 1, -11, 165 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 13, 1, -10, 176 },
			["Notagainqt|spineshatter"] = { 13, 1, -9, 237 },
			["Lorsh|spineshatter"] = { 4, 8, -93, 35 },
			["Delivers|spineshatter"] = { 6, 4, -1, 32 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 12 },
			["Brubru|spineshatter"] = { 3, 2, -18, 76 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 165 },
			["Darkmid|spineshatter"] = { 0, 4, -40, 266 },
			["Skullords|spineshatter"] = { 0, 2, -25, 165 },
			["Panicspank|spineshatter"] = { 0, 1, -11, 165 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 13, 1, -10, 176 },
			["Notagainqt|spineshatter"] = { 13, 1, -9, 237 },
			["Lorsh|spineshatter"] = { 4, 8, -93, 35 },
			["Delivers|spineshatter"] = { 6, 4, -1, 32 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 12 },
			["Brubru|spineshatter"] = { 3, 2, -18, 76 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 165 },
			["Darkmid|spineshatter"] = { 0, 4, -40, 266 },
			["Skullords|spineshatter"] = { 0, 2, -25, 165 },
			["Panicspank|spineshatter"] = { 0, 1, -11, 165 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 21, 85, 1214 },
			["Daisyqt|spineshatter"] = { 25, 21, 85, 1188 },
			["Mblol|spineshatter"] = { 23, 6, -63, 176 },
			["Notagainqt|spineshatter"] = { 23, 6, -62, 237 },
			["Crazymonkeyx|spineshatter"] = { 15, 6, 51, 1245 },
			["Shadowteenx|spineshatter"] = { 15, 6, 59, 1285 },
			["Amahasala|spineshatter"] = { 9, 10, 18, 1233 },
			["Nudl|spineshatter"] = { 9, 10, -2, 1235 },
			["Xiaohong|spineshatter"] = { 13, 5, 67, 1425 },
			["Nutcracky|spineshatter"] = { 8, 9, 19, 12 },
			["Itsrng|spineshatter"] = { 8, 8, 17, 1245 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 1425 },
			["Lorsh|spineshatter"] = { 4, 8, -93, 35 },
			["Alisanne|spineshatter"] = { 6, 4, 44, 1330 },
			["Delivers|spineshatter"] = { 6, 4, -1, 32 },
			["Iggysmalls|spineshatter"] = { 7, 3, 28, 1115 },
			["Ilovejade|spineshatter"] = { 7, 3, -39, 1304 },
			["Invinciblexx|spineshatter"] = { 7, 3, -39, 1303 },
			["Orcabrina|spineshatter"] = { 2, 8, -36, 1142 },
			["Riotx|spineshatter"] = { 7, 3, 19, 1115 },
			["Sheezlong|spineshatter"] = { 6, 4, 44, 1330 },
			["Sustanøn|spineshatter"] = { 2, 8, -37, 1142 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 1425 },
			["Wushen|spineshatter"] = { 3, 5, -55, 1425 },
			["Hanmeimei|spineshatter"] = { 3, 3, -9, 1245 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 1425 },
			["Takbirlol|spineshatter"] = { 3, 3, -15, 1375 },
			["Brubru|spineshatter"] = { 3, 2, -18, 76 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 165 },
			["Darkmid|spineshatter"] = { 0, 4, -40, 266 },
			["Enlightmee|spineshatter"] = { 1, 2, -45, 1245 },
			["Skullords|spineshatter"] = { 0, 2, -25, 165 },
			["Panicspank|spineshatter"] = { 0, 1, -11, 165 },
		},
	},
}

