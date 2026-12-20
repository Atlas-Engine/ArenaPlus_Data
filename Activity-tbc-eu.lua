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
	built = 1797757158,
	builtText = "2026-12-20 03:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 0, 1, -20, 169 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 0, 2, -41, 169 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 10, 9, -36, 169 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 588 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 585 },
			["Iggysmalls|spineshatter"] = { 8, 3, -33, 508 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 589 },
			["Riotx|spineshatter"] = { 8, 3, -33, 508 },
			["Swob|spineshatter"] = { 5, 6, 3, 585 },
			["Corness|thunderstrike"] = { 5, 5, -33, 672 },
			["Grimroll|thunderstrike"] = { 5, 5, 5, 652 },
			["Zizzap|spineshatter"] = { 6, 3, -13, 661 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 621 },
			["Kugellblitz|spineshatter"] = { 5, 2, 23, 632 },
			["Mblol|spineshatter"] = { 2, 5, 4, 521 },
			["Neurodrive|spineshatter"] = { 5, 2, 34, 648 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 585 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 585 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 19, 13, -3, 169 },
			["Mblol|spineshatter"] = { 21, 10, -35, 521 },
			["Lolish|spineshatter"] = { 12, 6, 86, 726 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 765 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 765 },
			["Kugellblitz|spineshatter"] = { 9, 4, 10, 632 },
			["Öt|spineshatter"] = { 9, 3, -11, 889 },
			["Corness|thunderstrike"] = { 6, 5, -28, 672 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 588 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 585 },
			["Grimroll|thunderstrike"] = { 6, 5, 13, 652 },
			["Iggysmalls|spineshatter"] = { 8, 3, -33, 508 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 589 },
			["Riotx|spineshatter"] = { 8, 3, -33, 508 },
			["Swob|spineshatter"] = { 5, 6, 3, 585 },
			["Elizondax|spineshatter"] = { 9, 1, -17, 759 },
			["Icehell|spineshatter"] = { 9, 1, -17, 759 },
			["Zizzap|spineshatter"] = { 6, 3, -13, 661 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 621 },
			["Neurodrive|spineshatter"] = { 5, 2, 34, 648 },
			["Aûruss|spineshatter"] = { 1, 0, 8, 1244 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 945 },
			["Isityou|spineshatter"] = { 0, 1, -2, 886 },
			["Jaanks|spineshatter"] = { 1, 0, 10, 1244 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 954 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 585 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 585 },
			["Quernx|spineshatter"] = { 1, 0, 3, 737 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 736 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 945 },
		},
	},
}

