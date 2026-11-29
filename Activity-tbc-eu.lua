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
	built = 1795975159,
	builtText = "2026-11-29 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 7, 1, 4, 11 },
			["Notagainqt|spineshatter"] = { 7, 1, 4, 10 },
			["Imzomba|spineshatter"] = { 3, 4, -26, 45 },
			["Setupxd|spineshatter"] = { 3, 4, -44, 45 },
			["Akaaii|spineshatter"] = { 4, 2, 26, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 7, 1, 4, 11 },
			["Notagainqt|spineshatter"] = { 7, 1, 4, 10 },
			["Imzomba|spineshatter"] = { 3, 4, -26, 45 },
			["Setupxd|spineshatter"] = { 3, 4, -44, 45 },
			["Akaaii|spineshatter"] = { 4, 2, 26, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 7, 1, 4, 11 },
			["Notagainqt|spineshatter"] = { 7, 1, 4, 10 },
			["Imzomba|spineshatter"] = { 3, 4, -26, 45 },
			["Setupxd|spineshatter"] = { 3, 4, -44, 45 },
			["Akaaii|spineshatter"] = { 4, 2, 26, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 7, 1, 4, 11 },
			["Notagainqt|spineshatter"] = { 7, 1, 4, 10 },
			["Imzomba|spineshatter"] = { 3, 4, -26, 45 },
			["Setupxd|spineshatter"] = { 3, 4, -44, 45 },
			["Akaaii|spineshatter"] = { 4, 2, 26, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 24, 21, -40, 1082 },
			["Shadøwsfall|thunderstrike"] = { 24, 21, -40, 1086 },
			["Orcabrina|spineshatter"] = { 30, 14, 87, 925 },
			["Sustanøn|spineshatter"] = { 30, 14, 83, 925 },
			["Пиноккио|anniversary"] = { 16, 10, 14, 895 },
			["Сократ|anniversary"] = { 16, 10, 14, 936 },
			["Crymez|thunderstrike"] = { 11, 7, 12, 1125 },
			["Darcula|thunderstrike"] = { 11, 7, 12, 1125 },
			["Daisyqt|spineshatter"] = { 9, 7, 32, 945 },
			["Bimbolo|spineshatter"] = { 8, 7, 23, 1095 },
			["Davedosx|spineshatter"] = { 7, 3, -5, 1188 },
			["Milkywetspot|spineshatter"] = { 7, 3, 10, 1199 },
			["Mblol|spineshatter"] = { 7, 1, 4, 11 },
			["Notagainqt|spineshatter"] = { 7, 1, 4, 10 },
			["Imzomba|spineshatter"] = { 3, 4, -26, 45 },
			["Rli|spineshatter"] = { 6, 1, -12, 1279 },
			["Setupxd|spineshatter"] = { 3, 4, -44, 45 },
			["Summerjam|spineshatter"] = { 6, 1, -12, 1277 },
			["Akaaii|spineshatter"] = { 4, 2, 26, 45 },
			["Ilovejade|spineshatter"] = { 1, 0, 2, 1215 },
			["Invinciblexx|spineshatter"] = { 1, 0, 2, 1166 },
		},
	},
}

