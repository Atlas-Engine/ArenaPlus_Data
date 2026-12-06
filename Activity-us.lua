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
	built = 1796580001,
	builtText = "2026-12-06 01:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Protmain|raden"] = { 4, 0, 4, 86 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Thughero|raden"] = { 10, 0, 62, 345 },
			["Fierydeath|immerseus"] = { 3, 3, 54, 345 },
			["Zuragoo|pagle"] = { 3, 3, -12, 345 },
			["Protmain|raden"] = { 4, 0, 4, 86 },
			["Lunchmeat|nazgrim"] = { 1, 0, 9, 345 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Roaches|raden"] = { 14, 20, 12, 566 },
			["Stattic|arugal-au"] = { 8, 16, -49, 526 },
			["Ynweaver|nazgrim"] = { 8, 16, 32, 525 },
			["Fatguccimane|raden"] = { 7, 7, 82, 684 },
			["Iemon|raden"] = { 7, 7, 41, 669 },
			["Zuragoo|pagle"] = { 9, 3, 61, 345 },
			["Branco|raden"] = { 10, 1, 35, 525 },
			["Musician|raden"] = { 7, 4, 18, 620 },
			["Stealurgirl|raden"] = { 7, 4, 18, 613 },
			["Statticdr|arugal-au"] = { 10, 0, 47, 401 },
			["Thughero|raden"] = { 10, 0, 62, 345 },
			["Teatable|raden"] = { 7, 2, -9, 643 },
			["Fierydeath|immerseus"] = { 3, 3, 54, 345 },
			["Guanyîn|raden"] = { 5, 1, 28, 574 },
			["Juicedaddy|pagle"] = { 5, 1, 28, 532 },
			["Lunchmeat|nazgrim"] = { 6, 0, 81, 345 },
			["Bigfighterx|pagle"] = { 3, 2, 39, 527 },
			["Horniaf|pagle"] = { 2, 3, -12, 705 },
			["Riptd|raden"] = { 2, 3, 46, 564 },
			["Trapfiendx|raden"] = { 2, 3, -7, 574 },
			["Protmain|raden"] = { 4, 0, 4, 86 },
			["Sashastorm|pagle"] = { 0, 4, -18, 525 },
			["Äñtòñçhígûrh|raden"] = { 3, 0, 27, 675 },
			["Marathonpro|pagle"] = { 0, 3, 0, 705 },
			["Palalazy|pagle"] = { 0, 3, -15, 705 },
			["Virtuoso|raden"] = { 3, 0, 27, 675 },
			["Cobrä|pagle"] = { 2, 0, 6, 661 },
			["Skrylur|pagle"] = { 2, 0, 6, 661 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Roaches|raden"] = { 15, 21, 17, 566 },
			["Regd|nazgrim"] = { 17, 14, 868, 1025 },
			["Zuragoo|pagle"] = { 19, 12, 92, 345 },
			["Arator|nazgrim"] = { 15, 13, 795, 1025 },
			["Natalia|raden"] = { 9, 16, 27, 895 },
			["Stattic|arugal-au"] = { 8, 16, -49, 526 },
			["Ynweaver|nazgrim"] = { 8, 16, 32, 525 },
			["Lunchmeat|nazgrim"] = { 13, 6, 88, 345 },
			["Sashastorm|pagle"] = { 7, 11, 9, 525 },
			["Møønzx|galakras"] = { 13, 2, 41, 1302 },
			["Deedaniels|raden"] = { 3, 11, -41, 885 },
			["Fatguccimane|raden"] = { 7, 7, 82, 684 },
			["Iemon|raden"] = { 7, 7, 41, 669 },
			["Dohrow|pagle"] = { 1, 11, -57, 750 },
			["Electabuzz|raden"] = { 6, 6, 1, 885 },
			["Guanyîn|raden"] = { 10, 2, 51, 574 },
			["Juicedaddy|pagle"] = { 10, 2, 51, 532 },
			["Phöoba|pagle"] = { 1, 11, -62, 751 },
			["Pisch|arugal-au"] = { 8, 4, 12, 792 },
			["Branco|raden"] = { 10, 1, 35, 525 },
			["Cvs|raden"] = { 10, 1, 218, 967 },
			["Hairyarms|raden"] = { 10, 1, 111, 970 },
			["Musician|raden"] = { 7, 4, 18, 620 },
			["Stealurgirl|raden"] = { 7, 4, 18, 613 },
			["Daburghcuz|pagle"] = { 10, 0, 33, 1171 },
			["Dankorbs|pagle"] = { 5, 5, 28, 757 },
			["Imperïa|pagle"] = { 3, 7, -57, 946 },
			["Killstrike|immerseus"] = { 10, 0, 68, 1196 },
			["Statt|arugal-au"] = { 5, 5, 13, 764 },
			["Statticdr|arugal-au"] = { 10, 0, 47, 401 },
			["Thughero|raden"] = { 10, 0, 62, 345 },
			["Vseraphim|immerseus"] = { 3, 7, -57, 946 },
			["Bdb|pagle"] = { 3, 6, 63, 885 },
			["Dèèdaniels|lei-shen"] = { 5, 4, 89, 917 },
			["Ganggangg|immerseus"] = { 5, 4, 0, 1100 },
			["Leddyx|pagle"] = { 5, 4, -9, 1098 },
			["Marathonpro|pagle"] = { 3, 6, 60, 705 },
			["Rëyy|raden"] = { 5, 4, 20, 885 },
			["Teatable|raden"] = { 7, 2, -9, 643 },
			["Chotter|pagle"] = { 3, 4, 26, 748 },
			["Nikotina|galakras"] = { 3, 4, -22, 1245 },
			["Pinguisulina|galakras"] = { 3, 4, 1, 1245 },
			["Concencrapes|pagle"] = { 3, 3, 6, 786 },
			["Fierydeath|immerseus"] = { 3, 3, 54, 345 },
			["Lichkinng|pagle"] = { 2, 4, 8, 768 },
			["Sponsor|raden"] = { 6, 0, 20, 885 },
			["Tharealnerds|pagle"] = { 3, 3, 12, 772 },
			["Yagus|raden"] = { 3, 3, 59, 885 },
			["Youcutebb|raden"] = { 6, 0, 24, 885 },
			["Bigfighterx|pagle"] = { 3, 2, 39, 527 },
			["Codiplay|pagle"] = { 1, 4, -24, 781 },
			["Horniaf|pagle"] = { 2, 3, -12, 705 },
			["Riptd|raden"] = { 2, 3, 46, 564 },
			["Shieldzx|lei-shen"] = { 4, 1, 52, 756 },
			["Tochinoshin|galakras"] = { 1, 4, -30, 1065 },
			["Trapfiendx|raden"] = { 2, 3, -7, 574 },
			["Bamboi|pagle"] = { 1, 3, -25, 1197 },
			["Bouddha|raden"] = { 4, 0, 48, 819 },
			["Garnaby|pagle"] = { 1, 3, -3, 1196 },
			["Ihuntyourmum|arugal-au"] = { 4, 0, 22, 1070 },
			["Ohmsnothing|galakras"] = { 1, 3, 8, 1089 },
			["Protmain|raden"] = { 4, 0, 4, 86 },
			["Psicotic|galakras"] = { 1, 3, 3, 1140 },
			["Tomtwocox|raden"] = { 4, 0, 6, 1092 },
			["Äñtòñçhígûrh|raden"] = { 3, 0, 27, 675 },
			["Blankisa|raden"] = { 1, 2, 1, 932 },
			["Dunkyb|raden"] = { 3, 0, 17, 794 },
			["Lockiecan|pagle"] = { 3, 0, 41, 1245 },
			["Lukew|pagle"] = { 1, 2, -21, 1028 },
			["Palalazy|pagle"] = { 0, 3, -15, 705 },
			["Virtuoso|raden"] = { 3, 0, 27, 675 },
			["Yuriyumi|raden"] = { 3, 0, 11, 815 },
			["Bàng|galakras"] = { 2, 0, 11, 1197 },
			["Cannirog|raden"] = { 1, 1, 5, 1363 },
			["Cconsequence|raden"] = { 2, 0, 6, 1275 },
			["Chumpele|raden"] = { 2, 0, 25, 750 },
			["Cobrä|pagle"] = { 2, 0, 6, 661 },
			["Cohenx|pagle"] = { 2, 0, 14, 1368 },
			["Dêêdaniels|lei-shen"] = { 1, 1, 17, 951 },
			["Feraldruidd|arugal-au"] = { 0, 2, 0, 953 },
			["Skeletonzx|galakras"] = { 2, 0, 4, 1275 },
			["Skrylur|pagle"] = { 2, 0, 6, 661 },
			["Sponsorx|raden"] = { 2, 0, 46, 750 },
			["Tytlefight|pagle"] = { 2, 0, 14, 1368 },
			["Boltboy|raden"] = { 1, 0, 6, 901 },
			["Fingerplay|galakras"] = { 0, 1, -4, 842 },
			["Zertraproze|immerseus"] = { 0, 1, -7, 885 },
		},
	},
}

