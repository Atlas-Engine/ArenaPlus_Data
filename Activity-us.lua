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
	built = 1798142392,
	builtText = "2026-12-24 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Absolutzero|nazgrim"] = { 3, 0, 19, 69 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Absolutzero|nazgrim"] = { 3, 0, 19, 69 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 8, 2, 47, 701 },
			["Virtuoso|raden"] = { 8, 2, 47, 702 },
			["Stattic|arugal-au"] = { 1, 7, -81, 669 },
			["Ynweaver|nazgrim"] = { 1, 7, -70, 636 },
			["Piratepete|raden"] = { 5, 1, 95, 636 },
			["Absolutzero|nazgrim"] = { 3, 0, 19, 69 },
			["Bouddha|raden"] = { 3, 0, 18, 456 },
			["Brètt|raden"] = { 1, 1, 23, 636 },
			["Gooseus|pagle"] = { 2, 0, 25, 529 },
			["Juliuscaesar|pagle"] = { 2, 0, 31, 636 },
			["Poizøønzx|galakras"] = { 1, 1, 7, 636 },
			["Skeletonzx|galakras"] = { 0, 2, -25, 456 },
			["Hewters|lei-shen"] = { 0, 1, -6, 456 },
			["Pzychoze|lei-shen"] = { 0, 1, -11, 636 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 37, 10, 104, 701 },
			["Virtuoso|raden"] = { 37, 10, 104, 702 },
			["Atreyuz|galakras"] = { 12, 9, 14, 816 },
			["Dankenbrew|lei-shen"] = { 12, 9, -1, 816 },
			["Miposhká|lei-shen"] = { 7, 8, 102, 899 },
			["Naïlo|galakras"] = { 7, 7, 154, 772 },
			["Drewwd|nazgrim"] = { 7, 6, 13, 908 },
			["Lukehunts|nazgrim"] = { 7, 6, -9, 907 },
			["Dásh|nazgrim"] = { 3, 7, -23, 816 },
			["Lukexl|nazgrim"] = { 3, 7, -28, 816 },
			["Bichsluvsosa|pagle"] = { 4, 5, 6, 785 },
			["Dankorbs|pagle"] = { 4, 5, 12, 969 },
			["Fingerplay|galakras"] = { 5, 4, 31, 996 },
			["Gigawimpx|raden"] = { 4, 5, 32, 957 },
			["Lukangaruko|pagle"] = { 1, 8, -16, 816 },
			["Nuzzles|raden"] = { 2, 7, -54, 768 },
			["Sadarade|raden"] = { 2, 7, -60, 768 },
			["Sponsorx|pagle"] = { 5, 4, -31, 978 },
			["Stattic|arugal-au"] = { 1, 7, -81, 669 },
			["Twangly|pagle"] = { 3, 5, -27, 899 },
			["Ynweaver|nazgrim"] = { 1, 7, -70, 636 },
			["Butthuff|pagle"] = { 1, 6, -27, 859 },
			["Totemzz|immerseus"] = { 4, 3, 61, 1079 },
			["Nurfthemonk|raden"] = { 4, 2, 20, 816 },
			["Piratepete|raden"] = { 5, 1, 95, 636 },
			["Bagelcave|nazgrim"] = { 1, 4, -24, 844 },
			["Forbes|pagle"] = { 1, 4, -39, 841 },
			["Nøved|pagle"] = { 3, 2, 37, 996 },
			["Theweave|raden"] = { 4, 1, 12, 904 },
			["Xander|raden"] = { 4, 1, 15, 902 },
			["Moneymay|pagle"] = { 2, 2, -6, 1027 },
			["Xcen|raden"] = { 1, 3, 22, 1024 },
			["Absolutzero|nazgrim"] = { 3, 0, 19, 69 },
			["Bbatta|pagle"] = { 0, 3, 0, 1076 },
			["Bouddha|raden"] = { 3, 0, 18, 456 },
			["Daburghcuz|pagle"] = { 0, 3, -22, 1142 },
			["Killstrike|immerseus"] = { 0, 3, -15, 1142 },
			["Brètt|raden"] = { 1, 1, 23, 636 },
			["Creamytotem|galakras"] = { 0, 2, 0, 914 },
			["Gooseus|pagle"] = { 2, 0, 25, 529 },
			["Hustlehard|pagle"] = { 0, 2, 0, 755 },
			["Juliuscaesar|pagle"] = { 2, 0, 31, 636 },
			["Lokopoko|pagle"] = { 0, 2, 0, 825 },
			["Poizøønzx|galakras"] = { 1, 1, 7, 636 },
			["Reflex|raden"] = { 1, 1, 5, 982 },
			["Skeletonzx|galakras"] = { 0, 2, -25, 456 },
			["Statticw|arugal-au"] = { 2, 0, 28, 772 },
			["Champmage|raden"] = { 1, 0, 10, 830 },
			["Dankenstein|lei-shen"] = { 0, 1, -5, 1071 },
			["Dankshots|lei-shen"] = { 0, 1, -6, 1056 },
			["Drogon|immerseus"] = { 0, 1, -4, 1128 },
			["Hewters|lei-shen"] = { 0, 1, -6, 456 },
			["Larvá|raden"] = { 0, 1, -13, 816 },
			["Pzychoze|lei-shen"] = { 0, 1, -11, 636 },
			["Strikebike|pagle"] = { 0, 1, 0, 1015 },
		},
	},
}

