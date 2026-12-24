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

ns.ACTIVITY_BY_REGION["us"] = {
	built = 1798131589,
	builtText = "2026-12-24 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Bouddha|raden"] = { 2, 0, 14, 276 },
			["Gooseus|pagle"] = { 2, 0, 25, 349 },
			["Skeletonzx|galakras"] = { 0, 2, -25, 276 },
			["Hewters|lei-shen"] = { 0, 1, -6, 276 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 20, 9, 54, 521 },
			["Virtuoso|raden"] = { 20, 9, 54, 522 },
			["Atreyuz|galakras"] = { 12, 9, 14, 636 },
			["Dankenbrew|lei-shen"] = { 12, 9, -1, 636 },
			["Naïlo|galakras"] = { 7, 5, 154, 592 },
			["Dásh|nazgrim"] = { 3, 7, -23, 636 },
			["Lukexl|nazgrim"] = { 3, 7, -28, 636 },
			["Bichsluvsosa|pagle"] = { 4, 5, 6, 605 },
			["Lukangaruko|pagle"] = { 1, 8, -16, 636 },
			["Nuzzles|raden"] = { 2, 7, -54, 588 },
			["Sadarade|raden"] = { 2, 7, -60, 587 },
			["Miposhká|lei-shen"] = { 3, 5, 52, 719 },
			["Stattic|arugal-au"] = { 1, 7, -81, 489 },
			["Twangly|pagle"] = { 3, 5, -27, 719 },
			["Ynweaver|nazgrim"] = { 1, 7, -70, 456 },
			["Butthuff|pagle"] = { 1, 6, -27, 679 },
			["Nurfthemonk|raden"] = { 4, 2, 20, 636 },
			["Piratepete|raden"] = { 5, 1, 95, 456 },
			["Bagelcave|nazgrim"] = { 1, 4, -24, 664 },
			["Forbes|pagle"] = { 1, 4, -39, 661 },
			["Bouddha|raden"] = { 3, 0, 18, 276 },
			["Brètt|raden"] = { 1, 1, 23, 456 },
			["Gooseus|pagle"] = { 2, 0, 25, 349 },
			["Hustlehard|pagle"] = { 0, 2, 0, 575 },
			["Juliuscaesar|pagle"] = { 2, 0, 31, 456 },
			["Lokopoko|pagle"] = { 0, 2, 0, 645 },
			["Poizøønzx|galakras"] = { 1, 1, 7, 456 },
			["Skeletonzx|galakras"] = { 0, 2, -25, 276 },
			["Statticw|arugal-au"] = { 2, 0, 28, 592 },
			["Champmage|raden"] = { 1, 0, 10, 650 },
			["Hewters|lei-shen"] = { 0, 1, -6, 276 },
			["Larvá|raden"] = { 0, 1, -13, 636 },
			["Pzychoze|lei-shen"] = { 0, 1, -11, 456 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 37, 10, 104, 521 },
			["Virtuoso|raden"] = { 37, 10, 104, 522 },
			["Atreyuz|galakras"] = { 12, 9, 14, 636 },
			["Dankenbrew|lei-shen"] = { 12, 9, -1, 636 },
			["Miposhká|lei-shen"] = { 7, 8, 102, 719 },
			["Naïlo|galakras"] = { 7, 7, 154, 592 },
			["Drewwd|nazgrim"] = { 7, 6, 13, 728 },
			["Lukehunts|nazgrim"] = { 7, 6, -9, 727 },
			["Dásh|nazgrim"] = { 3, 7, -23, 636 },
			["Lukexl|nazgrim"] = { 3, 7, -28, 636 },
			["Bichsluvsosa|pagle"] = { 4, 5, 6, 605 },
			["Dankorbs|pagle"] = { 4, 5, 12, 789 },
			["Fingerplay|galakras"] = { 5, 4, 31, 816 },
			["Gigawimpx|raden"] = { 4, 5, 32, 777 },
			["Lukangaruko|pagle"] = { 1, 8, -16, 636 },
			["Nuzzles|raden"] = { 2, 7, -54, 588 },
			["Sadarade|raden"] = { 2, 7, -60, 587 },
			["Sponsorx|pagle"] = { 5, 4, -31, 798 },
			["Stattic|arugal-au"] = { 1, 7, -81, 489 },
			["Twangly|pagle"] = { 3, 5, -27, 719 },
			["Ynweaver|nazgrim"] = { 1, 7, -70, 456 },
			["Butthuff|pagle"] = { 1, 6, -27, 679 },
			["Totemzz|immerseus"] = { 4, 3, 61, 899 },
			["Nurfthemonk|raden"] = { 4, 2, 20, 636 },
			["Piratepete|raden"] = { 5, 1, 95, 456 },
			["Bagelcave|nazgrim"] = { 1, 4, -24, 664 },
			["Forbes|pagle"] = { 1, 4, -39, 661 },
			["Nøved|pagle"] = { 3, 2, 37, 816 },
			["Theweave|raden"] = { 4, 1, 12, 724 },
			["Xander|raden"] = { 4, 1, 15, 722 },
			["Moneymay|pagle"] = { 2, 2, -6, 847 },
			["Xcen|raden"] = { 1, 3, 22, 843 },
			["Bbatta|pagle"] = { 0, 3, 0, 896 },
			["Bouddha|raden"] = { 3, 0, 18, 276 },
			["Daburghcuz|pagle"] = { 0, 3, -22, 962 },
			["Killstrike|immerseus"] = { 0, 3, -15, 962 },
			["Brètt|raden"] = { 1, 1, 23, 456 },
			["Creamytotem|galakras"] = { 0, 2, 0, 734 },
			["Gooseus|pagle"] = { 2, 0, 25, 349 },
			["Hustlehard|pagle"] = { 0, 2, 0, 575 },
			["Juliuscaesar|pagle"] = { 2, 0, 31, 456 },
			["Lokopoko|pagle"] = { 0, 2, 0, 645 },
			["Poizøønzx|galakras"] = { 1, 1, 7, 456 },
			["Reflex|raden"] = { 1, 1, 5, 802 },
			["Skeletonzx|galakras"] = { 0, 2, -25, 276 },
			["Statticw|arugal-au"] = { 2, 0, 28, 592 },
			["Champmage|raden"] = { 1, 0, 10, 650 },
			["Dankenstein|lei-shen"] = { 0, 1, -5, 891 },
			["Dankshots|lei-shen"] = { 0, 1, -6, 876 },
			["Drogon|immerseus"] = { 0, 1, -4, 948 },
			["Hewters|lei-shen"] = { 0, 1, -6, 276 },
			["Larvá|raden"] = { 0, 1, -13, 636 },
			["Pzychoze|lei-shen"] = { 0, 1, -11, 456 },
			["Strikebike|pagle"] = { 0, 1, 0, 835 },
		},
	},
}

