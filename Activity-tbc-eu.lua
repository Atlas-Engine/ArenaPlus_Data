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
	built = 1795906763,
	builtText = "2026-11-28 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Davedosx|spineshatter"] = { 7, 3, -5, 48 },
			["Milkywetspot|spineshatter"] = { 7, 3, 10, 59 },
			["Invinciblexx|spineshatter"] = { 1, 0, 2, 26 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Davedosx|spineshatter"] = { 7, 3, -5, 48 },
			["Milkywetspot|spineshatter"] = { 7, 3, 10, 59 },
			["Ellilol|thunderstrike"] = { 4, 3, 4, 165 },
			["Rli|spineshatter"] = { 6, 1, -12, 139 },
			["Shadøwsfall|thunderstrike"] = { 4, 3, 4, 165 },
			["Summerjam|spineshatter"] = { 6, 1, -12, 138 },
			["Ilovejade|spineshatter"] = { 1, 0, 2, 75 },
			["Invinciblexx|spineshatter"] = { 1, 0, 2, 26 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Davedosx|spineshatter"] = { 7, 3, -5, 48 },
			["Milkywetspot|spineshatter"] = { 7, 3, 10, 59 },
			["Ellilol|thunderstrike"] = { 4, 3, 4, 165 },
			["Invinciblexx|spineshatter"] = { 5, 2, -21, 26 },
			["Rli|spineshatter"] = { 6, 1, -12, 139 },
			["Shadøwsfall|thunderstrike"] = { 4, 3, 4, 165 },
			["Summerjam|spineshatter"] = { 6, 1, -12, 138 },
			["Bonzilla|spineshatter"] = { 0, 1, -6, 345 },
			["Desecrætion|spineshatter"] = { 0, 1, -6, 345 },
			["Ilovejade|spineshatter"] = { 1, 0, 2, 75 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Davedosx|spineshatter"] = { 7, 3, -5, 48 },
			["Milkywetspot|spineshatter"] = { 7, 3, 10, 59 },
			["Ellilol|thunderstrike"] = { 4, 3, 4, 165 },
			["Ilovejade|spineshatter"] = { 5, 2, -21, 75 },
			["Invinciblexx|spineshatter"] = { 5, 2, -21, 26 },
			["Mblol|spineshatter"] = { 3, 4, 8, 402 },
			["Notagainqt|spineshatter"] = { 3, 4, 8, 372 },
			["Rli|spineshatter"] = { 6, 1, -12, 139 },
			["Shadøwsfall|thunderstrike"] = { 4, 3, 4, 165 },
			["Summerjam|spineshatter"] = { 6, 1, -12, 138 },
			["Bonzilla|spineshatter"] = { 0, 1, -6, 345 },
			["Desecrætion|spineshatter"] = { 0, 1, -6, 345 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 12, 4, 25, 1361 },
			["Thadoraa|spineshatter"] = { 12, 4, 63, 1245 },
			["Ellilol|thunderstrike"] = { 8, 5, -12, 165 },
			["Shadøwsfall|thunderstrike"] = { 8, 5, -12, 165 },
			["Davedosx|spineshatter"] = { 7, 3, -5, 48 },
			["Milkywetspot|spineshatter"] = { 7, 3, 10, 59 },
			["Sheezlong|spineshatter"] = { 3, 7, -35, 1425 },
			["Invinciblexx|spineshatter"] = { 6, 2, -20, 26 },
			["Ilovejade|spineshatter"] = { 5, 2, -21, 75 },
			["Mblol|spineshatter"] = { 3, 4, 8, 402 },
			["Notagainqt|spineshatter"] = { 3, 4, 8, 372 },
			["Rli|spineshatter"] = { 6, 1, -12, 139 },
			["Summerjam|spineshatter"] = { 6, 1, -12, 138 },
			["Gushers|spineshatter"] = { 4, 2, 7, 1355 },
			["Matteex|spineshatter"] = { 4, 1, 30, 1245 },
			["Bonzilla|spineshatter"] = { 0, 1, -6, 345 },
			["Desecrætion|spineshatter"] = { 0, 1, -6, 345 },
			["Iggysmalls|spineshatter"] = { 0, 1, -18, 1402 },
		},
	},
}

