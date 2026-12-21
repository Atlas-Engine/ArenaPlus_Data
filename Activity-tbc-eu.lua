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
	built = 1797868759,
	builtText = "2026-12-21 10:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Neepz|spineshatter"] = { 4, 0, 18, 27 },
			["Tbchypè|spineshatter"] = { 4, 0, 15, 27 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Neepz|spineshatter"] = { 4, 0, 18, 27 },
			["Tbchypè|spineshatter"] = { 4, 0, 15, 27 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Neepz|spineshatter"] = { 4, 0, 18, 27 },
			["Tbchypè|spineshatter"] = { 4, 0, 15, 27 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Neepz|spineshatter"] = { 4, 0, 18, 27 },
			["Tbchypè|spineshatter"] = { 4, 0, 15, 27 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 31, 27, 0, 939 },
			["Daisyqt|spineshatter"] = { 31, 27, 0, 942 },
			["Orcabrina|spineshatter"] = { 27, 24, 32, 958 },
			["Sustanøn|spineshatter"] = { 27, 24, 32, 932 },
			["Mblol|spineshatter"] = { 25, 6, 197, 930 },
			["Corness|thunderstrike"] = { 14, 12, 15, 1104 },
			["Grimroll|thunderstrike"] = { 14, 12, 76, 1022 },
			["Dapqueue|spineshatter"] = { 9, 13, -23, 1185 },
			["Dominus|spineshatter"] = { 9, 13, -33, 1185 },
			["Syztem|spineshatter"] = { 18, 4, 92, 1272 },
			["Sonickan|thunderstrike"] = { 6, 15, -96, 992 },
			["Пиноккио|anniversary"] = { 10, 8, -47, 1068 },
			["Сократ|anniversary"] = { 10, 8, -47, 1080 },
			["Desm|spineshatter"] = { 11, 6, 9, 1099 },
			["Mashylya|spineshatter"] = { 11, 6, 56, 1098 },
			["Nosoxx|thunderstrike"] = { 7, 6, 25, 1188 },
			["Bernadotte|thunderstrike"] = { 6, 6, 27, 1208 },
			["Monstertilin|thunderstrike"] = { 6, 6, 24, 1185 },
			["Schurkelade|spineshatter"] = { 5, 6, -106, 1062 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 1005 },
			["Primár|spineshatter"] = { 8, 2, 55, 1005 },
			["Tchiin|thunderstrike"] = { 6, 3, 17, 1247 },
			["Tbchypè|spineshatter"] = { 6, 2, -16, 27 },
			["Egirlshealer|spineshatter"] = { 3, 4, -17, 1098 },
			["Gangstuh|spineshatter"] = { 3, 4, -17, 1099 },
			["Brubru|spineshatter"] = { 2, 4, -30, 972 },
			["Muttii|spineshatter"] = { 3, 2, -5, 1365 },
			["Saumagén|spineshatter"] = { 5, 0, 43, 1365 },
			["Neepz|spineshatter"] = { 4, 0, 18, 27 },
			["Mercatore|spineshatter"] = { 0, 3, -26, 1177 },
			["Lolish|spineshatter"] = { 1, 1, 3, 1185 },
			["Givilsleg|thunderstrike"] = { 0, 1, -11, 1313 },
			["Koeter|spineshatter"] = { 1, 0, 8, 1061 },
			["Tamár|spineshatter"] = { 1, 0, 9, 1061 },
		},
	},
}

