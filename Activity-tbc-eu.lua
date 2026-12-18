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
	built = 1797631159,
	builtText = "2026-12-18 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 15, 2, 73, 105 },
			["Thadoraa|spineshatter"] = { 15, 2, 99, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 15, 2, 73, 105 },
			["Thadoraa|spineshatter"] = { 15, 2, 99, 105 },
			["Skullords|spineshatter"] = { 5, 5, -42, 181 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 15, 2, 73, 105 },
			["Thadoraa|spineshatter"] = { 15, 2, 99, 105 },
			["Skullords|spineshatter"] = { 7, 6, -49, 181 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Daisyqt|spineshatter"] = { 19, 16, 47, 1335 },
			["Mblol|spineshatter"] = { 18, 13, -21, 105 },
			["Hurtie|spineshatter"] = { 16, 11, 38, 1274 },
			["Zanven|spineshatter"] = { 16, 11, 38, 1274 },
			["Darkmid|spineshatter"] = { 20, 6, 86, 1376 },
			["Palabola|spineshatter"] = { 20, 6, 183, 1365 },
			["Clivv|spineshatter"] = { 11, 13, -19, 1339 },
			["Orcabrina|spineshatter"] = { 7, 13, -103, 1427 },
			["Sustanøn|spineshatter"] = { 7, 13, -103, 1427 },
			["Izabelyrg|spineshatter"] = { 10, 7, 11, 1365 },
			["Thadoraa|spineshatter"] = { 15, 2, 99, 105 },
			["Bananagram|spineshatter"] = { 6, 7, -15, 1430 },
			["Jaguár|spineshatter"] = { 6, 7, -18, 1429 },
			["Skullords|spineshatter"] = { 7, 6, -49, 181 },
			["Iogaila|spineshatter"] = { 8, 3, 27, 1436 },
			["Alisanne|spineshatter"] = { 9, 1, 66, 1438 },
			["Sheezlong|spineshatter"] = { 9, 1, 66, 1438 },
			["Elmiclo|spineshatter"] = { 3, 6, -31, 1385 },
			["Swob|spineshatter"] = { 3, 6, -31, 1385 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 1245 },
			["Riotx|spineshatter"] = { 5, 3, -8, 1288 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 1284 },
			["Kiirbylølz|thunderstrike"] = { 3, 4, 24, 1422 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 1231 },
			["Oldp|spineshatter"] = { 2, 2, -1, 1365 },
			["Instantv|spineshatter"] = { 2, 0, 6, 1365 },
		},
	},
}

