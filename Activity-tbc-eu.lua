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
	built = 1797703161,
	builtText = "2026-12-19 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 17, 5, -48, 45 },
			["Elizondax|spineshatter"] = { 1, 1, -22, 19 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 45 },
			["Icehell|spineshatter"] = { 0, 1, -22, 45 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 54 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 17, 5, -48, 45 },
			["Elizondax|spineshatter"] = { 1, 1, -22, 19 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 45 },
			["Icehell|spineshatter"] = { 0, 1, -22, 45 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 54 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 19, 5, -39, 45 },
			["Öt|spineshatter"] = { 5, 2, -15, 225 },
			["Elizondax|spineshatter"] = { 1, 1, -22, 19 },
			["Aûruss|spineshatter"] = { 1, 0, 8, 344 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 45 },
			["Icehell|spineshatter"] = { 0, 1, -22, 45 },
			["Jaanks|spineshatter"] = { 1, 0, 10, 344 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 54 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 19, 5, -39, 45 },
			["Öt|spineshatter"] = { 5, 2, -15, 225 },
			["Elizondax|spineshatter"] = { 1, 1, -22, 19 },
			["Aûruss|spineshatter"] = { 1, 0, 8, 344 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 45 },
			["Icehell|spineshatter"] = { 0, 1, -22, 45 },
			["Jaanks|spineshatter"] = { 1, 0, 10, 344 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 54 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 45, 16, -29, 45 },
			["Nosoxx|thunderstrike"] = { 20, 10, 92, 54 },
			["Sonickan|thunderstrike"] = { 19, 8, 90, 1125 },
			["Thadoraa|spineshatter"] = { 21, 6, 102, 1125 },
			["Anhedønia|spineshatter"] = { 5, 9, -171, 1208 },
			["Brubru|spineshatter"] = { 9, 1, 32, 925 },
			["Milevabog|spineshatter"] = { 5, 5, -49, 1125 },
			["Öt|spineshatter"] = { 5, 2, -15, 225 },
			["Clivv|spineshatter"] = { 3, 0, 23, 1184 },
			["Daisyqt|spineshatter"] = { 3, 0, 23, 1155 },
			["Elizondax|spineshatter"] = { 1, 1, -22, 19 },
			["Aûruss|spineshatter"] = { 1, 0, 8, 344 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 45 },
			["Icehell|spineshatter"] = { 0, 1, -22, 45 },
			["Jaanks|spineshatter"] = { 1, 0, 10, 344 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 45 },
			["Пиноккио|anniversary"] = { 1, 0, 6, 1192 },
			["Сократ|anniversary"] = { 1, 0, 6, 1178 },
		},
	},
}

