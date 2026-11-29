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
	built = 1795913963,
	builtText = "2026-11-28 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 20, 18, -44, 62 },
			["Shadøwsfall|thunderstrike"] = { 20, 18, -44, 66 },
			["Orcabrina|spineshatter"] = { 15, 6, 75, 105 },
			["Sustanøn|spineshatter"] = { 15, 6, 73, 105 },
			["Crymez|thunderstrike"] = { 11, 7, 12, 105 },
			["Darcula|thunderstrike"] = { 11, 7, 12, 105 },
			["Bimbolo|spineshatter"] = { 8, 7, 23, 75 },
			["Davedosx|spineshatter"] = { 7, 3, -5, 168 },
			["Milkywetspot|spineshatter"] = { 7, 3, 10, 179 },
			["Пиноккио|anniversary"] = { 2, 3, -22, 105 },
			["Сократ|anniversary"] = { 2, 3, -22, 105 },
			["Invinciblexx|spineshatter"] = { 1, 0, 2, 146 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 24, 21, -40, 62 },
			["Shadøwsfall|thunderstrike"] = { 24, 21, -40, 66 },
			["Orcabrina|spineshatter"] = { 15, 6, 75, 105 },
			["Sustanøn|spineshatter"] = { 15, 6, 73, 105 },
			["Crymez|thunderstrike"] = { 11, 7, 12, 105 },
			["Darcula|thunderstrike"] = { 11, 7, 12, 105 },
			["Bimbolo|spineshatter"] = { 8, 7, 23, 75 },
			["Davedosx|spineshatter"] = { 7, 3, -5, 168 },
			["Milkywetspot|spineshatter"] = { 7, 3, 10, 179 },
			["Rli|spineshatter"] = { 6, 1, -12, 259 },
			["Summerjam|spineshatter"] = { 6, 1, -12, 258 },
			["Пиноккио|anniversary"] = { 2, 3, -22, 105 },
			["Сократ|anniversary"] = { 2, 3, -22, 105 },
			["Ilovejade|spineshatter"] = { 1, 0, 2, 195 },
			["Invinciblexx|spineshatter"] = { 1, 0, 2, 146 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 24, 21, -40, 62 },
			["Shadøwsfall|thunderstrike"] = { 24, 21, -40, 66 },
			["Orcabrina|spineshatter"] = { 15, 6, 75, 105 },
			["Sustanøn|spineshatter"] = { 15, 6, 73, 105 },
			["Crymez|thunderstrike"] = { 11, 7, 12, 105 },
			["Darcula|thunderstrike"] = { 11, 7, 12, 105 },
			["Bimbolo|spineshatter"] = { 8, 7, 23, 75 },
			["Davedosx|spineshatter"] = { 7, 3, -5, 168 },
			["Milkywetspot|spineshatter"] = { 7, 3, 10, 179 },
			["Ilovejade|spineshatter"] = { 5, 2, -21, 195 },
			["Invinciblexx|spineshatter"] = { 5, 2, -21, 146 },
			["Mblol|spineshatter"] = { 3, 4, 8, 522 },
			["Notagainqt|spineshatter"] = { 3, 4, 8, 492 },
			["Rli|spineshatter"] = { 6, 1, -12, 259 },
			["Summerjam|spineshatter"] = { 6, 1, -12, 258 },
			["Пиноккио|anniversary"] = { 2, 3, -22, 105 },
			["Сократ|anniversary"] = { 2, 3, -22, 105 },
			["Bonzilla|spineshatter"] = { 0, 1, -6, 465 },
			["Desecrætion|spineshatter"] = { 0, 1, -6, 465 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 24, 21, -40, 62 },
			["Shadøwsfall|thunderstrike"] = { 24, 21, -40, 66 },
			["Orcabrina|spineshatter"] = { 15, 6, 75, 105 },
			["Sustanøn|spineshatter"] = { 15, 6, 73, 105 },
			["Crymez|thunderstrike"] = { 11, 7, 12, 105 },
			["Darcula|thunderstrike"] = { 11, 7, 12, 105 },
			["Bimbolo|spineshatter"] = { 8, 7, 23, 75 },
			["Davedosx|spineshatter"] = { 7, 3, -5, 168 },
			["Milkywetspot|spineshatter"] = { 7, 3, 10, 179 },
			["Thadoraa|spineshatter"] = { 6, 3, 15, 1365 },
			["Ilovejade|spineshatter"] = { 5, 2, -21, 195 },
			["Invinciblexx|spineshatter"] = { 5, 2, -21, 146 },
			["Mblol|spineshatter"] = { 3, 4, 8, 522 },
			["Notagainqt|spineshatter"] = { 3, 4, 8, 492 },
			["Rli|spineshatter"] = { 6, 1, -12, 259 },
			["Summerjam|spineshatter"] = { 6, 1, -12, 258 },
			["Matteex|spineshatter"] = { 4, 1, 30, 1365 },
			["Пиноккио|anniversary"] = { 2, 3, -22, 105 },
			["Сократ|anniversary"] = { 2, 3, -22, 105 },
			["Bonzilla|spineshatter"] = { 0, 1, -6, 465 },
			["Desecrætion|spineshatter"] = { 0, 1, -6, 465 },
		},
	},
}

