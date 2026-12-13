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
	built = 1797127165,
	builtText = "2026-12-12 08:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 3, 9, -22, 19 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 22 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 30 },
			["Qusy|spineshatter"] = { 0, 1, -13, 29 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 12, 10, 24, 165 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 95 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 92 },
			["Palabola|spineshatter"] = { 8, 7, 8, 165 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 19 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 22 },
			["Crazymonkeyx|spineshatter"] = { 6, 3, -19, 63 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 166 },
			["Qusy|spineshatter"] = { 3, 4, -49, 29 },
			["Skullords|spineshatter"] = { 2, 3, -13, 165 },
			["Darkmid|spineshatter"] = { 1, 2, -21, 104 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 146 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 135 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 69 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 107 },
			["Iggysmalls|spineshatter"] = { 0, 1, -17, 165 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 30 },
			["Riotx|spineshatter"] = { 0, 1, -17, 165 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 12, 10, 24, 165 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 95 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 92 },
			["Darkmid|spineshatter"] = { 7, 8, -65, 104 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 227 },
			["Palabola|spineshatter"] = { 8, 7, 8, 165 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 19 },
			["Skullords|spineshatter"] = { 3, 9, -54, 165 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 22 },
			["Aespo|spineshatter"] = { 9, 2, -22, 239 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 239 },
			["Névermore|spineshatter"] = { 6, 4, -21, 345 },
			["Crazymonkeyx|spineshatter"] = { 6, 3, -19, 63 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 166 },
			["Qusy|spineshatter"] = { 3, 4, -49, 29 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 146 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 135 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 69 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 107 },
			["Iggysmalls|spineshatter"] = { 0, 1, -17, 165 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 30 },
			["Riotx|spineshatter"] = { 0, 1, -17, 165 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 13, 12, -42, 165 },
			["Carrÿ|spineshatter"] = { 12, 10, 24, 165 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 95 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 92 },
			["Darkmid|spineshatter"] = { 7, 8, -65, 104 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 227 },
			["Palabola|spineshatter"] = { 8, 7, 8, 165 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 19 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 22 },
			["Aespo|spineshatter"] = { 9, 2, -22, 239 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 239 },
			["Névermore|spineshatter"] = { 6, 4, -21, 345 },
			["Crazymonkeyx|spineshatter"] = { 6, 3, -19, 63 },
			["Mblol|spineshatter"] = { 8, 0, 32, 416 },
			["Vemma|spineshatter"] = { 8, 0, 80, 475 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 395 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 166 },
			["Qusy|spineshatter"] = { 3, 4, -49, 29 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 394 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 491 },
			["Dominus|spineshatter"] = { 0, 5, -41, 488 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 146 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 135 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 69 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 412 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 107 },
			["Iggysmalls|spineshatter"] = { 0, 1, -17, 165 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 30 },
			["Riotx|spineshatter"] = { 0, 1, -17, 165 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 13, 12, -42, 165 },
			["Carrÿ|spineshatter"] = { 12, 10, 24, 165 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 95 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 92 },
			["Darkmid|spineshatter"] = { 7, 8, -65, 104 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 227 },
			["Palabola|spineshatter"] = { 8, 7, 8, 165 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 19 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 22 },
			["Aespo|spineshatter"] = { 9, 2, -22, 239 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 239 },
			["Névermore|spineshatter"] = { 6, 4, -21, 345 },
			["Crazymonkeyx|spineshatter"] = { 6, 3, -19, 63 },
			["Mblol|spineshatter"] = { 8, 0, 32, 416 },
			["Vemma|spineshatter"] = { 8, 0, 80, 475 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 395 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 166 },
			["Qusy|spineshatter"] = { 3, 4, -49, 29 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 394 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 491 },
			["Dominus|spineshatter"] = { 0, 5, -41, 488 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 146 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 135 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 69 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 412 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 107 },
			["Iggysmalls|spineshatter"] = { 0, 1, -17, 165 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 30 },
			["Riotx|spineshatter"] = { 0, 1, -17, 165 },
		},
	},
}

