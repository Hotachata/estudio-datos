CREATE TABLE animals_in_collection(
    total_animals NUMERIC,
    total_sections NUMERIC,

);

CREATE TABLE animal(
    id BIGSERIAL,
    name VARCHAR(255),
    weight NUMERIC,
    species VARCHAR(255),
    zoo_section VARCHAR(255),
    asignated_keeper VARCHAR(255)
);