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
	built = 1797731964,
	builtText = "2026-12-19 08:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 10, 7, 5, 165 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 169 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 165 },
			["Iggysmalls|spineshatter"] = { 8, 3, -33, 88 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 169 },
			["Riotx|spineshatter"] = { 8, 3, -33, 88 },
			["Swob|spineshatter"] = { 5, 6, 3, 165 },
			["Mblol|spineshatter"] = { 2, 5, 4, 101 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 165 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 165 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 19, 11, 38, 165 },
			["Lolish|spineshatter"] = { 11, 6, 78, 306 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 345 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 345 },
			["Corness|thunderstrike"] = { 6, 5, -28, 252 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 169 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 165 },
			["Grimroll|thunderstrike"] = { 6, 5, 13, 232 },
			["Iggysmalls|spineshatter"] = { 8, 3, -33, 88 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 169 },
			["Riotx|spineshatter"] = { 8, 3, -33, 88 },
			["Swob|spineshatter"] = { 5, 6, 3, 165 },
			["Zizzap|spineshatter"] = { 6, 3, -13, 241 },
			["Elizondax|spineshatter"] = { 8, 0, 5, 339 },
			["Icehell|spineshatter"] = { 8, 0, 5, 339 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 201 },
			["Kugellblitz|spineshatter"] = { 5, 2, 23, 212 },
			["Mblol|spineshatter"] = { 2, 5, 4, 101 },
			["Neurodrive|spineshatter"] = { 5, 2, 34, 228 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 165 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 165 },
			["Quernx|spineshatter"] = { 1, 0, 3, 317 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 316 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 21, 10, -35, 101 },
			["Brubru|spineshatter"] = { 19, 11, 38, 165 },
			["Lolish|spineshatter"] = { 12, 6, 86, 306 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 345 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 345 },
			["Kugellblitz|spineshatter"] = { 9, 4, 10, 212 },
			["Öt|spineshatter"] = { 9, 3, -11, 469 },
			["Corness|thunderstrike"] = { 6, 5, -28, 252 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 169 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 165 },
			["Grimroll|thunderstrike"] = { 6, 5, 13, 232 },
			["Iggysmalls|spineshatter"] = { 8, 3, -33, 88 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 169 },
			["Riotx|spineshatter"] = { 8, 3, -33, 88 },
			["Swob|spineshatter"] = { 5, 6, 3, 165 },
			["Elizondax|spineshatter"] = { 9, 1, -17, 339 },
			["Icehell|spineshatter"] = { 9, 1, -17, 339 },
			["Zizzap|spineshatter"] = { 6, 3, -13, 241 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 201 },
			["Neurodrive|spineshatter"] = { 5, 2, 34, 228 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 525 },
			["Isityou|spineshatter"] = { 0, 1, -2, 467 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 534 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 165 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 165 },
			["Quernx|spineshatter"] = { 1, 0, 3, 317 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 316 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 525 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 28, 12, 70, 165 },
			["Mblol|spineshatter"] = { 21, 10, -35, 101 },
			["Lolish|spineshatter"] = { 12, 6, 86, 306 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 345 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 345 },
			["Kugellblitz|spineshatter"] = { 9, 4, 10, 212 },
			["Öt|spineshatter"] = { 9, 3, -11, 469 },
			["Corness|thunderstrike"] = { 6, 5, -28, 252 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 169 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 165 },
			["Grimroll|thunderstrike"] = { 6, 5, 13, 232 },
			["Iggysmalls|spineshatter"] = { 8, 3, -33, 88 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 169 },
			["Riotx|spineshatter"] = { 8, 3, -33, 88 },
			["Swob|spineshatter"] = { 5, 6, 3, 165 },
			["Elizondax|spineshatter"] = { 9, 1, -17, 339 },
			["Icehell|spineshatter"] = { 9, 1, -17, 339 },
			["Zizzap|spineshatter"] = { 6, 3, -13, 241 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 201 },
			["Neurodrive|spineshatter"] = { 5, 2, 34, 228 },
			["Aûruss|spineshatter"] = { 1, 0, 8, 824 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 525 },
			["Isityou|spineshatter"] = { 0, 1, -2, 467 },
			["Jaanks|spineshatter"] = { 1, 0, 10, 824 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 534 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 165 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 165 },
			["Quernx|spineshatter"] = { 1, 0, 3, 317 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 316 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 525 },
		},
	},
}

