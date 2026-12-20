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
	built = 1797742755,
	builtText = "2026-12-19 11:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 10, 7, 5, 345 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 348 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 345 },
			["Iggysmalls|spineshatter"] = { 8, 3, -33, 268 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 349 },
			["Riotx|spineshatter"] = { 8, 3, -33, 268 },
			["Swob|spineshatter"] = { 5, 6, 3, 345 },
			["Mblol|spineshatter"] = { 2, 5, 4, 281 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 345 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 345 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 19, 11, 38, 345 },
			["Mblol|spineshatter"] = { 19, 10, -44, 281 },
			["Lolish|spineshatter"] = { 11, 6, 78, 486 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 525 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 525 },
			["Kugellblitz|spineshatter"] = { 9, 4, 10, 392 },
			["Corness|thunderstrike"] = { 6, 5, -28, 432 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 348 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 345 },
			["Grimroll|thunderstrike"] = { 6, 5, 13, 412 },
			["Iggysmalls|spineshatter"] = { 8, 3, -33, 268 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 349 },
			["Riotx|spineshatter"] = { 8, 3, -33, 268 },
			["Swob|spineshatter"] = { 5, 6, 3, 345 },
			["Elizondax|spineshatter"] = { 9, 1, -17, 519 },
			["Icehell|spineshatter"] = { 9, 1, -17, 519 },
			["Zizzap|spineshatter"] = { 6, 3, -13, 421 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 381 },
			["Neurodrive|spineshatter"] = { 5, 2, 34, 408 },
			["Öt|spineshatter"] = { 4, 1, 4, 649 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 705 },
			["Isityou|spineshatter"] = { 0, 1, -2, 646 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 714 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 345 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 345 },
			["Quernx|spineshatter"] = { 1, 0, 3, 497 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 496 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 705 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 21, 10, -35, 281 },
			["Brubru|spineshatter"] = { 19, 11, 38, 345 },
			["Lolish|spineshatter"] = { 12, 6, 86, 486 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 525 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 525 },
			["Kugellblitz|spineshatter"] = { 9, 4, 10, 392 },
			["Öt|spineshatter"] = { 9, 3, -11, 649 },
			["Corness|thunderstrike"] = { 6, 5, -28, 432 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 348 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 345 },
			["Grimroll|thunderstrike"] = { 6, 5, 13, 412 },
			["Iggysmalls|spineshatter"] = { 8, 3, -33, 268 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 349 },
			["Riotx|spineshatter"] = { 8, 3, -33, 268 },
			["Swob|spineshatter"] = { 5, 6, 3, 345 },
			["Elizondax|spineshatter"] = { 9, 1, -17, 519 },
			["Icehell|spineshatter"] = { 9, 1, -17, 519 },
			["Zizzap|spineshatter"] = { 6, 3, -13, 421 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 381 },
			["Neurodrive|spineshatter"] = { 5, 2, 34, 408 },
			["Aûruss|spineshatter"] = { 1, 0, 8, 1004 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 705 },
			["Isityou|spineshatter"] = { 0, 1, -2, 646 },
			["Jaanks|spineshatter"] = { 1, 0, 10, 1004 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 714 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 345 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 345 },
			["Quernx|spineshatter"] = { 1, 0, 3, 497 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 496 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 705 },
		},
	},
}

