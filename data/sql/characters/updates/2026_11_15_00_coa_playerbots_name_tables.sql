-- Creates the playerbot name pool tables that the module loads on startup when a characters
-- database was created before they existed, then applies the zhCN guild and arena team names.
-- The file sorts before 2026_11_16_00_coa_zhcn_bot_names.sql so a fresh database is translated
-- by that update instead; every statement is safe to run on an already populated database.

CREATE TABLE IF NOT EXISTS `playerbots_guild_names` (
                                          `name_id` INT(11) NOT NULL AUTO_INCREMENT UNIQUE,
                                          `name` varchar(24) NOT NULL UNIQUE,
                                          PRIMARY KEY (`name_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 ROW_FORMAT=FIXED COMMENT='Playerbot guild names';

INSERT IGNORE INTO `playerbots_guild_names` VALUES
(NULL, 'Black Guard'),
(NULL, 'White Guard'),
(NULL, 'Amber Guard'),
(NULL, 'Elite Guard'),
(NULL, 'Honor Guard'),
(NULL, 'Border Guard'),
(NULL, 'Unusual Guardians'),
(NULL, 'Backstreet Guardians'),
(NULL, 'Guardians of Honor'),
(NULL, 'Animal Kingdom'),
(NULL, 'Abyssal Kingdom'),
(NULL, 'Adventurer Kingdom'),
(NULL, 'Greenfield Kingdom'),
(NULL, 'Army of Azeroth'),
(NULL, 'Army of Destitute Minds'),
(NULL, 'Army of Three Horses'),
(NULL, 'Army of Clones'),
(NULL, 'Final Army'),
(NULL, 'Hinterland Army'),
(NULL, 'Avatars of Warsong'),
(NULL, 'Arathi Avengers'),
(NULL, 'Alterac Honor Guard'),
(NULL, 'Arathi Veterans'),
(NULL, 'Bad Sentinels'),
(NULL, 'Black Sentinels'),
(NULL, 'Basic Order'),
(NULL, 'Natural Order'),
(NULL, 'Righteous Order'),
(NULL, 'Blue Order'),
(NULL, 'Order of the Sea'),
(NULL, 'Order of Honor'),
(NULL, 'Order of Dusk'),
(NULL, 'Order of Gold'),
(NULL, 'Order of Warsong'),
(NULL, 'Order of Arathi'),
(NULL, 'Order of Alterac'),
(NULL, 'Order of Valor'),
(NULL, 'Blackwater Committee'),
(NULL, 'Alterac Committee'),
(NULL, 'Border Knights'),
(NULL, 'Death Knights'),
(NULL, 'Dorcha Knights'),
(NULL, 'Heart Knights'),
(NULL, 'Reckless Knights'),
(NULL, 'Shadow Knights'),
(NULL, 'Knights of Darkspear'),
(NULL, 'Knights of the Sovereign'),
(NULL, 'Knights of the Storm'),
(NULL, 'Knights of Fury'),
(NULL, 'Knights of Honor'),
(NULL, 'Brotherhood of Twilight'),
(NULL, 'Brotherhood of Truth'),
(NULL, 'Sacrificial Brotherhood'),
(NULL, 'Blackrock Brotherhood'),
(NULL, 'Cake Crusaders'),
(NULL, 'Dark Crusaders'),
(NULL, 'Bloody Crusaders'),
(NULL, 'Crusaders of the Light'),
(NULL, 'Redwood Companions'),
(NULL, 'Companions of Honor'),
(NULL, 'Companions of Alterac'),
(NULL, 'Sanguine Council'),
(NULL, 'Secret Council'),
(NULL, 'Council of Azeroth'),
(NULL, 'Dragon Cult'),
(NULL, 'Cult of the Raging Raid'),
(NULL, 'Defenders of Sanity'),
(NULL, 'Defenders of Chaos'),
(NULL, 'Steadfast Defenders'),
(NULL, 'Dynasty of the Free'),
(NULL, 'Dynasty of Winterwood'),
(NULL, 'Emerald Dynasty'),
(NULL, 'Endless Dynasty'),
(NULL, 'Elite Clan'),
(NULL, 'Fallen Clan'),
(NULL, 'Nightmare Clan'),
(NULL, 'Raven Clan'),
(NULL, 'Secret Clan'),
(NULL, 'Blackwatch Clan'),
(NULL, 'Cat Clan'),
(NULL, 'Crimson Clan'),
(NULL, 'Wintermane Clan'),
(NULL, 'Elite Legion'),
(NULL, 'Silent Legion'),
(NULL, 'War Legion'),
(NULL, 'Legion of United Souls'),
(NULL, 'Legion of the Dark'),
(NULL, 'Legion of Doom'),
(NULL, 'Legion of Death'),
(NULL, 'Lethal Legionnaires'),
(NULL, 'Elite Vanguard'),
(NULL, 'Darkside Vanguard'),
(NULL, 'Black Vanguard'),
(NULL, 'Vanguard of the Left'),
(NULL, 'Vanguard of the Right'),
(NULL, 'Vanguard Redeemers'),
(NULL, 'Safety Division'),
(NULL, 'Westward Division'),
(NULL, 'Trueblood Division'),
(NULL, 'Last Warriors'),
(NULL, 'Midnight Warriors'),
(NULL, 'Helpless Warriors'),
(NULL, 'Watchful Warriors'),
(NULL, 'Warriors of the Tundra'),
(NULL, 'Warriors of Light'),
(NULL, 'Mercenaries of Death'),
(NULL, 'Backwater Mercenaries'),
(NULL, 'Blades of the Hive'),
(NULL, 'Blades of Caer Eel'),
(NULL, 'Age of Blood'),
(NULL, 'Within Reason'),
(NULL, 'Allegiance of the Vile'),
(NULL, 'Anarchy'),
(NULL, 'Anchors of the Nominal'),
(NULL, 'Ancients of Part Times'),
(NULL, 'Angry Party'),
(NULL, 'Apocalyptic Lament'),
(NULL, 'Architects of the Green'),
(NULL, 'Arrows of Midnight'),
(NULL, 'Artisans of Azeroth'),
(NULL, 'Axis of the Night'),
(NULL, 'Azeroth Souls'),
(NULL, 'Banana Republic'),
(NULL, 'Band of Thieves'),
(NULL, 'Band of the Dawn'),
(NULL, 'Blessed Lair'),
(NULL, 'Iron Blizzard'),
(NULL, 'Blood Consortium'),
(NULL, 'Blood Intrigue'),
(NULL, 'Booty Cry'),
(NULL, 'Braveheart Heaven'),
(NULL, 'Bruised Pain'),
(NULL, 'Burning Control'),
(NULL, 'Burning Oblivion'),
(NULL, 'Call of the Netherworld'),
(NULL, 'Carebears of Thunder'),
(NULL, 'Carpe Diem'),
(NULL, 'Children of Order'),
(NULL, 'Children of Chaos'),
(NULL, 'Circle of Giants'),
(NULL, 'Coalition of Prodigies'),
(NULL, 'Blackwall Collective'),
(NULL, 'Conclave of the Triad'),
(NULL, 'Cradle Scourge'),
(NULL, 'Crimson Angels'),
(NULL, 'Crimson Saints'),
(NULL, 'Cryptic Serenity'),
(NULL, 'Dalaran Fair'),
(NULL, 'Damage Inc'),
(NULL, 'Dark Azeroth'),
(NULL, 'Dark Damage'),
(NULL, 'Dark Resistance'),
(NULL, 'Dark Mercenaries'),
(NULL, 'Dead Brains'),
(NULL, 'Death Collaboration'),
(NULL, 'Decree of the Stars'),
(NULL, 'Dies Irae'),
(NULL, 'Disciples of the Night'),
(NULL, 'Disciples of the Light'),
(NULL, 'Doomsday Youth'),
(NULL, 'Dragon Armada'),
(NULL, 'Dragonhawk Revolution'),
(NULL, 'Black Dragons'),
(NULL, 'Drunken Thunder'),
(NULL, 'Drunks of Matoskan'),
(NULL, 'Eastern Asylum'),
(NULL, 'Echo Sanctus'),
(NULL, 'Echoes of the Muphin'),
(NULL, 'Echoes of the Sky'),
(NULL, 'Effreno Vici'),
(NULL, 'Emerald Dawn'),
(NULL, 'Endless Defense'),
(NULL, 'Eternal Dawn'),
(NULL, 'Evictors of the Returned'),
(NULL, 'Exalted Effect'),
(NULL, 'Seekers'),
(NULL, 'Flames of Antarian Chaos'),
(NULL, 'Wrath of the Forest'),
(NULL, 'Forgotten Within'),
(NULL, 'Symbiosis'),
(NULL, 'Frozen Oblivion'),
(NULL, 'Gashlycrumb Rollers'),
(NULL, 'Glass Meridian'),
(NULL, 'Golden Generation'),
(NULL, 'Gold Catchers'),
(NULL, 'Golden Legends'),
(NULL, 'Golden Souls'),
(NULL, 'Good Azeroth'),
(NULL, 'Grammaton Collective'),
(NULL, 'Great Circle'),
(NULL, 'Haggle Brigade'),
(NULL, 'Hands of Iron'),
(NULL, 'Immortal Honor'),
(NULL, 'Insiders'),
(NULL, 'Iscariot Ginas'),
(NULL, 'Killer Force'),
(NULL, 'Kindred Yardies'),
(NULL, 'Legacy of the Ninth Era'),
(NULL, 'Legendary Sons'),
(NULL, 'Light of the Dark Spire'),
(NULL, 'Jade Renegades'),
(NULL, 'Liquid Gold'),
(NULL, 'Lone Side'),
(NULL, 'Lords of Fallen Blood'),
(NULL, 'Lost Squad'),
(NULL, 'Mad Daggers'),
(NULL, 'Malice Fatale'),
(NULL, 'Mandate of Jade'),
(NULL, 'Midnight Norrathians'),
(NULL, 'Midnight Slayers'),
(NULL, 'Minions of the Shadow'),
(NULL, 'Mithril Destiny'),
(NULL, 'Monarchs of the Day'),
(NULL, 'Money Call'),
(NULL, 'Moonwood Redeye'),
(NULL, 'Narrow Patrol'),
(NULL, 'Night Pack'),
(NULL, 'Nocturne of the Dead'),
(NULL, 'Obsidian Fellowship'),
(NULL, 'Old Case'),
(NULL, 'True Valor'),
(NULL, 'Opus Veritas'),
(NULL, 'Path of the Brain'),
(NULL, 'Peddlers of the Hidden'),
(NULL, 'Phantoms of the Wicked'),
(NULL, 'Phoenix Keepers'),
(NULL, 'Pillowcase Cats'),
(NULL, 'Pius Tribe'),
(NULL, 'Power of Blood'),
(NULL, 'Protectors of Truth'),
(NULL, 'Pure Aequitas'),
(NULL, 'Rage of the Flame'),
(NULL, 'Raiders of the Deep'),
(NULL, 'Ram Runners'),
(NULL, 'Rangers of Vengeance'),
(NULL, 'Rangers of Interitus'),
(NULL, 'Reapers of Shadow'),
(NULL, 'Red Death'),
(NULL, 'Restoration of the Mind'),
(NULL, 'Ruins of Dark Azeroth'),
(NULL, 'Rulers of the Night'),
(NULL, 'Sacred Society'),
(NULL, 'Sapphic Exiles'),
(NULL, 'Seraph Legends'),
(NULL, 'Shadow Assassins'),
(NULL, 'Shadow Ghosts'),
(NULL, 'Shattered Legacy'),
(NULL, 'Silent Night'),
(NULL, 'Silver Fools'),
(NULL, 'Silversky Sun'),
(NULL, 'Slayers of the Primals'),
(NULL, 'Sleepy Steel'),
(NULL, 'Soldiers of Azeroth'),
(NULL, 'Soldiers of Virtue'),
(NULL, 'Sons of Lambent Virtue'),
(NULL, 'Sons of Truth'),
(NULL, 'Soul Wish'),
(NULL, 'Squires of the Tribe'),
(NULL, 'Stagnant Jesters'),
(NULL, 'Stronghold Angels'),
(NULL, 'Sturgeon Empire'),
(NULL, 'Sweet Bear'),
(NULL, 'Sword of Lost Evil'),
(NULL, 'Tainted Bunnies'),
(NULL, 'Talon of the Eclectic'),
(NULL, 'Standing United'),
(NULL, 'Terra Totem'),
(NULL, 'Terra Victus'),
(NULL, 'Afterlife'),
(NULL, 'Aggression'),
(NULL, 'Ancona Fire'),
(NULL, 'Apocalypse'),
(NULL, 'Avalon'),
(NULL, 'Azure Gang'),
(NULL, 'Black Hand Haven'),
(NULL, 'Blood Red Violence'),
(NULL, 'Azeroth Blues'),
(NULL, 'Grimfang'),
(NULL, 'Blue Thunder'),
(NULL, 'Arcane Bonds'),
(NULL, 'Brimstone'),
(NULL, 'Broken Chaos'),
(NULL, 'Brood of the Unknown'),
(NULL, 'Circle of Shadow'),
(NULL, 'Clean Combinations'),
(NULL, 'Covenant of Light'),
(NULL, 'Daggers of the Vile'),
(NULL, 'Dark Pain'),
(NULL, 'Darkfall'),
(NULL, 'Darkside of Initium'),
(NULL, 'Daytripper'),
(NULL, 'Defiant'),
(NULL, 'Overwhelming Force'),
(NULL, 'Dreadlords'),
(NULL, 'Dublainn Crown'),
(NULL, 'Durban Protectors'),
(NULL, 'Emissaries'),
(NULL, 'Eternal Chaos'),
(NULL, 'Eternus'),
(NULL, 'Exile'),
(NULL, 'Expendable Shadow'),
(NULL, 'Family of Misfits'),
(NULL, 'Final Tears'),
(NULL, 'Gates of Blood'),
(NULL, 'Gold Fighters'),
(NULL, 'Greyhawks'),
(NULL, 'Hotpocket'),
(NULL, 'Illuminati'),
(NULL, 'Immortal League'),
(NULL, 'Independent'),
(NULL, 'Cobra'),
(NULL, 'Leaders of Life'),
(NULL, 'Blinding Light'),
(NULL, 'Little Hunters'),
(NULL, 'Mithril Justice'),
(NULL, 'Morgantis'),
(NULL, 'Mulletmen'),
(NULL, 'Nightfall'),
(NULL, 'Overlords'),
(NULL, 'Protectors'),
(NULL, 'Pyreborne'),
(NULL, 'Resurrection'),
(NULL, 'Ring of Honor'),
(NULL, 'Royal Militia'),
(NULL, 'Sanity'),
(NULL, 'Shadow Gate'),
(NULL, 'Shadow Misfits'),
(NULL, 'Shadowborn'),
(NULL, 'Silent Grunts'),
(NULL, 'Sorrow'),
(NULL, 'Souls of Azeroth'),
(NULL, 'Red Stronghold'),
(NULL, 'Green Stronghold'),
(NULL, 'Trusted Handlers'),
(NULL, 'Noble Thieves'),
(NULL, 'Thorium Claw'),
(NULL, 'Thunderslayers'),
(NULL, 'Trusted Minions'),
(NULL, 'Twilight Rangers'),
(NULL, 'Ultimates'),
(NULL, 'Unsung Efficiency'),
(NULL, 'Violent Chaos'),
(NULL, 'Virus Eternal'),
(NULL, 'Chroniclers'),
(NULL, 'Windsword Nightmare'),
(NULL, 'Theramore Azeroth'),
(NULL, 'Titans of the Blood Sun'),
(NULL, 'Torvus Dragons'),
(NULL, 'Tower of the Little'),
(NULL, 'White Tower'),
(NULL, 'Ultimatum'),
(NULL, 'Unforgiven Destiny'),
(NULL, 'Valiant Raiders'),
(NULL, 'Verata Blackflame'),
(NULL, 'Vicious Renegades'),
(NULL, 'Warlords of Azeroth'),
(NULL, 'Warsong Insanity'),
(NULL, 'Wayward Agenda'),
(NULL, 'Web of Forgotten Warfare'),
(NULL, 'Wild Fire'),
(NULL, 'Will of the Forgotten'),
(NULL, 'Witchhunters'),
(NULL, 'Violet Dawn'),
(NULL, 'Advanced Intelligence'),
(NULL, 'Argentum'),
(NULL, 'Tomb Raiders'),
(NULL, 'Strategists'),
(NULL, 'Winterwind'),
(NULL, 'Persona Grata'),
(NULL, 'Peacekeepers'),
(NULL, 'Watchdogs'),
(NULL, 'Grey Party'),
(NULL, 'Dungeon Divers'),
(NULL, 'Golden Gate'),
(NULL, 'Lost Armada'),
(NULL, 'Strike Commando'),
(NULL, 'Silverstar'),
(NULL, 'Streamlined Minds'),
(NULL, 'Merchant Consortium'),
(NULL, 'Fantasia'),
(NULL, 'Clockwork Battallion'),
(NULL, 'Cerulean Union'),
(NULL, 'Free Flight'),
(NULL, 'Rearguard'),
(NULL, 'High Society'),
(NULL, 'Honest Robbery'),
(NULL, 'Silverstorm'),
(NULL, 'Dreadnaught'),
(NULL, 'Murloc Militia'),
(NULL, 'Sapphire Peak'),
(NULL, 'Cloud Nine'),
(NULL, 'Debt Collectors'),
(NULL, 'In Vino Veritas'),
(NULL, 'Elder Council'),
(NULL, 'Exodia'),
(NULL, 'Method'),
(NULL, 'Adventurer Union'),
(NULL, 'Breakneck Raiders'),
(NULL, 'Dungeoneers'),
(NULL, 'Confused Confederation');

CREATE TABLE IF NOT EXISTS `playerbots_arena_team_names` (
                                               `name_id` mediumint(8) NOT NULL AUTO_INCREMENT UNIQUE,
                                               `name` varchar(24) NOT NULL UNIQUE,
                                               `type` TINYINT(3) NOT NULL,
                                               PRIMARY KEY (`name_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 ROW_FORMAT=FIXED COMMENT='Playerbot arena team names';


INSERT IGNORE INTO `playerbots_arena_team_names` (`name_id`,`name`, `type`) VALUES
(NULL, 'Out of Coverage',2),
(NULL, 'Beauty and the Beast',2),
(NULL, 'Dead or Alive',2),
(NULL, 'No Brains',2),
(NULL, 'Pieces',2),
(NULL, 'Burst',2),
(NULL, 'Essence',2),
(NULL, 'Outland Elite',2),
(NULL, 'Azure Sky',2),
(NULL, 'Zero to Hero',2),
(NULL, 'Link Curve',2),
(NULL, 'Project Alpha',2),
(NULL, 'Security',2),
(NULL, 'Skill Loading',2),
(NULL, 'Out of Rage',2),
(NULL, 'Improve',2),
(NULL, 'Worst Generation',2),
(NULL, 'Fitness Club',2),
(NULL, 'Unlucky',2),
(NULL, 'Old Style',2),
(NULL, 'Walkthrough',2),
(NULL, 'True Gladiators',2),
(NULL, 'Practice',2),
(NULL, 'Synergy',2),
(NULL, 'Echo',2),
(NULL, 'Karma',2),
(NULL, 'Exodus',2),
(NULL, 'Eternal',2),
(NULL, 'Raid Trap',2),
(NULL, 'Dambusters',2),
(NULL, 'Ethics',2),
(NULL, 'Human Zoo',2),
(NULL, 'Mausoleum',2),
(NULL, 'Against the World',2),
(NULL, 'Dilemma',2),
(NULL, 'Efficiency',2),
(NULL, 'Halcyon',2),
(NULL, 'Impact',2),
(NULL, 'Without a Trace',2),
(NULL, 'Against',2),
(NULL, 'Fluffy Doods of Doom',2),
(NULL, 'Speechless',2),
(NULL, 'Flextime',2),
(NULL, 'Proximo',2),
(NULL, 'System Down',2),
(NULL, 'Hakuna Matata',2),
(NULL, 'Freshly Baked',2),
(NULL, 'Abandoned Reason',2),
(NULL, 'Chocolate Fingers',2),
(NULL, 'Taran Icebreaker',2),
(NULL, 'Halinallet',2),
(NULL, 'Coconut Crew',2),
(NULL, 'Rockstars',2),
(NULL, 'Abandoned Hope',2),
(NULL, 'Chill',2),
(NULL, 'Superpower',2),
(NULL, 'Bearable',2),
(NULL, 'Victorious',2),
(NULL, 'Celguar and Mostlikely',2),
(NULL, 'Excellence',2),
(NULL, 'Found Your Cookies',2),
(NULL, 'For Sale',2),
(NULL, 'Pirates',2),
(NULL, 'Hide Your Cookies',2),
(NULL, 'Something New',2),
(NULL, 'Ignorance is Bliss',2),
(NULL, 'Spellbook Open',2),
(NULL, 'Big Smiting Machine',2),
(NULL, 'Proximity',2),
(NULL, 'Artefact',2),
(NULL, 'Devastation',2),
(NULL, 'Overlords',2),
(NULL, 'Facets',2),
(NULL, 'High Caliber',2),
(NULL, 'Wildhammer',2),
(NULL, 'Jumalauta',2),
(NULL, 'Over the Top',2),
(NULL, 'We Like Cookies',2),
(NULL, 'Healing Misery',2),
(NULL, 'Just Gear',2),
(NULL, 'Mystical',2),
(NULL, 'Death Note',2),
(NULL, 'Wicked Grin',2),
(NULL, 'Blitzkrieg Platoon',2),
(NULL, 'CC Inc',2),
(NULL, 'Razerium',2),
(NULL, 'Crusty Farmers',2),
(NULL, 'Unrated',2),
(NULL, 'Razor',2),
(NULL, 'Brutality',2),
(NULL, 'Balanced Combo',2),
(NULL, 'Snowy Gryphon',2),
(NULL, 'A Team',2),
(NULL, 'B Team',2),
(NULL, 'Plan B',2),
(NULL, 'Check and Mate',2),
(NULL, 'Double Trouble',2),
(NULL, 'Team Turing',2),
(NULL, 'Duplicity',2),
(NULL, 'Regret',2),
(NULL, 'Steady Hand',3),
(NULL, 'Helion',3),
(NULL, 'Twix',3),
(NULL, 'Advantage',3),
(NULL, 'Arctic Avengers',3),
(NULL, 'Evolution',3),
(NULL, 'Insanity',3),
(NULL, 'Integrity',3),
(NULL, 'Revoke',3),
(NULL, 'Stay Hydrated',3),
(NULL, 'Sum Optime',3),
(NULL, 'Crown',3),
(NULL, 'Dystopia',3),
(NULL, 'In Flagranti',3),
(NULL, 'Myst',3),
(NULL, 'Slack',3),
(NULL, 'Haunted',3),
(NULL, 'Unicorns',3),
(NULL, 'Movers',3),
(NULL, 'Mordor',3),
(NULL, 'One Lesson per Day',3),
(NULL, 'Secunda',3),
(NULL, 'Azeroth Athletes',3),
(NULL, 'Ad Hoc',3),
(NULL, 'Primus',3),
(NULL, 'Crimson Dragon',3),
(NULL, 'Syndicate',3),
(NULL, 'Blur',3),
(NULL, 'Honesty',3),
(NULL, 'Infinity',3),
(NULL, 'Ethical',3),
(NULL, 'Bloodbound',3),
(NULL, 'Zandalari Bobsled Team',3),
(NULL, 'Spiral Out',3),
(NULL, 'Melt',3),
(NULL, 'Last Attempt',3),
(NULL, 'Fear Inc',3),
(NULL, 'Three Mighty Mice',3),
(NULL, 'Murlox',3),
(NULL, 'Abandoned',3),
(NULL, 'Rinse And Repeat',3),
(NULL, 'Chillside',3),
(NULL, 'Stratego',3),
(NULL, 'Boulderfist Geeks',3),
(NULL, 'Rusty Robocop',3),
(NULL, 'Serotonine',3),
(NULL, 'Imbalanced',3),
(NULL, 'Righteous Rage',3),
(NULL, 'Infected Infinity',3),
(NULL, 'Set to Kill',3),
(NULL, 'Vandals',3),
(NULL, 'Light Embrace',3),
(NULL, 'Perfect Storm',3),
(NULL, 'Strawberry',3),
(NULL, 'Tankbusters',3),
(NULL, 'Lockout',3),
(NULL, 'Scrubs',3),
(NULL, 'Tamed',3),
(NULL, 'Knockout',3),
(NULL, 'Trollout',3),
(NULL, 'Toy Soldiers',3),
(NULL, 'Your Nightmare',3),
(NULL, 'Lack of Experience',3),
(NULL, 'Sweep the Leg',3),
(NULL, 'Captain Birdseye',3),
(NULL, 'Wasted Talent',3),
(NULL, 'Hammer Time',3),
(NULL, 'Insert Coin',3),
(NULL, 'Vixens',3),
(NULL, 'Keyboard Blackbelts',3),
(NULL, 'Excrucio',3),
(NULL, 'Recklessness',3),
(NULL, 'Envious',3),
(NULL, 'Three Musketeers',3),
(NULL, 'Trinity',3),
(NULL, 'Triplet',3),
(NULL, 'Team Tactics',3),
(NULL, 'Transformers',3),
(NULL, 'Medium',3),
(NULL, 'Dishonorable Kill',3),
(NULL, 'Metal Heads',3),
(NULL, 'Wires for Brains',3),
(NULL, 'Counterintelligence',3),
(NULL, 'Fight Club',3),
(NULL, 'Agenda',3),
(NULL, 'Sabertooth',3),
(NULL, 'Eagles',3),
(NULL, 'Thunderstruck',3),
(NULL, 'Blackout',3),
(NULL, 'Tanaris Rangers',3),
(NULL, 'Snowball',3),
(NULL, 'Vanguard',3),
(NULL, 'Lumberjacks',3),
(NULL, 'Steamroll',3),
(NULL, 'Excuse',3),
(NULL, 'Mindful',3),
(NULL, 'Brightside',3),
(NULL, 'Juggernaut',3),
(NULL, 'Solaris',3),
(NULL, 'Infamous',3),
(NULL, 'Team Fight',5),
(NULL, 'Nascent',5),
(NULL, 'Merciless',5),
(NULL, 'Verdict',5),
(NULL, 'Quintett',5),
(NULL, 'Pentagon',5),
(NULL, 'Restricted',5),
(NULL, 'Vile',5),
(NULL, 'Nemesis',5),
(NULL, 'Oasis',5),
(NULL, 'Quintessential',5),
(NULL, 'Group Therapy',5),
(NULL, 'Light Oath',5),
(NULL, 'Mythic',5),
(NULL, 'Major Pain',5),
(NULL, 'No Skill',5),
(NULL, 'Pentatonic',5),
(NULL, 'Censored',5),
(NULL, 'Ironsworn Regiment',5),
(NULL, 'Temerity',5),
(NULL, 'Pantheon',5),
(NULL, 'Vision',5),
(NULL, 'Baddies',5),
(NULL, 'Complexity Limit',5),
(NULL, 'Fenris',5),
(NULL, 'Septima',5),
(NULL, 'Wizards and Monkeys',5),
(NULL, 'Reckless Ambition',5),
(NULL, 'Solidarity',5),
(NULL, 'Spike Flail',5),
(NULL, 'Vexation',5),
(NULL, 'Hungry Wolves',5),
(NULL, 'Peel Team Six',5),
(NULL, 'Polaris',5),
(NULL, 'Scripted',5),
(NULL, 'Decapodian',5),
(NULL, 'Fierce',5),
(NULL, 'Glad to See You',5),
(NULL, 'Impression',5),
(NULL, 'Nerd Rage',5),
(NULL, 'Art of War',5),
(NULL, 'Wisdom',5),
(NULL, 'Flex',5),
(NULL, 'Boondock Pandas',5),
(NULL, 'Perfect',5),
(NULL, 'Dracorex',5),
(NULL, 'Annihilation',5),
(NULL, 'Arcanum',5),
(NULL, 'Fatalis',5),
(NULL, 'First Kill',5),
(NULL, 'Panda',5),
(NULL, 'Eradication Instincts',5),
(NULL, 'Eminence',5),
(NULL, 'Foresighted',5),
(NULL, 'Maustilicious',5),
(NULL, 'Sarang',5),
(NULL, 'Dev Team',5),
(NULL, 'Abyza',5),
(NULL, 'Troll Cat',5),
(NULL, 'Hilgrim',5),
(NULL, 'Panda Assault',5),
(NULL, 'Enter Victory',5),
(NULL, 'Sangis Cobras',5),
(NULL, 'Blood Brothers',5),
(NULL, 'Anima',5),
(NULL, 'Poison',5),
(NULL, 'Gentle Seduction',5),
(NULL, 'New Type',5),
(NULL, 'Imprudent',5),
(NULL, 'Icecrown',5),
(NULL, 'Randoms',5),
(NULL, 'Deadly',5),
(NULL, 'Shadow Vulnerability',5),
(NULL, 'Occult',5),
(NULL, 'Outplayed',5),
(NULL, 'Shadow Edge',5),
(NULL, 'Fantastic Five',5),
(NULL, 'Shatter',5),
(NULL, 'Powerhouse',5),
(NULL, 'Higitus Figitus',5),
(NULL, 'Crab Pupils',5),
(NULL, 'Millenium',5),
(NULL, 'Overall',5),
(NULL, 'Himalaya',5),
(NULL, 'Gangrenaab',5),
(NULL, 'Millenium Style',5),
(NULL, 'Impending Doom',5),
(NULL, 'Typhoon',5),
(NULL, 'A New Begining',5),
(NULL, 'Over',5),
(NULL, 'Naturiste Dance',5),
(NULL, 'Dead Breed',5),
(NULL, 'Burn Mana',5),
(NULL, 'Pestis Atra',5),
(NULL, 'Sargeras',5),
(NULL, 'Right in Two',5),
(NULL, 'Vita Brevis',5),
(NULL, 'Critical Error',5),
(NULL, 'Epica',5),
(NULL, 'Killalot',5);

UPDATE `playerbots_guild_names` SET `name` = '黑卫' WHERE `name` = 'Black Guard';
UPDATE `playerbots_guild_names` SET `name` = '白卫' WHERE `name` = 'White Guard';
UPDATE `playerbots_guild_names` SET `name` = '琥珀卫队' WHERE `name` = 'Amber Guard';
UPDATE `playerbots_guild_names` SET `name` = '精锐卫队' WHERE `name` = 'Elite Guard';
UPDATE `playerbots_guild_names` SET `name` = '仪仗卫队' WHERE `name` = 'Honor Guard';
UPDATE `playerbots_guild_names` SET `name` = '边关卫队' WHERE `name` = 'Border Guard';
UPDATE `playerbots_guild_names` SET `name` = '异类守护者' WHERE `name` = 'Unusual Guardians';
UPDATE `playerbots_guild_names` SET `name` = '后街守护者' WHERE `name` = 'Backstreet Guardians';
UPDATE `playerbots_guild_names` SET `name` = '荣誉守护者' WHERE `name` = 'Guardians of Honor';
UPDATE `playerbots_guild_names` SET `name` = '动物王国' WHERE `name` = 'Animal Kingdom';
UPDATE `playerbots_guild_names` SET `name` = '深渊王国' WHERE `name` = 'Abyssal Kingdom';
UPDATE `playerbots_guild_names` SET `name` = '冒险者王国' WHERE `name` = 'Adventurer Kingdom';
UPDATE `playerbots_guild_names` SET `name` = '绿野王国' WHERE `name` = 'Greenfield Kingdom';
UPDATE `playerbots_guild_names` SET `name` = '艾泽拉斯军团' WHERE `name` = 'Army of Azeroth';
UPDATE `playerbots_guild_names` SET `name` = '穷智之军' WHERE `name` = 'Army of Destitute Minds';
UPDATE `playerbots_guild_names` SET `name` = '三马军团' WHERE `name` = 'Army of Three Horses';
UPDATE `playerbots_guild_names` SET `name` = '克隆军团' WHERE `name` = 'Army of Clones';
UPDATE `playerbots_guild_names` SET `name` = '终末军团' WHERE `name` = 'Final Army';
UPDATE `playerbots_guild_names` SET `name` = '内陆军团' WHERE `name` = 'Hinterland Army';
UPDATE `playerbots_guild_names` SET `name` = '战歌化身' WHERE `name` = 'Avatars of Warsong';
UPDATE `playerbots_guild_names` SET `name` = '阿拉希复仇者' WHERE `name` = 'Arathi Avengers';
UPDATE `playerbots_guild_names` SET `name` = '奥特兰克仪仗队' WHERE `name` = 'Alterac Honor Guard';
UPDATE `playerbots_guild_names` SET `name` = '阿拉希老兵' WHERE `name` = 'Arathi Veterans';
UPDATE `playerbots_guild_names` SET `name` = '劣迹哨兵' WHERE `name` = 'Bad Sentinels';
UPDATE `playerbots_guild_names` SET `name` = '黑曜哨兵' WHERE `name` = 'Black Sentinels';
UPDATE `playerbots_guild_names` SET `name` = '基础教团' WHERE `name` = 'Basic Order';
UPDATE `playerbots_guild_names` SET `name` = '自然教团' WHERE `name` = 'Natural Order';
UPDATE `playerbots_guild_names` SET `name` = '正义教团' WHERE `name` = 'Righteous Order';
UPDATE `playerbots_guild_names` SET `name` = '蓝袍教团' WHERE `name` = 'Blue Order';
UPDATE `playerbots_guild_names` SET `name` = '海洋教团' WHERE `name` = 'Order of the Sea';
UPDATE `playerbots_guild_names` SET `name` = '荣誉教团' WHERE `name` = 'Order of Honor';
UPDATE `playerbots_guild_names` SET `name` = '黄昏教团' WHERE `name` = 'Order of Dusk';
UPDATE `playerbots_guild_names` SET `name` = '黄金教团' WHERE `name` = 'Order of Gold';
UPDATE `playerbots_guild_names` SET `name` = '战歌教团' WHERE `name` = 'Order of Warsong';
UPDATE `playerbots_guild_names` SET `name` = '阿拉希教团' WHERE `name` = 'Order of Arathi';
UPDATE `playerbots_guild_names` SET `name` = '奥特兰克教团' WHERE `name` = 'Order of Alterac';
UPDATE `playerbots_guild_names` SET `name` = '英勇教团' WHERE `name` = 'Order of Valor';
UPDATE `playerbots_guild_names` SET `name` = '黑水委员会' WHERE `name` = 'Blackwater Committee';
UPDATE `playerbots_guild_names` SET `name` = '奥特兰克委员会' WHERE `name` = 'Alterac Committee';
UPDATE `playerbots_guild_names` SET `name` = '边关骑士团' WHERE `name` = 'Border Knights';
UPDATE `playerbots_guild_names` SET `name` = '死亡骑士团' WHERE `name` = 'Death Knights';
UPDATE `playerbots_guild_names` SET `name` = '暗影骑士团' WHERE `name` = 'Dorcha Knights';
UPDATE `playerbots_guild_names` SET `name` = '心之骑士团' WHERE `name` = 'Heart Knights';
UPDATE `playerbots_guild_names` SET `name` = '莽撞骑士团' WHERE `name` = 'Reckless Knights';
UPDATE `playerbots_guild_names` SET `name` = '影刃骑士团' WHERE `name` = 'Shadow Knights';
UPDATE `playerbots_guild_names` SET `name` = '暗矛骑士团' WHERE `name` = 'Knights of Darkspear';
UPDATE `playerbots_guild_names` SET `name` = '君王骑士团' WHERE `name` = 'Knights of the Sovereign';
UPDATE `playerbots_guild_names` SET `name` = '风暴骑士团' WHERE `name` = 'Knights of the Storm';
UPDATE `playerbots_guild_names` SET `name` = '狂怒骑士团' WHERE `name` = 'Knights of Fury';
UPDATE `playerbots_guild_names` SET `name` = '荣誉骑士团' WHERE `name` = 'Knights of Honor';
UPDATE `playerbots_guild_names` SET `name` = '暮光兄弟会' WHERE `name` = 'Brotherhood of Twilight';
UPDATE `playerbots_guild_names` SET `name` = '真理兄弟会' WHERE `name` = 'Brotherhood of Truth';
UPDATE `playerbots_guild_names` SET `name` = '献祭兄弟会' WHERE `name` = 'Sacrificial Brotherhood';
UPDATE `playerbots_guild_names` SET `name` = '黑石兄弟会' WHERE `name` = 'Blackrock Brotherhood';
UPDATE `playerbots_guild_names` SET `name` = '蛋糕十字军' WHERE `name` = 'Cake Crusaders';
UPDATE `playerbots_guild_names` SET `name` = '黑暗十字军' WHERE `name` = 'Dark Crusaders';
UPDATE `playerbots_guild_names` SET `name` = '血染十字军' WHERE `name` = 'Bloody Crusaders';
UPDATE `playerbots_guild_names` SET `name` = '圣光十字军' WHERE `name` = 'Crusaders of the Light';
UPDATE `playerbots_guild_names` SET `name` = '红木同伴' WHERE `name` = 'Redwood Companions';
UPDATE `playerbots_guild_names` SET `name` = '荣誉同伴' WHERE `name` = 'Companions of Honor';
UPDATE `playerbots_guild_names` SET `name` = '奥特兰克同伴' WHERE `name` = 'Companions of Alterac';
UPDATE `playerbots_guild_names` SET `name` = '血色议会' WHERE `name` = 'Sanguine Council';
UPDATE `playerbots_guild_names` SET `name` = '秘密议会' WHERE `name` = 'Secret Council';
UPDATE `playerbots_guild_names` SET `name` = '艾泽拉斯议会' WHERE `name` = 'Council of Azeroth';
UPDATE `playerbots_guild_names` SET `name` = '巨龙教派' WHERE `name` = 'Dragon Cult';
UPDATE `playerbots_guild_names` SET `name` = '狂潮教派' WHERE `name` = 'Cult of the Raging Raid';
UPDATE `playerbots_guild_names` SET `name` = '理智守卫' WHERE `name` = 'Defenders of Sanity';
UPDATE `playerbots_guild_names` SET `name` = '混沌守卫' WHERE `name` = 'Defenders of Chaos';
UPDATE `playerbots_guild_names` SET `name` = '坚定守卫' WHERE `name` = 'Steadfast Defenders';
UPDATE `playerbots_guild_names` SET `name` = '自由王朝' WHERE `name` = 'Dynasty of the Free';
UPDATE `playerbots_guild_names` SET `name` = '冬木王朝' WHERE `name` = 'Dynasty of Winterwood';
UPDATE `playerbots_guild_names` SET `name` = '翡翠王朝' WHERE `name` = 'Emerald Dynasty';
UPDATE `playerbots_guild_names` SET `name` = '无尽王朝' WHERE `name` = 'Endless Dynasty';
UPDATE `playerbots_guild_names` SET `name` = '精锐氏族' WHERE `name` = 'Elite Clan';
UPDATE `playerbots_guild_names` SET `name` = '堕落氏族' WHERE `name` = 'Fallen Clan';
UPDATE `playerbots_guild_names` SET `name` = '梦魇氏族' WHERE `name` = 'Nightmare Clan';
UPDATE `playerbots_guild_names` SET `name` = '渡鸦氏族' WHERE `name` = 'Raven Clan';
UPDATE `playerbots_guild_names` SET `name` = '隐秘氏族' WHERE `name` = 'Secret Clan';
UPDATE `playerbots_guild_names` SET `name` = '黑望氏族' WHERE `name` = 'Blackwatch Clan';
UPDATE `playerbots_guild_names` SET `name` = '灵猫氏族' WHERE `name` = 'Cat Clan';
UPDATE `playerbots_guild_names` SET `name` = '赤红氏族' WHERE `name` = 'Crimson Clan';
UPDATE `playerbots_guild_names` SET `name` = '冬鬃氏族' WHERE `name` = 'Wintermane Clan';
UPDATE `playerbots_guild_names` SET `name` = '精锐军团' WHERE `name` = 'Elite Legion';
UPDATE `playerbots_guild_names` SET `name` = '寂静军团' WHERE `name` = 'Silent Legion';
UPDATE `playerbots_guild_names` SET `name` = '战争军团' WHERE `name` = 'War Legion';
UPDATE `playerbots_guild_names` SET `name` = '同心军团' WHERE `name` = 'Legion of United Souls';
UPDATE `playerbots_guild_names` SET `name` = '黑暗军团' WHERE `name` = 'Legion of the Dark';
UPDATE `playerbots_guild_names` SET `name` = '末日军团' WHERE `name` = 'Legion of Doom';
UPDATE `playerbots_guild_names` SET `name` = '死亡军团' WHERE `name` = 'Legion of Death';
UPDATE `playerbots_guild_names` SET `name` = '致命老兵团' WHERE `name` = 'Lethal Legionnaires';
UPDATE `playerbots_guild_names` SET `name` = '精锐先锋' WHERE `name` = 'Elite Vanguard';
UPDATE `playerbots_guild_names` SET `name` = '暗面先锋' WHERE `name` = 'Darkside Vanguard';
UPDATE `playerbots_guild_names` SET `name` = '黑色先锋' WHERE `name` = 'Black Vanguard';
UPDATE `playerbots_guild_names` SET `name` = '左翼先锋' WHERE `name` = 'Vanguard of the Left';
UPDATE `playerbots_guild_names` SET `name` = '右翼先锋' WHERE `name` = 'Vanguard of the Right';
UPDATE `playerbots_guild_names` SET `name` = '先锋救赎者' WHERE `name` = 'Vanguard Redeemers';
UPDATE `playerbots_guild_names` SET `name` = '安全部' WHERE `name` = 'Safety Division';
UPDATE `playerbots_guild_names` SET `name` = '西进部' WHERE `name` = 'Westward Division';
UPDATE `playerbots_guild_names` SET `name` = '真血部' WHERE `name` = 'Trueblood Division';
UPDATE `playerbots_guild_names` SET `name` = '最后的战士' WHERE `name` = 'Last Warriors';
UPDATE `playerbots_guild_names` SET `name` = '午夜战士' WHERE `name` = 'Midnight Warriors';
UPDATE `playerbots_guild_names` SET `name` = '无助战士' WHERE `name` = 'Helpless Warriors';
UPDATE `playerbots_guild_names` SET `name` = '警戒战士' WHERE `name` = 'Watchful Warriors';
UPDATE `playerbots_guild_names` SET `name` = '苔原战士' WHERE `name` = 'Warriors of the Tundra';
UPDATE `playerbots_guild_names` SET `name` = '光之战士' WHERE `name` = 'Warriors of Light';
UPDATE `playerbots_guild_names` SET `name` = '死亡佣兵' WHERE `name` = 'Mercenaries of Death';
UPDATE `playerbots_guild_names` SET `name` = '偏僻佣兵' WHERE `name` = 'Backwater Mercenaries';
UPDATE `playerbots_guild_names` SET `name` = '蜂巢之刃' WHERE `name` = 'Blades of the Hive';
UPDATE `playerbots_guild_names` SET `name` = '鳗堡之刃' WHERE `name` = 'Blades of Caer Eel';
UPDATE `playerbots_guild_names` SET `name` = '血之纪元' WHERE `name` = 'Age of Blood';
UPDATE `playerbots_guild_names` SET `name` = '理智之内' WHERE `name` = 'Within Reason';
UPDATE `playerbots_guild_names` SET `name` = '卑劣同盟' WHERE `name` = 'Allegiance of the Vile';
UPDATE `playerbots_guild_names` SET `name` = '无政府' WHERE `name` = 'Anarchy';
UPDATE `playerbots_guild_names` SET `name` = '名目之锚' WHERE `name` = 'Anchors of the Nominal';
UPDATE `playerbots_guild_names` SET `name` = '兼职古人' WHERE `name` = 'Ancients of Part Times';
UPDATE `playerbots_guild_names` SET `name` = '愤怒小队' WHERE `name` = 'Angry Party';
UPDATE `playerbots_guild_names` SET `name` = '末日挽歌' WHERE `name` = 'Apocalyptic Lament';
UPDATE `playerbots_guild_names` SET `name` = '绿野建筑师' WHERE `name` = 'Architects of the Green';
UPDATE `playerbots_guild_names` SET `name` = '午夜之箭' WHERE `name` = 'Arrows of Midnight';
UPDATE `playerbots_guild_names` SET `name` = '艾泽拉斯工匠' WHERE `name` = 'Artisans of Azeroth';
UPDATE `playerbots_guild_names` SET `name` = '夜之轴心' WHERE `name` = 'Axis of the Night';
UPDATE `playerbots_guild_names` SET `name` = '艾泽拉斯之魂' WHERE `name` = 'Azeroth Souls';
UPDATE `playerbots_guild_names` SET `name` = '香蕉共和国' WHERE `name` = 'Banana Republic';
UPDATE `playerbots_guild_names` SET `name` = '盗贼团伙' WHERE `name` = 'Band of Thieves';
UPDATE `playerbots_guild_names` SET `name` = '黎明小队' WHERE `name` = 'Band of the Dawn';
UPDATE `playerbots_guild_names` SET `name` = '祝福巢穴' WHERE `name` = 'Blessed Lair';
UPDATE `playerbots_guild_names` SET `name` = '钢铁暴雪' WHERE `name` = 'Iron Blizzard';
UPDATE `playerbots_guild_names` SET `name` = '鲜血财团' WHERE `name` = 'Blood Consortium';
UPDATE `playerbots_guild_names` SET `name` = '血之阴谋' WHERE `name` = 'Blood Intrigue';
UPDATE `playerbots_guild_names` SET `name` = '掠宝狂呼' WHERE `name` = 'Booty Cry';
UPDATE `playerbots_guild_names` SET `name` = '勇心天堂' WHERE `name` = 'Braveheart Heaven';
UPDATE `playerbots_guild_names` SET `name` = '淤伤之痛' WHERE `name` = 'Bruised Pain';
UPDATE `playerbots_guild_names` SET `name` = '燃烧控制' WHERE `name` = 'Burning Control';
UPDATE `playerbots_guild_names` SET `name` = '燃烧湮灭' WHERE `name` = 'Burning Oblivion';
UPDATE `playerbots_guild_names` SET `name` = '冥界召唤' WHERE `name` = 'Call of the Netherworld';
UPDATE `playerbots_guild_names` SET `name` = '雷霆软熊' WHERE `name` = 'Carebears of Thunder';
UPDATE `playerbots_guild_names` SET `name` = '及时行乐' WHERE `name` = 'Carpe Diem';
UPDATE `playerbots_guild_names` SET `name` = '秩序之子' WHERE `name` = 'Children of Order';
UPDATE `playerbots_guild_names` SET `name` = '混沌之子' WHERE `name` = 'Children of Chaos';
UPDATE `playerbots_guild_names` SET `name` = '巨人之环' WHERE `name` = 'Circle of Giants';
UPDATE `playerbots_guild_names` SET `name` = '神童联盟' WHERE `name` = 'Coalition of Prodigies';
UPDATE `playerbots_guild_names` SET `name` = '黑墙集体' WHERE `name` = 'Blackwall Collective';
UPDATE `playerbots_guild_names` SET `name` = '三位一体秘会' WHERE `name` = 'Conclave of the Triad';
UPDATE `playerbots_guild_names` SET `name` = '摇篮天灾' WHERE `name` = 'Cradle Scourge';
UPDATE `playerbots_guild_names` SET `name` = '赤红天使' WHERE `name` = 'Crimson Angels';
UPDATE `playerbots_guild_names` SET `name` = '赤红圣徒' WHERE `name` = 'Crimson Saints';
UPDATE `playerbots_guild_names` SET `name` = '隐秘宁静' WHERE `name` = 'Cryptic Serenity';
UPDATE `playerbots_guild_names` SET `name` = '达拉然集市' WHERE `name` = 'Dalaran Fair';
UPDATE `playerbots_guild_names` SET `name` = '伤害公司' WHERE `name` = 'Damage Inc';
UPDATE `playerbots_guild_names` SET `name` = '黑暗艾泽拉斯' WHERE `name` = 'Dark Azeroth';
UPDATE `playerbots_guild_names` SET `name` = '黑暗伤害' WHERE `name` = 'Dark Damage';
UPDATE `playerbots_guild_names` SET `name` = '黑暗抵抗' WHERE `name` = 'Dark Resistance';
UPDATE `playerbots_guild_names` SET `name` = '黑暗佣兵' WHERE `name` = 'Dark Mercenaries';
UPDATE `playerbots_guild_names` SET `name` = '死脑筋' WHERE `name` = 'Dead Brains';
UPDATE `playerbots_guild_names` SET `name` = '死亡合作' WHERE `name` = 'Death Collaboration';
UPDATE `playerbots_guild_names` SET `name` = '星辰敕令' WHERE `name` = 'Decree of the Stars';
UPDATE `playerbots_guild_names` SET `name` = '震怒之日' WHERE `name` = 'Dies Irae';
UPDATE `playerbots_guild_names` SET `name` = '夜之门徒' WHERE `name` = 'Disciples of the Night';
UPDATE `playerbots_guild_names` SET `name` = '光之门徒' WHERE `name` = 'Disciples of the Light';
UPDATE `playerbots_guild_names` SET `name` = '末日青年' WHERE `name` = 'Doomsday Youth';
UPDATE `playerbots_guild_names` SET `name` = '巨龙舰队' WHERE `name` = 'Dragon Armada';
UPDATE `playerbots_guild_names` SET `name` = '龙鹰革命' WHERE `name` = 'Dragonhawk Revolution';
UPDATE `playerbots_guild_names` SET `name` = '黑龙军团' WHERE `name` = 'Black Dragons';
UPDATE `playerbots_guild_names` SET `name` = '醉雷' WHERE `name` = 'Drunken Thunder';
UPDATE `playerbots_guild_names` SET `name` = '马托斯坎醉汉' WHERE `name` = 'Drunks of Matoskan';
UPDATE `playerbots_guild_names` SET `name` = '东部收容所' WHERE `name` = 'Eastern Asylum';
UPDATE `playerbots_guild_names` SET `name` = '圣音回响' WHERE `name` = 'Echo Sanctus';
UPDATE `playerbots_guild_names` SET `name` = '默芬回声' WHERE `name` = 'Echoes of the Muphin';
UPDATE `playerbots_guild_names` SET `name` = '苍穹回响' WHERE `name` = 'Echoes of the Sky';
UPDATE `playerbots_guild_names` SET `name` = '狂烈征服' WHERE `name` = 'Effreno Vici';
UPDATE `playerbots_guild_names` SET `name` = '翡翠黎明' WHERE `name` = 'Emerald Dawn';
UPDATE `playerbots_guild_names` SET `name` = '无尽防御' WHERE `name` = 'Endless Defense';
UPDATE `playerbots_guild_names` SET `name` = '永恒黎明' WHERE `name` = 'Eternal Dawn';
UPDATE `playerbots_guild_names` SET `name` = '归者驱逐者' WHERE `name` = 'Evictors of the Returned';
UPDATE `playerbots_guild_names` SET `name` = '崇高效应' WHERE `name` = 'Exalted Effect';
UPDATE `playerbots_guild_names` SET `name` = '探寻者' WHERE `name` = 'Seekers';
UPDATE `playerbots_guild_names` SET `name` = '安塔兰混沌焰' WHERE `name` = 'Flames of Antarian Chaos';
UPDATE `playerbots_guild_names` SET `name` = '森林之怒' WHERE `name` = 'Wrath of the Forest';
UPDATE `playerbots_guild_names` SET `name` = '内里遗忘' WHERE `name` = 'Forgotten Within';
UPDATE `playerbots_guild_names` SET `name` = '共生' WHERE `name` = 'Symbiosis';
UPDATE `playerbots_guild_names` SET `name` = '冰封湮灭' WHERE `name` = 'Frozen Oblivion';
UPDATE `playerbots_guild_names` SET `name` = '碎屑滚轮' WHERE `name` = 'Gashlycrumb Rollers';
UPDATE `playerbots_guild_names` SET `name` = '琉璃子午' WHERE `name` = 'Glass Meridian';
UPDATE `playerbots_guild_names` SET `name` = '黄金一代' WHERE `name` = 'Golden Generation';
UPDATE `playerbots_guild_names` SET `name` = '捕金者' WHERE `name` = 'Gold Catchers';
UPDATE `playerbots_guild_names` SET `name` = '黄金传说' WHERE `name` = 'Golden Legends';
UPDATE `playerbots_guild_names` SET `name` = '黄金之魂' WHERE `name` = 'Golden Souls';
UPDATE `playerbots_guild_names` SET `name` = '善良艾泽拉斯' WHERE `name` = 'Good Azeroth';
UPDATE `playerbots_guild_names` SET `name` = '文法集体' WHERE `name` = 'Grammaton Collective';
UPDATE `playerbots_guild_names` SET `name` = '大圆环' WHERE `name` = 'Great Circle';
UPDATE `playerbots_guild_names` SET `name` = '讨价旅' WHERE `name` = 'Haggle Brigade';
UPDATE `playerbots_guild_names` SET `name` = '铁之手' WHERE `name` = 'Hands of Iron';
UPDATE `playerbots_guild_names` SET `name` = '不朽荣誉' WHERE `name` = 'Immortal Honor';
UPDATE `playerbots_guild_names` SET `name` = '内部人士' WHERE `name` = 'Insiders';
UPDATE `playerbots_guild_names` SET `name` = '伊斯卡略帮' WHERE `name` = 'Iscariot Ginas';
UPDATE `playerbots_guild_names` SET `name` = '杀手部队' WHERE `name` = 'Killer Force';
UPDATE `playerbots_guild_names` SET `name` = '同族乡党' WHERE `name` = 'Kindred Yardies';
UPDATE `playerbots_guild_names` SET `name` = '第九纪元遗产' WHERE `name` = 'Legacy of the Ninth Era';
UPDATE `playerbots_guild_names` SET `name` = '传说之子' WHERE `name` = 'Legendary Sons';
UPDATE `playerbots_guild_names` SET `name` = '黑暗尖塔之光' WHERE `name` = 'Light of the Dark Spire';
UPDATE `playerbots_guild_names` SET `name` = '玉色叛徒' WHERE `name` = 'Jade Renegades';
UPDATE `playerbots_guild_names` SET `name` = '液态黄金' WHERE `name` = 'Liquid Gold';
UPDATE `playerbots_guild_names` SET `name` = '孤方' WHERE `name` = 'Lone Side';
UPDATE `playerbots_guild_names` SET `name` = '陨血领主' WHERE `name` = 'Lords of Fallen Blood';
UPDATE `playerbots_guild_names` SET `name` = '迷失小队' WHERE `name` = 'Lost Squad';
UPDATE `playerbots_guild_names` SET `name` = '疯狂匕首' WHERE `name` = 'Mad Daggers';
UPDATE `playerbots_guild_names` SET `name` = '致命恶意' WHERE `name` = 'Malice Fatale';
UPDATE `playerbots_guild_names` SET `name` = '玉之天命' WHERE `name` = 'Mandate of Jade';
UPDATE `playerbots_guild_names` SET `name` = '午夜诺拉斯人' WHERE `name` = 'Midnight Norrathians';
UPDATE `playerbots_guild_names` SET `name` = '午夜杀手' WHERE `name` = 'Midnight Slayers';
UPDATE `playerbots_guild_names` SET `name` = '暗影仆从' WHERE `name` = 'Minions of the Shadow';
UPDATE `playerbots_guild_names` SET `name` = '秘银命运' WHERE `name` = 'Mithril Destiny';
UPDATE `playerbots_guild_names` SET `name` = '白昼君主' WHERE `name` = 'Monarchs of the Day';
UPDATE `playerbots_guild_names` SET `name` = '金钱召唤' WHERE `name` = 'Money Call';
UPDATE `playerbots_guild_names` SET `name` = '月木红眼' WHERE `name` = 'Moonwood Redeye';
UPDATE `playerbots_guild_names` SET `name` = '窄道巡队' WHERE `name` = 'Narrow Patrol';
UPDATE `playerbots_guild_names` SET `name` = '夜之群' WHERE `name` = 'Night Pack';
UPDATE `playerbots_guild_names` SET `name` = '亡者夜曲' WHERE `name` = 'Nocturne of the Dead';
UPDATE `playerbots_guild_names` SET `name` = '黑曜团' WHERE `name` = 'Obsidian Fellowship';
UPDATE `playerbots_guild_names` SET `name` = '陈年旧案' WHERE `name` = 'Old Case';
UPDATE `playerbots_guild_names` SET `name` = '真勇' WHERE `name` = 'True Valor';
UPDATE `playerbots_guild_names` SET `name` = '真理之作' WHERE `name` = 'Opus Veritas';
UPDATE `playerbots_guild_names` SET `name` = '智识之路' WHERE `name` = 'Path of the Brain';
UPDATE `playerbots_guild_names` SET `name` = '隐秘小贩' WHERE `name` = 'Peddlers of the Hidden';
UPDATE `playerbots_guild_names` SET `name` = '邪恶幻影' WHERE `name` = 'Phantoms of the Wicked';
UPDATE `playerbots_guild_names` SET `name` = '凤凰守望' WHERE `name` = 'Phoenix Keepers';
UPDATE `playerbots_guild_names` SET `name` = '枕套猫' WHERE `name` = 'Pillowcase Cats';
UPDATE `playerbots_guild_names` SET `name` = '虔诚部族' WHERE `name` = 'Pius Tribe';
UPDATE `playerbots_guild_names` SET `name` = '血之力' WHERE `name` = 'Power of Blood';
UPDATE `playerbots_guild_names` SET `name` = '真理守护者' WHERE `name` = 'Protectors of Truth';
UPDATE `playerbots_guild_names` SET `name` = '纯粹公正' WHERE `name` = 'Pure Aequitas';
UPDATE `playerbots_guild_names` SET `name` = '烈焰之怒' WHERE `name` = 'Rage of the Flame';
UPDATE `playerbots_guild_names` SET `name` = '深海突袭者' WHERE `name` = 'Raiders of the Deep';
UPDATE `playerbots_guild_names` SET `name` = '公羊冲锋' WHERE `name` = 'Ram Runners';
UPDATE `playerbots_guild_names` SET `name` = '复仇游侠' WHERE `name` = 'Rangers of Vengeance';
UPDATE `playerbots_guild_names` SET `name` = '毁灭游侠' WHERE `name` = 'Rangers of Interitus';
UPDATE `playerbots_guild_names` SET `name` = '暗影收割者' WHERE `name` = 'Reapers of Shadow';
UPDATE `playerbots_guild_names` SET `name` = '红色死亡' WHERE `name` = 'Red Death';
UPDATE `playerbots_guild_names` SET `name` = '心智复原' WHERE `name` = 'Restoration of the Mind';
UPDATE `playerbots_guild_names` SET `name` = '黑暗艾泽拉斯废墟' WHERE `name` = 'Ruins of Dark Azeroth';
UPDATE `playerbots_guild_names` SET `name` = '夜之统治者' WHERE `name` = 'Rulers of the Night';
UPDATE `playerbots_guild_names` SET `name` = '神圣结社' WHERE `name` = 'Sacred Society';
UPDATE `playerbots_guild_names` SET `name` = '诗中流亡者' WHERE `name` = 'Sapphic Exiles';
UPDATE `playerbots_guild_names` SET `name` = '炽天使传说' WHERE `name` = 'Seraph Legends';
UPDATE `playerbots_guild_names` SET `name` = '暗影刺客' WHERE `name` = 'Shadow Assassins';
UPDATE `playerbots_guild_names` SET `name` = '暗影幽灵' WHERE `name` = 'Shadow Ghosts';
UPDATE `playerbots_guild_names` SET `name` = '破碎传承' WHERE `name` = 'Shattered Legacy';
UPDATE `playerbots_guild_names` SET `name` = '寂静之夜' WHERE `name` = 'Silent Night';
UPDATE `playerbots_guild_names` SET `name` = '白银愚者' WHERE `name` = 'Silver Fools';
UPDATE `playerbots_guild_names` SET `name` = '银天之日' WHERE `name` = 'Silversky Sun';
UPDATE `playerbots_guild_names` SET `name` = '原初杀手' WHERE `name` = 'Slayers of the Primals';
UPDATE `playerbots_guild_names` SET `name` = '沉眠钢铁' WHERE `name` = 'Sleepy Steel';
UPDATE `playerbots_guild_names` SET `name` = '艾泽拉斯士兵' WHERE `name` = 'Soldiers of Azeroth';
UPDATE `playerbots_guild_names` SET `name` = '美德士兵' WHERE `name` = 'Soldiers of Virtue';
UPDATE `playerbots_guild_names` SET `name` = '辉耀美德之子' WHERE `name` = 'Sons of Lambent Virtue';
UPDATE `playerbots_guild_names` SET `name` = '真理之子' WHERE `name` = 'Sons of Truth';
UPDATE `playerbots_guild_names` SET `name` = '灵魂祈愿' WHERE `name` = 'Soul Wish';
UPDATE `playerbots_guild_names` SET `name` = '部族侍从' WHERE `name` = 'Squires of the Tribe';
UPDATE `playerbots_guild_names` SET `name` = '停滞小丑' WHERE `name` = 'Stagnant Jesters';
UPDATE `playerbots_guild_names` SET `name` = '要塞天使' WHERE `name` = 'Stronghold Angels';
UPDATE `playerbots_guild_names` SET `name` = '鲟鱼帝国' WHERE `name` = 'Sturgeon Empire';
UPDATE `playerbots_guild_names` SET `name` = '甜心熊' WHERE `name` = 'Sweet Bear';
UPDATE `playerbots_guild_names` SET `name` = '失落邪恶之剑' WHERE `name` = 'Sword of Lost Evil';
UPDATE `playerbots_guild_names` SET `name` = '玷污兔' WHERE `name` = 'Tainted Bunnies';
UPDATE `playerbots_guild_names` SET `name` = '杂糅之爪' WHERE `name` = 'Talon of the Eclectic';
UPDATE `playerbots_guild_names` SET `name` = '同心而立' WHERE `name` = 'Standing United';
UPDATE `playerbots_guild_names` SET `name` = '大地图腾' WHERE `name` = 'Terra Totem';
UPDATE `playerbots_guild_names` SET `name` = '大地生息' WHERE `name` = 'Terra Victus';
UPDATE `playerbots_guild_names` SET `name` = '来世' WHERE `name` = 'Afterlife';
UPDATE `playerbots_guild_names` SET `name` = '侵略' WHERE `name` = 'Aggression';
UPDATE `playerbots_guild_names` SET `name` = '安科纳之火' WHERE `name` = 'Ancona Fire';
UPDATE `playerbots_guild_names` SET `name` = '天启' WHERE `name` = 'Apocalypse';
UPDATE `playerbots_guild_names` SET `name` = '阿瓦隆' WHERE `name` = 'Avalon';
UPDATE `playerbots_guild_names` SET `name` = '蔚蓝帮' WHERE `name` = 'Azure Gang';
UPDATE `playerbots_guild_names` SET `name` = '黑手庇护所' WHERE `name` = 'Black Hand Haven';
UPDATE `playerbots_guild_names` SET `name` = '血染暴力' WHERE `name` = 'Blood Red Violence';
UPDATE `playerbots_guild_names` SET `name` = '艾泽拉斯蓝调' WHERE `name` = 'Azeroth Blues';
UPDATE `playerbots_guild_names` SET `name` = '冷酷之牙' WHERE `name` = 'Grimfang';
UPDATE `playerbots_guild_names` SET `name` = '蓝色雷霆' WHERE `name` = 'Blue Thunder';
UPDATE `playerbots_guild_names` SET `name` = '奥术枷锁' WHERE `name` = 'Arcane Bonds';
UPDATE `playerbots_guild_names` SET `name` = '硫磺' WHERE `name` = 'Brimstone';
UPDATE `playerbots_guild_names` SET `name` = '破碎混沌' WHERE `name` = 'Broken Chaos';
UPDATE `playerbots_guild_names` SET `name` = '未知之巢' WHERE `name` = 'Brood of the Unknown';
UPDATE `playerbots_guild_names` SET `name` = '暗影之环' WHERE `name` = 'Circle of Shadow';
UPDATE `playerbots_guild_names` SET `name` = '洁净组合' WHERE `name` = 'Clean Combinations';
UPDATE `playerbots_guild_names` SET `name` = '圣光契约' WHERE `name` = 'Covenant of Light';
UPDATE `playerbots_guild_names` SET `name` = '卑劣匕首' WHERE `name` = 'Daggers of the Vile';
UPDATE `playerbots_guild_names` SET `name` = '黑暗之痛' WHERE `name` = 'Dark Pain';
UPDATE `playerbots_guild_names` SET `name` = '暗陨' WHERE `name` = 'Darkfall';
UPDATE `playerbots_guild_names` SET `name` = '初始暗面' WHERE `name` = 'Darkside of Initium';
UPDATE `playerbots_guild_names` SET `name` = '日光旅人' WHERE `name` = 'Daytripper';
UPDATE `playerbots_guild_names` SET `name` = '抗争者' WHERE `name` = 'Defiant';
UPDATE `playerbots_guild_names` SET `name` = '压倒之力' WHERE `name` = 'Overwhelming Force';
UPDATE `playerbots_guild_names` SET `name` = '恐惧魔王' WHERE `name` = 'Dreadlords';
UPDATE `playerbots_guild_names` SET `name` = '都柏林王冠' WHERE `name` = 'Dublainn Crown';
UPDATE `playerbots_guild_names` SET `name` = '德班守护者' WHERE `name` = 'Durban Protectors';
UPDATE `playerbots_guild_names` SET `name` = '使者团' WHERE `name` = 'Emissaries';
UPDATE `playerbots_guild_names` SET `name` = '永恒混沌' WHERE `name` = 'Eternal Chaos';
UPDATE `playerbots_guild_names` SET `name` = '永恒' WHERE `name` = 'Eternus';
UPDATE `playerbots_guild_names` SET `name` = '流亡者' WHERE `name` = 'Exile';
UPDATE `playerbots_guild_names` SET `name` = '可弃暗影' WHERE `name` = 'Expendable Shadow';
UPDATE `playerbots_guild_names` SET `name` = '异类之家' WHERE `name` = 'Family of Misfits';
UPDATE `playerbots_guild_names` SET `name` = '最终之泪' WHERE `name` = 'Final Tears';
UPDATE `playerbots_guild_names` SET `name` = '血门' WHERE `name` = 'Gates of Blood';
UPDATE `playerbots_guild_names` SET `name` = '金币战士' WHERE `name` = 'Gold Fighters';
UPDATE `playerbots_guild_names` SET `name` = '灰鹰' WHERE `name` = 'Greyhawks';
UPDATE `playerbots_guild_names` SET `name` = '热袋' WHERE `name` = 'Hotpocket';
UPDATE `playerbots_guild_names` SET `name` = '光明会' WHERE `name` = 'Illuminati';
UPDATE `playerbots_guild_names` SET `name` = '不朽联盟' WHERE `name` = 'Immortal League';
UPDATE `playerbots_guild_names` SET `name` = '独立者' WHERE `name` = 'Independent';
UPDATE `playerbots_guild_names` SET `name` = '眼镜蛇' WHERE `name` = 'Cobra';
UPDATE `playerbots_guild_names` SET `name` = '生之领袖' WHERE `name` = 'Leaders of Life';
UPDATE `playerbots_guild_names` SET `name` = '致盲之光' WHERE `name` = 'Blinding Light';
UPDATE `playerbots_guild_names` SET `name` = '小小猎人' WHERE `name` = 'Little Hunters';
UPDATE `playerbots_guild_names` SET `name` = '秘银正义' WHERE `name` = 'Mithril Justice';
UPDATE `playerbots_guild_names` SET `name` = '摩根提斯' WHERE `name` = 'Morgantis';
UPDATE `playerbots_guild_names` SET `name` = '鲻鱼头' WHERE `name` = 'Mulletmen';
UPDATE `playerbots_guild_names` SET `name` = '夜幕' WHERE `name` = 'Nightfall';
UPDATE `playerbots_guild_names` SET `name` = '霸主' WHERE `name` = 'Overlords';
UPDATE `playerbots_guild_names` SET `name` = '守护者' WHERE `name` = 'Protectors';
UPDATE `playerbots_guild_names` SET `name` = '火葬之子' WHERE `name` = 'Pyreborne';
UPDATE `playerbots_guild_names` SET `name` = '复活' WHERE `name` = 'Resurrection';
UPDATE `playerbots_guild_names` SET `name` = '荣誉之戒' WHERE `name` = 'Ring of Honor';
UPDATE `playerbots_guild_names` SET `name` = '皇家民兵' WHERE `name` = 'Royal Militia';
UPDATE `playerbots_guild_names` SET `name` = '理智' WHERE `name` = 'Sanity';
UPDATE `playerbots_guild_names` SET `name` = '暗影之门' WHERE `name` = 'Shadow Gate';
UPDATE `playerbots_guild_names` SET `name` = '暗影异类' WHERE `name` = 'Shadow Misfits';
UPDATE `playerbots_guild_names` SET `name` = '影生者' WHERE `name` = 'Shadowborn';
UPDATE `playerbots_guild_names` SET `name` = '沉默杂兵' WHERE `name` = 'Silent Grunts';
UPDATE `playerbots_guild_names` SET `name` = '悲伤' WHERE `name` = 'Sorrow';
UPDATE `playerbots_guild_names` SET `name` = '艾泽拉斯众魂' WHERE `name` = 'Souls of Azeroth';
UPDATE `playerbots_guild_names` SET `name` = '红色要塞' WHERE `name` = 'Red Stronghold';
UPDATE `playerbots_guild_names` SET `name` = '绿色要塞' WHERE `name` = 'Green Stronghold';
UPDATE `playerbots_guild_names` SET `name` = '信赖驭手' WHERE `name` = 'Trusted Handlers';
UPDATE `playerbots_guild_names` SET `name` = '贵族盗贼' WHERE `name` = 'Noble Thieves';
UPDATE `playerbots_guild_names` SET `name` = '瑟银之爪' WHERE `name` = 'Thorium Claw';
UPDATE `playerbots_guild_names` SET `name` = '屠雷者' WHERE `name` = 'Thunderslayers';
UPDATE `playerbots_guild_names` SET `name` = '信赖仆从' WHERE `name` = 'Trusted Minions';
UPDATE `playerbots_guild_names` SET `name` = '暮光游侠' WHERE `name` = 'Twilight Rangers';
UPDATE `playerbots_guild_names` SET `name` = '终极者' WHERE `name` = 'Ultimates';
UPDATE `playerbots_guild_names` SET `name` = '无名效率' WHERE `name` = 'Unsung Efficiency';
UPDATE `playerbots_guild_names` SET `name` = '暴力混沌' WHERE `name` = 'Violent Chaos';
UPDATE `playerbots_guild_names` SET `name` = '永恒病毒' WHERE `name` = 'Virus Eternal';
UPDATE `playerbots_guild_names` SET `name` = '编年史家' WHERE `name` = 'Chroniclers';
UPDATE `playerbots_guild_names` SET `name` = '风剑梦魇' WHERE `name` = 'Windsword Nightmare';
UPDATE `playerbots_guild_names` SET `name` = '塞拉摩艾泽拉斯' WHERE `name` = 'Theramore Azeroth';
UPDATE `playerbots_guild_names` SET `name` = '血阳泰坦' WHERE `name` = 'Titans of the Blood Sun';
UPDATE `playerbots_guild_names` SET `name` = '托尔沃斯巨龙' WHERE `name` = 'Torvus Dragons';
UPDATE `playerbots_guild_names` SET `name` = '小小之塔' WHERE `name` = 'Tower of the Little';
UPDATE `playerbots_guild_names` SET `name` = '白色塔' WHERE `name` = 'White Tower';
UPDATE `playerbots_guild_names` SET `name` = '最后通牒' WHERE `name` = 'Ultimatum';
UPDATE `playerbots_guild_names` SET `name` = '无赦命运' WHERE `name` = 'Unforgiven Destiny';
UPDATE `playerbots_guild_names` SET `name` = '英勇突袭者' WHERE `name` = 'Valiant Raiders';
UPDATE `playerbots_guild_names` SET `name` = '维拉塔黑焰' WHERE `name` = 'Verata Blackflame';
UPDATE `playerbots_guild_names` SET `name` = '凶恶叛徒' WHERE `name` = 'Vicious Renegades';
UPDATE `playerbots_guild_names` SET `name` = '艾泽拉斯督军' WHERE `name` = 'Warlords of Azeroth';
UPDATE `playerbots_guild_names` SET `name` = '战歌疯狂' WHERE `name` = 'Warsong Insanity';
UPDATE `playerbots_guild_names` SET `name` = '乖戾议程' WHERE `name` = 'Wayward Agenda';
UPDATE `playerbots_guild_names` SET `name` = '遗忘战网' WHERE `name` = 'Web of Forgotten Warfare';
UPDATE `playerbots_guild_names` SET `name` = '野火' WHERE `name` = 'Wild Fire';
UPDATE `playerbots_guild_names` SET `name` = '遗忘者之志' WHERE `name` = 'Will of the Forgotten';
UPDATE `playerbots_guild_names` SET `name` = '猎巫人' WHERE `name` = 'Witchhunters';
UPDATE `playerbots_guild_names` SET `name` = '紫色黎明' WHERE `name` = 'Violet Dawn';
UPDATE `playerbots_guild_names` SET `name` = '高级智能' WHERE `name` = 'Advanced Intelligence';
UPDATE `playerbots_guild_names` SET `name` = '白银' WHERE `name` = 'Argentum';
UPDATE `playerbots_guild_names` SET `name` = '盗墓者' WHERE `name` = 'Tomb Raiders';
UPDATE `playerbots_guild_names` SET `name` = '战略家' WHERE `name` = 'Strategists';
UPDATE `playerbots_guild_names` SET `name` = '冬风' WHERE `name` = 'Winterwind';
UPDATE `playerbots_guild_names` SET `name` = '受欢迎者' WHERE `name` = 'Persona Grata';
UPDATE `playerbots_guild_names` SET `name` = '维和者' WHERE `name` = 'Peacekeepers';
UPDATE `playerbots_guild_names` SET `name` = '看门狗' WHERE `name` = 'Watchdogs';
UPDATE `playerbots_guild_names` SET `name` = '灰色小队' WHERE `name` = 'Grey Party';
UPDATE `playerbots_guild_names` SET `name` = '地城浪客' WHERE `name` = 'Dungeon Divers';
UPDATE `playerbots_guild_names` SET `name` = '金门' WHERE `name` = 'Golden Gate';
UPDATE `playerbots_guild_names` SET `name` = '失落舰队' WHERE `name` = 'Lost Armada';
UPDATE `playerbots_guild_names` SET `name` = '突击队' WHERE `name` = 'Strike Commando';
UPDATE `playerbots_guild_names` SET `name` = '银星' WHERE `name` = 'Silverstar';
UPDATE `playerbots_guild_names` SET `name` = '精简心智' WHERE `name` = 'Streamlined Minds';
UPDATE `playerbots_guild_names` SET `name` = '商贾财团' WHERE `name` = 'Merchant Consortium';
UPDATE `playerbots_guild_names` SET `name` = '幻想曲' WHERE `name` = 'Fantasia';
UPDATE `playerbots_guild_names` SET `name` = '发条营' WHERE `name` = 'Clockwork Battallion';
UPDATE `playerbots_guild_names` SET `name` = '蔚蓝同盟' WHERE `name` = 'Cerulean Union';
UPDATE `playerbots_guild_names` SET `name` = '自由飞行' WHERE `name` = 'Free Flight';
UPDATE `playerbots_guild_names` SET `name` = '后卫' WHERE `name` = 'Rearguard';
UPDATE `playerbots_guild_names` SET `name` = '上流社会' WHERE `name` = 'High Society';
UPDATE `playerbots_guild_names` SET `name` = '诚信抢劫' WHERE `name` = 'Honest Robbery';
UPDATE `playerbots_guild_names` SET `name` = '银暴' WHERE `name` = 'Silverstorm';
UPDATE `playerbots_guild_names` SET `name` = '无畏舰' WHERE `name` = 'Dreadnaught';
UPDATE `playerbots_guild_names` SET `name` = '鱼人民兵' WHERE `name` = 'Murloc Militia';
UPDATE `playerbots_guild_names` SET `name` = '蓝宝石峰' WHERE `name` = 'Sapphire Peak';
UPDATE `playerbots_guild_names` SET `name` = '九霄' WHERE `name` = 'Cloud Nine';
UPDATE `playerbots_guild_names` SET `name` = '讨债人' WHERE `name` = 'Debt Collectors';
UPDATE `playerbots_guild_names` SET `name` = '酒中真言' WHERE `name` = 'In Vino Veritas';
UPDATE `playerbots_guild_names` SET `name` = '长老议会' WHERE `name` = 'Elder Council';
UPDATE `playerbots_guild_names` SET `name` = '艾克索迪亚' WHERE `name` = 'Exodia';
UPDATE `playerbots_guild_names` SET `name` = '方法' WHERE `name` = 'Method';
UPDATE `playerbots_guild_names` SET `name` = '冒险者联盟' WHERE `name` = 'Adventurer Union';
UPDATE `playerbots_guild_names` SET `name` = '勇猛突袭者' WHERE `name` = 'Breakneck Raiders';
UPDATE `playerbots_guild_names` SET `name` = '地城勇者' WHERE `name` = 'Dungeoneers';
UPDATE `playerbots_guild_names` SET `name` = '混乱联邦' WHERE `name` = 'Confused Confederation';
UPDATE `playerbots_arena_team_names` SET `name` = '信号之外' WHERE `name` = 'Out of Coverage';
UPDATE `playerbots_arena_team_names` SET `name` = '美女与野兽' WHERE `name` = 'Beauty and the Beast';
UPDATE `playerbots_arena_team_names` SET `name` = '死活不论' WHERE `name` = 'Dead or Alive';
UPDATE `playerbots_arena_team_names` SET `name` = '没脑子' WHERE `name` = 'No Brains';
UPDATE `playerbots_arena_team_names` SET `name` = '碎片' WHERE `name` = 'Pieces';
UPDATE `playerbots_arena_team_names` SET `name` = '爆发' WHERE `name` = 'Burst';
UPDATE `playerbots_arena_team_names` SET `name` = '精华' WHERE `name` = 'Essence';
UPDATE `playerbots_arena_team_names` SET `name` = '外域精锐' WHERE `name` = 'Outland Elite';
UPDATE `playerbots_arena_team_names` SET `name` = '蔚蓝天穹' WHERE `name` = 'Azure Sky';
UPDATE `playerbots_arena_team_names` SET `name` = '从零到英雄' WHERE `name` = 'Zero to Hero';
UPDATE `playerbots_arena_team_names` SET `name` = '连锁曲线' WHERE `name` = 'Link Curve';
UPDATE `playerbots_arena_team_names` SET `name` = '阿尔法计划' WHERE `name` = 'Project Alpha';
UPDATE `playerbots_arena_team_names` SET `name` = '保安' WHERE `name` = 'Security';
UPDATE `playerbots_arena_team_names` SET `name` = '技能载入中' WHERE `name` = 'Skill Loading';
UPDATE `playerbots_arena_team_names` SET `name` = '怒意耗尽' WHERE `name` = 'Out of Rage';
UPDATE `playerbots_arena_team_names` SET `name` = '变强' WHERE `name` = 'Improve';
UPDATE `playerbots_arena_team_names` SET `name` = '最差一代' WHERE `name` = 'Worst Generation';
UPDATE `playerbots_arena_team_names` SET `name` = '健身俱乐部' WHERE `name` = 'Fitness Club';
UPDATE `playerbots_arena_team_names` SET `name` = '倒霉蛋' WHERE `name` = 'Unlucky';
UPDATE `playerbots_arena_team_names` SET `name` = '老派' WHERE `name` = 'Old Style';
UPDATE `playerbots_arena_team_names` SET `name` = '攻略组' WHERE `name` = 'Walkthrough';
UPDATE `playerbots_arena_team_names` SET `name` = '真正的角斗士' WHERE `name` = 'True Gladiators';
UPDATE `playerbots_arena_team_names` SET `name` = '练习' WHERE `name` = 'Practice';
UPDATE `playerbots_arena_team_names` SET `name` = '联动' WHERE `name` = 'Synergy';
UPDATE `playerbots_arena_team_names` SET `name` = '回声' WHERE `name` = 'Echo';
UPDATE `playerbots_arena_team_names` SET `name` = '因果' WHERE `name` = 'Karma';
UPDATE `playerbots_arena_team_names` SET `name` = '出走' WHERE `name` = 'Exodus';
UPDATE `playerbots_arena_team_names` SET `name` = '永恒' WHERE `name` = 'Eternal';
UPDATE `playerbots_arena_team_names` SET `name` = '团本陷阱' WHERE `name` = 'Raid Trap';
UPDATE `playerbots_arena_team_names` SET `name` = '水坝突击队' WHERE `name` = 'Dambusters';
UPDATE `playerbots_arena_team_names` SET `name` = '伦理' WHERE `name` = 'Ethics';
UPDATE `playerbots_arena_team_names` SET `name` = '人类动物园' WHERE `name` = 'Human Zoo';
UPDATE `playerbots_arena_team_names` SET `name` = '陵墓' WHERE `name` = 'Mausoleum';
UPDATE `playerbots_arena_team_names` SET `name` = '举世为敌' WHERE `name` = 'Against the World';
UPDATE `playerbots_arena_team_names` SET `name` = '两难' WHERE `name` = 'Dilemma';
UPDATE `playerbots_arena_team_names` SET `name` = '效率' WHERE `name` = 'Efficiency';
UPDATE `playerbots_arena_team_names` SET `name` = '安宁' WHERE `name` = 'Halcyon';
UPDATE `playerbots_arena_team_names` SET `name` = '冲击' WHERE `name` = 'Impact';
UPDATE `playerbots_arena_team_names` SET `name` = '无影无踪' WHERE `name` = 'Without a Trace';
UPDATE `playerbots_arena_team_names` SET `name` = '对抗' WHERE `name` = 'Against';
UPDATE `playerbots_arena_team_names` SET `name` = '末日毛团' WHERE `name` = 'Fluffy Doods of Doom';
UPDATE `playerbots_arena_team_names` SET `name` = '无言' WHERE `name` = 'Speechless';
UPDATE `playerbots_arena_team_names` SET `name` = '弹性时间' WHERE `name` = 'Flextime';
UPDATE `playerbots_arena_team_names` SET `name` = '普罗希莫' WHERE `name` = 'Proximo';
UPDATE `playerbots_arena_team_names` SET `name` = '系统宕机' WHERE `name` = 'System Down';
UPDATE `playerbots_arena_team_names` SET `name` = '没烦恼' WHERE `name` = 'Hakuna Matata';
UPDATE `playerbots_arena_team_names` SET `name` = '刚出炉' WHERE `name` = 'Freshly Baked';
UPDATE `playerbots_arena_team_names` SET `name` = '弃置理智' WHERE `name` = 'Abandoned Reason';
UPDATE `playerbots_arena_team_names` SET `name` = '巧克力手指' WHERE `name` = 'Chocolate Fingers';
UPDATE `playerbots_arena_team_names` SET `name` = '塔兰破冰者' WHERE `name` = 'Taran Icebreaker';
UPDATE `playerbots_arena_team_names` SET `name` = '哈林纳列' WHERE `name` = 'Halinallet';
UPDATE `playerbots_arena_team_names` SET `name` = '椰子小队' WHERE `name` = 'Coconut Crew';
UPDATE `playerbots_arena_team_names` SET `name` = '摇滚巨星' WHERE `name` = 'Rockstars';
UPDATE `playerbots_arena_team_names` SET `name` = '弃置希望' WHERE `name` = 'Abandoned Hope';
UPDATE `playerbots_arena_team_names` SET `name` = '悠闲' WHERE `name` = 'Chill';
UPDATE `playerbots_arena_team_names` SET `name` = '超能力' WHERE `name` = 'Superpower';
UPDATE `playerbots_arena_team_names` SET `name` = '尚可忍受' WHERE `name` = 'Bearable';
UPDATE `playerbots_arena_team_names` SET `name` = '凯旋' WHERE `name` = 'Victorious';
UPDATE `playerbots_arena_team_names` SET `name` = '塞尔加与大概' WHERE `name` = 'Celguar and Mostlikely';
UPDATE `playerbots_arena_team_names` SET `name` = '卓越' WHERE `name` = 'Excellence';
UPDATE `playerbots_arena_team_names` SET `name` = '找到你的饼干' WHERE `name` = 'Found Your Cookies';
UPDATE `playerbots_arena_team_names` SET `name` = '出售中' WHERE `name` = 'For Sale';
UPDATE `playerbots_arena_team_names` SET `name` = '海盗' WHERE `name` = 'Pirates';
UPDATE `playerbots_arena_team_names` SET `name` = '藏好饼干' WHERE `name` = 'Hide Your Cookies';
UPDATE `playerbots_arena_team_names` SET `name` = '新东西' WHERE `name` = 'Something New';
UPDATE `playerbots_arena_team_names` SET `name` = '无知是福' WHERE `name` = 'Ignorance is Bliss';
UPDATE `playerbots_arena_team_names` SET `name` = '咒术书开卷' WHERE `name` = 'Spellbook Open';
UPDATE `playerbots_arena_team_names` SET `name` = '惩戒大机器' WHERE `name` = 'Big Smiting Machine';
UPDATE `playerbots_arena_team_names` SET `name` = '邻近' WHERE `name` = 'Proximity';
UPDATE `playerbots_arena_team_names` SET `name` = '圣物' WHERE `name` = 'Artefact';
UPDATE `playerbots_arena_team_names` SET `name` = '毁灭' WHERE `name` = 'Devastation';
UPDATE `playerbots_arena_team_names` SET `name` = '霸权者' WHERE `name` = 'Overlords';
UPDATE `playerbots_arena_team_names` SET `name` = '切面' WHERE `name` = 'Facets';
UPDATE `playerbots_arena_team_names` SET `name` = '高水准' WHERE `name` = 'High Caliber';
UPDATE `playerbots_arena_team_names` SET `name` = '蛮锤' WHERE `name` = 'Wildhammer';
UPDATE `playerbots_arena_team_names` SET `name` = '天罚' WHERE `name` = 'Jumalauta';
UPDATE `playerbots_arena_team_names` SET `name` = '过火' WHERE `name` = 'Over the Top';
UPDATE `playerbots_arena_team_names` SET `name` = '我们爱饼干' WHERE `name` = 'We Like Cookies';
UPDATE `playerbots_arena_team_names` SET `name` = '治愈苦难' WHERE `name` = 'Healing Misery';
UPDATE `playerbots_arena_team_names` SET `name` = '只看装备' WHERE `name` = 'Just Gear';
UPDATE `playerbots_arena_team_names` SET `name` = '玄秘' WHERE `name` = 'Mystical';
UPDATE `playerbots_arena_team_names` SET `name` = '死亡笔记' WHERE `name` = 'Death Note';
UPDATE `playerbots_arena_team_names` SET `name` = '坏笑' WHERE `name` = 'Wicked Grin';
UPDATE `playerbots_arena_team_names` SET `name` = '闪击排' WHERE `name` = 'Blitzkrieg Platoon';
UPDATE `playerbots_arena_team_names` SET `name` = '控制公司' WHERE `name` = 'CC Inc';
UPDATE `playerbots_arena_team_names` SET `name` = '雷泽金属' WHERE `name` = 'Razerium';
UPDATE `playerbots_arena_team_names` SET `name` = '暴躁农夫' WHERE `name` = 'Crusty Farmers';
UPDATE `playerbots_arena_team_names` SET `name` = '无评级' WHERE `name` = 'Unrated';
UPDATE `playerbots_arena_team_names` SET `name` = '剃刀' WHERE `name` = 'Razor';
UPDATE `playerbots_arena_team_names` SET `name` = '暴行' WHERE `name` = 'Brutality';
UPDATE `playerbots_arena_team_names` SET `name` = '平衡连招' WHERE `name` = 'Balanced Combo';
UPDATE `playerbots_arena_team_names` SET `name` = '雪白狮鹫' WHERE `name` = 'Snowy Gryphon';
UPDATE `playerbots_arena_team_names` SET `name` = 'A小队' WHERE `name` = 'A Team';
UPDATE `playerbots_arena_team_names` SET `name` = 'B小队' WHERE `name` = 'B Team';
UPDATE `playerbots_arena_team_names` SET `name` = 'B计划' WHERE `name` = 'Plan B';
UPDATE `playerbots_arena_team_names` SET `name` = '将死' WHERE `name` = 'Check and Mate';
UPDATE `playerbots_arena_team_names` SET `name` = '双重麻烦' WHERE `name` = 'Double Trouble';
UPDATE `playerbots_arena_team_names` SET `name` = '图灵小队' WHERE `name` = 'Team Turing';
UPDATE `playerbots_arena_team_names` SET `name` = '两面三刀' WHERE `name` = 'Duplicity';
UPDATE `playerbots_arena_team_names` SET `name` = '后悔' WHERE `name` = 'Regret';
UPDATE `playerbots_arena_team_names` SET `name` = '稳手' WHERE `name` = 'Steady Hand';
UPDATE `playerbots_arena_team_names` SET `name` = '赫利昂' WHERE `name` = 'Helion';
UPDATE `playerbots_arena_team_names` SET `name` = '特趣' WHERE `name` = 'Twix';
UPDATE `playerbots_arena_team_names` SET `name` = '优势' WHERE `name` = 'Advantage';
UPDATE `playerbots_arena_team_names` SET `name` = '极地复仇者' WHERE `name` = 'Arctic Avengers';
UPDATE `playerbots_arena_team_names` SET `name` = '进化' WHERE `name` = 'Evolution';
UPDATE `playerbots_arena_team_names` SET `name` = '疯狂' WHERE `name` = 'Insanity';
UPDATE `playerbots_arena_team_names` SET `name` = '正直' WHERE `name` = 'Integrity';
UPDATE `playerbots_arena_team_names` SET `name` = '撤销' WHERE `name` = 'Revoke';
UPDATE `playerbots_arena_team_names` SET `name` = '记得喝水' WHERE `name` = 'Stay Hydrated';
UPDATE `playerbots_arena_team_names` SET `name` = '至善' WHERE `name` = 'Sum Optime';
UPDATE `playerbots_arena_team_names` SET `name` = '王冠' WHERE `name` = 'Crown';
UPDATE `playerbots_arena_team_names` SET `name` = '反乌托邦' WHERE `name` = 'Dystopia';
UPDATE `playerbots_arena_team_names` SET `name` = '现行犯' WHERE `name` = 'In Flagranti';
UPDATE `playerbots_arena_team_names` SET `name` = '迷雾' WHERE `name` = 'Myst';
UPDATE `playerbots_arena_team_names` SET `name` = '松弛' WHERE `name` = 'Slack';
UPDATE `playerbots_arena_team_names` SET `name` = '闹鬼' WHERE `name` = 'Haunted';
UPDATE `playerbots_arena_team_names` SET `name` = '独角兽' WHERE `name` = 'Unicorns';
UPDATE `playerbots_arena_team_names` SET `name` = '搬运工' WHERE `name` = 'Movers';
UPDATE `playerbots_arena_team_names` SET `name` = '魔多' WHERE `name` = 'Mordor';
UPDATE `playerbots_arena_team_names` SET `name` = '每日一课' WHERE `name` = 'One Lesson per Day';
UPDATE `playerbots_arena_team_names` SET `name` = '第二' WHERE `name` = 'Secunda';
UPDATE `playerbots_arena_team_names` SET `name` = '艾泽拉斯运动员' WHERE `name` = 'Azeroth Athletes';
UPDATE `playerbots_arena_team_names` SET `name` = '临时起意' WHERE `name` = 'Ad Hoc';
UPDATE `playerbots_arena_team_names` SET `name` = '首席' WHERE `name` = 'Primus';
UPDATE `playerbots_arena_team_names` SET `name` = '赤红巨龙' WHERE `name` = 'Crimson Dragon';
UPDATE `playerbots_arena_team_names` SET `name` = '辛迪加' WHERE `name` = 'Syndicate';
UPDATE `playerbots_arena_team_names` SET `name` = '模糊' WHERE `name` = 'Blur';
UPDATE `playerbots_arena_team_names` SET `name` = '诚实' WHERE `name` = 'Honesty';
UPDATE `playerbots_arena_team_names` SET `name` = '无限' WHERE `name` = 'Infinity';
UPDATE `playerbots_arena_team_names` SET `name` = '合乎伦理' WHERE `name` = 'Ethical';
UPDATE `playerbots_arena_team_names` SET `name` = '血契' WHERE `name` = 'Bloodbound';
UPDATE `playerbots_arena_team_names` SET `name` = '赞达拉雪车队' WHERE `name` = 'Zandalari Bobsled Team';
UPDATE `playerbots_arena_team_names` SET `name` = '螺旋下坠' WHERE `name` = 'Spiral Out';
UPDATE `playerbots_arena_team_names` SET `name` = '融化' WHERE `name` = 'Melt';
UPDATE `playerbots_arena_team_names` SET `name` = '最后尝试' WHERE `name` = 'Last Attempt';
UPDATE `playerbots_arena_team_names` SET `name` = '恐惧公司' WHERE `name` = 'Fear Inc';
UPDATE `playerbots_arena_team_names` SET `name` = '三只强鼠' WHERE `name` = 'Three Mighty Mice';
UPDATE `playerbots_arena_team_names` SET `name` = '穆洛克斯' WHERE `name` = 'Murlox';
UPDATE `playerbots_arena_team_names` SET `name` = '被抛弃' WHERE `name` = 'Abandoned';
UPDATE `playerbots_arena_team_names` SET `name` = '反复冲洗' WHERE `name` = 'Rinse And Repeat';
UPDATE `playerbots_arena_team_names` SET `name` = '寒侧' WHERE `name` = 'Chillside';
UPDATE `playerbots_arena_team_names` SET `name` = '战略棋' WHERE `name` = 'Stratego';
UPDATE `playerbots_arena_team_names` SET `name` = '石拳怪才' WHERE `name` = 'Boulderfist Geeks';
UPDATE `playerbots_arena_team_names` SET `name` = '生锈铁警' WHERE `name` = 'Rusty Robocop';
UPDATE `playerbots_arena_team_names` SET `name` = '血清素' WHERE `name` = 'Serotonine';
UPDATE `playerbots_arena_team_names` SET `name` = '失衡' WHERE `name` = 'Imbalanced';
UPDATE `playerbots_arena_team_names` SET `name` = '正义之怒' WHERE `name` = 'Righteous Rage';
UPDATE `playerbots_arena_team_names` SET `name` = '感染无限' WHERE `name` = 'Infected Infinity';
UPDATE `playerbots_arena_team_names` SET `name` = '进入杀戮' WHERE `name` = 'Set to Kill';
UPDATE `playerbots_arena_team_names` SET `name` = '破坏者' WHERE `name` = 'Vandals';
UPDATE `playerbots_arena_team_names` SET `name` = '光之拥抱' WHERE `name` = 'Light Embrace';
UPDATE `playerbots_arena_team_names` SET `name` = '完美风暴' WHERE `name` = 'Perfect Storm';
UPDATE `playerbots_arena_team_names` SET `name` = '草莓' WHERE `name` = 'Strawberry';
UPDATE `playerbots_arena_team_names` SET `name` = '破坦者' WHERE `name` = 'Tankbusters';
UPDATE `playerbots_arena_team_names` SET `name` = '锁死' WHERE `name` = 'Lockout';
UPDATE `playerbots_arena_team_names` SET `name` = '菜鸟' WHERE `name` = 'Scrubs';
UPDATE `playerbots_arena_team_names` SET `name` = '被驯服' WHERE `name` = 'Tamed';
UPDATE `playerbots_arena_team_names` SET `name` = '击倒' WHERE `name` = 'Knockout';
UPDATE `playerbots_arena_team_names` SET `name` = '巨魔出没' WHERE `name` = 'Trollout';
UPDATE `playerbots_arena_team_names` SET `name` = '玩具兵' WHERE `name` = 'Toy Soldiers';
UPDATE `playerbots_arena_team_names` SET `name` = '你的梦魇' WHERE `name` = 'Your Nightmare';
UPDATE `playerbots_arena_team_names` SET `name` = '经验不足' WHERE `name` = 'Lack of Experience';
UPDATE `playerbots_arena_team_names` SET `name` = '扫腿' WHERE `name` = 'Sweep the Leg';
UPDATE `playerbots_arena_team_names` SET `name` = '鸟眼船长' WHERE `name` = 'Captain Birdseye';
UPDATE `playerbots_arena_team_names` SET `name` = '废弃天赋' WHERE `name` = 'Wasted Talent';
UPDATE `playerbots_arena_team_names` SET `name` = '铁锤时间' WHERE `name` = 'Hammer Time';
UPDATE `playerbots_arena_team_names` SET `name` = '投币' WHERE `name` = 'Insert Coin';
UPDATE `playerbots_arena_team_names` SET `name` = '母狐' WHERE `name` = 'Vixens';
UPDATE `playerbots_arena_team_names` SET `name` = '键盘黑带' WHERE `name` = 'Keyboard Blackbelts';
UPDATE `playerbots_arena_team_names` SET `name` = '酷刑' WHERE `name` = 'Excrucio';
UPDATE `playerbots_arena_team_names` SET `name` = '鲁莽' WHERE `name` = 'Recklessness';
UPDATE `playerbots_arena_team_names` SET `name` = '羡慕' WHERE `name` = 'Envious';
UPDATE `playerbots_arena_team_names` SET `name` = '三个火枪手' WHERE `name` = 'Three Musketeers';
UPDATE `playerbots_arena_team_names` SET `name` = '三位一体' WHERE `name` = 'Trinity';
UPDATE `playerbots_arena_team_names` SET `name` = '三胞胎' WHERE `name` = 'Triplet';
UPDATE `playerbots_arena_team_names` SET `name` = '小队战术' WHERE `name` = 'Team Tactics';
UPDATE `playerbots_arena_team_names` SET `name` = '变形金刚' WHERE `name` = 'Transformers';
UPDATE `playerbots_arena_team_names` SET `name` = '中等' WHERE `name` = 'Medium';
UPDATE `playerbots_arena_team_names` SET `name` = '耻辱击杀' WHERE `name` = 'Dishonorable Kill';
UPDATE `playerbots_arena_team_names` SET `name` = '金属头' WHERE `name` = 'Metal Heads';
UPDATE `playerbots_arena_team_names` SET `name` = '电线当脑' WHERE `name` = 'Wires for Brains';
UPDATE `playerbots_arena_team_names` SET `name` = '反情报' WHERE `name` = 'Counterintelligence';
UPDATE `playerbots_arena_team_names` SET `name` = '搏击俱乐部' WHERE `name` = 'Fight Club';
UPDATE `playerbots_arena_team_names` SET `name` = '议程' WHERE `name` = 'Agenda';
UPDATE `playerbots_arena_team_names` SET `name` = '剑齿' WHERE `name` = 'Sabertooth';
UPDATE `playerbots_arena_team_names` SET `name` = '雄鹰' WHERE `name` = 'Eagles';
UPDATE `playerbots_arena_team_names` SET `name` = '雷霆震击' WHERE `name` = 'Thunderstruck';
UPDATE `playerbots_arena_team_names` SET `name` = '断电' WHERE `name` = 'Blackout';
UPDATE `playerbots_arena_team_names` SET `name` = '塔纳利斯游侠' WHERE `name` = 'Tanaris Rangers';
UPDATE `playerbots_arena_team_names` SET `name` = '雪球' WHERE `name` = 'Snowball';
UPDATE `playerbots_arena_team_names` SET `name` = '先锋' WHERE `name` = 'Vanguard';
UPDATE `playerbots_arena_team_names` SET `name` = '伐木工' WHERE `name` = 'Lumberjacks';
UPDATE `playerbots_arena_team_names` SET `name` = '碾压' WHERE `name` = 'Steamroll';
UPDATE `playerbots_arena_team_names` SET `name` = '借口' WHERE `name` = 'Excuse';
UPDATE `playerbots_arena_team_names` SET `name` = '用心' WHERE `name` = 'Mindful';
UPDATE `playerbots_arena_team_names` SET `name` = '光明面' WHERE `name` = 'Brightside';
UPDATE `playerbots_arena_team_names` SET `name` = '主宰' WHERE `name` = 'Juggernaut';
UPDATE `playerbots_arena_team_names` SET `name` = '索拉里斯' WHERE `name` = 'Solaris';
UPDATE `playerbots_arena_team_names` SET `name` = '恶名昭彰' WHERE `name` = 'Infamous';
UPDATE `playerbots_arena_team_names` SET `name` = '团队战' WHERE `name` = 'Team Fight';
UPDATE `playerbots_arena_team_names` SET `name` = '初生' WHERE `name` = 'Nascent';
UPDATE `playerbots_arena_team_names` SET `name` = '无情' WHERE `name` = 'Merciless';
UPDATE `playerbots_arena_team_names` SET `name` = '裁决' WHERE `name` = 'Verdict';
UPDATE `playerbots_arena_team_names` SET `name` = '五重奏' WHERE `name` = 'Quintett';
UPDATE `playerbots_arena_team_names` SET `name` = '五角大楼' WHERE `name` = 'Pentagon';
UPDATE `playerbots_arena_team_names` SET `name` = '受限' WHERE `name` = 'Restricted';
UPDATE `playerbots_arena_team_names` SET `name` = '卑劣' WHERE `name` = 'Vile';
UPDATE `playerbots_arena_team_names` SET `name` = '宿敌' WHERE `name` = 'Nemesis';
UPDATE `playerbots_arena_team_names` SET `name` = '绿洲' WHERE `name` = 'Oasis';
UPDATE `playerbots_arena_team_names` SET `name` = '精粹' WHERE `name` = 'Quintessential';
UPDATE `playerbots_arena_team_names` SET `name` = '集体疗法' WHERE `name` = 'Group Therapy';
UPDATE `playerbots_arena_team_names` SET `name` = '光之誓' WHERE `name` = 'Light Oath';
UPDATE `playerbots_arena_team_names` SET `name` = '神话' WHERE `name` = 'Mythic';
UPDATE `playerbots_arena_team_names` SET `name` = '大痛苦' WHERE `name` = 'Major Pain';
UPDATE `playerbots_arena_team_names` SET `name` = '毫无技术' WHERE `name` = 'No Skill';
UPDATE `playerbots_arena_team_names` SET `name` = '五声音阶' WHERE `name` = 'Pentatonic';
UPDATE `playerbots_arena_team_names` SET `name` = '已和谐' WHERE `name` = 'Censored';
UPDATE `playerbots_arena_team_names` SET `name` = '铁誓团' WHERE `name` = 'Ironsworn Regiment';
UPDATE `playerbots_arena_team_names` SET `name` = '鲁莽之勇' WHERE `name` = 'Temerity';
UPDATE `playerbots_arena_team_names` SET `name` = '万神殿' WHERE `name` = 'Pantheon';
UPDATE `playerbots_arena_team_names` SET `name` = '远见' WHERE `name` = 'Vision';
UPDATE `playerbots_arena_team_names` SET `name` = '坏人' WHERE `name` = 'Baddies';
UPDATE `playerbots_arena_team_names` SET `name` = '复杂度上限' WHERE `name` = 'Complexity Limit';
UPDATE `playerbots_arena_team_names` SET `name` = '芬里斯' WHERE `name` = 'Fenris';
UPDATE `playerbots_arena_team_names` SET `name` = '第七' WHERE `name` = 'Septima';
UPDATE `playerbots_arena_team_names` SET `name` = '法师与猴子' WHERE `name` = 'Wizards and Monkeys';
UPDATE `playerbots_arena_team_names` SET `name` = '莽撞野心' WHERE `name` = 'Reckless Ambition';
UPDATE `playerbots_arena_team_names` SET `name` = '团结' WHERE `name` = 'Solidarity';
UPDATE `playerbots_arena_team_names` SET `name` = '尖刺乱舞' WHERE `name` = 'Spike Flail';
UPDATE `playerbots_arena_team_names` SET `name` = '烦扰' WHERE `name` = 'Vexation';
UPDATE `playerbots_arena_team_names` SET `name` = '饿狼' WHERE `name` = 'Hungry Wolves';
UPDATE `playerbots_arena_team_names` SET `name` = '六队拆火' WHERE `name` = 'Peel Team Six';
UPDATE `playerbots_arena_team_names` SET `name` = '北极星' WHERE `name` = 'Polaris';
UPDATE `playerbots_arena_team_names` SET `name` = '脚本化' WHERE `name` = 'Scripted';
UPDATE `playerbots_arena_team_names` SET `name` = '十爪客' WHERE `name` = 'Decapodian';
UPDATE `playerbots_arena_team_names` SET `name` = '凶猛' WHERE `name` = 'Fierce';
UPDATE `playerbots_arena_team_names` SET `name` = '幸会' WHERE `name` = 'Glad to See You';
UPDATE `playerbots_arena_team_names` SET `name` = '印象' WHERE `name` = 'Impression';
UPDATE `playerbots_arena_team_names` SET `name` = '网瘾之怒' WHERE `name` = 'Nerd Rage';
UPDATE `playerbots_arena_team_names` SET `name` = '战争艺术' WHERE `name` = 'Art of War';
UPDATE `playerbots_arena_team_names` SET `name` = '智慧' WHERE `name` = 'Wisdom';
UPDATE `playerbots_arena_team_names` SET `name` = '炫耀' WHERE `name` = 'Flex';
UPDATE `playerbots_arena_team_names` SET `name` = '乡野熊猫' WHERE `name` = 'Boondock Pandas';
UPDATE `playerbots_arena_team_names` SET `name` = '完美' WHERE `name` = 'Perfect';
UPDATE `playerbots_arena_team_names` SET `name` = '龙霸' WHERE `name` = 'Dracorex';
UPDATE `playerbots_arena_team_names` SET `name` = '湮灭' WHERE `name` = 'Annihilation';
UPDATE `playerbots_arena_team_names` SET `name` = '奥术秘藏' WHERE `name` = 'Arcanum';
UPDATE `playerbots_arena_team_names` SET `name` = '法塔利斯' WHERE `name` = 'Fatalis';
UPDATE `playerbots_arena_team_names` SET `name` = '首杀' WHERE `name` = 'First Kill';
UPDATE `playerbots_arena_team_names` SET `name` = '熊猫' WHERE `name` = 'Panda';
UPDATE `playerbots_arena_team_names` SET `name` = '根除本能' WHERE `name` = 'Eradication Instincts';
UPDATE `playerbots_arena_team_names` SET `name` = '显赫' WHERE `name` = 'Eminence';
UPDATE `playerbots_arena_team_names` SET `name` = '先见' WHERE `name` = 'Foresighted';
UPDATE `playerbots_arena_team_names` SET `name` = '鼠味十足' WHERE `name` = 'Maustilicious';
UPDATE `playerbots_arena_team_names` SET `name` = '萨朗' WHERE `name` = 'Sarang';
UPDATE `playerbots_arena_team_names` SET `name` = '开发组' WHERE `name` = 'Dev Team';
UPDATE `playerbots_arena_team_names` SET `name` = '阿比扎' WHERE `name` = 'Abyza';
UPDATE `playerbots_arena_team_names` SET `name` = '巨魔猫' WHERE `name` = 'Troll Cat';
UPDATE `playerbots_arena_team_names` SET `name` = '希尔格林' WHERE `name` = 'Hilgrim';
UPDATE `playerbots_arena_team_names` SET `name` = '熊猫突袭' WHERE `name` = 'Panda Assault';
UPDATE `playerbots_arena_team_names` SET `name` = '迎接胜利' WHERE `name` = 'Enter Victory';
UPDATE `playerbots_arena_team_names` SET `name` = '桑吉斯眼镜蛇' WHERE `name` = 'Sangis Cobras';
UPDATE `playerbots_arena_team_names` SET `name` = '血之兄弟' WHERE `name` = 'Blood Brothers';
UPDATE `playerbots_arena_team_names` SET `name` = '灵魂' WHERE `name` = 'Anima';
UPDATE `playerbots_arena_team_names` SET `name` = '剧毒' WHERE `name` = 'Poison';
UPDATE `playerbots_arena_team_names` SET `name` = '温柔诱惑' WHERE `name` = 'Gentle Seduction';
UPDATE `playerbots_arena_team_names` SET `name` = '新型' WHERE `name` = 'New Type';
UPDATE `playerbots_arena_team_names` SET `name` = '轻率' WHERE `name` = 'Imprudent';
UPDATE `playerbots_arena_team_names` SET `name` = '冰冠' WHERE `name` = 'Icecrown';
UPDATE `playerbots_arena_team_names` SET `name` = '随机队伍' WHERE `name` = 'Randoms';
UPDATE `playerbots_arena_team_names` SET `name` = '致命' WHERE `name` = 'Deadly';
UPDATE `playerbots_arena_team_names` SET `name` = '暗影易伤' WHERE `name` = 'Shadow Vulnerability';
UPDATE `playerbots_arena_team_names` SET `name` = '秘术' WHERE `name` = 'Occult';
UPDATE `playerbots_arena_team_names` SET `name` = '被压制' WHERE `name` = 'Outplayed';
UPDATE `playerbots_arena_team_names` SET `name` = '暗影之刃' WHERE `name` = 'Shadow Edge';
UPDATE `playerbots_arena_team_names` SET `name` = '神奇五人' WHERE `name` = 'Fantastic Five';
UPDATE `playerbots_arena_team_names` SET `name` = '粉碎' WHERE `name` = 'Shatter';
UPDATE `playerbots_arena_team_names` SET `name` = '强权' WHERE `name` = 'Powerhouse';
UPDATE `playerbots_arena_team_names` SET `name` = '变变变' WHERE `name` = 'Higitus Figitus';
UPDATE `playerbots_arena_team_names` SET `name` = '蟹眼学徒' WHERE `name` = 'Crab Pupils';
UPDATE `playerbots_arena_team_names` SET `name` = '千禧' WHERE `name` = 'Millenium';
UPDATE `playerbots_arena_team_names` SET `name` = '全能' WHERE `name` = 'Overall';
UPDATE `playerbots_arena_team_names` SET `name` = '喜马拉雅' WHERE `name` = 'Himalaya';
UPDATE `playerbots_arena_team_names` SET `name` = '黑帮新丁' WHERE `name` = 'Gangrenaab';
UPDATE `playerbots_arena_team_names` SET `name` = '千禧风格' WHERE `name` = 'Millenium Style';
UPDATE `playerbots_arena_team_names` SET `name` = '末日将至' WHERE `name` = 'Impending Doom';
UPDATE `playerbots_arena_team_names` SET `name` = '台风' WHERE `name` = 'Typhoon';
UPDATE `playerbots_arena_team_names` SET `name` = '新的开始' WHERE `name` = 'A New Begining';
UPDATE `playerbots_arena_team_names` SET `name` = '结束' WHERE `name` = 'Over';
UPDATE `playerbots_arena_team_names` SET `name` = '自然之舞' WHERE `name` = 'Naturiste Dance';
UPDATE `playerbots_arena_team_names` SET `name` = '死族' WHERE `name` = 'Dead Breed';
UPDATE `playerbots_arena_team_names` SET `name` = '烧蓝' WHERE `name` = 'Burn Mana';
UPDATE `playerbots_arena_team_names` SET `name` = '黑死' WHERE `name` = 'Pestis Atra';
UPDATE `playerbots_arena_team_names` SET `name` = '萨格拉斯' WHERE `name` = 'Sargeras';
UPDATE `playerbots_arena_team_names` SET `name` = '一分两半' WHERE `name` = 'Right in Two';
UPDATE `playerbots_arena_team_names` SET `name` = '人生苦短' WHERE `name` = 'Vita Brevis';
UPDATE `playerbots_arena_team_names` SET `name` = '严重错误' WHERE `name` = 'Critical Error';
UPDATE `playerbots_arena_team_names` SET `name` = '史诗' WHERE `name` = 'Epica';
UPDATE `playerbots_arena_team_names` SET `name` = '杀戮狂' WHERE `name` = 'Killalot';
