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
	built = 1797706760,
	builtText = "2026-12-19 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Kugellblitz|spineshatter"] = { 4, 2, -13, 16 },
			["Öt|spineshatter"] = { 4, 1, 4, 49 },
			["Icehell|spineshatter"] = { 1, 0, 0, 34 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 17, 5, -48, 105 },
			["Kugellblitz|spineshatter"] = { 4, 2, -13, 16 },
			["Öt|spineshatter"] = { 4, 1, 4, 49 },
			["Elizondax|spineshatter"] = { 1, 1, -22, 79 },
			["Icehell|spineshatter"] = { 1, 1, -22, 34 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 105 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 114 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 19, 5, -39, 105 },
			["Öt|spineshatter"] = { 9, 3, -11, 49 },
			["Kugellblitz|spineshatter"] = { 4, 2, -13, 16 },
			["Elizondax|spineshatter"] = { 1, 1, -22, 79 },
			["Icehell|spineshatter"] = { 1, 1, -22, 34 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 105 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 114 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 105 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 19, 5, -39, 105 },
			["Öt|spineshatter"] = { 9, 3, -11, 49 },
			["Kugellblitz|spineshatter"] = { 4, 2, -13, 16 },
			["Elizondax|spineshatter"] = { 1, 1, -22, 79 },
			["Icehell|spineshatter"] = { 1, 1, -22, 34 },
			["Aûruss|spineshatter"] = { 1, 0, 8, 404 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 105 },
			["Jaanks|spineshatter"] = { 1, 0, 10, 404 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 114 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 105 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 45, 16, -29, 105 },
			["Nosoxx|thunderstrike"] = { 20, 10, 92, 114 },
			["Sonickan|thunderstrike"] = { 19, 8, 90, 1185 },
			["Thadoraa|spineshatter"] = { 21, 6, 102, 1185 },
			["Anhedønia|spineshatter"] = { 5, 9, -171, 1268 },
			["Öt|spineshatter"] = { 9, 3, -11, 49 },
			["Brubru|spineshatter"] = { 9, 1, 32, 985 },
			["Milevabog|spineshatter"] = { 5, 5, -49, 1185 },
			["Kugellblitz|spineshatter"] = { 4, 2, -13, 16 },
			["Clivv|spineshatter"] = { 3, 0, 23, 1244 },
			["Daisyqt|spineshatter"] = { 3, 0, 23, 1215 },
			["Elizondax|spineshatter"] = { 1, 1, -22, 79 },
			["Icehell|spineshatter"] = { 1, 1, -22, 34 },
			["Aûruss|spineshatter"] = { 1, 0, 8, 404 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 105 },
			["Jaanks|spineshatter"] = { 1, 0, 10, 404 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 105 },
			["Пиноккио|anniversary"] = { 1, 0, 6, 1252 },
			["Сократ|anniversary"] = { 1, 0, 6, 1238 },
		},
	},
}

