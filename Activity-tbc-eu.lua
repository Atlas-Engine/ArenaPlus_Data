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
	built = 1797739157,
	builtText = "2026-12-19 10:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 10, 7, 5, 285 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 288 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 285 },
			["Iggysmalls|spineshatter"] = { 8, 3, -33, 208 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 289 },
			["Riotx|spineshatter"] = { 8, 3, -33, 208 },
			["Swob|spineshatter"] = { 5, 6, 3, 285 },
			["Grimroll|thunderstrike"] = { 5, 5, 5, 352 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 321 },
			["Kugellblitz|spineshatter"] = { 5, 2, 23, 332 },
			["Mblol|spineshatter"] = { 2, 5, 4, 221 },
			["Neurodrive|spineshatter"] = { 5, 2, 34, 348 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 285 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 285 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 19, 11, 38, 285 },
			["Mblol|spineshatter"] = { 19, 10, -44, 221 },
			["Lolish|spineshatter"] = { 12, 6, 86, 426 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 465 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 465 },
			["Kugellblitz|spineshatter"] = { 9, 4, 10, 332 },
			["Corness|thunderstrike"] = { 6, 5, -28, 372 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 288 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 285 },
			["Grimroll|thunderstrike"] = { 6, 5, 13, 352 },
			["Iggysmalls|spineshatter"] = { 8, 3, -33, 208 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 289 },
			["Riotx|spineshatter"] = { 8, 3, -33, 208 },
			["Swob|spineshatter"] = { 5, 6, 3, 285 },
			["Elizondax|spineshatter"] = { 9, 1, -17, 459 },
			["Icehell|spineshatter"] = { 9, 1, -17, 459 },
			["Zizzap|spineshatter"] = { 6, 3, -13, 361 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 321 },
			["Neurodrive|spineshatter"] = { 5, 2, 34, 348 },
			["Öt|spineshatter"] = { 4, 1, 4, 589 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 645 },
			["Isityou|spineshatter"] = { 0, 1, -2, 586 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 654 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 285 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 285 },
			["Quernx|spineshatter"] = { 1, 0, 3, 437 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 436 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 645 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 21, 10, -35, 221 },
			["Brubru|spineshatter"] = { 19, 11, 38, 285 },
			["Lolish|spineshatter"] = { 12, 6, 86, 426 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 465 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 465 },
			["Kugellblitz|spineshatter"] = { 9, 4, 10, 332 },
			["Öt|spineshatter"] = { 9, 3, -11, 589 },
			["Corness|thunderstrike"] = { 6, 5, -28, 372 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 288 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 285 },
			["Grimroll|thunderstrike"] = { 6, 5, 13, 352 },
			["Iggysmalls|spineshatter"] = { 8, 3, -33, 208 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 289 },
			["Riotx|spineshatter"] = { 8, 3, -33, 208 },
			["Swob|spineshatter"] = { 5, 6, 3, 285 },
			["Elizondax|spineshatter"] = { 9, 1, -17, 459 },
			["Icehell|spineshatter"] = { 9, 1, -17, 459 },
			["Zizzap|spineshatter"] = { 6, 3, -13, 361 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 321 },
			["Neurodrive|spineshatter"] = { 5, 2, 34, 348 },
			["Aûruss|spineshatter"] = { 1, 0, 8, 944 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 645 },
			["Isityou|spineshatter"] = { 0, 1, -2, 586 },
			["Jaanks|spineshatter"] = { 1, 0, 10, 944 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 654 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 285 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 285 },
			["Quernx|spineshatter"] = { 1, 0, 3, 437 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 436 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 645 },
		},
	},
}

