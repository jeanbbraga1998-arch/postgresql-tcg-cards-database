INSERT INTO tbl_collections (collectionSetName, releaseDate, totalCardsInCollection) VALUES
('Base Set', '1999-01-09', 102),
('Jungle', '1999-06-16', 64),
('Scarlet & Violet', '2023-03-31', 198);

INSERT INTO tbl_types (typeName) VALUES
('Grass'),
('Fire'),
('Water'),
('Lightning'),
('Psychic'),
('Fighting'),
('Darkness'),
('Metal'),
('Dragon'),
('Colorless'),
('Fairy');

INSERT INTO tbl_stages (stageName) VALUES
('Basic'),
('Stage 1'),
('Stage 2'),
('V'),
('VMAX'),
('VSTAR'),
('ex');

INSERT INTO tbl_cards (
    hp, 
    name, 
    type_id, 
    stage_id, 
    info, 
    attack, 
    damage, 
    weakness, 
    resistance, 
    retreat, 
    cardNumberInCollection, 
    collection_id
) VALUES
(
    120, 
    'Charizard', 
    2, 
    3, 
    'Spits fire that is hot enough to melt boulders. Known to unintentionally cause forest fires.', 
    'Fire Spin', 
    '100', 
    'Water', 
    'Fighting -30', 
    3, 
    '004/102', 
    1
),
(
    40, 
    'Pikachu', 
    4, 
    1, 
    'When several of these Pokémon gather, their electricity could build and cause lightning storms.', 
    'Thunder Jolt', 
    '30', 
    'Fighting', 
    NULL, 
    1, 
    '058/102', 
    1
),
(
    100, 
    'Blastoise', 
    3, 
    3, 
    'A brutal Pokémon with pressurized water jets on its shell. They are used for high-speed tackles.', 
    'Hydro Pump', 
    '40+', 
    'Lightning', 
    NULL, 
    3, 
    '002/102', 
    1
),
(
    90, 
    'Scyther', 
    1, 
    1, 
    'With ninja-like agility and speed, it can create the illusion that there is more than one of itself.', 
    'Slash', 
    '30', 
    'Fire', 
    'Fighting -30', 
    0, 
    '010/064', 
    2
),
(
    320, 
    'Gardevoir ex', 
    5, 
    7, 
    'To protect its Trainer, it will expend all its psychic power to create a small black hole.', 
    'Miracle Force', 
    '190', 
    'Darkness', 
    'Fighting -30', 
    2, 
    '086/198', 
    3
);
