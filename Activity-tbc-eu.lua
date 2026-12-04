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
	built = 1796410762,
	builtText = "2026-12-04 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 0, 1, -15, 16 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 13, 0, 13, 116 },
			["Notagainqt|spineshatter"] = { 10, 0, 14, 177 },
			["Brubru|spineshatter"] = { 3, 1, -3, 16 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 105 },
			["Lorsh|spineshatter"] = { 3, 0, 9, 96 },
			["Skullords|spineshatter"] = { 0, 2, -25, 105 },
			["Panicspank|spineshatter"] = { 0, 1, -11, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 13, 1, -10, 116 },
			["Notagainqt|spineshatter"] = { 13, 1, -9, 177 },
			["Brubru|spineshatter"] = { 3, 2, -18, 16 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 105 },
			["Darkmid|spineshatter"] = { 0, 4, -40, 206 },
			["Lorsh|spineshatter"] = { 3, 1, -7, 96 },
			["Skullords|spineshatter"] = { 0, 2, -25, 105 },
			["Panicspank|spineshatter"] = { 0, 1, -11, 105 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 13, 1, -10, 116 },
			["Notagainqt|spineshatter"] = { 13, 1, -9, 177 },
			["Brubru|spineshatter"] = { 3, 2, -18, 16 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 105 },
			["Darkmid|spineshatter"] = { 0, 4, -40, 206 },
			["Lorsh|spineshatter"] = { 3, 1, -7, 96 },
			["Skullords|spineshatter"] = { 0, 2, -25, 105 },
			["Panicspank|spineshatter"] = { 0, 1, -11, 105 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 21, 85, 1154 },
			["Daisyqt|spineshatter"] = { 25, 21, 85, 1128 },
			["Mblol|spineshatter"] = { 23, 6, -63, 116 },
			["Notagainqt|spineshatter"] = { 23, 6, -62, 177 },
			["Crazymonkeyx|spineshatter"] = { 15, 6, 51, 1185 },
			["Shadowteenx|spineshatter"] = { 15, 6, 59, 1225 },
			["Amahasala|spineshatter"] = { 9, 10, 18, 1173 },
			["Nudl|spineshatter"] = { 9, 10, -2, 1175 },
			["Xiaohong|spineshatter"] = { 13, 5, 67, 1365 },
			["Itsrng|spineshatter"] = { 8, 8, 17, 1185 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 1365 },
			["Nutcracky|spineshatter"] = { 4, 7, -24, 1284 },
			["Alisanne|spineshatter"] = { 6, 4, 44, 1270 },
			["Iggysmalls|spineshatter"] = { 7, 3, 28, 1055 },
			["Ilovejade|spineshatter"] = { 7, 3, -39, 1244 },
			["Invinciblexx|spineshatter"] = { 7, 3, -39, 1243 },
			["Orcabrina|spineshatter"] = { 2, 8, -36, 1082 },
			["Riotx|spineshatter"] = { 7, 3, 19, 1055 },
			["Sheezlong|spineshatter"] = { 6, 4, 44, 1270 },
			["Sustanøn|spineshatter"] = { 2, 8, -37, 1082 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 1365 },
			["Wushen|spineshatter"] = { 3, 5, -55, 1365 },
			["Hanmeimei|spineshatter"] = { 3, 3, -9, 1185 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 1365 },
			["Takbirlol|spineshatter"] = { 3, 3, -15, 1315 },
			["Brubru|spineshatter"] = { 3, 2, -18, 16 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 105 },
			["Darkmid|spineshatter"] = { 0, 4, -40, 206 },
			["Lorsh|spineshatter"] = { 3, 1, -7, 96 },
			["Enlightmee|spineshatter"] = { 1, 2, -45, 1185 },
			["Skullords|spineshatter"] = { 0, 2, -25, 105 },
			["Panicspank|spineshatter"] = { 0, 1, -11, 105 },
		},
	},
}

