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
	built = 1795917560,
	builtText = "2026-11-28 08:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 20, 18, -44, 122 },
			["Shadøwsfall|thunderstrike"] = { 20, 18, -44, 126 },
			["Orcabrina|spineshatter"] = { 15, 6, 75, 165 },
			["Sustanøn|spineshatter"] = { 15, 6, 73, 165 },
			["Crymez|thunderstrike"] = { 11, 7, 12, 165 },
			["Darcula|thunderstrike"] = { 11, 7, 12, 165 },
			["Bimbolo|spineshatter"] = { 8, 7, 23, 135 },
			["Пиноккио|anniversary"] = { 2, 3, -22, 165 },
			["Сократ|anniversary"] = { 2, 3, -22, 165 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 24, 21, -40, 122 },
			["Shadøwsfall|thunderstrike"] = { 24, 21, -40, 126 },
			["Orcabrina|spineshatter"] = { 15, 6, 75, 165 },
			["Sustanøn|spineshatter"] = { 15, 6, 73, 165 },
			["Crymez|thunderstrike"] = { 11, 7, 12, 165 },
			["Darcula|thunderstrike"] = { 11, 7, 12, 165 },
			["Bimbolo|spineshatter"] = { 8, 7, 23, 135 },
			["Davedosx|spineshatter"] = { 7, 3, -5, 228 },
			["Milkywetspot|spineshatter"] = { 7, 3, 10, 239 },
			["Rli|spineshatter"] = { 6, 1, -12, 319 },
			["Summerjam|spineshatter"] = { 6, 1, -12, 317 },
			["Пиноккио|anniversary"] = { 2, 3, -22, 165 },
			["Сократ|anniversary"] = { 2, 3, -22, 165 },
			["Ilovejade|spineshatter"] = { 1, 0, 2, 255 },
			["Invinciblexx|spineshatter"] = { 1, 0, 2, 206 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 24, 21, -40, 122 },
			["Shadøwsfall|thunderstrike"] = { 24, 21, -40, 126 },
			["Orcabrina|spineshatter"] = { 15, 6, 75, 165 },
			["Sustanøn|spineshatter"] = { 15, 6, 73, 165 },
			["Crymez|thunderstrike"] = { 11, 7, 12, 165 },
			["Darcula|thunderstrike"] = { 11, 7, 12, 165 },
			["Bimbolo|spineshatter"] = { 8, 7, 23, 135 },
			["Davedosx|spineshatter"] = { 7, 3, -5, 228 },
			["Milkywetspot|spineshatter"] = { 7, 3, 10, 239 },
			["Ilovejade|spineshatter"] = { 5, 2, -21, 255 },
			["Invinciblexx|spineshatter"] = { 5, 2, -21, 206 },
			["Mblol|spineshatter"] = { 3, 4, 8, 582 },
			["Notagainqt|spineshatter"] = { 3, 4, 8, 552 },
			["Rli|spineshatter"] = { 6, 1, -12, 319 },
			["Summerjam|spineshatter"] = { 6, 1, -12, 317 },
			["Пиноккио|anniversary"] = { 2, 3, -22, 165 },
			["Сократ|anniversary"] = { 2, 3, -22, 165 },
			["Bonzilla|spineshatter"] = { 0, 1, -6, 525 },
			["Desecrætion|spineshatter"] = { 0, 1, -6, 525 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 24, 21, -40, 122 },
			["Shadøwsfall|thunderstrike"] = { 24, 21, -40, 126 },
			["Orcabrina|spineshatter"] = { 15, 6, 75, 165 },
			["Sustanøn|spineshatter"] = { 15, 6, 73, 165 },
			["Crymez|thunderstrike"] = { 11, 7, 12, 165 },
			["Darcula|thunderstrike"] = { 11, 7, 12, 165 },
			["Bimbolo|spineshatter"] = { 8, 7, 23, 135 },
			["Davedosx|spineshatter"] = { 7, 3, -5, 228 },
			["Milkywetspot|spineshatter"] = { 7, 3, 10, 239 },
			["Thadoraa|spineshatter"] = { 6, 3, 15, 1425 },
			["Ilovejade|spineshatter"] = { 5, 2, -21, 255 },
			["Invinciblexx|spineshatter"] = { 5, 2, -21, 206 },
			["Mblol|spineshatter"] = { 3, 4, 8, 582 },
			["Notagainqt|spineshatter"] = { 3, 4, 8, 552 },
			["Rli|spineshatter"] = { 6, 1, -12, 319 },
			["Summerjam|spineshatter"] = { 6, 1, -12, 317 },
			["Matteex|spineshatter"] = { 4, 1, 30, 1425 },
			["Пиноккио|anniversary"] = { 2, 3, -22, 165 },
			["Сократ|anniversary"] = { 2, 3, -22, 165 },
			["Bonzilla|spineshatter"] = { 0, 1, -6, 525 },
			["Desecrætion|spineshatter"] = { 0, 1, -6, 525 },
		},
	},
}

