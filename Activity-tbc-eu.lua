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
	built = 1795910362,
	builtText = "2026-11-28 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Shadøwsfall|thunderstrike"] = { 20, 18, -44, 6 },
			["Ellilol|thunderstrike"] = { 18, 14, -21, 45 },
			["Orcabrina|spineshatter"] = { 15, 6, 75, 45 },
			["Sustanøn|spineshatter"] = { 15, 6, 73, 45 },
			["Crymez|thunderstrike"] = { 11, 7, 12, 45 },
			["Darcula|thunderstrike"] = { 11, 7, 12, 45 },
			["Bimbolo|spineshatter"] = { 8, 7, 23, 15 },
			["Пиноккио|anniversary"] = { 2, 3, -22, 45 },
			["Сократ|anniversary"] = { 2, 3, -22, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Shadøwsfall|thunderstrike"] = { 20, 18, -44, 6 },
			["Ellilol|thunderstrike"] = { 18, 14, -21, 45 },
			["Orcabrina|spineshatter"] = { 15, 6, 75, 45 },
			["Sustanøn|spineshatter"] = { 15, 6, 73, 45 },
			["Crymez|thunderstrike"] = { 11, 7, 12, 45 },
			["Darcula|thunderstrike"] = { 11, 7, 12, 45 },
			["Bimbolo|spineshatter"] = { 8, 7, 23, 15 },
			["Davedosx|spineshatter"] = { 7, 3, -5, 108 },
			["Milkywetspot|spineshatter"] = { 7, 3, 10, 119 },
			["Пиноккио|anniversary"] = { 2, 3, -22, 45 },
			["Сократ|anniversary"] = { 2, 3, -22, 45 },
			["Ilovejade|spineshatter"] = { 1, 0, 2, 135 },
			["Invinciblexx|spineshatter"] = { 1, 0, 2, 86 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Shadøwsfall|thunderstrike"] = { 24, 21, -40, 6 },
			["Ellilol|thunderstrike"] = { 22, 17, -17, 45 },
			["Orcabrina|spineshatter"] = { 15, 6, 75, 45 },
			["Sustanøn|spineshatter"] = { 15, 6, 73, 45 },
			["Crymez|thunderstrike"] = { 11, 7, 12, 45 },
			["Darcula|thunderstrike"] = { 11, 7, 12, 45 },
			["Bimbolo|spineshatter"] = { 8, 7, 23, 15 },
			["Davedosx|spineshatter"] = { 7, 3, -5, 108 },
			["Milkywetspot|spineshatter"] = { 7, 3, 10, 119 },
			["Rli|spineshatter"] = { 6, 1, -12, 199 },
			["Summerjam|spineshatter"] = { 6, 1, -12, 197 },
			["Пиноккио|anniversary"] = { 2, 3, -22, 45 },
			["Сократ|anniversary"] = { 2, 3, -22, 45 },
			["Ilovejade|spineshatter"] = { 1, 0, 2, 135 },
			["Invinciblexx|spineshatter"] = { 1, 0, 2, 86 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Shadøwsfall|thunderstrike"] = { 24, 21, -40, 6 },
			["Ellilol|thunderstrike"] = { 22, 17, -17, 45 },
			["Orcabrina|spineshatter"] = { 15, 6, 75, 45 },
			["Sustanøn|spineshatter"] = { 15, 6, 73, 45 },
			["Crymez|thunderstrike"] = { 11, 7, 12, 45 },
			["Darcula|thunderstrike"] = { 11, 7, 12, 45 },
			["Bimbolo|spineshatter"] = { 8, 7, 23, 15 },
			["Davedosx|spineshatter"] = { 7, 3, -5, 108 },
			["Milkywetspot|spineshatter"] = { 7, 3, 10, 119 },
			["Ilovejade|spineshatter"] = { 5, 2, -21, 135 },
			["Invinciblexx|spineshatter"] = { 5, 2, -21, 86 },
			["Mblol|spineshatter"] = { 3, 4, 8, 462 },
			["Notagainqt|spineshatter"] = { 3, 4, 8, 432 },
			["Rli|spineshatter"] = { 6, 1, -12, 199 },
			["Summerjam|spineshatter"] = { 6, 1, -12, 197 },
			["Пиноккио|anniversary"] = { 2, 3, -22, 45 },
			["Сократ|anniversary"] = { 2, 3, -22, 45 },
			["Bonzilla|spineshatter"] = { 0, 1, -6, 405 },
			["Desecrætion|spineshatter"] = { 0, 1, -6, 405 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Shadøwsfall|thunderstrike"] = { 24, 21, -40, 6 },
			["Ellilol|thunderstrike"] = { 22, 17, -17, 45 },
			["Orcabrina|spineshatter"] = { 15, 6, 75, 45 },
			["Sustanøn|spineshatter"] = { 15, 6, 73, 45 },
			["Crymez|thunderstrike"] = { 11, 7, 12, 45 },
			["Darcula|thunderstrike"] = { 11, 7, 12, 45 },
			["Bimbolo|spineshatter"] = { 8, 7, 23, 15 },
			["Davedosx|spineshatter"] = { 7, 3, -5, 108 },
			["Milkywetspot|spineshatter"] = { 7, 3, 10, 119 },
			["Izabelyrg|spineshatter"] = { 6, 3, -5, 1421 },
			["Thadoraa|spineshatter"] = { 6, 3, 15, 1305 },
			["Ilovejade|spineshatter"] = { 5, 2, -21, 135 },
			["Invinciblexx|spineshatter"] = { 5, 2, -21, 86 },
			["Mblol|spineshatter"] = { 3, 4, 8, 462 },
			["Notagainqt|spineshatter"] = { 3, 4, 8, 432 },
			["Rli|spineshatter"] = { 6, 1, -12, 199 },
			["Summerjam|spineshatter"] = { 6, 1, -12, 197 },
			["Gushers|spineshatter"] = { 4, 2, 7, 1415 },
			["Matteex|spineshatter"] = { 4, 1, 30, 1305 },
			["Пиноккио|anniversary"] = { 2, 3, -22, 45 },
			["Сократ|anniversary"] = { 2, 3, -22, 45 },
			["Bonzilla|spineshatter"] = { 0, 1, -6, 405 },
			["Desecrætion|spineshatter"] = { 0, 1, -6, 405 },
		},
	},
}

