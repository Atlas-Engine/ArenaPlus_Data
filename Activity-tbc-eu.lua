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
	built = 1797872362,
	builtText = "2026-12-21 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 0, 4, -32, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 0, 4, -32, 46 },
			["Neepz|spineshatter"] = { 4, 0, 18, 87 },
			["Tbchypè|spineshatter"] = { 4, 0, 15, 87 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 0, 4, -32, 46 },
			["Neepz|spineshatter"] = { 4, 0, 18, 87 },
			["Tbchypè|spineshatter"] = { 4, 0, 15, 87 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 0, 4, -32, 46 },
			["Neepz|spineshatter"] = { 4, 0, 18, 87 },
			["Tbchypè|spineshatter"] = { 4, 0, 15, 87 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 31, 27, 0, 999 },
			["Daisyqt|spineshatter"] = { 31, 27, 0, 1002 },
			["Orcabrina|spineshatter"] = { 27, 24, 32, 1018 },
			["Sustanøn|spineshatter"] = { 27, 24, 32, 993 },
			["Mblol|spineshatter"] = { 25, 10, 165, 46 },
			["Corness|thunderstrike"] = { 14, 12, 15, 1164 },
			["Grimroll|thunderstrike"] = { 14, 12, 76, 1082 },
			["Dapqueue|spineshatter"] = { 9, 13, -23, 1245 },
			["Dominus|spineshatter"] = { 9, 13, -33, 1245 },
			["Syztem|spineshatter"] = { 18, 4, 92, 1332 },
			["Sonickan|thunderstrike"] = { 6, 15, -96, 1052 },
			["Пиноккио|anniversary"] = { 10, 8, -47, 1128 },
			["Сократ|anniversary"] = { 10, 8, -47, 1140 },
			["Desm|spineshatter"] = { 11, 6, 9, 1159 },
			["Mashylya|spineshatter"] = { 11, 6, 56, 1158 },
			["Nosoxx|thunderstrike"] = { 7, 6, 25, 1248 },
			["Bernadotte|thunderstrike"] = { 6, 6, 27, 1268 },
			["Schurkelade|spineshatter"] = { 5, 6, -106, 1122 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 1065 },
			["Primár|spineshatter"] = { 8, 2, 55, 1065 },
			["Tchiin|thunderstrike"] = { 6, 3, 17, 1307 },
			["Tbchypè|spineshatter"] = { 6, 2, -16, 87 },
			["Egirlshealer|spineshatter"] = { 3, 4, -17, 1158 },
			["Gangstuh|spineshatter"] = { 3, 4, -17, 1159 },
			["Brubru|spineshatter"] = { 2, 4, -30, 1032 },
			["Muttii|spineshatter"] = { 3, 2, -5, 1425 },
			["Saumagén|spineshatter"] = { 5, 0, 43, 1425 },
			["Neepz|spineshatter"] = { 4, 0, 18, 87 },
			["Lolish|spineshatter"] = { 1, 1, 3, 1245 },
			["Mercatore|spineshatter"] = { 0, 2, -22, 1237 },
			["Monstertilin|thunderstrike"] = { 2, 0, 22, 1245 },
			["Givilsleg|thunderstrike"] = { 0, 1, -11, 1373 },
			["Koeter|spineshatter"] = { 1, 0, 8, 1122 },
			["Tamár|spineshatter"] = { 1, 0, 9, 1121 },
		},
	},
}

