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
	built = 1797861563,
	builtText = "2026-12-21 08:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 31, 27, 0, 819 },
			["Daisyqt|spineshatter"] = { 31, 27, 0, 822 },
			["Orcabrina|spineshatter"] = { 27, 24, 32, 838 },
			["Sustanøn|spineshatter"] = { 27, 24, 32, 813 },
			["Mblol|spineshatter"] = { 25, 6, 197, 810 },
			["Corness|thunderstrike"] = { 14, 12, 15, 984 },
			["Grimroll|thunderstrike"] = { 14, 12, 76, 902 },
			["Dapqueue|spineshatter"] = { 9, 13, -23, 1065 },
			["Dominus|spineshatter"] = { 9, 13, -33, 1065 },
			["Syztem|spineshatter"] = { 18, 4, 92, 1152 },
			["Sonickan|thunderstrike"] = { 6, 15, -96, 872 },
			["Пиноккио|anniversary"] = { 10, 8, -47, 948 },
			["Сократ|anniversary"] = { 10, 8, -47, 960 },
			["Desm|spineshatter"] = { 11, 6, 9, 979 },
			["Mashylya|spineshatter"] = { 11, 6, 56, 978 },
			["Nosoxx|thunderstrike"] = { 7, 6, 25, 1068 },
			["Bernadotte|thunderstrike"] = { 6, 6, 27, 1088 },
			["Monstertilin|thunderstrike"] = { 6, 6, 24, 1065 },
			["Schurkelade|spineshatter"] = { 5, 6, -106, 942 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 885 },
			["Primár|spineshatter"] = { 8, 2, 55, 885 },
			["Tchiin|thunderstrike"] = { 6, 3, 17, 1127 },
			["Egirlshealer|spineshatter"] = { 3, 4, -17, 978 },
			["Gangstuh|spineshatter"] = { 3, 4, -17, 979 },
			["Brubru|spineshatter"] = { 2, 4, -30, 852 },
			["Muttii|spineshatter"] = { 3, 2, -5, 1245 },
			["Myrtilles|spineshatter"] = { 3, 2, -28, 1393 },
			["Saumagén|spineshatter"] = { 5, 0, 43, 1245 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 812 },
			["Dexorym|spineshatter"] = { 3, 0, 5, 1425 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 1425 },
			["Mercatore|spineshatter"] = { 0, 3, -26, 1057 },
			["Lolish|spineshatter"] = { 1, 1, 3, 1065 },
			["Givilsleg|thunderstrike"] = { 0, 1, -11, 1193 },
			["Isityou|spineshatter"] = { 0, 1, -8, 1366 },
			["Koeter|spineshatter"] = { 1, 0, 8, 942 },
			["Tamár|spineshatter"] = { 1, 0, 9, 941 },
		},
	},
}

