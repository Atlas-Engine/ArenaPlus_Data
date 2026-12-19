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
	built = 1797713957,
	builtText = "2026-12-19 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Lolish|spineshatter"] = { 11, 6, 78, 6 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 45 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 45 },
			["Brubru|spineshatter"] = { 9, 4, 33, 45 },
			["Elizondax|spineshatter"] = { 8, 0, 5, 39 },
			["Icehell|spineshatter"] = { 8, 0, 5, 39 },
			["Corness|thunderstrike"] = { 1, 0, 5, 45 },
			["Grimroll|thunderstrike"] = { 1, 0, 8, 45 },
			["Quernx|spineshatter"] = { 1, 0, 3, 17 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 16 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Lolish|spineshatter"] = { 11, 6, 78, 6 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 45 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 45 },
			["Brubru|spineshatter"] = { 9, 4, 33, 45 },
			["Icehell|spineshatter"] = { 9, 0, 5, 39 },
			["Elizondax|spineshatter"] = { 8, 0, 5, 39 },
			["Kugellblitz|spineshatter"] = { 4, 2, -13, 136 },
			["Öt|spineshatter"] = { 4, 1, 4, 169 },
			["Corness|thunderstrike"] = { 1, 0, 5, 45 },
			["Grimroll|thunderstrike"] = { 1, 0, 8, 45 },
			["Isityou|spineshatter"] = { 0, 1, -2, 166 },
			["Quernx|spineshatter"] = { 1, 0, 3, 17 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 16 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 17, 5, -48, 225 },
			["Lolish|spineshatter"] = { 12, 6, 86, 6 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 45 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 45 },
			["Brubru|spineshatter"] = { 9, 4, 33, 45 },
			["Elizondax|spineshatter"] = { 9, 1, -17, 39 },
			["Icehell|spineshatter"] = { 9, 1, -17, 39 },
			["Kugellblitz|spineshatter"] = { 4, 2, -13, 136 },
			["Öt|spineshatter"] = { 4, 1, 4, 169 },
			["Corness|thunderstrike"] = { 1, 0, 5, 45 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 225 },
			["Grimroll|thunderstrike"] = { 1, 0, 8, 45 },
			["Isityou|spineshatter"] = { 0, 1, -2, 166 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 234 },
			["Quernx|spineshatter"] = { 1, 0, 3, 17 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 16 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 225 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 19, 5, -39, 225 },
			["Lolish|spineshatter"] = { 12, 6, 86, 6 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 45 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 45 },
			["Brubru|spineshatter"] = { 9, 4, 33, 45 },
			["Öt|spineshatter"] = { 9, 3, -11, 169 },
			["Elizondax|spineshatter"] = { 9, 1, -17, 39 },
			["Icehell|spineshatter"] = { 9, 1, -17, 39 },
			["Kugellblitz|spineshatter"] = { 4, 2, -13, 136 },
			["Aûruss|spineshatter"] = { 1, 0, 8, 524 },
			["Corness|thunderstrike"] = { 1, 0, 5, 45 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 225 },
			["Grimroll|thunderstrike"] = { 1, 0, 8, 45 },
			["Isityou|spineshatter"] = { 0, 1, -2, 166 },
			["Jaanks|spineshatter"] = { 1, 0, 10, 524 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 234 },
			["Quernx|spineshatter"] = { 1, 0, 3, 17 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 16 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 225 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 30, 14, -102, 225 },
			["Sonickan|thunderstrike"] = { 19, 8, 90, 1305 },
			["Milevabog|spineshatter"] = { 13, 13, -48, 45 },
			["Brubru|spineshatter"] = { 18, 5, 65, 45 },
			["Nosoxx|thunderstrike"] = { 17, 3, 133, 234 },
			["Lolish|spineshatter"] = { 12, 6, 86, 6 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 45 },
			["Anhedønia|spineshatter"] = { 5, 9, -171, 1388 },
			["Öt|spineshatter"] = { 9, 3, -11, 169 },
			["Elizondax|spineshatter"] = { 9, 1, -17, 39 },
			["Icehell|spineshatter"] = { 9, 1, -17, 39 },
			["Thadoraa|spineshatter"] = { 6, 4, 3, 1305 },
			["Kugellblitz|spineshatter"] = { 4, 2, -13, 136 },
			["Clivv|spineshatter"] = { 3, 0, 23, 1364 },
			["Daisyqt|spineshatter"] = { 3, 0, 23, 1335 },
			["Aûruss|spineshatter"] = { 1, 0, 8, 524 },
			["Corness|thunderstrike"] = { 1, 0, 5, 45 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 225 },
			["Grimroll|thunderstrike"] = { 1, 0, 8, 45 },
			["Isityou|spineshatter"] = { 0, 1, -2, 166 },
			["Jaanks|spineshatter"] = { 1, 0, 10, 524 },
			["Quernx|spineshatter"] = { 1, 0, 3, 17 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 16 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 225 },
			["Пиноккио|anniversary"] = { 1, 0, 6, 1372 },
			["Сократ|anniversary"] = { 1, 0, 6, 1358 },
		},
	},
}

