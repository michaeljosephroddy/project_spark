-- Remove previous mock users and re-seed as Irish users
-- Password for all: password123
-- interest_vec indices (15): Running, Coffee, Hiking, Music, Travel, Mindfulness, Yoga, Cycling, Reading, Film, Cooking, Photography, Gaming, Art, Volunteering

DELETE FROM users WHERE email IN (
  'alice.hartley@example.com', 'ben.caldwell@example.com', 'clara.nguyen@example.com',
  'david.okafor@example.com', 'emma.fischer@example.com', 'finn.larsen@example.com',
  'grace.santos@example.com', 'hugo.moreau@example.com', 'isabel.kim@example.com',
  'jake.murphy@example.com', 'kira.petrov@example.com', 'liam.walsh@example.com',
  'maya.johansson@example.com', 'noah.brennan@example.com', 'olivia.chen@example.com',
  'patrick.burke@example.com', 'quinn.reyes@example.com', 'rosa.makinen@example.com',
  'sam.obrien@example.com', 'tara.dubois@example.com',
  'conor.osullivan@example.com', 'aisling.fitzgerald@example.com', 'eoin.mccarthy@example.com',
  'roisin.connolly@example.com', 'fergus.nolan@example.com', 'caoimhe.brennan@example.com',
  'tadhg.oconnor@example.com', 'sorcha.higgins@example.com', 'cillian.power@example.com',
  'meadhbh.gallagher@example.com', 'ruairi.quinn@example.com', 'clodagh.sheridan@example.com',
  'diarmuid.flanagan@example.com', 'sinead.molloy@example.com', 'lorcan.bourke@example.com',
  'aoibhinn.moran@example.com', 'cathal.donoghue@example.com', 'deirdre.hennessy@example.com',
  'fiachra.odwyer@example.com', 'brid.keane@example.com'
);

INSERT INTO users (first_name, last_name, email, password_hash, city, country, sober_since, lat, lng, discovery_radius_km, interest_vec) VALUES
('Conor',    'O''Sullivan', 'conor.osullivan@example.com',   '$2b$10$xw5PknoOR.sV/jPfyl1JHOohraUEpt249fFAXvmZlkfzRsNjVY8Ie', 'Cork',      'Ireland', '2021-03-15', 51.896893, -8.486316, 50, '{0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.5848,0.0,0.0,0.4701,0.0,0.0,0.3084,0.5848}'),
('Aisling',  'Fitzgerald',  'aisling.fitzgerald@example.com','$2b$10$xw5PknoOR.sV/jPfyl1JHOohraUEpt249fFAXvmZlkfzRsNjVY8Ie', 'Dublin',    'Ireland', '2020-01-01', 53.349804, -6.260310, 30, '{0.0,0.5848,0.0,0.4701,0.0,0.3084,0.0,0.0,0.5848,0.0,0.0,0.0,0.0,0.0,0.0}'),
('Eoin',     'McCarthy',    'eoin.mccarthy@example.com',     '$2b$10$xw5PknoOR.sV/jPfyl1JHOohraUEpt249fFAXvmZlkfzRsNjVY8Ie', 'Galway',    'Ireland', '2022-06-10', 53.276685, -9.045096, 40, '{0.0,0.0,0.4877,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.3953,0.4877,0.0,0.6067}'),
('Roisin',   'Connolly',    'roisin.connolly@example.com',   '$2b$10$xw5PknoOR.sV/jPfyl1JHOohraUEpt249fFAXvmZlkfzRsNjVY8Ie', 'Limerick',  'Ireland', '2019-11-20', 52.663800, -8.626700, 50, '{0.0,0.0,0.0,0.0,0.0,0.0,0.2815,0.0,0.0,0.0,0.5360,0.4345,0.0,0.6668,0.0}'),
('Fergus',   'Nolan',       'fergus.nolan@example.com',      '$2b$10$xw5PknoOR.sV/jPfyl1JHOohraUEpt249fFAXvmZlkfzRsNjVY8Ie', 'Waterford', 'Ireland', '2023-02-14', 52.259300, -7.110100, 50, '{0.5848,0.0,0.0,0.0,0.0,0.5848,0.0,0.0,0.3084,0.4701,0.0,0.0,0.0,0.0,0.0}'),
('Caoimhe',  'Brennan',     'caoimhe.brennan@example.com',   '$2b$10$xw5PknoOR.sV/jPfyl1JHOohraUEpt249fFAXvmZlkfzRsNjVY8Ie', 'Kilkenny',  'Ireland', '2020-07-04', 52.993279, -6.981844, 60, '{0.0,0.0,0.7593,0.0,0.0,0.0,0.3206,0.4004,0.4004,0.0,0.0,0.0,0.0,0.0,0.0}'),
('Tadhg',    'O''Connor',   'tadhg.oconnor@example.com',     '$2b$10$xw5PknoOR.sV/jPfyl1JHOohraUEpt249fFAXvmZlkfzRsNjVY8Ie', 'Sligo',     'Ireland', '2021-09-30', 54.269700, -8.469400, 50, '{0.6362,0.0,0.0,0.0,0.0,0.0,0.2686,0.0,0.0,0.5114,0.5114,0.0,0.0,0.0,0.0}'),
('Sorcha',   'Higgins',     'sorcha.higgins@example.com',    '$2b$10$xw5PknoOR.sV/jPfyl1JHOohraUEpt249fFAXvmZlkfzRsNjVY8Ie', 'Athlone',   'Ireland', '2018-04-22', 53.430401, -7.941021, 50, '{0.0,0.0,0.0,0.0,0.5399,0.0,0.0,0.3542,0.0,0.5399,0.5399,0.0,0.0,0.0,0.0}'),
('Cillian',  'Power',       'cillian.power@example.com',     '$2b$10$xw5PknoOR.sV/jPfyl1JHOohraUEpt249fFAXvmZlkfzRsNjVY8Ie', 'Drogheda',  'Ireland', '2022-12-01', 53.142826, -7.064399, 40, '{0.0,0.0,0.5950,0.4783,0.0,0.0,0.2512,0.0,0.0,0.0,0.0,0.0,0.0,0.5950,0.0}'),
('Meadhbh',  'Gallagher',   'meadhbh.gallagher@example.com', '$2b$10$xw5PknoOR.sV/jPfyl1JHOohraUEpt249fFAXvmZlkfzRsNjVY8Ie', 'Dundalk',   'Ireland', '2020-05-17', 53.717900, -6.356900, 50, '{0.0,0.6238,0.0,0.0,0.5014,0.0,0.0,0.3289,0.0,0.0,0.0,0.0,0.5014,0.0,0.0}'),
('Ruairi',   'Quinn',       'ruairi.quinn@example.com',      '$2b$10$xw5PknoOR.sV/jPfyl1JHOohraUEpt249fFAXvmZlkfzRsNjVY8Ie', 'Tralee',    'Ireland', '2021-08-08', 52.267500, -9.703500, 35, '{0.0,0.0,0.0,0.0,0.5245,0.6525,0.0,0.0,0.3441,0.0,0.0,0.4252,0.0,0.0,0.0}'),
('Clodagh',  'Sheridan',    'clodagh.sheridan@example.com',  '$2b$10$xw5PknoOR.sV/jPfyl1JHOohraUEpt249fFAXvmZlkfzRsNjVY8Ie', 'Ennis',     'Ireland', '2019-06-25', 52.840022, -6.927866, 50, '{0.0,0.0,0.0,0.4160,0.0,0.0,0.2695,0.2695,0.2695,0.0,0.0,0.4160,0.4160,0.5130,0.0}'),
('Diarmuid', 'Flanagan',    'diarmuid.flanagan@example.com', '$2b$10$xw5PknoOR.sV/jPfyl1JHOohraUEpt249fFAXvmZlkfzRsNjVY8Ie', 'Mullingar', 'Ireland', '2023-01-01', 53.524900, -7.340400, 50, '{0.0,0.5549,0.0,0.0,0.4499,0.0,0.0,0.0,0.2914,0.4499,0.4499,0.0,0.0,0.0,0.0}'),
('Sinead',   'Molloy',      'sinead.molloy@example.com',     '$2b$10$xw5PknoOR.sV/jPfyl1JHOohraUEpt249fFAXvmZlkfzRsNjVY8Ie', 'Tullamore', 'Ireland', '2020-10-10', 52.654245, -7.244605, 50, '{0.0,0.0,0.0,0.6841,0.0,0.0,0.3593,0.4488,0.4488,0.0,0.0,0.0,0.0,0.0,0.0}'),
('Lorcan',   'Bourke',      'lorcan.bourke@example.com',     '$2b$10$xw5PknoOR.sV/jPfyl1JHOohraUEpt249fFAXvmZlkfzRsNjVY8Ie', 'Naas',      'Ireland', '2021-04-05', 53.219100, -6.667000, 60, '{0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.5848,0.0,0.3084,0.0,0.4701,0.0,0.5848,0.0}'),
('Aoibhinn', 'Moran',       'aoibhinn.moran@example.com',    '$2b$10$xw5PknoOR.sV/jPfyl1JHOohraUEpt249fFAXvmZlkfzRsNjVY8Ie', 'Bray',      'Ireland', '2017-12-31', 53.203300, -6.098500, 50, '{0.4877,0.0,0.0,0.3953,0.0,0.0,0.0,0.0,0.6067,0.0,0.0,0.4877,0.0,0.0,0.0}'),
('Cathal',   'Donoghue',    'cathal.donoghue@example.com',   '$2b$10$xw5PknoOR.sV/jPfyl1JHOohraUEpt249fFAXvmZlkfzRsNjVY8Ie', 'Navan',     'Ireland', '2022-03-20', 53.652900, -6.680600, 50, '{0.5014,0.0,0.6238,0.0,0.0,0.0,0.0,0.3289,0.0,0.0,0.0,0.0,0.5014,0.0,0.0}'),
('Deirdre',  'Hennessy',    'deirdre.hennessy@example.com',  '$2b$10$xw5PknoOR.sV/jPfyl1JHOohraUEpt249fFAXvmZlkfzRsNjVY8Ie', 'Carlow',    'Ireland', '2020-02-28', 52.840800, -6.926100, 45, '{0.0,0.0,0.0,0.0,0.6067,0.4877,0.0,0.0,0.0,0.3953,0.0,0.0,0.0,0.4877,0.0}'),
('Fiachra',  'O''Dwyer',    'fiachra.odwyer@example.com',    '$2b$10$xw5PknoOR.sV/jPfyl1JHOohraUEpt249fFAXvmZlkfzRsNjVY8Ie', 'Wexford',   'Ireland', '2021-07-19', 52.336300, -6.457200, 50, '{0.3206,0.0,0.4004,0.0,0.0,0.0,0.0,0.7593,0.0,0.0,0.0,0.4004,0.0,0.0,0.0}'),
('Brid',     'Keane',       'brid.keane@example.com',        '$2b$10$xw5PknoOR.sV/jPfyl1JHOohraUEpt249fFAXvmZlkfzRsNjVY8Ie', 'Killarney', 'Ireland', '2019-09-09', 52.059800, -9.504400, 55, '{0.0,0.4701,0.0,0.3084,0.5848,0.0,0.0,0.0,0.0,0.5848,0.0,0.0,0.0,0.0,0.4701}');
