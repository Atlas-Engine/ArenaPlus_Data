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
	built = 1797767956,
	builtText = "2026-12-20 06:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 0, 1, -20, 348 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Iggysmalls|spineshatter"] = { 5, 2, -34, 688 },
			["Mblol|spineshatter"] = { 2, 5, 4, 701 },
			["Brubru|spineshatter"] = { 0, 2, -41, 348 },
			["Riotx|spineshatter"] = { 1, 1, -20, 688 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 19, 13, -3, 348 },
			["Mblol|spineshatter"] = { 21, 10, -35, 701 },
			["Lolish|spineshatter"] = { 12, 6, 86, 906 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 945 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 945 },
			["Kugellblitz|spineshatter"] = { 9, 4, 10, 812 },
			["Öt|spineshatter"] = { 9, 3, -11, 1069 },
			["Corness|thunderstrike"] = { 6, 5, -28, 852 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 768 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 765 },
			["Grimroll|thunderstrike"] = { 6, 5, 13, 832 },
			["Iggysmalls|spineshatter"] = { 8, 3, -33, 688 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 769 },
			["Riotx|spineshatter"] = { 8, 3, -33, 688 },
			["Swob|spineshatter"] = { 5, 6, 3, 765 },
			["Elizondax|spineshatter"] = { 9, 1, -17, 939 },
			["Icehell|spineshatter"] = { 9, 1, -17, 939 },
			["Zizzap|spineshatter"] = { 6, 3, -13, 841 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 801 },
			["Neurodrive|spineshatter"] = { 5, 2, 34, 828 },
			["Aûruss|spineshatter"] = { 1, 0, 8, 1424 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 1125 },
			["Isityou|spineshatter"] = { 0, 1, -2, 1066 },
			["Jaanks|spineshatter"] = { 1, 0, 10, 1424 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 1134 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 765 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 765 },
			["Quernx|spineshatter"] = { 1, 0, 3, 917 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 916 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 1125 },
		},
	},
}

