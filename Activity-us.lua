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
	built = 1796583590,
	builtText = "2026-12-06 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Møonxz|raden"] = { 0, 4, -16, 32 },
			["Sashastorm|pagle"] = { 0, 4, -8, 45 },
			["Thughero|raden"] = { 4, 0, 10, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Møonxz|raden"] = { 0, 4, -16, 32 },
			["Protmain|raden"] = { 4, 0, 4, 146 },
			["Sashastorm|pagle"] = { 0, 4, -8, 45 },
			["Thughero|raden"] = { 4, 0, 10, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Møonxz|raden"] = { 0, 4, -16, 32 },
			["Protmain|raden"] = { 4, 0, 4, 146 },
			["Sashastorm|pagle"] = { 0, 4, -8, 45 },
			["Thughero|raden"] = { 4, 0, 10, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ynweaver|nazgrim"] = { 8, 16, 32, 585 },
			["Stattic|arugal-au"] = { 8, 12, -12, 586 },
			["Roaches|raden"] = { 5, 14, -30, 626 },
			["Thughero|raden"] = { 14, 0, 72, 45 },
			["Zuragoo|pagle"] = { 9, 3, 61, 405 },
			["Branco|raden"] = { 10, 1, 35, 585 },
			["Statticdr|arugal-au"] = { 10, 0, 47, 461 },
			["Sashastorm|pagle"] = { 0, 8, -26, 45 },
			["Teatable|raden"] = { 5, 2, -13, 703 },
			["Fierydeath|immerseus"] = { 3, 3, 54, 405 },
			["Guanyîn|raden"] = { 5, 1, 28, 634 },
			["Juicedaddy|pagle"] = { 5, 1, 28, 592 },
			["Lunchmeat|nazgrim"] = { 6, 0, 81, 405 },
			["Bigfighterx|pagle"] = { 3, 2, 39, 587 },
			["Musician|raden"] = { 1, 4, -46, 680 },
			["Riptd|raden"] = { 2, 3, 46, 624 },
			["Stealurgirl|raden"] = { 1, 4, -46, 673 },
			["Trapfiendx|raden"] = { 2, 3, -7, 634 },
			["Møonxz|raden"] = { 0, 4, -16, 32 },
			["Protmain|raden"] = { 4, 0, 4, 146 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Roaches|raden"] = { 15, 21, 17, 626 },
			["Regd|nazgrim"] = { 17, 14, 868, 1084 },
			["Zuragoo|pagle"] = { 19, 12, 92, 405 },
			["Arator|nazgrim"] = { 15, 13, 795, 1085 },
			["Natalia|raden"] = { 9, 16, 27, 954 },
			["Stattic|arugal-au"] = { 8, 16, -49, 586 },
			["Ynweaver|nazgrim"] = { 8, 16, 32, 585 },
			["Sashastorm|pagle"] = { 7, 15, 1, 45 },
			["Lunchmeat|nazgrim"] = { 13, 6, 88, 405 },
			["Møønzx|galakras"] = { 13, 2, 41, 1362 },
			["Deedaniels|raden"] = { 3, 11, -41, 945 },
			["Fatguccimane|raden"] = { 7, 7, 82, 744 },
			["Iemon|raden"] = { 7, 7, 41, 729 },
			["Thughero|raden"] = { 14, 0, 72, 45 },
			["Dohrow|pagle"] = { 1, 11, -57, 810 },
			["Electabuzz|raden"] = { 6, 6, 1, 945 },
			["Guanyîn|raden"] = { 10, 2, 51, 634 },
			["Juicedaddy|pagle"] = { 10, 2, 51, 592 },
			["Phöoba|pagle"] = { 1, 11, -62, 811 },
			["Pisch|arugal-au"] = { 8, 4, 12, 852 },
			["Branco|raden"] = { 10, 1, 35, 585 },
			["Cvs|raden"] = { 10, 1, 218, 1027 },
			["Hairyarms|raden"] = { 10, 1, 111, 1030 },
			["Musician|raden"] = { 7, 4, 18, 680 },
			["Stealurgirl|raden"] = { 7, 4, 18, 673 },
			["Daburghcuz|pagle"] = { 10, 0, 33, 1231 },
			["Dankorbs|pagle"] = { 5, 5, 28, 817 },
			["Imperïa|pagle"] = { 3, 7, -57, 1006 },
			["Killstrike|immerseus"] = { 10, 0, 68, 1255 },
			["Statt|arugal-au"] = { 5, 5, 13, 824 },
			["Statticdr|arugal-au"] = { 10, 0, 47, 461 },
			["Vseraphim|immerseus"] = { 3, 7, -57, 1006 },
			["Bdb|pagle"] = { 3, 6, 63, 945 },
			["Dèèdaniels|lei-shen"] = { 5, 4, 89, 977 },
			["Ganggangg|immerseus"] = { 5, 4, 0, 1160 },
			["Leddyx|pagle"] = { 5, 4, -9, 1158 },
			["Marathonpro|pagle"] = { 3, 6, 60, 765 },
			["Rëyy|raden"] = { 5, 4, 20, 945 },
			["Teatable|raden"] = { 7, 2, -9, 703 },
			["Chotter|pagle"] = { 3, 4, 26, 808 },
			["Concencrapes|pagle"] = { 3, 3, 6, 846 },
			["Fierydeath|immerseus"] = { 3, 3, 54, 405 },
			["Lichkinng|pagle"] = { 2, 4, 8, 828 },
			["Nikotina|galakras"] = { 3, 3, -8, 1305 },
			["Pinguisulina|galakras"] = { 3, 3, 11, 1305 },
			["Sponsor|raden"] = { 6, 0, 20, 945 },
			["Tharealnerds|pagle"] = { 3, 3, 12, 831 },
			["Yagus|raden"] = { 3, 3, 59, 945 },
			["Youcutebb|raden"] = { 6, 0, 24, 945 },
			["Bigfighterx|pagle"] = { 3, 2, 39, 587 },
			["Codiplay|pagle"] = { 1, 4, -24, 841 },
			["Horniaf|pagle"] = { 2, 3, -12, 765 },
			["Riptd|raden"] = { 2, 3, 46, 624 },
			["Shieldzx|lei-shen"] = { 4, 1, 52, 816 },
			["Tochinoshin|galakras"] = { 1, 4, -30, 1125 },
			["Trapfiendx|raden"] = { 2, 3, -7, 634 },
			["Bamboi|pagle"] = { 1, 3, -25, 1257 },
			["Bouddha|raden"] = { 4, 0, 48, 878 },
			["Garnaby|pagle"] = { 1, 3, -3, 1256 },
			["Ihuntyourmum|arugal-au"] = { 4, 0, 22, 1130 },
			["Møonxz|raden"] = { 0, 4, -16, 32 },
			["Ohmsnothing|galakras"] = { 1, 3, 8, 1149 },
			["Protmain|raden"] = { 4, 0, 4, 146 },
			["Psicotic|galakras"] = { 1, 3, 3, 1200 },
			["Tomtwocox|raden"] = { 4, 0, 6, 1152 },
			["Äñtòñçhígûrh|raden"] = { 3, 0, 27, 735 },
			["Blankisa|raden"] = { 1, 2, 1, 992 },
			["Dunkyb|raden"] = { 3, 0, 17, 854 },
			["Lockiecan|pagle"] = { 3, 0, 41, 1305 },
			["Lukew|pagle"] = { 1, 2, -21, 1087 },
			["Palalazy|pagle"] = { 0, 3, -15, 765 },
			["Virtuoso|raden"] = { 3, 0, 27, 735 },
			["Yuriyumi|raden"] = { 3, 0, 11, 875 },
			["Bàng|galakras"] = { 2, 0, 11, 1257 },
			["Cannirog|raden"] = { 1, 1, 5, 1423 },
			["Cconsequence|raden"] = { 2, 0, 6, 1334 },
			["Chumpele|raden"] = { 2, 0, 25, 810 },
			["Cobrä|pagle"] = { 2, 0, 6, 720 },
			["Cohenx|pagle"] = { 2, 0, 14, 1428 },
			["Dêêdaniels|lei-shen"] = { 1, 1, 17, 1010 },
			["Feraldruidd|arugal-au"] = { 0, 2, 0, 1013 },
			["Skeletonzx|galakras"] = { 2, 0, 4, 1334 },
			["Skrylur|pagle"] = { 2, 0, 6, 720 },
			["Sponsorx|raden"] = { 2, 0, 46, 810 },
			["Tytlefight|pagle"] = { 2, 0, 14, 1428 },
			["Boltboy|raden"] = { 1, 0, 6, 961 },
			["Fingerplay|galakras"] = { 0, 1, -4, 902 },
			["Zertraproze|immerseus"] = { 0, 1, -7, 945 },
		},
	},
}

