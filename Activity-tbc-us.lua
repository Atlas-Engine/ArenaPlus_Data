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

ns.ACTIVITY_BY_REGION["tbc-us"] = {
	built = 1796871512,
	builtText = "2026-12-09 09:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ferolp|nightslayer"] = { 4, 0, 70, 48 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 50 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 9, 13, -21, 111 },
			["Couchman|dreamscythe"] = { 9, 12, 41, 111 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 111 },
			["Tycat|nightslayer"] = { 15, 4, 10, 111 },
			["Ryanin|dreamscythe"] = { 5, 5, -51, 78 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 48 },
			["Swackedx|dreamscythe"] = { 6, 2, -20, 91 },
			["Cutelilgirl|dreamscythe"] = { 3, 2, 0, 124 },
			["Willinek|nightslayer"] = { 0, 5, -28, 144 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 50 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 81 },
			["Prettysnéaky|dreamscythe"] = { 0, 2, -15, 143 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 9, 13, -21, 111 },
			["Couchman|dreamscythe"] = { 9, 12, 41, 111 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 111 },
			["Tycat|nightslayer"] = { 15, 4, 10, 111 },
			["Ryanin|dreamscythe"] = { 8, 5, -42, 78 },
			["Prettysnéaky|dreamscythe"] = { 8, 3, 36, 143 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 48 },
			["Swackedx|dreamscythe"] = { 6, 2, -20, 91 },
			["Cutelilgirl|dreamscythe"] = { 3, 2, 0, 124 },
			["Willinek|nightslayer"] = { 0, 5, -28, 144 },
			["Neytïrï|dreamscythe"] = { 4, 0, 15, 291 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 50 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 81 },
			["Creationw|nightslayer"] = { 0, 1, -21, 291 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 9, 13, -21, 111 },
			["Couchman|dreamscythe"] = { 9, 12, 41, 111 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 111 },
			["Tycat|nightslayer"] = { 15, 4, 10, 111 },
			["Ryanin|dreamscythe"] = { 8, 5, -42, 78 },
			["Prettysnéaky|dreamscythe"] = { 8, 3, 36, 143 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 48 },
			["Swackedx|dreamscythe"] = { 6, 2, -20, 91 },
			["Cutelilgirl|dreamscythe"] = { 3, 2, 0, 124 },
			["Willinek|nightslayer"] = { 0, 5, -28, 144 },
			["Neytïrï|dreamscythe"] = { 4, 0, 15, 291 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 50 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 81 },
			["Creationw|nightslayer"] = { 0, 1, -21, 291 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 9, 13, -21, 111 },
			["Couchman|dreamscythe"] = { 9, 12, 41, 111 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 111 },
			["Tycat|nightslayer"] = { 15, 4, 10, 111 },
			["Ryanin|dreamscythe"] = { 8, 5, -42, 78 },
			["Swackedx|dreamscythe"] = { 11, 2, -20, 91 },
			["Prettysnéaky|dreamscythe"] = { 8, 3, 36, 143 },
			["Cutelilgirl|dreamscythe"] = { 8, 2, 10, 124 },
			["Duudah|nightslayer"] = { 4, 6, -38, 1258 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 48 },
			["Willinek|nightslayer"] = { 0, 5, -28, 144 },
			["Neytïrï|dreamscythe"] = { 4, 0, 15, 291 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 50 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 81 },
			["Creationw|nightslayer"] = { 0, 1, -21, 291 },
		},
	},
}

