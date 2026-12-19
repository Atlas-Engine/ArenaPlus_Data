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
	built = 1797710358,
	builtText = "2026-12-19 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 17, 5, -48, 165 },
			["Kugellblitz|spineshatter"] = { 4, 2, -13, 76 },
			["Öt|spineshatter"] = { 4, 1, 4, 109 },
			["Elizondax|spineshatter"] = { 1, 1, -22, 139 },
			["Icehell|spineshatter"] = { 1, 1, -22, 94 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 165 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 174 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 165 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 19, 5, -39, 165 },
			["Öt|spineshatter"] = { 9, 3, -11, 109 },
			["Kugellblitz|spineshatter"] = { 4, 2, -13, 76 },
			["Elizondax|spineshatter"] = { 1, 1, -22, 139 },
			["Icehell|spineshatter"] = { 1, 1, -22, 94 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 165 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 174 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 165 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 19, 5, -39, 165 },
			["Öt|spineshatter"] = { 9, 3, -11, 109 },
			["Kugellblitz|spineshatter"] = { 4, 2, -13, 76 },
			["Elizondax|spineshatter"] = { 1, 1, -22, 139 },
			["Icehell|spineshatter"] = { 1, 1, -22, 94 },
			["Aûruss|spineshatter"] = { 1, 0, 8, 464 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 165 },
			["Jaanks|spineshatter"] = { 1, 0, 10, 464 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 174 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 165 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 45, 16, -29, 165 },
			["Nosoxx|thunderstrike"] = { 20, 10, 92, 174 },
			["Sonickan|thunderstrike"] = { 19, 8, 90, 1245 },
			["Thadoraa|spineshatter"] = { 21, 6, 102, 1245 },
			["Anhedønia|spineshatter"] = { 5, 9, -171, 1328 },
			["Öt|spineshatter"] = { 9, 3, -11, 109 },
			["Brubru|spineshatter"] = { 9, 1, 32, 1045 },
			["Milevabog|spineshatter"] = { 5, 5, -49, 1245 },
			["Kugellblitz|spineshatter"] = { 4, 2, -13, 76 },
			["Clivv|spineshatter"] = { 3, 0, 23, 1304 },
			["Daisyqt|spineshatter"] = { 3, 0, 23, 1275 },
			["Elizondax|spineshatter"] = { 1, 1, -22, 139 },
			["Icehell|spineshatter"] = { 1, 1, -22, 94 },
			["Aûruss|spineshatter"] = { 1, 0, 8, 464 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 165 },
			["Jaanks|spineshatter"] = { 1, 0, 10, 464 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 165 },
			["Пиноккио|anniversary"] = { 1, 0, 6, 1312 },
			["Сократ|anniversary"] = { 1, 0, 6, 1298 },
		},
	},
}

