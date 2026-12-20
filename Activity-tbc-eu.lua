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
	built = 1797746363,
	builtText = "2026-12-20 12:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 0, 1, -21, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 0, 1, -21, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Iggysmalls|spineshatter"] = { 5, 2, -34, 328 },
			["Mblol|spineshatter"] = { 2, 5, 4, 341 },
			["Riotx|spineshatter"] = { 1, 1, -20, 328 },
			["Brubru|spineshatter"] = { 0, 1, -21, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 19, 12, 17, 45 },
			["Lolish|spineshatter"] = { 11, 6, 78, 546 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 585 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 585 },
			["Kugellblitz|spineshatter"] = { 9, 4, 10, 452 },
			["Corness|thunderstrike"] = { 6, 5, -28, 492 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 409 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 405 },
			["Grimroll|thunderstrike"] = { 6, 5, 13, 472 },
			["Iggysmalls|spineshatter"] = { 8, 3, -33, 328 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 409 },
			["Riotx|spineshatter"] = { 8, 3, -33, 328 },
			["Swob|spineshatter"] = { 5, 6, 3, 405 },
			["Icehell|spineshatter"] = { 9, 0, 5, 579 },
			["Zizzap|spineshatter"] = { 6, 3, -13, 481 },
			["Elizondax|spineshatter"] = { 8, 0, 5, 579 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 441 },
			["Mblol|spineshatter"] = { 2, 5, 4, 341 },
			["Neurodrive|spineshatter"] = { 5, 2, 34, 468 },
			["Öt|spineshatter"] = { 4, 1, 4, 709 },
			["Isityou|spineshatter"] = { 0, 1, -2, 707 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 405 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 405 },
			["Quernx|spineshatter"] = { 1, 0, 3, 557 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 556 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 19, 12, 17, 45 },
			["Mblol|spineshatter"] = { 21, 10, -35, 341 },
			["Lolish|spineshatter"] = { 12, 6, 86, 546 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 585 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 585 },
			["Kugellblitz|spineshatter"] = { 9, 4, 10, 452 },
			["Öt|spineshatter"] = { 9, 3, -11, 709 },
			["Corness|thunderstrike"] = { 6, 5, -28, 492 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 409 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 405 },
			["Grimroll|thunderstrike"] = { 6, 5, 13, 472 },
			["Iggysmalls|spineshatter"] = { 8, 3, -33, 328 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 409 },
			["Riotx|spineshatter"] = { 8, 3, -33, 328 },
			["Swob|spineshatter"] = { 5, 6, 3, 405 },
			["Elizondax|spineshatter"] = { 9, 1, -17, 579 },
			["Icehell|spineshatter"] = { 9, 1, -17, 579 },
			["Zizzap|spineshatter"] = { 6, 3, -13, 481 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 441 },
			["Neurodrive|spineshatter"] = { 5, 2, 34, 468 },
			["Aûruss|spineshatter"] = { 1, 0, 8, 1064 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 765 },
			["Isityou|spineshatter"] = { 0, 1, -2, 707 },
			["Jaanks|spineshatter"] = { 1, 0, 10, 1064 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 774 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 405 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 405 },
			["Quernx|spineshatter"] = { 1, 0, 3, 557 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 556 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 765 },
		},
	},
}

