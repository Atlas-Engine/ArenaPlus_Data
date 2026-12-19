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
	built = 1797717563,
	builtText = "2026-12-19 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 5, 5, -33, 12 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Lolish|spineshatter"] = { 11, 6, 78, 66 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 105 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 105 },
			["Brubru|spineshatter"] = { 9, 4, 33, 105 },
			["Corness|thunderstrike"] = { 6, 5, -28, 12 },
			["Elizondax|spineshatter"] = { 8, 0, 5, 99 },
			["Icehell|spineshatter"] = { 8, 0, 5, 99 },
			["Grimroll|thunderstrike"] = { 1, 0, 8, 105 },
			["Quernx|spineshatter"] = { 1, 0, 3, 77 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 76 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 17, 5, -48, 285 },
			["Lolish|spineshatter"] = { 12, 6, 86, 66 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 105 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 105 },
			["Brubru|spineshatter"] = { 9, 4, 33, 105 },
			["Corness|thunderstrike"] = { 6, 5, -28, 12 },
			["Elizondax|spineshatter"] = { 9, 1, -17, 99 },
			["Icehell|spineshatter"] = { 9, 1, -17, 99 },
			["Kugellblitz|spineshatter"] = { 4, 2, -13, 196 },
			["Öt|spineshatter"] = { 4, 1, 4, 229 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 285 },
			["Grimroll|thunderstrike"] = { 1, 0, 8, 105 },
			["Isityou|spineshatter"] = { 0, 1, -2, 227 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 294 },
			["Quernx|spineshatter"] = { 1, 0, 3, 77 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 76 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 285 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 19, 5, -39, 285 },
			["Lolish|spineshatter"] = { 12, 6, 86, 66 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 105 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 105 },
			["Brubru|spineshatter"] = { 9, 4, 33, 105 },
			["Öt|spineshatter"] = { 9, 3, -11, 229 },
			["Corness|thunderstrike"] = { 6, 5, -28, 12 },
			["Elizondax|spineshatter"] = { 9, 1, -17, 99 },
			["Icehell|spineshatter"] = { 9, 1, -17, 99 },
			["Kugellblitz|spineshatter"] = { 4, 2, -13, 196 },
			["Aûruss|spineshatter"] = { 1, 0, 8, 584 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 285 },
			["Grimroll|thunderstrike"] = { 1, 0, 8, 105 },
			["Isityou|spineshatter"] = { 0, 1, -2, 227 },
			["Jaanks|spineshatter"] = { 1, 0, 10, 584 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 294 },
			["Quernx|spineshatter"] = { 1, 0, 3, 77 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 76 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 285 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 30, 14, -102, 285 },
			["Sonickan|thunderstrike"] = { 19, 8, 90, 1365 },
			["Milevabog|spineshatter"] = { 13, 13, -48, 105 },
			["Brubru|spineshatter"] = { 18, 5, 65, 105 },
			["Nosoxx|thunderstrike"] = { 17, 3, 133, 294 },
			["Lolish|spineshatter"] = { 12, 6, 86, 66 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 105 },
			["Öt|spineshatter"] = { 9, 3, -11, 229 },
			["Corness|thunderstrike"] = { 6, 5, -28, 12 },
			["Elizondax|spineshatter"] = { 9, 1, -17, 99 },
			["Icehell|spineshatter"] = { 9, 1, -17, 99 },
			["Thadoraa|spineshatter"] = { 6, 4, 3, 1365 },
			["Kugellblitz|spineshatter"] = { 4, 2, -13, 196 },
			["Clivv|spineshatter"] = { 3, 0, 23, 1424 },
			["Daisyqt|spineshatter"] = { 3, 0, 23, 1395 },
			["Aûruss|spineshatter"] = { 1, 0, 8, 584 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 285 },
			["Grimroll|thunderstrike"] = { 1, 0, 8, 105 },
			["Isityou|spineshatter"] = { 0, 1, -2, 227 },
			["Jaanks|spineshatter"] = { 1, 0, 10, 584 },
			["Quernx|spineshatter"] = { 1, 0, 3, 77 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 76 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 285 },
			["Пиноккио|anniversary"] = { 1, 0, 6, 1432 },
			["Сократ|anniversary"] = { 1, 0, 6, 1418 },
		},
	},
}

