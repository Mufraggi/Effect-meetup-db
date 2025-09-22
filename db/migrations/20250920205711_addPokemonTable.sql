-- migrate:up
CREATE TABLE pokemons (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    pokedex_id INTEGER NOT NULL UNIQUE,
    generation INTEGER NOT NULL CHECK (generation BETWEEN 1 AND 9),
    category VARCHAR(50) NOT NULL,
    
    -- Noms dans différentes langues (structure JSON ou colonnes séparées)
    name_fr VARCHAR(30) NOT NULL,
    name_en VARCHAR(30) NOT NULL,
    name_jp VARCHAR(30) NOT NULL,
    
    -- Sprites (structure JSON ou colonnes séparées)
    sprite_regular TEXT NOT NULL, -- URL vers l'image normale
    sprite_shiny TEXT NOT NULL,   -- URL vers l'image shiny
    
    -- Stats (structure JSON ou colonnes séparées)
    stat_hp INTEGER NOT NULL CHECK (stat_hp BETWEEN 1 AND 255),
    stat_atk INTEGER NOT NULL CHECK (stat_atk BETWEEN 1 AND 255),
    stat_def INTEGER NOT NULL CHECK (stat_def BETWEEN 1 AND 255),
    stat_spe_atk INTEGER NOT NULL CHECK (stat_spe_atk BETWEEN 1 AND 255),
    stat_spe_def INTEGER NOT NULL CHECK (stat_spe_def BETWEEN 1 AND 255),
    stat_vit INTEGER NOT NULL CHECK (stat_vit BETWEEN 1 AND 255),
    
    -- Caractéristiques physiques
    height VARCHAR(20) NOT NULL, -- Format "X,X m"
    weight VARCHAR(20) NOT NULL, -- Format "X,X kg"
    
    -- Taux de capture
    catch_rate INTEGER NOT NULL CHECK (catch_rate BETWEEN 3 AND 255),
    
    -- Timestamps
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Table des types Pokemon (référentiel)
CREATE TABLE pokemon_types (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(20) NOT NULL UNIQUE,
    image_url TEXT NOT NULL
);

-- Table de liaison Pokemon <-> Types (relation many-to-many)
CREATE TABLE pokemon_type_relations (
    pokemon_id UUID NOT NULL REFERENCES pokemons(id) ON DELETE CASCADE,
    type_id UUID NOT NULL REFERENCES pokemon_types(id) ON DELETE CASCADE,
    UNIQUE(pokemon_id, type_id)
);

-- Index pour optimiser les performances
CREATE INDEX idx_pokemons_pokedex_id ON pokemons(pokedex_id);
CREATE INDEX idx_pokemons_generation ON pokemons(generation);
CREATE INDEX idx_pokemons_category ON pokemons(category);
CREATE INDEX idx_pokemons_name_fr ON pokemons(name_fr);
CREATE INDEX idx_pokemons_name_en ON pokemons(name_en);
CREATE INDEX idx_pokemon_type_relations_pokemon_id ON pokemon_type_relations(pokemon_id);
CREATE INDEX idx_pokemon_type_relations_type_id ON pokemon_type_relations(type_id);


-- migrate:down

