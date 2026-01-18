-- Usuário admin (senha: admin123)
INSERT INTO users (username, password, email) VALUES 
('admin', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'admin@musicapi.com');

-- Artistas do projeto
INSERT INTO artists (name, artist_type, country) VALUES
('Serj Tankian', 'SINGER', 'USA'),
('Mike Shinoda', 'SINGER', 'USA'),
('Michel Teló', 'SINGER', 'Brazil'),
('Guns N'' Roses', 'BAND', 'USA');

-- Todos os álbuns (13 no total)
INSERT INTO albums (title, release_year, genre) VALUES
('Harakiri', 2012, 'Rock'),
('Black Blooms', 2019, 'Rock'),
('The Rough Dog', 2011, 'Rock'),
('The Rising Tied', 2005, 'Hip Hop'),
('Post Traumatic', 2018, 'Alternative'),
('Post Traumatic EP', 2018, 'Alternative'),
('Where''d You Go', 2006, 'Hip Hop'),
('Bem Sertanejo', 2014, 'Sertanejo'),
('Bem Sertanejo - O Show (Ao Vivo)', 2015, 'Sertanejo'),
('Bem Sertanejo - (1ª Temporada) - EP', 2014, 'Sertanejo'),
('Use Your Illusion I', 1991, 'Rock'),
('Use Your Illusion II', 1991, 'Rock'),
('Greatest Hits', 2004, 'Rock');

-- Relacionamentos N:N (Serj=1, Mike=2, Michel=3, Guns=4)
INSERT INTO artist_album (artist_id, album_id) VALUES 
(1,1),(1,2),(1,3), (2,4),(2,5),(2,6),(2,7), (3,8),(3,9),(3,10), (4,11),(4,12),(4,13);