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
	built = 1797753559,
	builtText = "2026-12-20 02:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 0, 2, -41, 109 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 0, 2, -41, 109 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 19, 13, -3, 109 },
			["Lolish|spineshatter"] = { 11, 6, 78, 666 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 705 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 705 },
			["Corness|thunderstrike"] = { 6, 5, -28, 612 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 528 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 525 },
			["Grimroll|thunderstrike"] = { 6, 5, 13, 592 },
			["Iggysmalls|spineshatter"] = { 8, 3, -33, 448 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 529 },
			["Riotx|spineshatter"] = { 8, 3, -33, 448 },
			["Swob|spineshatter"] = { 5, 6, 3, 525 },
			["Zizzap|spineshatter"] = { 6, 3, -13, 601 },
			["Elizondax|spineshatter"] = { 8, 0, 5, 699 },
			["Icehell|spineshatter"] = { 8, 0, 5, 699 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 561 },
			["Kugellblitz|spineshatter"] = { 5, 2, 23, 572 },
			["Mblol|spineshatter"] = { 2, 5, 4, 461 },
			["Neurodrive|spineshatter"] = { 5, 2, 34, 588 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 525 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 525 },
			["Quernx|spineshatter"] = { 1, 0, 3, 677 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 676 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 19, 13, -3, 109 },
			["Mblol|spineshatter"] = { 21, 10, -35, 461 },
			["Lolish|spineshatter"] = { 12, 6, 86, 666 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 705 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 705 },
			["Kugellblitz|spineshatter"] = { 9, 4, 10, 572 },
			["Öt|spineshatter"] = { 9, 3, -11, 829 },
			["Corness|thunderstrike"] = { 6, 5, -28, 612 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 528 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 525 },
			["Grimroll|thunderstrike"] = { 6, 5, 13, 592 },
			["Iggysmalls|spineshatter"] = { 8, 3, -33, 448 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 529 },
			["Riotx|spineshatter"] = { 8, 3, -33, 448 },
			["Swob|spineshatter"] = { 5, 6, 3, 525 },
			["Elizondax|spineshatter"] = { 9, 1, -17, 699 },
			["Icehell|spineshatter"] = { 9, 1, -17, 699 },
			["Zizzap|spineshatter"] = { 6, 3, -13, 601 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 561 },
			["Neurodrive|spineshatter"] = { 5, 2, 34, 588 },
			["Aûruss|spineshatter"] = { 1, 0, 8, 1184 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 885 },
			["Isityou|spineshatter"] = { 0, 1, -2, 826 },
			["Jaanks|spineshatter"] = { 1, 0, 10, 1184 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 894 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 525 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 525 },
			["Quernx|spineshatter"] = { 1, 0, 3, 677 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 676 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 885 },
		},
	},
}

