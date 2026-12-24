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
	built = 1798106313,
	builtText = "2026-12-24 04:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 10, 6, 15, 39 },
			["Cakæter|dreamscythe"] = { 8, 6, 20, 39 },
			["Gzlol|dreamscythe"] = { 4, 4, -5, 39 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 10, 7, 10, 39 },
			["Psilocybé|nightslayer"] = { 9, 8, -42, 72 },
			["Cakæter|dreamscythe"] = { 8, 6, 20, 39 },
			["Lunyxd|nightslayer"] = { 4, 7, 13, 145 },
			["Palapapa|nightslayer"] = { 10, 1, 51, 132 },
			["Rjp|nightslayer"] = { 9, 0, 67, 133 },
			["Gzlol|dreamscythe"] = { 4, 4, -5, 39 },
			["Lunytoon|nightslayer"] = { 5, 2, -11, 98 },
			["Morepower|nightslayer"] = { 3, 2, 8, 165 },
			["Yodead|nightslayer"] = { 0, 1, -15, 161 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Möxie|dreamscythe"] = { 20, 20, 74, 195 },
			["Gzlol|dreamscythe"] = { 18, 19, -44, 39 },
			["Morepower|nightslayer"] = { 18, 16, -71, 165 },
			["Doobmaxtwo|nightslayer"] = { 17, 8, 38, 253 },
			["Triylz|nightslayer"] = { 17, 8, 30, 253 },
			["Shigekazu|nightslayer"] = { 11, 10, 2, 243 },
			["Wílleh|nightslayer"] = { 11, 10, 2, 242 },
			["Yodead|nightslayer"] = { 11, 9, -73, 161 },
			["Psilocybé|nightslayer"] = { 10, 9, -53, 72 },
			["Palapapa|nightslayer"] = { 15, 3, 47, 132 },
			["Couchman|dreamscythe"] = { 10, 7, 10, 39 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 307 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 275 },
			["Albophd|nightslayer"] = { 8, 6, -23, 197 },
			["Cakæter|dreamscythe"] = { 8, 6, 20, 39 },
			["Tehexd|nightslayer"] = { 8, 6, 34, 197 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 323 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 323 },
			["Lunyxd|nightslayer"] = { 5, 7, 19, 145 },
			["Xpectdeath|nightslayer"] = { 5, 6, -38, 302 },
			["Arpx|nightslayer"] = { 6, 3, -45, 204 },
			["Rjp|nightslayer"] = { 9, 0, 67, 133 },
			["Lunytoon|nightslayer"] = { 5, 2, -11, 98 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 28, 22, -88, 165 },
			["Gzlol|dreamscythe"] = { 22, 21, -22, 39 },
			["Möxie|dreamscythe"] = { 20, 20, 74, 195 },
			["Doobmaxtwo|nightslayer"] = { 23, 11, 47, 253 },
			["Triylz|nightslayer"] = { 23, 11, 35, 253 },
			["Yodead|nightslayer"] = { 18, 12, -71, 161 },
			["Shigekazu|nightslayer"] = { 11, 10, 2, 243 },
			["Wílleh|nightslayer"] = { 11, 10, 2, 242 },
			["Xpectdeath|nightslayer"] = { 10, 10, -56, 302 },
			["Psilocybé|nightslayer"] = { 10, 9, -53, 72 },
			["Palapapa|nightslayer"] = { 15, 3, 47, 132 },
			["Couchman|dreamscythe"] = { 10, 7, 10, 39 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 307 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 275 },
			["Albophd|nightslayer"] = { 8, 6, -23, 197 },
			["Cakæter|dreamscythe"] = { 8, 6, 20, 39 },
			["Tehexd|nightslayer"] = { 8, 6, 34, 197 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 323 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 323 },
			["Lunyxd|nightslayer"] = { 5, 7, 19, 145 },
			["Arpx|nightslayer"] = { 6, 3, -45, 204 },
			["Rjp|nightslayer"] = { 9, 0, 67, 133 },
			["Lunytoon|nightslayer"] = { 5, 2, -11, 98 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 28, 22, -88, 165 },
			["Gzlol|dreamscythe"] = { 22, 21, -22, 39 },
			["Möxie|dreamscythe"] = { 20, 20, 74, 195 },
			["Doobmaxtwo|nightslayer"] = { 23, 11, 47, 253 },
			["Triylz|nightslayer"] = { 23, 11, 35, 253 },
			["Yodead|nightslayer"] = { 18, 12, -71, 161 },
			["Shigekazu|nightslayer"] = { 11, 10, 2, 243 },
			["Wílleh|nightslayer"] = { 11, 10, 2, 242 },
			["Xpectdeath|nightslayer"] = { 10, 10, -56, 302 },
			["Psilocybé|nightslayer"] = { 10, 9, -53, 72 },
			["Palapapa|nightslayer"] = { 15, 3, 47, 132 },
			["Couchman|dreamscythe"] = { 10, 7, 10, 39 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 307 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 275 },
			["Albophd|nightslayer"] = { 8, 6, -23, 197 },
			["Cakæter|dreamscythe"] = { 8, 6, 20, 39 },
			["Tehexd|nightslayer"] = { 8, 6, 34, 197 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 323 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 323 },
			["Lunyxd|nightslayer"] = { 5, 7, 19, 145 },
			["Arpx|nightslayer"] = { 6, 3, -45, 204 },
			["Rjp|nightslayer"] = { 9, 0, 67, 133 },
			["Lunytoon|nightslayer"] = { 5, 2, -11, 98 },
		},
	},
}

