-- Fuentes oficiales: calendario, resultados de carrera y clasificación de pilotos INDYCAR 2026.
-- https://www.indycar.com/schedule?year=2026
-- https://www.indycar.com/Results
-- https://www.indycar.com/standings/2026
BEGIN;
SET LOCAL search_path = public, pg_temp;

CREATE TEMP TABLE indy_tracks (slug text PRIMARY KEY, nombre text, ciudad text, pais text) ON COMMIT DROP;
CREATE TEMP TABLE indy_drivers (source_id integer PRIMARY KEY, nombre text, apellido text, pais text, posicion integer UNIQUE, puntos numeric) ON COMMIT DROP;
CREATE TEMP TABLE indy_races (event_id integer PRIMARY KEY, session_id integer UNIQUE, nombre text, fecha date, track text REFERENCES indy_tracks, ronda integer UNIQUE, vueltas smallint, tipo_trazado text) ON COMMIT DROP;
CREATE TEMP TABLE indy_results (
 event_id integer REFERENCES indy_races, driver_id integer REFERENCES indy_drivers,
 equipo text NOT NULL, numero text NOT NULL, posicion smallint NOT NULL,
 salida smallint, vueltas smallint, vueltas_lideradas smallint, puntos numeric NOT NULL, estado text, mejor_vuelta text,
 PRIMARY KEY(event_id,driver_id), UNIQUE(event_id,posicion)
) ON COMMIT DROP;

INSERT INTO indy_tracks VALUES
('st-petersburg', 'Streets of St. Petersburg', 'St. Petersburg, Florida', 'United States of America'),
('phoenix', 'Phoenix Raceway', 'Avondale, Arizona', 'United States of America'),
('arlington', 'Streets of Arlington', 'Arlington, Texas', 'United States of America'),
('barber', 'Barber Motorsports Park', 'Birmingham, Alabama', 'United States of America'),
('long-beach', 'Streets of Long Beach', 'Long Beach, California', 'United States of America'),
('indianapolis', 'IMS Road Course', 'Indianapolis, Indiana', 'United States of America'),
('indianapolis-500', 'Indianapolis Motor Speedway', 'Indianapolis, Indiana', 'United States of America'),
('detroit', 'Streets of Detroit', 'Detroit, Michigan', 'United States of America'),
('wwtr', 'World Wide Technology Raceway', 'Madison, Illinois', 'United States of America'),
('road-america', 'Road America', 'Elkhart Lake, Wisconsin', 'United States of America'),
('mid-ohio', 'Mid-Ohio Sports Car Course', 'Lexington, Ohio', 'United States of America'),
('nashville', 'Nashville Superspeedway', 'Lebanon, Tennessee', 'United States of America'),
('portland', 'Portland International Raceway', 'Portland, Oregon', 'United States of America'),
('markham', 'Streets of Markham', 'Markham, Ontario', 'Canada'),
('washington-dc', 'Streets of Washington', 'Washington, D.C.', 'United States of America'),
('milwaukee', 'Milwaukee Mile', 'West Allis, Wisconsin', 'United States of America'),
('laguna-seca', 'WeatherTech Raceway Laguna Seca', 'Monterey, California', 'United States of America');

INSERT INTO indy_drivers VALUES
(3620, 'Ed', 'Carpenter', 'United States', 31, 5),
(3622, 'Helio', 'Castroneves', 'Brazil', 30, 5),
(3628, 'Scott', 'Dixon', 'New Zealand', 12, 331),
(3645, 'Ryan', 'Hunter-Reay', 'United States', 32, 5),
(3667, 'Will', 'Power', 'Australia', 11, 368),
(3668, 'Graham', 'Rahal', 'United States', 16, 302),
(3811, 'Takuma', 'Sato', 'Japan', 27, 20),
(4215, 'Josef', 'Newgarden', 'United States', 8, 423),
(4218, 'Conor', 'Daly', 'United States', 26, 24),
(4401, 'Katherine', 'Legge', 'England', 33, 5),
(4505, 'Jack', 'Harvey', 'United Kingdom', 28, 8),
(4559, 'Pato', 'O''Ward', 'Mexico', 4, 522),
(4587, 'Alexander', 'Rossi', 'United States', 15, 307),
(4588, 'Felix', 'Rosenqvist', 'Sweden', 9, 412),
(4613, 'Sting Ray', 'Robb', 'USA', 25, 182),
(4614, 'Rinus', 'VeeKay', 'Netherlands', 10, 378),
(4623, 'Kyle', 'Kirkwood', 'United States', 2, 545),
(4636, 'David', 'Malukas', 'United States', 5, 514),
(4644, 'Jacob', 'Abel', 'United States', 29, 6),
(4897, 'Santino', 'Ferrucci', 'United States', 17, 280),
(4905, 'Marcus', 'Ericsson', 'Sweden', 7, 429),
(4915, 'Nolan', 'Siegel', 'United States', 20, 259),
(4920, 'Christian', 'Rasmussen', 'Denmark', 21, 245),
(4931, 'Alex', 'Palou', 'Spain', 1, 631),
(4932, 'Scott', 'McLaughlin', 'New Zealand', 6, 482),
(4935, 'Romain', 'Grosjean', 'France', 19, 259),
(4938, 'Christian', 'Lundgaard', 'Denmark', 3, 535),
(4944, 'Kyffin', 'Simpson', 'Cayman Islands', 13, 327),
(4948, 'Marcus', 'Armstrong', 'New Zealand', 14, 320),
(4949, 'Louis', 'Foster', 'United Kingdom', 18, 267),
(4967, 'Caio', 'Collet', 'Brazil', 24, 203),
(4979, 'Dennis', 'Hauger', 'Norway', 22, 228),
(4995, 'Mick', 'Schumacher', 'Germany', 23, 213);

INSERT INTO indy_races VALUES
(5515, '6732', 'Firestone Grand Prix of St. Petersburg', '2026-03-01', 'st-petersburg', 1, 100, 'S'),
(5518, '6735', 'Good Ranchers 250', '2026-03-07', 'phoenix', 2, 250, 'O'),
(5517, '6734', 'Java House Grand Prix of Arlington', '2026-03-15', 'arlington', 3, 70, 'S'),
(5528, '6745', 'Children''s of Alabama Indy Grand Prix', '2026-03-29', 'barber', 4, 90, 'R'),
(5529, '6746', 'Acura Grand Prix of Long Beach', '2026-04-19', 'long-beach', 5, 90, 'S'),
(5527, '6744', 'Sonsio Grand Prix', '2026-05-09', 'indianapolis', 6, 85, 'R'),
(5526, '6743', '110th Running of the Indianapolis 500', '2026-05-24', 'indianapolis-500', 7, 200, 'I'),
(5525, '6742', 'Chevrolet Detroit Grand Prix', '2026-05-31', 'detroit', 8, 100, 'S'),
(5524, '6741', 'Bommarito Automotive Group 500', '2026-06-07', 'wwtr', 9, 260, 'O'),
(5530, '6747', 'XPEL Grand Prix at Road America', '2026-06-21', 'road-america', 10, 55, 'R'),
(5523, '6740', 'Honda Indy 200 at Mid-Ohio', '2026-07-05', 'mid-ohio', 11, 90, 'R'),
(5531, '6748', 'Borchetta Bourbon Music City Grand Prix', '2026-07-20', 'nashville', 12, 225, 'O'),
(5516, '6733', 'OnlyBulls Grand Prix of Portland', '2026-08-09', 'portland', 13, 110, 'R'),
(5520, '6737', 'Ontario Honda Dealers Indy at Markham', '2026-08-16', 'markham', 14, 90, 'S'),
(5549, '6796', 'Freedom 250 Grand Prix of Washington DC', '2026-08-23', 'washington-dc', 15, 147, 'S'),
(5521, '6738', 'Snap-on Milwaukee Mile 250', '2026-08-30', 'milwaukee', 16, 250, 'O'),
(5522, '6739', 'Snap-on Makers and Fixers 250', '2026-08-30', 'milwaukee', 17, 250, 'O'),
(5519, '6736', 'Mission Foods Grand Prix of Monterey', '2026-09-06', 'laguna-seca', 18, 95, 'R');

INSERT INTO indy_results VALUES
(5515, 4931, 'Chip Ganassi Racing', '10', 1, 4, 100, 59, 53, 'Running', '01:02.8281'),
(5515, 4932, 'Team Penske', '3', 2, 1, 100, 34, 42, 'Running', '01:03.2360'),
(5515, 4938, 'Arrow McLaren', '7', 3, 12, 100, 1, 36, 'Running', '01:02.9678'),
(5515, 4623, 'Andretti Global w/ Curb-Agajanian', '27', 4, 15, 100, NULL, 32, 'Running', '01:02.2131'),
(5515, 4559, 'Arrow McLaren', '5', 5, 8, 100, NULL, 30, 'Running', '01:03.1246'),
(5515, 4905, 'Andretti Global', '28', 6, 2, 100, 1, 29, 'Running', '01:03.3813'),
(5515, 4215, 'Team Penske', '2', 7, 23, 100, 1, 27, 'Running', '01:03.0398'),
(5515, 4935, 'Dale Coyne Racing', '18', 8, 6, 100, NULL, 24, 'Running', '01:03.3674'),
(5515, 4614, 'Juncos Hollinger Racing', '76', 9, 19, 100, NULL, 22, 'Running', '01:02.8599'),
(5515, 4979, 'Dale Coyne Racing', '19', 10, 3, 100, NULL, 20, 'Running', '01:03.4539'),
(5515, 4948, 'Meyer Shank w/ Curb-Agajanian', '66', 11, 7, 100, NULL, 19, 'Running', '01:03.3390'),
(5515, 4588, 'Meyer Shank w/ Curb-Agajanian', '60', 12, 11, 100, NULL, 18, 'Running', '01:03.2588'),
(5515, 4636, 'Team Penske', '12', 13, 5, 100, NULL, 17, 'Running', '01:02.6414'),
(5515, 4949, 'Rahal Letterman Lanigan Racing', '45', 14, 9, 100, 2, 17, 'Running', '01:02.9062'),
(5515, 4944, 'Chip Ganassi Racing', '8', 15, 10, 100, NULL, 15, 'Running', '01:03.2146'),
(5515, 4587, 'ECR', '20', 16, 25, 100, NULL, 14, 'Running', '01:03.0374'),
(5515, 4967, 'A.J. Foyt Enterprises', '4', 17, 24, 100, NULL, 13, 'Running', '01:03.1404'),
(5515, 3668, 'Rahal Letterman Lanigan Racing', '15', 18, 18, 100, NULL, 12, 'Running', '01:03.1718'),
(5515, 4920, 'ECR', '21', 19, 14, 100, NULL, 11, 'Running', '01:03.3938'),
(5515, 4915, 'Arrow McLaren', '6', 20, 22, 99, NULL, 10, 'Running', '01:03.1803'),
(5515, 4613, 'Juncos Hollinger Racing', '77', 21, 20, 93, NULL, 9, 'Running', '01:02.8282'),
(5515, 3667, 'Andretti Global', '26', 22, 13, 55, NULL, 8, 'Retired', '01:02.8951'),
(5515, 3628, 'Chip Ganassi Racing', '9', 23, 16, 39, 2, 8, 'Off Course', '01:02.9182'),
(5515, 4897, 'A.J. Foyt Enterprises', '14', 24, 17, 0, NULL, 6, 'Contact', 'No Time'),
(5515, 4995, 'Rahal Letterman Lanigan Racing', '47', 25, 21, 0, NULL, 5, 'Contact', 'No Time'),
(5518, 4215, 'Team Penske', '2', 1, 2, 250, 8, 51, 'Running', '00:22.3134'),
(5518, 4623, 'Andretti Global w/ Curb-Agajanian', '27', 2, 11, 250, 47, 41, 'Running', '00:22.2597'),
(5518, 4636, 'Team Penske', '12', 3, 1, 250, 73, 39, 'Running', '00:21.9784'),
(5518, 4559, 'Arrow McLaren', '5', 4, 7, 250, 10, 33, 'Running', '00:22.1306'),
(5518, 4948, 'Meyer Shank w/ Curb-Agajanian', '66', 5, 13, 250, 8, 31, 'Running', '00:22.2718'),
(5518, 4587, 'ECR', '20', 6, 6, 250, NULL, 28, 'Running', '00:22.3103'),
(5518, 3628, 'Chip Ganassi Racing', '9', 7, 15, 250, 12, 27, 'Running', '00:22.2554'),
(5518, 4932, 'Team Penske', '3', 8, 5, 250, NULL, 24, 'Running', '00:22.5091'),
(5518, 3668, 'Rahal Letterman Lanigan Racing', '15', 9, 3, 250, NULL, 22, 'Running', '00:22.4344'),
(5518, 4944, 'Chip Ganassi Racing', '8', 10, 19, 250, NULL, 20, 'Running', '00:22.7675'),
(5518, 4897, 'A.J. Foyt Enterprises', '14', 11, 21, 250, NULL, 19, 'Running', '00:22.5297'),
(5518, 4588, 'Meyer Shank w/ Curb-Agajanian', '60', 12, 24, 250, NULL, 18, 'Running', '00:22.5499'),
(5518, 4938, 'Arrow McLaren', '7', 13, 17, 250, 8, 18, 'Running', '00:22.4058'),
(5518, 4920, 'ECR', '21', 14, 18, 250, 69, 17, 'Running', '00:22.3818'),
(5518, 4979, 'Dale Coyne Racing', '19', 15, 22, 250, 3, 16, 'Running', '00:22.4488'),
(5518, 3667, 'Andretti Global', '26', 16, 25, 249, 10, 15, 'Running', '00:21.8686'),
(5518, 4905, 'Andretti Global', '28', 17, 14, 249, 2, 14, 'Running', '00:22.9366'),
(5518, 4995, 'Rahal Letterman Lanigan Racing', '47', 18, 4, 248, NULL, 12, 'Running', '00:23.1155'),
(5518, 4967, 'A.J. Foyt Enterprises', '4', 19, 23, 248, NULL, 11, 'Running', '00:23.1441'),
(5518, 4915, 'Arrow McLaren', '6', 20, 9, 247, NULL, 10, 'Running', '00:22.8857'),
(5518, 4613, 'Juncos Hollinger Racing', '77', 21, 12, 246, NULL, 9, 'Running', '00:23.0077'),
(5518, 4614, 'Juncos Hollinger Racing', '76', 22, 8, 245, NULL, 8, 'Running', '00:22.7136'),
(5518, 4949, 'Rahal Letterman Lanigan Racing', '45', 23, 16, 140, NULL, 7, 'Contact', '00:22.8736'),
(5518, 4931, 'Chip Ganassi Racing', '10', 24, 10, 21, NULL, 6, 'Contact', '00:22.5125'),
(5518, 4935, 'Dale Coyne Racing', '18', 25, 20, 0, NULL, 5, 'Mechanical', 'No Time'),
(5517, 4623, 'Andretti Global w/ Curb-Agajanian', '27', 1, 7, 70, 16, 53, 'Running', '01:34.0129'),
(5517, 4931, 'Chip Ganassi Racing', '10', 2, 2, 70, 16, 41, 'Running', '01:34.5092'),
(5517, 3667, 'Andretti Global', '26', 3, 4, 70, 16, 36, 'Running', '01:34.6327'),
(5517, 4905, 'Andretti Global', '28', 4, 1, 70, 15, 34, 'Running', '01:34.5814'),
(5517, 4559, 'Arrow McLaren', '5', 5, 3, 70, NULL, 30, 'Running', '01:34.7994'),
(5517, 4636, 'Team Penske', '12', 6, 9, 70, NULL, 28, 'Running', '01:34.6505'),
(5517, 4938, 'Arrow McLaren', '7', 7, 18, 70, NULL, 26, 'Running', '01:34.8330'),
(5517, 3628, 'Chip Ganassi Racing', '9', 8, 20, 70, NULL, 24, 'Running', '01:33.9902'),
(5517, 4587, 'ECR', '20', 9, 10, 70, NULL, 22, 'Running', '01:35.8658'),
(5517, 4948, 'Meyer Shank w/ Curb-Agajanian', '66', 10, 6, 70, NULL, 20, 'Running', '01:34.8037'),
(5517, 4932, 'Team Penske', '3', 11, 25, 70, NULL, 19, 'Running', '01:35.2319'),
(5517, 4967, 'A.J. Foyt Enterprises', '4', 12, 16, 70, NULL, 18, 'Running', '01:34.8102'),
(5517, 4949, 'Rahal Letterman Lanigan Racing', '45', 13, 13, 70, NULL, 17, 'Running', '01:34.7397'),
(5517, 4614, 'Juncos Hollinger Racing', '76', 14, 21, 70, NULL, 16, 'Running', '01:35.1094'),
(5517, 4215, 'Team Penske', '2', 15, 11, 70, NULL, 15, 'Running', '01:34.7808'),
(5517, 4979, 'Dale Coyne Racing', '19', 16, 19, 70, NULL, 14, 'Running', '01:35.7980'),
(5517, 4897, 'A.J. Foyt Enterprises', '14', 17, 12, 70, NULL, 13, 'Running', '01:35.6736'),
(5517, 3668, 'Rahal Letterman Lanigan Racing', '15', 18, 24, 70, NULL, 12, 'Running', '01:35.5769'),
(5517, 4588, 'Meyer Shank w/ Curb-Agajanian', '60', 19, 5, 70, 7, 12, 'Running', '01:34.9619'),
(5517, 4944, 'Chip Ganassi Racing', '8', 20, 14, 70, NULL, 10, 'Running', '01:34.8206'),
(5517, 4613, 'Juncos Hollinger Racing', '77', 21, 23, 69, NULL, 9, 'Running', '01:35.9349'),
(5517, 4995, 'Rahal Letterman Lanigan Racing', '47', 22, 17, 69, NULL, 8, 'Running', '01:34.2738'),
(5517, 4935, 'Dale Coyne Racing', '18', 23, 15, 68, NULL, 7, 'Contact', '01:35.3639'),
(5517, 4915, 'Arrow McLaren', '6', 24, 22, 68, NULL, 6, 'Contact', '01:35.3839'),
(5517, 4920, 'ECR', '21', 25, 8, 66, NULL, 5, 'Off Course', '01:35.6236'),
(5528, 4931, 'Chip Ganassi Racing', '10', 1, 1, 90, 79, 54, 'Running', '01:08.6922'),
(5528, 4938, 'Arrow McLaren', '7', 2, 10, 90, 10, 41, 'Running', '01:08.6127'),
(5528, 3668, 'Rahal Letterman Lanigan Racing', '15', 3, 3, 90, 1, 36, 'Running', '01:08.7766'),
(5528, 4636, 'Team Penske', '12', 4, 2, 90, NULL, 32, 'Running', '01:08.9047'),
(5528, 4623, 'Andretti Global w/ Curb-Agajanian', '27', 5, 5, 90, NULL, 30, 'Running', '01:08.9622'),
(5528, 4948, 'Meyer Shank w/ Curb-Agajanian', '66', 6, 4, 90, NULL, 28, 'Running', '01:08.7133'),
(5528, 3628, 'Chip Ganassi Racing', '9', 7, 13, 90, NULL, 26, 'Running', '01:09.2064'),
(5528, 4897, 'A.J. Foyt Enterprises', '14', 8, 7, 90, NULL, 24, 'Running', '01:09.1191'),
(5528, 4905, 'Andretti Global', '28', 9, 8, 90, NULL, 22, 'Running', '01:08.7184'),
(5528, 4215, 'Team Penske', '2', 10, 9, 90, NULL, 20, 'Running', '01:09.2240'),
(5528, 4587, 'ECR', '20', 11, 11, 90, NULL, 19, 'Running', '01:09.1054'),
(5528, 3667, 'Andretti Global', '26', 12, 23, 90, NULL, 18, 'Running', '01:09.0121'),
(5528, 4588, 'Meyer Shank w/ Curb-Agajanian', '60', 13, 18, 90, NULL, 17, 'Running', '01:09.4533'),
(5528, 4614, 'Juncos Hollinger Racing', '76', 14, 16, 90, NULL, 16, 'Running', '01:08.7713'),
(5528, 4935, 'Dale Coyne Racing', '18', 15, 6, 90, NULL, 15, 'Running', '01:09.0633'),
(5528, 4932, 'Team Penske', '3', 16, 14, 90, NULL, 14, 'Running', '01:09.4364'),
(5528, 4559, 'Arrow McLaren', '5', 17, 12, 90, NULL, 13, 'Running', '01:08.9005'),
(5528, 4915, 'Arrow McLaren', '6', 18, 15, 90, NULL, 12, 'Running', '01:09.2752'),
(5528, 4920, 'ECR', '21', 19, 17, 90, NULL, 11, 'Running', '01:09.3330'),
(5528, 4944, 'Chip Ganassi Racing', '8', 20, 19, 90, NULL, 10, 'Running', '01:09.4309'),
(5528, 4967, 'A.J. Foyt Enterprises', '4', 21, 21, 90, NULL, 9, 'Running', '01:09.4146'),
(5528, 4613, 'Juncos Hollinger Racing', '77', 22, 25, 89, NULL, 8, 'Running', '01:09.4990'),
(5528, 4979, 'Dale Coyne Racing', '19', 23, 24, 89, NULL, 7, 'Running', '01:09.5448'),
(5528, 4995, 'Rahal Letterman Lanigan Racing', '47', 24, 20, 89, NULL, 6, 'Running', '01:09.3515'),
(5528, 4949, 'Rahal Letterman Lanigan Racing', '45', 25, 22, 89, NULL, 5, 'Running', '01:09.3301'),
(5529, 4931, 'Chip Ganassi Racing', '10', 1, 3, 90, 32, 51, 'Running', '01:09.8211'),
(5529, 4588, 'Meyer Shank w/ Curb-Agajanian', '60', 2, 1, 90, 51, 44, 'Running', '01:09.8707'),
(5529, 3628, 'Chip Ganassi Racing', '9', 3, 6, 90, NULL, 35, 'Running', '01:09.4579'),
(5529, 4623, 'Andretti Global w/ Curb-Agajanian', '27', 4, 4, 90, NULL, 32, 'Running', '01:09.6013'),
(5529, 4559, 'Arrow McLaren', '5', 5, 2, 90, NULL, 30, 'Running', '01:09.9942'),
(5529, 4932, 'Team Penske', '3', 6, 8, 90, NULL, 28, 'Running', '01:09.7898'),
(5529, 4636, 'Team Penske', '12', 7, 5, 90, NULL, 26, 'Running', '01:09.2883'),
(5529, 3668, 'Rahal Letterman Lanigan Racing', '15', 8, 10, 90, NULL, 24, 'Running', '01:10.0024'),
(5529, 4587, 'ECR', '20', 9, 18, 90, NULL, 22, 'Running', '01:09.9206'),
(5529, 4944, 'Chip Ganassi Racing', '8', 10, 9, 90, NULL, 20, 'Running', '01:09.5954'),
(5529, 4979, 'Dale Coyne Racing', '19', 11, 19, 90, NULL, 19, 'Running', '01:09.7817'),
(5529, 4915, 'Arrow McLaren', '6', 12, 25, 90, NULL, 18, 'Running', '01:10.1582'),
(5529, 4614, 'Juncos Hollinger Racing', '76', 13, 12, 90, NULL, 17, 'Running', '01:09.2124'),
(5529, 4215, 'Team Penske', '2', 14, 14, 90, 5, 17, 'Running', '01:08.8328'),
(5529, 4920, 'ECR', '21', 15, 16, 90, NULL, 15, 'Running', '01:09.6134'),
(5529, 4949, 'Rahal Letterman Lanigan Racing', '45', 16, 17, 90, NULL, 14, 'Running', '01:10.0814'),
(5529, 4995, 'Rahal Letterman Lanigan Racing', '47', 17, 21, 90, NULL, 13, 'Running', '01:09.8699'),
(5529, 4897, 'A.J. Foyt Enterprises', '14', 18, 22, 90, NULL, 12, 'Running', '01:09.6452'),
(5529, 3667, 'Andretti Global', '26', 19, 7, 90, 2, 12, 'Running', '01:09.6047'),
(5529, 4938, 'Arrow McLaren', '7', 20, 11, 90, NULL, 10, 'Running', '01:09.2642'),
(5529, 4935, 'Dale Coyne Racing', '18', 21, 23, 90, NULL, 9, 'Running', '01:09.4012'),
(5529, 4967, 'A.J. Foyt Enterprises', '4', 22, 20, 90, NULL, 8, 'Running', '01:10.1391'),
(5529, 4613, 'Juncos Hollinger Racing', '77', 23, 24, 90, NULL, 7, 'Running', '01:09.6904'),
(5529, 4948, 'Meyer Shank w/ Curb-Agajanian', '66', 24, 13, 89, NULL, 6, 'Running', '01:09.7220'),
(5529, 4905, 'Andretti Global', '28', 25, 15, 38, NULL, 5, 'Mechanical', '01:10.0229'),
(5527, 4938, 'Arrow McLaren', '7', 1, 4, 85, 20, 51, 'Running', '01:12.2852'),
(5527, 4636, 'Team Penske', '12', 2, 5, 85, 27, 43, 'Running', '01:12.2177'),
(5527, 3668, 'Rahal Letterman Lanigan Racing', '15', 3, 7, 85, NULL, 35, 'Running', '01:12.5289'),
(5527, 4215, 'Team Penske', '2', 4, 10, 85, NULL, 32, 'Running', '01:12.7920'),
(5527, 4931, 'Chip Ganassi Racing', '10', 5, 1, 85, 23, 32, 'Running', '01:12.1221'),
(5527, 3628, 'Chip Ganassi Racing', '9', 6, 8, 85, NULL, 28, 'Running', '01:12.4165'),
(5527, 4949, 'Rahal Letterman Lanigan Racing', '45', 7, 6, 85, NULL, 26, 'Running', '01:12.5953'),
(5527, 4979, 'Dale Coyne Racing', '19', 8, 24, 85, NULL, 24, 'Running', '01:12.9797'),
(5527, 4623, 'Andretti Global w/ Curb-Agajanian', '27', 9, 9, 85, NULL, 22, 'Running', '01:12.5533'),
(5527, 4915, 'Arrow McLaren', '6', 10, 16, 85, NULL, 20, 'Running', '01:12.7143'),
(5527, 4948, 'Meyer Shank w/ Curb-Agajanian', '66', 11, 20, 85, NULL, 19, 'Running', '01:12.3695'),
(5527, 4944, 'Chip Ganassi Racing', '8', 12, 22, 85, NULL, 18, 'Running', '01:13.0032'),
(5527, 3667, 'Andretti Global', '26', 13, 25, 85, 15, 18, 'Running', '01:13.2362'),
(5527, 4897, 'A.J. Foyt Enterprises', '14', 14, 15, 85, NULL, 16, 'Running', '01:12.7568'),
(5527, 4614, 'Juncos Hollinger Racing', '76', 15, 21, 85, NULL, 15, 'Running', '01:12.7056'),
(5527, 4932, 'Team Penske', '3', 16, 17, 85, NULL, 14, 'Running', '01:13.2061'),
(5527, 4613, 'Juncos Hollinger Racing', '77', 17, 23, 85, NULL, 13, 'Running', '01:12.6747'),
(5527, 4559, 'Arrow McLaren', '5', 18, 2, 85, NULL, 12, 'Running', '01:12.8352'),
(5527, 4967, 'A.J. Foyt Enterprises', '4', 19, 12, 85, NULL, 11, 'Running', '01:13.1719'),
(5527, 4995, 'Rahal Letterman Lanigan Racing', '47', 20, 18, 85, NULL, 10, 'Running', '01:12.9311'),
(5527, 4935, 'Dale Coyne Racing', '18', 21, 11, 84, NULL, 9, 'Running', '01:12.9530'),
(5527, 4905, 'Andretti Global', '28', 22, 14, 61, NULL, 8, 'Mechanical', '01:12.7592'),
(5527, 4588, 'Meyer Shank w/ Curb-Agajanian', '60', 23, 3, 28, NULL, 7, 'Contact', '01:12.6481'),
(5527, 4920, 'ECR', '21', 24, 19, 28, NULL, 6, 'Mechanical', '01:13.0737'),
(5527, 4587, 'ECR', '20', 25, 13, 20, NULL, 5, 'Mechanical', '01:13.2822'),
(5526, 4588, 'Meyer Shank w/ Curb-Agajanian', '60', 1, 4, 200, 25, 60, 'Running', '00:40.0087'),
(5526, 4636, 'Team Penske', '12', 2, 3, 200, 30, 51, 'Running', '00:40.2585'),
(5526, 4932, 'Team Penske', '3', 3, 9, 200, 5, 40, 'Running', '00:40.1558'),
(5526, 4559, 'Arrow McLaren', '5', 4, 6, 200, 9, 40, 'Running', '00:40.2151'),
(5526, 4948, 'Meyer Shank w/ Curb-Agajanian', '66', 5, 16, 200, 3, 31, 'Running', '00:40.0146'),
(5526, 4614, 'Juncos Hollinger Racing', '76', 6, 11, 200, 8, 31, 'Running', '00:40.4850'),
(5526, 4931, 'Chip Ganassi Racing', '10', 7, 1, 200, 59, 36, 'Running', '00:40.2073'),
(5526, 4897, 'A.J. Foyt Enterprises', '14', 8, 5, 200, NULL, 32, 'Running', '00:40.8646'),
(5526, 4935, 'Dale Coyne Racing', '18', 9, 24, 200, 3, 23, 'Running', '00:40.7014'),
(5526, 3811, 'Rahal Letterman Lanigan Racing', '75', 10, 12, 200, NULL, 20, 'Running', '00:40.1204'),
(5526, 4915, 'Arrow McLaren', '6', 11, 20, 200, NULL, 19, 'Running', '00:40.0496'),
(5526, 4218, 'Dreyer & Reinbold Racing', '23', 12, 8, 200, 4, 24, 'Running', '00:39.9777'),
(5526, 4905, 'Andretti Global', '28', 13, 17, 200, NULL, 17, 'Running', '00:40.4297'),
(5526, 4944, 'Chip Ganassi Racing', '8', 14, 7, 200, 4, 23, 'Running', '00:40.4394'),
(5526, 3628, 'Chip Ganassi Racing', '9', 15, 10, 200, 32, 19, 'Running', '00:40.2838'),
(5526, 4623, 'Andretti Global w/ Curb-Agajanian', '27', 16, 25, 200, NULL, 14, 'Running', '00:40.3069'),
(5526, 4938, 'Arrow McLaren', '7', 17, 18, 200, NULL, 13, 'Running', '00:40.3024'),
(5526, 4995, 'Rahal Letterman Lanigan Racing', '47', 18, 27, 200, NULL, 12, 'Running', '00:40.0898'),
(5526, 4979, 'Dale Coyne Racing', '19', 19, 29, 199, NULL, 11, 'Running', '00:40.0954'),
(5526, 3668, 'Rahal Letterman Lanigan Racing', '15', 20, 28, 199, NULL, 10, 'Running', '00:40.0777'),
(5526, 4949, 'Rahal Letterman Lanigan Racing', '45', 21, 21, 199, NULL, 9, 'Running', '00:40.3469'),
(5526, 4505, 'Dreyer & Reinbold Racing', '24', 22, 33, 199, NULL, 8, 'Running', '00:40.6232'),
(5526, 4613, 'Juncos Hollinger Racing', '77', 23, 31, 199, NULL, 7, 'Running', '00:40.5709'),
(5526, 4644, 'Abel Motorsports', '51', 24, 30, 198, NULL, 6, 'Running', '00:40.3382'),
(5526, 3622, 'Meyer Shank w/ Curb-Agajanian', '06', 25, 14, 194, NULL, 5, 'Mechanical', '00:40.2457'),
(5526, 4967, 'A.J. Foyt Enterprises', '4', 26, 32, 191, 9, 6, 'Contact', '00:40.8490'),
(5526, 4920, 'ECR', '21', 27, 15, 144, 3, 6, 'Mechanical', '00:40.7395'),
(5526, 4215, 'Team Penske', '2', 28, 23, 124, NULL, 5, 'Contact', '00:40.7826'),
(5526, 3667, 'Andretti Global', '26', 29, 19, 91, NULL, 5, 'Mechanical', '00:40.9497'),
(5526, 4587, 'ECR', '20', 30, 2, 91, 6, 17, 'Mechanical', '00:40.1704'),
(5526, 3620, 'ECR', '33', 31, 13, 26, NULL, 5, 'Contact', '00:41.1090'),
(5526, 3645, 'Arrow McLaren', '31', 32, 22, 17, NULL, 5, 'Contact', '00:41.2317'),
(5526, 4401, 'HMD Motorsports w/ AJ Foyt Racing', '11', 33, 26, 17, NULL, 5, 'Contact', '00:41.1655'),
(5525, 4931, 'Chip Ganassi Racing', '10', 1, 1, 100, 71, 54, 'Running', '01:03.0794'),
(5525, 4623, 'Andretti Global w/ Curb-Agajanian', '27', 2, 6, 100, 5, 41, 'Running', '01:03.5304'),
(5525, 3668, 'Rahal Letterman Lanigan Racing', '15', 3, 12, 100, NULL, 35, 'Running', '01:03.5597'),
(5525, 4559, 'Arrow McLaren', '5', 4, 7, 100, NULL, 32, 'Running', '01:03.6070'),
(5525, 4938, 'Arrow McLaren', '7', 5, 5, 100, 3, 31, 'Running', '01:03.4478'),
(5525, 4588, 'Meyer Shank w/ Curb-Agajanian', '60', 6, 16, 100, 1, 29, 'Running', '01:04.0969'),
(5525, 4949, 'Rahal Letterman Lanigan Racing', '45', 7, 11, 100, NULL, 26, 'Running', '01:03.6270'),
(5525, 4905, 'Andretti Global', '28', 8, 10, 100, NULL, 24, 'Running', '01:03.6425'),
(5525, 4944, 'Chip Ganassi Racing', '8', 9, 17, 100, NULL, 22, 'Running', '01:03.9832'),
(5525, 4215, 'Team Penske', '2', 10, 21, 100, NULL, 20, 'Running', '01:04.3736'),
(5525, 4948, 'Meyer Shank w/ Curb-Agajanian', '66', 11, 8, 100, 2, 20, 'Running', '01:03.6133'),
(5525, 4614, 'Juncos Hollinger Racing', '76', 12, 18, 100, NULL, 18, 'Running', '01:04.3560'),
(5525, 4979, 'Dale Coyne Racing', '19', 13, 15, 100, NULL, 17, 'Running', '01:04.2293'),
(5525, 4613, 'Juncos Hollinger Racing', '77', 14, 24, 100, NULL, 16, 'Running', '01:04.6861'),
(5525, 4915, 'Arrow McLaren', '6', 15, 13, 100, NULL, 15, 'Running', '01:03.6689'),
(5525, 4967, 'A.J. Foyt Enterprises', '4', 16, 19, 100, NULL, 14, 'Running', '01:04.0939'),
(5525, 4587, 'ECR', '20', 17, 14, 100, NULL, 13, 'Running', '01:03.9387'),
(5525, 4636, 'Team Penske', '12', 18, 25, 96, NULL, 12, 'Running', '01:03.6776'),
(5525, 4932, 'Team Penske', '3', 19, 3, 96, NULL, 11, 'Running', '01:03.2230'),
(5525, 4935, 'Dale Coyne Racing', '18', 20, 20, 91, NULL, 10, 'Contact', '01:04.4087'),
(5525, 4995, 'Rahal Letterman Lanigan Racing', '47', 21, 23, 91, NULL, 9, 'Running', '01:04.1171'),
(5525, 3667, 'Andretti Global', '26', 22, 2, 79, 18, 9, 'Contact', '01:03.2767'),
(5525, 4897, 'A.J. Foyt Enterprises', '14', 23, 22, 78, NULL, 7, 'Mechanical', '01:03.8871'),
(5525, 3628, 'Chip Ganassi Racing', '9', 24, 4, 69, NULL, 6, 'Mechanical', '01:03.3693'),
(5525, 4920, 'ECR', '21', 25, 9, 9, NULL, 5, 'Contact', '01:03.8838'),
(5524, 4215, 'Team Penske', '2', 1, 8, 260, 53, 51, 'Running', '00:26.5257'),
(5524, 4905, 'Andretti Global', '28', 2, 12, 260, 114, 43, 'Running', '00:26.6258'),
(5524, 4920, 'ECR', '21', 3, 19, 260, 5, 36, 'Running', '00:26.7441'),
(5524, 4614, 'Juncos Hollinger Racing', '76', 4, 13, 260, NULL, 32, 'Running', '00:26.7454'),
(5524, 4932, 'Team Penske', '3', 5, 5, 260, NULL, 30, 'Running', '00:26.8924'),
(5524, 4623, 'Andretti Global w/ Curb-Agajanian', '27', 6, 3, 260, NULL, 28, 'Running', '00:26.8210'),
(5524, 4636, 'Team Penske', '12', 7, 2, 260, NULL, 26, 'Running', '00:26.8276'),
(5524, 3667, 'Andretti Global', '26', 8, 21, 260, NULL, 24, 'Running', '00:26.7011'),
(5524, 4948, 'Meyer Shank w/ Curb-Agajanian', '66', 9, 6, 260, NULL, 22, 'Running', '00:26.6642'),
(5524, 4938, 'Arrow McLaren', '7', 10, 16, 260, NULL, 20, 'Running', '00:26.8361'),
(5524, 4559, 'Arrow McLaren', '5', 11, 9, 260, NULL, 19, 'Running', '00:26.7641'),
(5524, 3628, 'Chip Ganassi Racing', '9', 12, 7, 260, 32, 19, 'Running', '00:26.9649'),
(5524, 4897, 'A.J. Foyt Enterprises', '14', 13, 15, 260, NULL, 17, 'Running', '00:27.1336'),
(5524, 4588, 'Meyer Shank w/ Curb-Agajanian', '60', 14, 4, 260, NULL, 16, 'Running', '00:26.9947'),
(5524, 4935, 'Dale Coyne Racing', '18', 15, 23, 259, NULL, 15, 'Running', '00:27.0151'),
(5524, 4995, 'Rahal Letterman Lanigan Racing', '47', 16, 18, 259, NULL, 14, 'Running', '00:26.7488'),
(5524, 4931, 'Chip Ganassi Racing', '10', 17, 1, 258, 49, 15, 'Running', '00:26.7885'),
(5524, 4587, 'ECR', '20', 18, 10, 258, NULL, 12, 'Running', '00:27.0240'),
(5524, 4613, 'Juncos Hollinger Racing', '77', 19, 25, 257, NULL, 11, 'Running', '00:27.1462'),
(5524, 4949, 'Rahal Letterman Lanigan Racing', '45', 20, 17, 250, NULL, 10, 'Running', '00:27.3137'),
(5524, 4944, 'Chip Ganassi Racing', '8', 21, 14, 236, NULL, 9, 'Running', '00:27.2680'),
(5524, 4967, 'A.J. Foyt Enterprises', '4', 22, 20, 226, 7, 9, 'Mechanical', '00:26.6393'),
(5524, 3668, 'Rahal Letterman Lanigan Racing', '15', 23, 11, 112, NULL, 7, 'Contact', '00:27.4638'),
(5524, 4915, 'Arrow McLaren', '6', 24, 22, 53, NULL, 6, 'Contact', '00:27.2286'),
(5524, 4979, 'Dale Coyne Racing', '19', 25, 24, 0, NULL, 5, 'Mechanical', 'No Time'),
(5530, 4938, 'Arrow McLaren', '7', 1, 12, 55, 7, 51, 'Running', '01:45.5659'),
(5530, 4636, 'Team Penske', '12', 2, 2, 55, NULL, 40, 'Running', '01:46.2308'),
(5530, 3667, 'Andretti Global', '26', 3, 10, 55, NULL, 35, 'Running', '01:46.3693'),
(5530, 4944, 'Chip Ganassi Racing', '8', 4, 19, 55, NULL, 32, 'Running', '01:46.2769'),
(5530, 4931, 'Chip Ganassi Racing', '10', 5, 1, 55, 13, 32, 'Running', '01:46.2845'),
(5530, 4587, 'ECR', '20', 6, 25, 55, NULL, 28, 'Running', '01:46.4338'),
(5530, 4932, 'Team Penske', '3', 7, 6, 55, NULL, 26, 'Running', '01:46.4694'),
(5530, 4588, 'Meyer Shank w/ Curb-Agajanian', '60', 8, 4, 55, 18, 27, 'Running', '01:45.9130'),
(5530, 4897, 'A.J. Foyt Enterprises', '14', 9, 13, 55, NULL, 22, 'Running', '01:46.6688'),
(5530, 4623, 'Andretti Global w/ Curb-Agajanian', '27', 10, 18, 55, NULL, 20, 'Running', '01:47.1510'),
(5530, 3628, 'Chip Ganassi Racing', '9', 11, 11, 55, NULL, 19, 'Running', '01:46.2619'),
(5530, 4559, 'Arrow McLaren', '5', 12, 9, 55, NULL, 18, 'Running', '01:46.0214'),
(5530, 4905, 'Andretti Global', '28', 13, 5, 55, NULL, 17, 'Running', '01:46.6572'),
(5530, 4949, 'Rahal Letterman Lanigan Racing', '45', 14, 23, 55, NULL, 16, 'Running', '01:46.9689'),
(5530, 4935, 'Dale Coyne Racing', '18', 15, 14, 55, NULL, 15, 'Running', '01:46.2938'),
(5530, 4967, 'A.J. Foyt Enterprises', '4', 16, 8, 55, NULL, 14, 'Running', '01:46.9537'),
(5530, 4995, 'Rahal Letterman Lanigan Racing', '47', 17, 22, 55, NULL, 13, 'Running', '01:47.2048'),
(5530, 4614, 'Juncos Hollinger Racing', '76', 18, 21, 55, NULL, 12, 'Running', '01:46.8825'),
(5530, 4613, 'Juncos Hollinger Racing', '77', 19, 24, 55, NULL, 11, 'Running', '01:46.8878'),
(5530, 4979, 'Dale Coyne Racing', '19', 20, 17, 55, NULL, 10, 'Running', '01:46.1025'),
(5530, 4915, 'Arrow McLaren', '6', 21, 7, 55, NULL, 9, 'Running', '01:46.3121'),
(5530, 4215, 'Team Penske', '2', 22, 15, 55, 3, 9, 'Running', '01:46.5544'),
(5530, 3668, 'Rahal Letterman Lanigan Racing', '15', 23, 20, 54, NULL, 7, 'Contact', '01:46.2599'),
(5530, 4948, 'Meyer Shank w/ Curb-Agajanian', '66', 24, 3, 52, 14, 7, 'Mechanical', '01:45.9160'),
(5530, 4920, 'ECR', '21', 25, 16, 28, NULL, 5, 'Mechanical', '01:46.9719'),
(5523, 4559, 'Arrow McLaren', '5', 1, 2, 90, 45, 53, 'Running', '01:06.9309'),
(5523, 4938, 'Arrow McLaren', '7', 2, 1, 90, 41, 42, 'Running', '01:06.9406'),
(5523, 4623, 'Andretti Global w/ Curb-Agajanian', '27', 3, 10, 90, NULL, 35, 'Running', '01:06.9230'),
(5523, 4614, 'Juncos Hollinger Racing', '76', 4, 6, 90, NULL, 32, 'Running', '01:06.7024'),
(5523, 4931, 'Chip Ganassi Racing', '10', 5, 8, 90, NULL, 30, 'Running', '01:07.1362'),
(5523, 3667, 'Andretti Global', '26', 6, 3, 90, 2, 29, 'Running', '01:06.7441'),
(5523, 4920, 'ECR', '21', 7, 5, 90, NULL, 26, 'Running', '01:06.8591'),
(5523, 4636, 'Team Penske', '12', 8, 4, 90, NULL, 24, 'Running', '01:06.9099'),
(5523, 4215, 'Team Penske', '2', 9, 9, 90, 2, 23, 'Running', '01:06.5323'),
(5523, 4915, 'Arrow McLaren', '6', 10, 14, 90, NULL, 20, 'Running', '01:07.2587'),
(5523, 4967, 'A.J. Foyt Enterprises', '4', 11, 11, 90, NULL, 19, 'Running', '01:07.2516'),
(5523, 3668, 'Rahal Letterman Lanigan Racing', '15', 12, 12, 90, NULL, 18, 'Running', '01:07.1140'),
(5523, 4588, 'Meyer Shank w/ Curb-Agajanian', '60', 13, 13, 90, NULL, 17, 'Running', '01:06.9281'),
(5523, 4948, 'Meyer Shank w/ Curb-Agajanian', '66', 14, 24, 90, NULL, 16, 'Running', '01:07.4018'),
(5523, 4944, 'Chip Ganassi Racing', '8', 15, 18, 90, NULL, 15, 'Running', '01:07.1444'),
(5523, 4932, 'Team Penske', '3', 16, 23, 90, NULL, 14, 'Running', '01:07.1526'),
(5523, 3628, 'Chip Ganassi Racing', '9', 17, 22, 90, NULL, 13, 'Running', '01:07.3523'),
(5523, 4949, 'Rahal Letterman Lanigan Racing', '45', 18, 17, 90, NULL, 12, 'Running', '01:07.4193'),
(5523, 4897, 'A.J. Foyt Enterprises', '14', 19, 21, 90, NULL, 11, 'Running', '01:07.7306'),
(5523, 4587, 'ECR', '20', 20, 16, 90, NULL, 10, 'Running', '01:07.6519'),
(5523, 4905, 'Andretti Global', '28', 21, 7, 90, NULL, 9, 'Running', '01:07.6340'),
(5523, 4613, 'Juncos Hollinger Racing', '77', 22, 20, 90, NULL, 8, 'Running', '01:07.9173'),
(5523, 4935, 'Dale Coyne Racing', '18', 23, 19, 90, NULL, 7, 'Running', '01:07.2777'),
(5523, 4995, 'Rahal Letterman Lanigan Racing', '47', 24, 15, 90, NULL, 6, 'Running', '01:07.6862'),
(5523, 4979, 'Dale Coyne Racing', '19', 25, 25, 89, NULL, 5, 'Running', '01:07.2804'),
(5531, 4931, 'Chip Ganassi Racing', '10', 1, 4, 225, 97, 53, 'Running', '00:24.2804'),
(5531, 4215, 'Team Penske', '2', 2, 2, 225, NULL, 40, 'Running', '00:24.3162'),
(5531, 4636, 'Team Penske', '12', 3, 25, 225, 59, 36, 'Running', '00:24.1512'),
(5531, 4932, 'Team Penske', '3', 4, 3, 225, 32, 33, 'Running', '00:24.1178'),
(5531, 4588, 'Meyer Shank w/ Curb-Agajanian', '60', 5, 17, 225, 1, 31, 'Running', '00:24.2015'),
(5531, 4905, 'Andretti Global', '28', 6, 10, 225, NULL, 28, 'Running', '00:24.4260'),
(5531, 4559, 'Arrow McLaren', '5', 7, 12, 225, NULL, 26, 'Running', '00:24.4016'),
(5531, 4995, 'Rahal Letterman Lanigan Racing', '47', 8, 16, 225, NULL, 24, 'Running', '00:24.3968'),
(5531, 4944, 'Chip Ganassi Racing', '8', 9, 18, 225, NULL, 22, 'Running', '00:24.4527'),
(5531, 4623, 'Andretti Global w/ Curb-Agajanian', '27', 10, 1, 225, 24, 22, 'Running', '00:24.3752'),
(5531, 4915, 'Arrow McLaren', '6', 11, 13, 225, NULL, 19, 'Running', '00:24.4674'),
(5531, 4614, 'Juncos Hollinger Racing', '76', 12, 9, 225, NULL, 18, 'Running', '00:24.3688'),
(5531, 4897, 'A.J. Foyt Enterprises', '14', 13, 11, 225, NULL, 17, 'Running', '00:24.4348'),
(5531, 4935, 'Dale Coyne Racing', '18', 14, 21, 225, NULL, 16, 'Running', '00:24.6012'),
(5531, 4613, 'Juncos Hollinger Racing', '77', 15, 20, 225, NULL, 15, 'Running', '00:24.7381'),
(5531, 4938, 'Arrow McLaren', '7', 16, 24, 225, NULL, 14, 'Running', '00:24.6733'),
(5531, 4949, 'Rahal Letterman Lanigan Racing', '45', 17, 19, 223, 10, 14, 'Running', '00:24.8576'),
(5531, 3628, 'Chip Ganassi Racing', '9', 18, 5, 218, NULL, 12, 'Running', '00:24.3830'),
(5531, 3668, 'Rahal Letterman Lanigan Racing', '15', 19, 23, 209, NULL, 11, 'Retired', '00:25.0409'),
(5531, 3667, 'Andretti Global', '26', 20, 14, 209, 2, 11, 'Running', '00:24.4635'),
(5531, 4979, 'Dale Coyne Racing', '19', 21, 22, 178, NULL, 9, 'Contact', '00:24.7596'),
(5531, 4920, 'ECR', '21', 22, 7, 127, NULL, 8, 'Retired', '00:24.4255'),
(5531, 4587, 'ECR', '20', 23, 6, 121, NULL, 7, 'Contact', '00:24.5398'),
(5531, 4948, 'Meyer Shank w/ Curb-Agajanian', '66', 24, 8, 104, NULL, 6, 'Mechanical', '00:24.5881'),
(5531, 4967, 'A.J. Foyt Enterprises', '4', 25, 15, 17, NULL, 5, 'Contact', '00:24.9438'),
(5516, 4931, 'Chip Ganassi Racing', '10', 1, 2, 110, 60, 53, 'Running', '01:00.3590'),
(5516, 4588, 'Meyer Shank w/ Curb-Agajanian', '60', 2, 1, 110, 33, 42, 'Running', '01:00.3902'),
(5516, 3667, 'Andretti Global', '26', 3, 3, 110, 6, 36, 'Running', '01:00.7267'),
(5516, 4614, 'Juncos Hollinger Racing', '76', 4, 5, 110, NULL, 32, 'Running', '01:00.4926'),
(5516, 4623, 'Andretti Global w/ Curb-Agajanian', '27', 5, 7, 110, NULL, 30, 'Running', '01:00.4604'),
(5516, 4905, 'Andretti Global', '28', 6, 4, 110, NULL, 28, 'Running', '01:00.3070'),
(5516, 4932, 'Team Penske', '3', 7, 13, 110, NULL, 26, 'Running', '01:00.9020'),
(5516, 4215, 'Team Penske', '2', 8, 14, 110, 11, 25, 'Running', '01:00.6037'),
(5516, 4938, 'Arrow McLaren', '7', 9, 25, 110, NULL, 22, 'Running', '01:00.9125'),
(5516, 4944, 'Chip Ganassi Racing', '8', 10, 6, 110, NULL, 20, 'Running', '01:00.8121'),
(5516, 4559, 'Arrow McLaren', '5', 11, 17, 110, NULL, 19, 'Running', '01:00.4840'),
(5516, 4636, 'Team Penske', '12', 12, 15, 110, NULL, 18, 'Running', '01:00.7566'),
(5516, 4979, 'Dale Coyne Racing', '19', 13, 9, 110, NULL, 17, 'Running', '01:00.9822'),
(5516, 3628, 'Chip Ganassi Racing', '9', 14, 11, 110, NULL, 16, 'Running', '01:00.9927'),
(5516, 4949, 'Rahal Letterman Lanigan Racing', '45', 15, 12, 110, NULL, 15, 'Running', '01:00.7794'),
(5516, 4995, 'Rahal Letterman Lanigan Racing', '47', 16, 22, 110, NULL, 14, 'Running', '01:00.8139'),
(5516, 4935, 'Dale Coyne Racing', '18', 17, 10, 110, NULL, 13, 'Running', '01:01.0582'),
(5516, 4915, 'Arrow McLaren', '6', 18, 16, 110, NULL, 12, 'Running', '01:00.6221'),
(5516, 4587, 'ECR', '20', 19, 18, 110, NULL, 11, 'Running', '01:01.1476'),
(5516, 4967, 'A.J. Foyt Enterprises', '4', 20, 24, 109, NULL, 10, 'Running', '01:01.1580'),
(5516, 4897, 'A.J. Foyt Enterprises', '14', 21, 21, 109, NULL, 9, 'Running', '01:01.1949'),
(5516, 4613, 'Juncos Hollinger Racing', '77', 22, 23, 109, NULL, 8, 'Running', '01:00.6201'),
(5516, 3668, 'Rahal Letterman Lanigan Racing', '15', 23, 8, 109, NULL, 7, 'Running', '01:01.0635'),
(5516, 4920, 'ECR', '21', 24, 19, 106, NULL, 6, 'Running', '01:01.0473'),
(5516, 4948, 'Meyer Shank w/ Curb-Agajanian', '66', 25, 20, 33, NULL, 5, 'Mechanical', '01:01.4282'),
(5520, 4905, 'Andretti Global', '28', 1, 4, 90, 21, 51, 'Running', '01:14.2690'),
(5520, 4935, 'Dale Coyne Racing', '18', 2, 13, 90, 28, 41, 'Running', '01:16.4577'),
(5520, 3667, 'Andretti Global', '26', 3, 25, 90, 1, 36, 'Running', '01:15.8216'),
(5520, 4931, 'Chip Ganassi Racing', '10', 4, 11, 90, NULL, 32, 'Running', '01:16.1874'),
(5520, 4559, 'Arrow McLaren', '5', 5, 23, 90, NULL, 30, 'Running', '01:16.3900'),
(5520, 4938, 'Arrow McLaren', '7', 6, 2, 90, NULL, 28, 'Running', '01:15.8562'),
(5520, 4614, 'Juncos Hollinger Racing', '76', 7, 6, 90, NULL, 26, 'Running', '01:16.5719'),
(5520, 4932, 'Team Penske', '3', 8, 3, 90, NULL, 24, 'Running', '01:15.8971'),
(5520, 3668, 'Rahal Letterman Lanigan Racing', '15', 9, 9, 90, NULL, 22, 'Running', '01:16.7032'),
(5520, 4897, 'A.J. Foyt Enterprises', '14', 10, 18, 90, NULL, 20, 'Running', '01:16.6899'),
(5520, 4613, 'Juncos Hollinger Racing', '77', 11, 15, 90, NULL, 19, 'Running', '01:16.8512'),
(5520, 4915, 'Arrow McLaren', '6', 12, 17, 90, 8, 19, 'Running', '01:16.2057'),
(5520, 4215, 'Team Penske', '2', 13, 20, 90, NULL, 17, 'Running', '01:17.1732'),
(5520, 4944, 'Chip Ganassi Racing', '8', 14, 12, 90, NULL, 16, 'Running', '01:16.4090'),
(5520, 4979, 'Dale Coyne Racing', '19', 15, 5, 89, NULL, 15, 'Off Course', '01:16.5424'),
(5520, 4948, 'Meyer Shank w/ Curb-Agajanian', '66', 16, 24, 89, NULL, 14, 'Running', '01:16.4074'),
(5520, 4636, 'Team Penske', '12', 17, 7, 89, NULL, 13, 'Running', '01:16.0516'),
(5520, 3628, 'Chip Ganassi Racing', '9', 18, 8, 84, NULL, 12, 'Running', '01:15.2977'),
(5520, 4967, 'A.J. Foyt Enterprises', '4', 19, 19, 67, NULL, 11, 'Retired', '01:16.1918'),
(5520, 4587, 'ECR', '20', 20, 14, 66, NULL, 10, 'Mechanical', '01:16.1966'),
(5520, 4623, 'Andretti Global w/ Curb-Agajanian', '27', 21, 22, 53, NULL, 9, 'Contact', '01:15.7841'),
(5520, 4949, 'Rahal Letterman Lanigan Racing', '45', 22, 1, 42, 32, 12, 'Contact', '01:15.6118'),
(5520, 4920, 'ECR', '21', 23, 21, 35, NULL, 7, 'Contact', '01:15.5641'),
(5520, 4588, 'Meyer Shank w/ Curb-Agajanian', '60', 24, 16, 18, NULL, 6, 'Mechanical', '01:16.7439'),
(5520, 4995, 'Rahal Letterman Lanigan Racing', '47', 25, 10, 14, NULL, 5, 'Contact', '01:16.9648'),
(5549, 4623, 'Andretti Global w/ Curb-Agajanian', '27', 1, 2, 147, 128, 53, 'Running', '00:58.2879'),
(5549, 4938, 'Arrow McLaren', '7', 2, 9, 147, NULL, 40, 'Running', '00:58.4052'),
(5549, 3667, 'Andretti Global', '26', 3, 12, 147, 4, 36, 'Running', '00:57.9495'),
(5549, 4905, 'Andretti Global', '28', 4, 21, 147, NULL, 32, 'Running', '00:59.0114'),
(5549, 4944, 'Chip Ganassi Racing', '8', 5, 23, 147, NULL, 30, 'Running', '00:58.8042'),
(5549, 4915, 'Arrow McLaren', '6', 6, 18, 147, NULL, 28, 'Running', '00:58.9947'),
(5549, 3628, 'Chip Ganassi Racing', '9', 7, 13, 147, NULL, 26, 'Running', '00:58.8756'),
(5549, 4215, 'Team Penske', '2', 8, 14, 147, NULL, 24, 'Running', '00:59.1804'),
(5549, 4967, 'A.J. Foyt Enterprises', '4', 9, 11, 147, NULL, 22, 'Running', '00:59.2109'),
(5549, 4935, 'Dale Coyne Racing', '18', 10, 19, 147, NULL, 20, 'Running', '00:59.1661'),
(5549, 4995, 'Rahal Letterman Lanigan Racing', '47', 11, 24, 147, NULL, 19, 'Running', '00:58.8516'),
(5549, 4587, 'ECR', '20', 12, 15, 147, NULL, 18, 'Running', '00:59.0011'),
(5549, 3668, 'Rahal Letterman Lanigan Racing', '15', 13, 20, 147, 12, 18, 'Running', '00:58.8872'),
(5549, 4920, 'ECR', '21', 14, 4, 146, NULL, 16, 'Running', '00:59.1282'),
(5549, 4979, 'Dale Coyne Racing', '19', 15, 8, 146, NULL, 15, 'Running', '00:59.0191'),
(5549, 4559, 'Arrow McLaren', '5', 16, 7, 146, NULL, 14, 'Running', '00:59.3916'),
(5549, 4948, 'Meyer Shank w/ Curb-Agajanian', '66', 17, 5, 146, NULL, 13, 'Running', '00:59.1687'),
(5549, 4949, 'Rahal Letterman Lanigan Racing', '45', 18, 16, 146, NULL, 12, 'Running', '00:59.2556'),
(5549, 4588, 'Meyer Shank w/ Curb-Agajanian', '60', 19, 10, 146, NULL, 11, 'Running', '00:59.1886'),
(5549, 4931, 'Chip Ganassi Racing', '10', 20, 1, 144, NULL, 11, 'Running', '00:58.5175'),
(5549, 4897, 'A.J. Foyt Enterprises', '14', 21, 25, 132, NULL, 9, 'Retired', '00:59.3017'),
(5549, 4932, 'Team Penske', '3', 22, 3, 128, 3, 9, 'Contact', '00:58.7462'),
(5549, 4614, 'Juncos Hollinger Racing', '76', 23, 17, 43, NULL, 7, 'Contact', '00:59.5898'),
(5549, 4636, 'Team Penske', '12', 24, 6, 35, NULL, 6, 'Contact', '00:59.4677'),
(5549, 4613, 'Juncos Hollinger Racing', '77', 25, 22, 35, NULL, 5, 'Contact', '00:59.9331'),
(5521, 4559, 'Arrow McLaren', '5', 1, 2, 250, 55, 51, 'Running', '00:23.8133'),
(5521, 4932, 'Team Penske', '3', 2, 8, 250, 28, 41, 'Running', '00:24.0278'),
(5521, 4938, 'Arrow McLaren', '7', 3, 11, 250, NULL, 35, 'Running', '00:23.8127'),
(5521, 4636, 'Team Penske', '12', 4, 14, 250, NULL, 32, 'Running', '00:23.8236'),
(5521, 4931, 'Chip Ganassi Racing', '10', 5, 1, 250, 115, 34, 'Running', '00:23.4287'),
(5521, 4623, 'Andretti Global w/ Curb-Agajanian', '27', 6, 24, 250, NULL, 28, 'Running', '00:24.2739'),
(5521, 4614, 'Juncos Hollinger Racing', '76', 7, 12, 250, 25, 27, 'Running', '00:23.9864'),
(5521, 4920, 'ECR', '21', 8, 17, 250, 2, 25, 'Running', '00:24.0731'),
(5521, 4905, 'Andretti Global', '28', 9, 13, 250, NULL, 22, 'Running', '00:24.1647'),
(5521, 4949, 'Rahal Letterman Lanigan Racing', '45', 10, 6, 250, NULL, 20, 'Running', '00:24.0195'),
(5521, 4587, 'ECR', '20', 11, 16, 249, NULL, 19, 'Running', '00:23.9364'),
(5521, 4897, 'A.J. Foyt Enterprises', '14', 12, 22, 249, NULL, 18, 'Running', '00:23.9912'),
(5521, 4995, 'Rahal Letterman Lanigan Racing', '47', 13, 4, 249, NULL, 17, 'Running', '00:24.1012'),
(5521, 3667, 'Andretti Global', '26', 14, 5, 249, 19, 17, 'Running', '00:23.7107'),
(5521, 3628, 'Chip Ganassi Racing', '9', 15, 10, 249, 1, 16, 'Running', '00:24.3913'),
(5521, 4948, 'Meyer Shank w/ Curb-Agajanian', '66', 16, 9, 249, NULL, 14, 'Running', '00:24.2222'),
(5521, 4915, 'Arrow McLaren', '6', 17, 25, 249, NULL, 13, 'Running', '00:24.4433'),
(5521, 4613, 'Juncos Hollinger Racing', '77', 18, 23, 248, NULL, 12, 'Running', '00:24.3354'),
(5521, 4944, 'Chip Ganassi Racing', '8', 19, 18, 248, NULL, 11, 'Running', '00:24.4706'),
(5521, 4588, 'Meyer Shank w/ Curb-Agajanian', '60', 20, 7, 248, NULL, 10, 'Running', '00:24.1654'),
(5521, 4979, 'Dale Coyne Racing', '19', 21, 15, 248, NULL, 9, 'Running', '00:24.3263'),
(5521, 3668, 'Rahal Letterman Lanigan Racing', '15', 22, 19, 247, NULL, 8, 'Running', '00:24.2513'),
(5521, 4967, 'A.J. Foyt Enterprises', '4', 23, 21, 246, NULL, 7, 'Running', '00:24.6747'),
(5521, 4935, 'Dale Coyne Racing', '18', 24, 20, 155, NULL, 6, 'Contact', '00:24.0914'),
(5521, 4215, 'Team Penske', '2', 25, 3, 150, 5, 6, 'Contact', '00:23.7750'),
(5522, 4559, 'Arrow McLaren', '5', 1, 1, 250, 119, 53, 'Running', '00:22.9156'),
(5522, 4636, 'Team Penske', '12', 2, 12, 250, 93, 41, 'Running', '00:23.6280'),
(5522, 4614, 'Juncos Hollinger Racing', '76', 3, 24, 250, NULL, 35, 'Running', '00:23.8770'),
(5522, 4932, 'Team Penske', '3', 4, 10, 250, NULL, 33, 'Running', '00:23.7788'),
(5522, 4920, 'ECR', '21', 5, 18, 250, 1, 31, 'Running', '00:23.7404'),
(5522, 4938, 'Arrow McLaren', '7', 6, 7, 250, 1, 29, 'Running', '00:23.7368'),
(5522, 4215, 'Team Penske', '2', 7, 2, 250, NULL, 26, 'Running', '00:23.2410'),
(5522, 4905, 'Andretti Global', '28', 8, 14, 250, NULL, 24, 'Running', '00:23.9023'),
(5522, 4948, 'Meyer Shank w/ Curb-Agajanian', '66', 9, 16, 250, NULL, 22, 'Running', '00:24.1911'),
(5522, 4931, 'Chip Ganassi Racing', '10', 10, 11, 250, NULL, 20, 'Running', '00:23.4720'),
(5522, 4949, 'Rahal Letterman Lanigan Racing', '45', 11, 6, 250, NULL, 19, 'Running', '00:23.9266'),
(5522, 4995, 'Rahal Letterman Lanigan Racing', '47', 12, 13, 250, NULL, 18, 'Running', '00:23.8124'),
(5522, 4915, 'Arrow McLaren', '6', 13, 23, 250, NULL, 17, 'Running', '00:24.0558'),
(5522, 4587, 'ECR', '20', 14, 8, 250, NULL, 16, 'Running', '00:23.8447'),
(5522, 4623, 'Andretti Global w/ Curb-Agajanian', '27', 15, 21, 250, NULL, 15, 'Running', '00:24.1269'),
(5522, 4944, 'Chip Ganassi Racing', '8', 16, 17, 250, NULL, 14, 'Running', '00:24.0460'),
(5522, 4588, 'Meyer Shank w/ Curb-Agajanian', '60', 17, 5, 250, 30, 14, 'Running', '00:23.3442'),
(5522, 3628, 'Chip Ganassi Racing', '9', 18, 15, 249, NULL, 12, 'Running', '00:23.9593'),
(5522, 4935, 'Dale Coyne Racing', '18', 19, 9, 249, 1, 12, 'Running', '00:23.6435'),
(5522, 4897, 'A.J. Foyt Enterprises', '14', 20, 22, 248, NULL, 10, 'Running', '00:23.8916'),
(5522, 4979, 'Dale Coyne Racing', '19', 21, 4, 248, 2, 10, 'Running', '00:23.9285'),
(5522, 4613, 'Juncos Hollinger Racing', '77', 22, 25, 248, NULL, 8, 'Running', '00:23.7990'),
(5522, 3668, 'Rahal Letterman Lanigan Racing', '15', 23, 19, 246, NULL, 7, 'Running', '00:24.4196'),
(5522, 4967, 'A.J. Foyt Enterprises', '4', 24, 20, 211, NULL, 6, 'Contact', '00:24.2825'),
(5522, 3667, 'Andretti Global', '26', 25, 3, 199, 3, 6, 'Contact', '00:23.7557'),
(5519, 4932, 'Team Penske', '3', 1, 1, 95, 87, 54, 'Running', '01:11.7233'),
(5519, 4623, 'Andretti Global w/ Curb-Agajanian', '27', 2, 6, 95, NULL, 40, 'Running', '01:11.8636'),
(5519, 4587, 'ECR', '20', 3, 4, 95, 4, 36, 'Running', '01:12.1538'),
(5519, 4588, 'Meyer Shank w/ Curb-Agajanian', '60', 4, 3, 95, 2, 33, 'Running', '01:12.1089'),
(5519, 4636, 'Team Penske', '12', 5, 5, 95, NULL, 30, 'Running', '01:12.1923'),
(5519, 4938, 'Arrow McLaren', '7', 6, 11, 95, NULL, 28, 'Running', '01:12.4297'),
(5519, 4948, 'Meyer Shank w/ Curb-Agajanian', '66', 7, 8, 95, 2, 27, 'Running', '01:12.5443'),
(5519, 4931, 'Chip Ganassi Racing', '10', 8, 2, 95, NULL, 24, 'Running', '01:11.8433'),
(5519, 4905, 'Andretti Global', '28', 9, 14, 95, NULL, 22, 'Running', '01:12.5819'),
(5519, 4944, 'Chip Ganassi Racing', '8', 10, 7, 95, NULL, 20, 'Running', '01:12.3399'),
(5519, 4559, 'Arrow McLaren', '5', 11, 10, 95, NULL, 19, 'Running', '01:12.6425'),
(5519, 4897, 'A.J. Foyt Enterprises', '14', 12, 21, 95, NULL, 18, 'Running', '01:12.6609'),
(5519, 3667, 'Andretti Global', '26', 13, 12, 95, NULL, 17, 'Running', '01:12.6580'),
(5519, 4949, 'Rahal Letterman Lanigan Racing', '45', 14, 9, 95, NULL, 16, 'Running', '01:12.7290'),
(5519, 4215, 'Team Penske', '2', 15, 20, 95, NULL, 15, 'Running', '01:12.4379'),
(5519, 4614, 'Juncos Hollinger Racing', '76', 16, 19, 95, NULL, 14, 'Running', '01:11.6544'),
(5519, 3628, 'Chip Ganassi Racing', '9', 17, 16, 95, NULL, 13, 'Running', '01:11.8153'),
(5519, 4935, 'Dale Coyne Racing', '18', 18, 23, 95, NULL, 12, 'Running', '01:12.9916'),
(5519, 3668, 'Rahal Letterman Lanigan Racing', '15', 19, 22, 95, NULL, 11, 'Running', '01:12.6579'),
(5519, 4967, 'A.J. Foyt Enterprises', '4', 20, 18, 95, NULL, 10, 'Running', '01:12.3361'),
(5519, 4920, 'ECR', '21', 21, 17, 95, NULL, 9, 'Running', '01:12.0907'),
(5519, 4995, 'Rahal Letterman Lanigan Racing', '47', 22, 13, 95, NULL, 8, 'Running', '01:12.5405'),
(5519, 4613, 'Juncos Hollinger Racing', '77', 23, 25, 94, NULL, 7, 'Running', '01:11.8261'),
(5519, 4915, 'Arrow McLaren', '6', 24, 15, 94, NULL, 6, 'Running', '01:12.5097'),
(5519, 4979, 'Dale Coyne Racing', '19', 25, 24, 0, NULL, 5, 'Contact', 'No Time');

-- Los identificadores oficiales no se confunden con dorsales ni códigos FIA.
ALTER TABLE public.piloto ADD COLUMN IF NOT EXISTS codigo_fuente text;
ALTER TABLE public.equipo ADD COLUMN IF NOT EXISTS codigo_fuente text;
ALTER TABLE public.circuito ADD COLUMN IF NOT EXISTS codigo_fuente text;
ALTER TABLE public.grandes_premios ADD COLUMN IF NOT EXISTS codigo_fuente text;
ALTER TABLE public.grandes_premios ADD COLUMN IF NOT EXISTS ronda smallint;
ALTER TABLE public.grandes_premios ADD COLUMN IF NOT EXISTS fuente_oficial text;
ALTER TABLE public.resultados ADD COLUMN IF NOT EXISTS equipo_id integer REFERENCES public.equipo(id_equipo);
ALTER TABLE public.resultados ADD COLUMN IF NOT EXISTS estado_resultado varchar(15);
ALTER TABLE public.resultados ADD COLUMN IF NOT EXISTS numero_carrera smallint;
ALTER TABLE public.resultados ADD COLUMN IF NOT EXISTS vueltas_lideradas smallint;
CREATE UNIQUE INDEX IF NOT EXISTS f1_piloto_source_uq ON public.piloto(codigo_fuente);
CREATE UNIQUE INDEX IF NOT EXISTS f1_equipo_source_uq ON public.equipo(codigo_fuente);
CREATE UNIQUE INDEX IF NOT EXISTS f1_circuito_source_uq ON public.circuito(codigo_fuente);
CREATE UNIQUE INDEX IF NOT EXISTS f1_gp_source_uq ON public.grandes_premios(codigo_fuente);

CREATE TABLE IF NOT EXISTS public.temporadas_categoria (
 id_categoria integer NOT NULL REFERENCES public.categoria(id_categoria),
 temporada_id integer NOT NULL REFERENCES public.temporada(id_temporada),
 finalizada boolean NOT NULL DEFAULT false,
 clasificacion_verificada boolean NOT NULL DEFAULT false,
 fuente text,
 PRIMARY KEY(id_categoria,temporada_id)
);
CREATE TABLE IF NOT EXISTS public.clasificacion_pilotos_oficial (
 id_categoria integer NOT NULL REFERENCES public.categoria(id_categoria),
 temporada_id integer NOT NULL REFERENCES public.temporada(id_temporada),
 piloto_id integer NOT NULL REFERENCES public.piloto(id_piloto),
 posicion integer NOT NULL CHECK(posicion>0),
 puntos numeric(10,2) NOT NULL,
 fuente text NOT NULL,
 PRIMARY KEY(id_categoria,temporada_id,piloto_id)
);
CREATE TABLE IF NOT EXISTS public.reglas_puntuacion_categoria (
 id_categoria integer NOT NULL REFERENCES public.categoria(id_categoria),
 anio smallint NOT NULL,
 tipo_carrera varchar(12) NOT NULL CHECK(tipo_carrera IN ('GP','SP')),
 puntos_posiciones numeric[] NOT NULL,
 puntos_pole numeric(5,2) NOT NULL,
 puntos_vuelta_rapida numeric(5,2) NOT NULL,
 sprints_por_ronda smallint NOT NULL,
 fuente text NOT NULL,
 PRIMARY KEY(id_categoria,anio,tipo_carrera)
);
ALTER TABLE public.reglas_puntuacion_categoria ADD COLUMN IF NOT EXISTS puntos_liderar_vuelta numeric(5,2);
ALTER TABLE public.reglas_puntuacion_categoria ADD COLUMN IF NOT EXISTS puntos_mas_vueltas_lideradas numeric(5,2);
ALTER TABLE public.reglas_puntuacion_categoria ADD COLUMN IF NOT EXISTS puntos_clasificacion_especial numeric[];
ALTER TABLE public.temporadas_categoria ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.clasificacion_pilotos_oficial ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.reglas_puntuacion_categoria ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON public.temporadas_categoria, public.clasificacion_pilotos_oficial,
 public.reglas_puntuacion_categoria FROM PUBLIC, anon, authenticated;

-- F2 reserva el ID 2 en sus migraciones. Reutilizar IndyCar si ya existe.
LOCK TABLE public.categoria IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF (SELECT count(*) FROM public.categoria WHERE lower(trim(nombre))='indycar') > 1 THEN
   RAISE EXCEPTION 'Existen varias categorías IndyCar';
 END IF;
END $$;
INSERT INTO public.categoria(id_categoria,nombre)
SELECT GREATEST(2, (SELECT MAX(id_categoria) FROM public.categoria)) + 1, 'IndyCar'
WHERE NOT EXISTS (SELECT 1 FROM public.categoria WHERE lower(trim(nombre))='indycar');
SELECT setval(pg_get_serial_sequence('public.categoria','id_categoria'),
 GREATEST((SELECT max(id_categoria) FROM public.categoria),
          COALESCE(pg_sequence_last_value(pg_get_serial_sequence('public.categoria','id_categoria')::regclass),1)));
INSERT INTO public.temporada(anio) VALUES (2026) ON CONFLICT(anio) DO NOTHING;
CREATE TEMP TABLE indy_context ON COMMIT DROP AS
 SELECT c.id_categoria, t.id_temporada
 FROM public.categoria c CROSS JOIN public.temporada t
 WHERE lower(trim(c.nombre))='indycar' AND t.anio=2026;

INSERT INTO public.reglas_puntuacion_categoria (
 id_categoria, anio, tipo_carrera, puntos_posiciones, puntos_pole, puntos_vuelta_rapida,
 sprints_por_ronda, fuente, puntos_liderar_vuelta, puntos_mas_vueltas_lideradas, puntos_clasificacion_especial)
SELECT id_categoria, 2026, 'GP',
 ARRAY[50,40,35,32,30,28,26,24,22,20,19,18,17,16,15,14,13,12,11,10,9,8,7,6,5,5,5,5,5,5,5,5,5],
 1, 0, 0, 'https://epaddock.indycar.com/docs/default-source/rules-regulations-and-policies/2026-indycar-rulebook.pdf#page=55',
 1, 2, ARRAY[12,11,10,9,8,7,6,5,4,3,2,1]
FROM indy_context
ON CONFLICT (id_categoria,anio,tipo_carrera) DO UPDATE
 SET puntos_posiciones=excluded.puntos_posiciones, puntos_pole=excluded.puntos_pole,
     puntos_vuelta_rapida=excluded.puntos_vuelta_rapida, sprints_por_ronda=excluded.sprints_por_ronda,
     fuente=excluded.fuente, puntos_liderar_vuelta=excluded.puntos_liderar_vuelta,
     puntos_mas_vueltas_lideradas=excluded.puntos_mas_vueltas_lideradas,
     puntos_clasificacion_especial=excluded.puntos_clasificacion_especial;

INSERT INTO public.piloto(codigo_fuente,nombre,apellido,nacionalidad,id_categoria)
SELECT 'indycar:driver:'||d.source_id,d.nombre,d.apellido,d.pais,c.id_categoria
FROM indy_drivers d CROSS JOIN indy_context c
ON CONFLICT(codigo_fuente) DO NOTHING;

INSERT INTO public.equipo(codigo_fuente,nombre,id_categoria)
SELECT DISTINCT 'indycar:team:'||r.equipo,r.equipo,c.id_categoria
FROM indy_results r CROSS JOIN indy_context c
ON CONFLICT(id_categoria,nombre) DO NOTHING;
INSERT INTO public.circuito(codigo_fuente,nombre,ciudad,pais)
SELECT 'indycar:track:'||slug,nombre,ciudad,pais FROM indy_tracks
ON CONFLICT(nombre) DO NOTHING;

CREATE TEMP TABLE indy_pilotos ON COMMIT DROP AS
SELECT d.*, p.id_piloto FROM indy_drivers d
JOIN public.piloto p ON p.codigo_fuente='indycar:driver:'||d.source_id
JOIN indy_context c ON c.id_categoria=p.id_categoria;
CREATE TEMP TABLE indy_equipos ON COMMIT DROP AS
SELECT e.id_equipo,e.nombre FROM public.equipo e JOIN indy_context c USING(id_categoria);

INSERT INTO public.equipos_temporada(equipo_id,temporada_id,register_name)
SELECT e.id_equipo,c.id_temporada,e.nombre FROM indy_equipos e CROSS JOIN indy_context c
WHERE EXISTS (SELECT 1 FROM indy_results r WHERE r.equipo=e.nombre)
ON CONFLICT(equipo_id,temporada_id) DO NOTHING;
INSERT INTO public.pilotos_temporada(piloto_id,equipo_id,temporada_id,numero)
SELECT DISTINCT ON (p.id_piloto) p.id_piloto,e.id_equipo,c.id_temporada,r.numero::smallint
FROM indy_results r JOIN indy_races g USING(event_id)
JOIN indy_pilotos p ON p.source_id=r.driver_id
JOIN indy_equipos e ON e.nombre=r.equipo CROSS JOIN indy_context c
ORDER BY p.id_piloto,g.ronda DESC
ON CONFLICT(piloto_id,temporada_id) DO UPDATE SET equipo_id=excluded.equipo_id,numero=excluded.numero;

INSERT INTO public.grandes_premios(codigo_fuente,nombre_oficial,fecha,circuito_id,temporada_id,
 vueltas_totales,tipo_carrera,id_categoria,estado_gp,ronda,fuente_oficial)
SELECT 'indycar:event:'||g.event_id,g.nombre,g.fecha,t.id_circuito,c.id_temporada,
 g.vueltas,'GP',c.id_categoria,'V',g.ronda,
 'https://www.indycar.com/api/results/EventsSessionDetails?id='||g.session_id
FROM indy_races g JOIN indy_tracks s ON s.slug=g.track
JOIN public.circuito t ON t.nombre=s.nombre CROSS JOIN indy_context c
ORDER BY g.ronda
ON CONFLICT(codigo_fuente) DO UPDATE SET nombre_oficial=excluded.nombre_oficial,
 fecha=excluded.fecha,circuito_id=excluded.circuito_id,vueltas_totales=excluded.vueltas_totales,
 estado_gp=excluded.estado_gp,ronda=excluded.ronda,fuente_oficial=excluded.fuente_oficial
WHERE grandes_premios.id_categoria=excluded.id_categoria AND grandes_premios.temporada_id=excluded.temporada_id;

INSERT INTO public.resultados(grand_prix_id,piloto_id,equipo_id,posicion_final,posicion_inicio,
 vueltas_completadas,puntos_obtenidos,estado_resultado,numero_carrera,vueltas_lideradas)
SELECT g.id_gp,p.id_piloto,e.id_equipo,r.posicion,r.salida,r.vueltas,r.puntos,r.estado,
 r.numero::smallint,r.vueltas_lideradas
FROM indy_results r JOIN public.grandes_premios g ON g.codigo_fuente='indycar:event:'||r.event_id
JOIN indy_context c ON c.id_categoria=g.id_categoria AND c.id_temporada=g.temporada_id
JOIN indy_pilotos p ON p.source_id=r.driver_id JOIN indy_equipos e ON e.nombre=r.equipo
ON CONFLICT(grand_prix_id,piloto_id) DO UPDATE SET equipo_id=excluded.equipo_id,
 posicion_final=excluded.posicion_final,posicion_inicio=excluded.posicion_inicio,
 vueltas_completadas=excluded.vueltas_completadas,puntos_obtenidos=excluded.puntos_obtenidos,
 estado_resultado=excluded.estado_resultado,numero_carrera=excluded.numero_carrera,
 vueltas_lideradas=excluded.vueltas_lideradas;

DO $$
BEGIN
 IF (SELECT count(*) FROM indy_pilotos)<>33 OR
    (SELECT count(*) FROM public.grandes_premios g JOIN indy_context c
     ON c.id_categoria=g.id_categoria AND c.id_temporada=g.temporada_id
     JOIN indy_races s ON g.codigo_fuente='indycar:event:'||s.event_id)<>18 OR
    (SELECT count(*) FROM public.resultados r JOIN public.grandes_premios g ON g.id_gp=r.grand_prix_id
     JOIN indy_context c ON c.id_categoria=g.id_categoria AND c.id_temporada=g.temporada_id
     JOIN indy_races s ON g.codigo_fuente='indycar:event:'||s.event_id)<>458 OR
    EXISTS (
     SELECT 1 FROM indy_pilotos p CROSS JOIN indy_context c
     LEFT JOIN LATERAL (
      SELECT SUM(r.puntos_obtenidos) AS puntos FROM public.resultados r
      JOIN public.grandes_premios g ON g.id_gp=r.grand_prix_id
      JOIN indy_races s ON g.codigo_fuente='indycar:event:'||s.event_id
      WHERE r.piloto_id=p.id_piloto AND g.id_categoria=c.id_categoria AND g.temporada_id=c.id_temporada
     ) tot ON true WHERE p.puntos IS DISTINCT FROM tot.puntos
    ) THEN
   RAISE EXCEPTION 'La carga de IndyCar 2026 no coincide con los resultados y el campeonato oficiales';
 END IF;
END $$;

INSERT INTO public.clasificacion_pilotos_oficial(id_categoria,temporada_id,piloto_id,posicion,puntos,fuente)
SELECT c.id_categoria,c.id_temporada,p.id_piloto,p.posicion,p.puntos,'https://www.indycar.com/standings/2026'
FROM indy_pilotos p CROSS JOIN indy_context c
ON CONFLICT(id_categoria,temporada_id,piloto_id) DO UPDATE SET posicion=excluded.posicion,
 puntos=excluded.puntos,fuente=excluded.fuente;

INSERT INTO public.temporadas_categoria(id_categoria,temporada_id,finalizada,clasificacion_verificada,fuente)
SELECT id_categoria,id_temporada,true,true,'https://www.indycar.com/standings/2026' FROM indy_context
ON CONFLICT(id_categoria,temporada_id) DO UPDATE SET finalizada=excluded.finalizada,
 clasificacion_verificada=excluded.clasificacion_verificada,fuente=excluded.fuente;

SELECT id_categoria,id_temporada,18 AS carreras,458 AS resultados,33 AS pilotos,17 AS trazados FROM indy_context;
COMMIT;
