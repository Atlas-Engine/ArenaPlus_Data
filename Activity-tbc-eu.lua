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
	built = 1796407164,
	builtText = "2026-12-04 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 13, 0, 13, 56 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 45 },
			["Brubru|spineshatter"] = { 3, 0, 12, 37 },
			["Lorsh|spineshatter"] = { 3, 0, 9, 36 },
			["Skullords|spineshatter"] = { 0, 2, -25, 45 },
			["Panicspank|spineshatter"] = { 0, 1, -11, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 13, 0, 13, 56 },
			["Notagainqt|spineshatter"] = { 10, 0, 14, 117 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 45 },
			["Darkmid|spineshatter"] = { 0, 4, -40, 146 },
			["Brubru|spineshatter"] = { 3, 0, 12, 37 },
			["Lorsh|spineshatter"] = { 3, 0, 9, 36 },
			["Skullords|spineshatter"] = { 0, 2, -25, 45 },
			["Panicspank|spineshatter"] = { 0, 1, -11, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 13, 1, -10, 56 },
			["Notagainqt|spineshatter"] = { 13, 1, -9, 117 },
			["Brubru|spineshatter"] = { 3, 1, -3, 37 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 45 },
			["Darkmid|spineshatter"] = { 0, 4, -40, 146 },
			["Lorsh|spineshatter"] = { 3, 1, -7, 36 },
			["Skullords|spineshatter"] = { 0, 2, -25, 45 },
			["Panicspank|spineshatter"] = { 0, 1, -11, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 13, 1, -10, 56 },
			["Notagainqt|spineshatter"] = { 13, 1, -9, 117 },
			["Brubru|spineshatter"] = { 3, 1, -3, 37 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 45 },
			["Darkmid|spineshatter"] = { 0, 4, -40, 146 },
			["Lorsh|spineshatter"] = { 3, 1, -7, 36 },
			["Skullords|spineshatter"] = { 0, 2, -25, 45 },
			["Panicspank|spineshatter"] = { 0, 1, -11, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 21, 85, 1094 },
			["Daisyqt|spineshatter"] = { 25, 21, 85, 1068 },
			["Mblol|spineshatter"] = { 23, 6, -63, 56 },
			["Notagainqt|spineshatter"] = { 23, 6, -62, 117 },
			["Crazymonkeyx|spineshatter"] = { 15, 6, 51, 1125 },
			["Shadowteenx|spineshatter"] = { 15, 6, 59, 1165 },
			["Amahasala|spineshatter"] = { 9, 10, 18, 1113 },
			["Nudl|spineshatter"] = { 9, 10, -2, 1115 },
			["Xiaohong|spineshatter"] = { 13, 5, 67, 1305 },
			["Itsrng|spineshatter"] = { 8, 8, 17, 1125 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 1305 },
			["Nutcracky|spineshatter"] = { 4, 7, -24, 1224 },
			["Alisanne|spineshatter"] = { 6, 4, 44, 1210 },
			["Iggysmalls|spineshatter"] = { 7, 3, 28, 995 },
			["Ilovejade|spineshatter"] = { 7, 3, -39, 1184 },
			["Invinciblexx|spineshatter"] = { 7, 3, -39, 1183 },
			["Orcabrina|spineshatter"] = { 2, 8, -36, 1022 },
			["Riotx|spineshatter"] = { 7, 3, 19, 995 },
			["Sheezlong|spineshatter"] = { 6, 4, 44, 1210 },
			["Sustanøn|spineshatter"] = { 2, 8, -37, 1022 },
			["Agaj|thunderstrike"] = { 5, 3, -22, 1423 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 1305 },
			["Wushen|spineshatter"] = { 3, 5, -55, 1305 },
			["Zapahsexa|thunderstrike"] = { 5, 3, -22, 1424 },
			["Hanmeimei|spineshatter"] = { 3, 3, -9, 1125 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 1305 },
			["Takbirlol|spineshatter"] = { 3, 3, -15, 1255 },
			["Brubru|spineshatter"] = { 3, 1, -3, 37 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 45 },
			["Darkmid|spineshatter"] = { 0, 4, -40, 146 },
			["Lorsh|spineshatter"] = { 3, 1, -7, 36 },
			["Enlightmee|spineshatter"] = { 1, 2, -45, 1125 },
			["Skullords|spineshatter"] = { 0, 2, -25, 45 },
			["Panicspank|spineshatter"] = { 0, 1, -11, 45 },
		},
	},
}

