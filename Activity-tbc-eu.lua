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
	built = 1797865156,
	builtText = "2026-12-21 09:59 AM",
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
			["Clivv|spineshatter"] = { 31, 27, 0, 879 },
			["Daisyqt|spineshatter"] = { 31, 27, 0, 882 },
			["Orcabrina|spineshatter"] = { 27, 24, 32, 898 },
			["Sustanøn|spineshatter"] = { 27, 24, 32, 872 },
			["Mblol|spineshatter"] = { 25, 6, 197, 870 },
			["Corness|thunderstrike"] = { 14, 12, 15, 1043 },
			["Grimroll|thunderstrike"] = { 14, 12, 76, 962 },
			["Dapqueue|spineshatter"] = { 9, 13, -23, 1125 },
			["Dominus|spineshatter"] = { 9, 13, -33, 1125 },
			["Syztem|spineshatter"] = { 18, 4, 92, 1212 },
			["Sonickan|thunderstrike"] = { 6, 15, -96, 932 },
			["Пиноккио|anniversary"] = { 10, 8, -47, 1008 },
			["Сократ|anniversary"] = { 10, 8, -47, 1020 },
			["Desm|spineshatter"] = { 11, 6, 9, 1039 },
			["Mashylya|spineshatter"] = { 11, 6, 56, 1038 },
			["Nosoxx|thunderstrike"] = { 7, 6, 25, 1128 },
			["Bernadotte|thunderstrike"] = { 6, 6, 27, 1148 },
			["Monstertilin|thunderstrike"] = { 6, 6, 24, 1125 },
			["Schurkelade|spineshatter"] = { 5, 6, -106, 1002 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 945 },
			["Primár|spineshatter"] = { 8, 2, 55, 945 },
			["Tchiin|thunderstrike"] = { 6, 3, 17, 1187 },
			["Egirlshealer|spineshatter"] = { 3, 4, -17, 1038 },
			["Gangstuh|spineshatter"] = { 3, 4, -17, 1039 },
			["Brubru|spineshatter"] = { 2, 4, -30, 912 },
			["Muttii|spineshatter"] = { 3, 2, -5, 1305 },
			["Saumagén|spineshatter"] = { 5, 0, 43, 1305 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 872 },
			["Mercatore|spineshatter"] = { 0, 3, -26, 1117 },
			["Lolish|spineshatter"] = { 1, 1, 3, 1125 },
			["Givilsleg|thunderstrike"] = { 0, 1, -11, 1253 },
			["Isityou|spineshatter"] = { 0, 1, -8, 1426 },
			["Koeter|spineshatter"] = { 1, 0, 8, 1001 },
			["Tamár|spineshatter"] = { 1, 0, 9, 1001 },
		},
	},
}

