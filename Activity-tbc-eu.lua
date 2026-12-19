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
	built = 1797721162,
	builtText = "2026-12-19 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Grimroll|thunderstrike"] = { 5, 5, 5, 52 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 21 },
			["Kugellblitz|spineshatter"] = { 5, 2, 23, 32 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Lolish|spineshatter"] = { 11, 6, 78, 126 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 165 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 165 },
			["Brubru|spineshatter"] = { 9, 4, 33, 165 },
			["Corness|thunderstrike"] = { 6, 5, -28, 72 },
			["Grimroll|thunderstrike"] = { 6, 5, 13, 52 },
			["Zizzap|spineshatter"] = { 6, 3, -13, 61 },
			["Elizondax|spineshatter"] = { 8, 0, 5, 159 },
			["Icehell|spineshatter"] = { 8, 0, 5, 159 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 21 },
			["Kugellblitz|spineshatter"] = { 5, 2, 23, 32 },
			["Quernx|spineshatter"] = { 1, 0, 3, 137 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 136 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 17, 5, -48, 345 },
			["Lolish|spineshatter"] = { 11, 6, 78, 126 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 165 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 165 },
			["Brubru|spineshatter"] = { 9, 4, 33, 165 },
			["Kugellblitz|spineshatter"] = { 9, 4, 10, 32 },
			["Corness|thunderstrike"] = { 6, 5, -28, 72 },
			["Grimroll|thunderstrike"] = { 6, 5, 13, 52 },
			["Elizondax|spineshatter"] = { 9, 1, -17, 159 },
			["Icehell|spineshatter"] = { 9, 1, -17, 159 },
			["Zizzap|spineshatter"] = { 6, 3, -13, 61 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 21 },
			["Öt|spineshatter"] = { 4, 1, 4, 289 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 345 },
			["Isityou|spineshatter"] = { 0, 1, -2, 287 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 354 },
			["Quernx|spineshatter"] = { 1, 0, 3, 137 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 136 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 345 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 19, 5, -39, 345 },
			["Lolish|spineshatter"] = { 12, 6, 86, 126 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 165 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 165 },
			["Brubru|spineshatter"] = { 9, 4, 33, 165 },
			["Kugellblitz|spineshatter"] = { 9, 4, 10, 32 },
			["Öt|spineshatter"] = { 9, 3, -11, 289 },
			["Corness|thunderstrike"] = { 6, 5, -28, 72 },
			["Grimroll|thunderstrike"] = { 6, 5, 13, 52 },
			["Elizondax|spineshatter"] = { 9, 1, -17, 159 },
			["Icehell|spineshatter"] = { 9, 1, -17, 159 },
			["Zizzap|spineshatter"] = { 6, 3, -13, 61 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 21 },
			["Aûruss|spineshatter"] = { 1, 0, 8, 644 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 345 },
			["Isityou|spineshatter"] = { 0, 1, -2, 287 },
			["Jaanks|spineshatter"] = { 1, 0, 10, 644 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 354 },
			["Quernx|spineshatter"] = { 1, 0, 3, 137 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 136 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 345 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 30, 14, -102, 345 },
			["Sonickan|thunderstrike"] = { 19, 8, 90, 1425 },
			["Milevabog|spineshatter"] = { 13, 13, -48, 165 },
			["Brubru|spineshatter"] = { 18, 5, 65, 165 },
			["Lolish|spineshatter"] = { 12, 6, 86, 126 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 165 },
			["Kugellblitz|spineshatter"] = { 9, 4, 10, 32 },
			["Öt|spineshatter"] = { 9, 3, -11, 289 },
			["Corness|thunderstrike"] = { 6, 5, -28, 72 },
			["Grimroll|thunderstrike"] = { 6, 5, 13, 52 },
			["Elizondax|spineshatter"] = { 9, 1, -17, 159 },
			["Icehell|spineshatter"] = { 9, 1, -17, 159 },
			["Thadoraa|spineshatter"] = { 6, 4, 3, 1425 },
			["Zizzap|spineshatter"] = { 6, 3, -13, 61 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 21 },
			["Aûruss|spineshatter"] = { 1, 0, 8, 644 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 345 },
			["Isityou|spineshatter"] = { 0, 1, -2, 287 },
			["Jaanks|spineshatter"] = { 1, 0, 10, 644 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 354 },
			["Quernx|spineshatter"] = { 1, 0, 3, 137 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 136 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 345 },
		},
	},
}

