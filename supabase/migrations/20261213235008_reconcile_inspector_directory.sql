-- Reconcile the inspector directory. Add the inspector role to existing contacts where possible and insert missing contacts without deleting other records.
WITH source (source_id, nombre, empresa, provincia, telefono, zona, notas) AS (
  VALUES
  (1, 'Yasireth Yuleika Arauz Ibarra', 'Taller Hermanos Arauz 6871-9698', 'Bocas del Toro', '6817-5181', 'Changuinola', 'Contacto de empresa: Leonidas|POR COTIZACIÓN / ASIGNACIÓN MANUAL|Tarifas de inspección: Isla Colón $150 · Rambala $115 · Chiriquí Grande $115 · Changuinola $75'),
  (2, 'Roberto Arauz', 'Taller Hermanos Arauz 6871-9698', 'Bocas del Toro', '6686-2011', 'Changuinola', 'Contacto de empresa: Leonidas|POR COTIZACIÓN / ASIGNACIÓN MANUAL|Tarifas de inspección: Isla Colón $150 · Rambala $115 · Chiriquí Grande $115 · Changuinola $75'),
  (3, 'Jesus Ortiz', 'Taller Hermanos Arauz 6871-9698', 'Bocas del Toro', '6856-8161', 'Changuinola', 'Contacto de empresa: Leonidas|POR COTIZACIÓN / ASIGNACIÓN MANUAL|Tarifas de inspección: Isla Colón $150 · Rambala $115 · Chiriquí Grande $115 · Changuinola $75'),
  (4, 'Alexander Ortiz', 'Taller Hermanos Arauz 6871-9698', 'Bocas del Toro', '6696-3462', 'Changuinola', 'Contacto de empresa: Leonidas|POR COTIZACIÓN / ASIGNACIÓN MANUAL|Tarifas de inspección: Isla Colón $150 · Rambala $115 · Chiriquí Grande $115 · Changuinola $75'),
  (5, 'Leonidas Arauz', 'Taller Hermanos Arauz 6871-9698', 'Bocas del Toro', '6871-9698', 'Changuinola', 'Contacto de empresa: Leonidas|POR COTIZACIÓN / ASIGNACIÓN MANUAL|Tarifas de inspección: Isla Colón $150 · Rambala $115 · Chiriquí Grande $115 · Changuinola $75'),
  (6, 'Roman Torres', 'Taller Hermanos Arauz 6871-9698', 'Bocas del Toro', '6850-2522', 'Changuinola', 'Contacto de empresa: Leonidas|POR COTIZACIÓN / ASIGNACIÓN MANUAL|Tarifas de inspección: Isla Colón $150 · Rambala $115 · Chiriquí Grande $115 · Changuinola $75'),
  (7, 'Maynor Daniel', 'Soluciones Rayo 6288-1476', 'Bocas del Toro', '6288-1476', 'Changuinola', 'Contacto de empresa: Brian|AUTOMÁTICO|Otro teléfono: 6752-5681'),
  (8, 'Daniel Gonzalez', 'Taller de Mecánica y Grúas Romero 6691-7916', 'Bocas del Toro', '6914-2520', 'Changuinola', 'Contacto de empresa: Sr. Romero|POR COTIZACIÓN / ASIGNACIÓN MANUAL'),
  (9, 'Irvin del Cid', 'Taller de Mecánica y Grúas Romero 6691-7916', 'Bocas del Toro', '6519-1116', 'Changuinola', 'Contacto de empresa: Sr. Romero|POR COTIZACIÓN / ASIGNACIÓN MANUAL'),
  (10, 'Lilian Lineth Solórzano Ayala', 'Soluciones Rayo 6752-5681', 'Chiriquí', '6752-5681', 'David', 'Contacto de empresa: Brian|AUTOMÁTICO'),
  (11, 'Cristian Marin Romero', 'Soluciones Rayo 6752-5681', 'Chiriquí', '6623-0267', 'David', 'Contacto de empresa: Brian|AUTOMÁTICO'),
  (12, 'Maria Virginia Jimenez Romero', 'Soluciones Rayo 6752-5681', 'Chiriquí', '6990-9584', 'David', 'Contacto de empresa: Brian|AUTOMÁTICO'),
  (13, 'Fredy Oswaldo Villegas Cardona', 'Soluciones Rayo 6752-5681', 'Chiriquí', '6753-1615', 'David', 'Contacto de empresa: Brian|AUTOMÁTICO'),
  (14, 'Cristian Joel de Gracia Carrillo', 'Soluciones Rayo 6752-5681', 'Chiriquí', '6874-7629', 'David', 'Contacto de empresa: Brian|AUTOMÁTICO'),
  (15, 'Hector Selis', 'Soluciones Rayo 6752-5681', 'Chiriquí', '6685-8377', 'David', 'Contacto de empresa: Brian|AUTOMÁTICO'),
  (16, 'Rosaura Caceres', 'Soluciones Rayo 6752-5681', 'Chiriquí', '6472-5793', 'David', 'Contacto de empresa: Brian|AUTOMÁTICO'),
  (17, 'Lilian Lineth Solórzano Ayala', 'Asistencia Rajoar 6449-9829', 'Chiriquí', '6449-9829', 'David', 'Contacto de empresa: Lilia|AUTOMÁTICO|Otro teléfono: 6617-4748'),
  (18, 'Maryori Lisbeth Sanchez Gaitan', 'Asistencia Rajoar 6449-9829', 'Chiriquí', '6811-9564', 'David', 'Contacto de empresa: Lilia|AUTOMÁTICO|Otro teléfono: 6617-4748'),
  (19, 'Lida Patricia Correa Soler', 'Asistencia Rajoar 6449-9829', 'Chiriquí', '6755-4722', 'David', 'Contacto de empresa: Lilia|AUTOMÁTICO|Otro teléfono: 6617-4748'),
  (20, 'Fredy Alberto Justavino Mendez', 'Asistencia Rajoar 6449-9829', 'Chiriquí', '6842-2342', 'David', 'Contacto de empresa: Lilia|AUTOMÁTICO|Otro teléfono: 6617-4748'),
  (21, 'Alexander Sandoval Jordan', 'Asistencia Rajoar 6449-9829', 'Chiriquí', '6955-1152', 'David', 'Contacto de empresa: Lilia|AUTOMÁTICO|Otro teléfono: 6617-4748'),
  (22, 'Rafael Martin Gómez de Gracia', 'Asistencia Rajoar 6449-9829', 'Chiriquí', '6022-0329', 'David', 'Contacto de empresa: Lilia|AUTOMÁTICO|Otro teléfono: 6617-4748'),
  (23, 'Jose Quiel Gonzalez', 'Asistencia Rajoar 6449-9829', 'Chiriquí', '6892-6334', 'David', 'Contacto de empresa: Lilia|AUTOMÁTICO|Otro teléfono: 6617-4748'),
  (24, 'Jossuart Alcibiades Vega Alvarez', 'Asistencia Rajoar 6449-9829', 'Chiriquí', '6467-9123', 'David', 'Contacto de empresa: Lilia|AUTOMÁTICO|Otro teléfono: 6617-4748'),
  (25, 'Jorge Manuel Silvera Jarquin', 'Asistencia Rajoar 6449-9829', 'Chiriquí', '6668-0656', 'David', 'Contacto de empresa: Lilia|AUTOMÁTICO|Otro teléfono: 6617-4748'),
  (26, 'Efarin Pitti', 'Multiservicios Viales 6677-6591', 'Veraguas', '6047-2947', 'Atalaya', 'Contacto de empresa: Kayra|AUTOMÁTICO'),
  (27, 'Kayra Santana', 'Multiservicios Viales 6677-6591', 'Veraguas', '6677-6591', 'Atalaya', 'Contacto de empresa: Kayra|AUTOMÁTICO'),
  (28, 'Rodrigo Corro', 'Multiservicios Viales 6677-6591', 'Veraguas', '6931-8644', 'Atalaya', 'Contacto de empresa: Kayra|AUTOMÁTICO'),
  (29, 'Adelqui Velez', 'Multiservicios Viales 6677-6591', 'Veraguas', '6831-1032', 'Atalaya', 'Contacto de empresa: Kayra|AUTOMÁTICO'),
  (30, 'Jean Aguilar', 'Multiservicios Viales 6677-6591', 'Veraguas', '6591-3762', 'Atalaya', 'Contacto de empresa: Kayra|AUTOMÁTICO'),
  (31, 'Juan Aguilar', 'Multiservicios Viales 6677-6591', 'Veraguas', '6018-5213', 'Atalaya', 'Contacto de empresa: Kayra|AUTOMÁTICO'),
  (32, 'Adan Terreros', 'Multiservicios Viales 6677-6591', 'Veraguas', '6826-5793', 'Atalaya', 'Contacto de empresa: Kayra|AUTOMÁTICO'),
  (33, 'Sion Ureña', 'Multiservicios Viales 6677-6591', 'Veraguas', '6518-8305', 'Atalaya', 'Contacto de empresa: Kayra|AUTOMÁTICO'),
  (34, 'Eylly Aguilar', 'Multiservicios Viales 6677-6591', 'Veraguas', '6258-4662', 'Atalaya', 'Contacto de empresa: Kayra|AUTOMÁTICO'),
  (35, 'Boris de Gracia', 'Batista, S.A. 6627-6630', 'Veraguas', '6617-1617', 'La Peña', 'Contacto de empresa: Grace|AUTOMÁTICO'),
  (36, 'Elvis B Cruz', 'Batista, S.A. 6627-6630', 'Veraguas', '6447-1937', 'La Peña', 'Contacto de empresa: Grace|AUTOMÁTICO'),
  (37, 'Jorge Vega', 'Batista, S.A. 6627-6630', 'Veraguas', '6979-8285', 'La Peña', 'Contacto de empresa: Grace|AUTOMÁTICO'),
  (38, 'Elvis Batista A', 'Batista, S.A. 6627-6630', 'Veraguas', '6935-8529', 'La Peña', 'Contacto de empresa: Grace|AUTOMÁTICO'),
  (39, 'Demicio Martinez', 'Batista, S.A. 6627-6630', 'Veraguas', '6636-6206', 'La Peña', 'Contacto de empresa: Grace|AUTOMÁTICO'),
  (40, 'Grace Barria', 'Batista, S.A. 6627-6630', 'Veraguas', '6627-6630', 'La Peña', 'Contacto de empresa: Grace|AUTOMÁTICO'),
  (41, 'Ramón Isos Urieta', 'Grupo Isos Urieta, S.A. 6301-9226', 'Veraguas', '6301-9226', 'Atalaya', 'Contacto de empresa: Ramoncito'),
  (42, 'Ramón Isos Giono', 'Grupo Isos Urieta, S.A. 6301-9226', 'Veraguas', '6406-0044', 'Atalaya', 'Contacto de empresa: Ramoncito'),
  (43, 'Anyhia Isos', 'Grupo Isos Urieta, S.A. 6301-9226', 'Veraguas', '6281-3282', 'Atalaya', 'Contacto de empresa: Ramoncito'),
  (44, 'Vladimir Ramos', 'Grupo Isos Urieta, S.A. 6301-9226', 'Veraguas', '6587-5147', 'Atalaya', 'Contacto de empresa: Ramoncito'),
  (45, 'Miguel Rodríguez', 'Grupo Isos Urieta, S.A. 6301-9226', 'Veraguas', '6642-0140', 'Atalaya', 'Contacto de empresa: Ramoncito'),
  (46, 'Virgilio Cruz', 'Grupo Isos Urieta, S.A. 6301-9226', 'Veraguas', '6387-2376', 'Atalaya', 'Contacto de empresa: Ramoncito'),
  (47, 'Dionel Agudo', 'Grupo Isos Urieta, S.A. 6301-9226', 'Veraguas', '6738-8578', 'Atalaya', 'Contacto de empresa: Ramoncito'),
  (48, 'Henry González', 'Grupo Isos Urieta, S.A. 6301-9226', 'Veraguas', '6894-8665', 'Atalaya', 'Contacto de empresa: Ramoncito'),
  (49, 'Milcíades Escudero', 'Grupo Isos Urieta, S.A. 6301-9226', 'Veraguas', '6894-8647', 'Atalaya', 'Contacto de empresa: Ramoncito'),
  (50, 'Olfan Saldaña', 'Grupo Isos Urieta, S.A. 6301-9226', 'Veraguas', '6375-5941', 'Atalaya', 'Contacto de empresa: Ramoncito'),
  (51, 'Jonathan Mendoza', 'Grupo Isos Urieta, S.A. 6301-9226', 'Veraguas', '6320-2539', 'Atalaya', 'Contacto de empresa: Ramoncito'),
  (52, 'Ernesto Antonio Modes Patiño', 'BEZK Services 6278-3502', 'Herrera', '6278-3502', 'Chitré', 'Contacto de empresa: Ernesto|AUTOMÁTICO'),
  (53, 'Jenifer Robles', 'BEZK Services 6278-3502', 'Herrera', '6954-2639', 'Chitré', 'Contacto de empresa: Ernesto|AUTOMÁTICO'),
  (54, 'Michael Obed Gutierrez', 'BEZK Services 6278-3502', 'Herrera', '6321-1939', 'Chitré', 'Contacto de empresa: Ernesto|AUTOMÁTICO'),
  (55, 'Frederick Castillo', 'BEZK Services 6278-3502', 'Herrera', '6577-4860', 'Chitré', 'Contacto de empresa: Ernesto|AUTOMÁTICO'),
  (56, 'Jesus Tejera', 'BEZK Services 6278-3502', 'Herrera', '6827-3816', 'Chitré', 'Contacto de empresa: Ernesto|AUTOMÁTICO'),
  (57, 'Marcelino Baloyes', 'BEZK Services 6278-3502', 'Herrera', '6852-7555', 'Chitré', 'Contacto de empresa: Ernesto|AUTOMÁTICO'),
  (58, 'Edwin Martínez', 'BEZK Services 6278-3502', 'Herrera', '6711-6922', 'Chitré', 'Contacto de empresa: Ernesto|AUTOMÁTICO'),
  (59, 'Raul Aguilar', 'Grúas Yami las Tablas 6932-9444', 'Los Santos', '6564-8699', 'Las Tablas', 'Contacto de empresa: Yamilka|AUTOMÁTICO'),
  (60, 'Yamilka Peña', 'Grúas Yami las Tablas 6932-9444', 'Los Santos', '6932-9444', 'Las Tablas', 'Contacto de empresa: Yamilka|AUTOMÁTICO'),
  (61, 'Daniel Bernal', 'DB Assistance las Tablas 6925-4326', 'Los Santos', '6925-4326', 'Las Tablas', 'Contacto de empresa: Daniel|AUTOMÁTICO'),
  (62, 'Martin Collado', 'DB Assistance las Tablas 6925-4326', 'Los Santos', '6036-0756', 'Las Tablas', 'Contacto de empresa: Daniel|AUTOMÁTICO'),
  (63, 'Orlando Garcia', 'DB Assistance las Tablas 6925-4326', 'Los Santos', '6566-6941', 'Las Tablas', 'Contacto de empresa: Daniel|AUTOMÁTICO'),
  (64, 'Freddy Javier Rosario', 'Servicio Mecánico Tami José 6528-5973', 'Coclé', '6528-5973', 'Penonomé / Río Grande', 'Contacto de empresa: Freddy'),
  (65, 'Juan Felipe', 'Servicio Mecánico Tami José 6528-5973', 'Coclé', '6858-0498', 'Penonomé / Río Grande', 'Contacto de empresa: Freddy'),
  (66, 'Alberto Tejeria', 'Servicio Mecánico Tami José 6528-5973', 'Coclé', '6639-9064', 'Penonomé / Río Grande', 'Contacto de empresa: Freddy'),
  (67, 'Emir Castro', 'Castro Services Cocle 6771-6667', 'Coclé', '6771-6667', 'Coclé (general)', 'Contacto de empresa: Emir|AUTOMÁTICO EN CENTRO / COTIZACIÓN FORÁNEAS'),
  (68, 'Eliecer Castro', 'Castro Services Cocle 6771-6667', 'Coclé', '6464-5589', 'Coclé (general)', 'Contacto de empresa: Emir|AUTOMÁTICO EN CENTRO / COTIZACIÓN FORÁNEAS'),
  (69, 'Edgardo Castro', 'Castro Services Cocle 6771-6667', 'Coclé', '6643-0802', 'Coclé (general)', 'Contacto de empresa: Emir|AUTOMÁTICO EN CENTRO / COTIZACIÓN FORÁNEAS'),
  (70, 'Jesús Gaitan', 'Castro Services Cocle 6771-6667', 'Coclé', '6554-5457', 'Coclé (general)', 'Contacto de empresa: Emir|AUTOMÁTICO EN CENTRO / COTIZACIÓN FORÁNEAS'),
  (71, 'Jaissa Rivera', 'Castro Services Cocle 6771-6667', 'Coclé', '6260-7977', 'Coclé (general)', 'Contacto de empresa: Emir|AUTOMÁTICO EN CENTRO / COTIZACIÓN FORÁNEAS'),
  (72, 'Andrea Tuñon', 'Castro Services Cocle 6771-6667', 'Coclé', '6856-5495', 'Coclé (general)', 'Contacto de empresa: Emir|AUTOMÁTICO EN CENTRO / COTIZACIÓN FORÁNEAS'),
  (73, 'Razziel Morán', 'Grúas R. Iglesias 6723-3239', 'Coclé', '6228-5678', 'Aguadulce – Pocrí', 'Contacto de empresa: Ramon|AUTOMÁTICO'),
  (74, 'Jonathan Miranda', 'Grúas R. Iglesias 6723-3239', 'Coclé', '6229-1905', 'Aguadulce – Pocrí', 'Contacto de empresa: Ramon|AUTOMÁTICO'),
  (75, 'Eduardo Javier Sobenis', 'Auto Servicio Escobar / Tigre Llanta 6003-5746', 'Coclé', '6356-3448', 'Aguadulce – Santiago', 'Contacto de empresa: Carlos|AUTOMÁTICO'),
  (76, 'Kenneth Abdiel Aponte', 'Auto Servicio Escobar / Tigre Llanta 6003-5746', 'Coclé', '6832-9122', 'Aguadulce – Santiago', 'Contacto de empresa: Carlos|AUTOMÁTICO'),
  (77, 'Angel David Bultron', 'Auto Servicio Escobar / Tigre Llanta 6003-5746', 'Coclé', '6234-9542', 'Aguadulce – Santiago', 'Contacto de empresa: Carlos|AUTOMÁTICO'),
  (78, 'Manuel de Jesus Osoorio', 'Auto Servicio Escobar / Tigre Llanta 6003-5746', 'Coclé', '6381-2423', 'Aguadulce – Santiago', 'Contacto de empresa: Carlos|AUTOMÁTICO'),
  (79, 'Carlos Arturo Escobar', 'Auto Servicio Escobar / Tigre Llanta 6003-5746', 'Coclé', '6003-5746', 'Aguadulce – Santiago', 'Contacto de empresa: Carlos|AUTOMÁTICO'),
  (80, 'Jairo Nuñez', 'Auto Servicio Escobar / Tigre Llanta 6003-5746', 'Coclé', '6977-3050', 'Aguadulce – Santiago', 'Contacto de empresa: Carlos|AUTOMÁTICO'),
  (81, 'Javier Jose Aponte R', 'Auto Servicio Escobar / Tigre Llanta 6003-5746', 'Coclé', '6208-8539', 'Aguadulce – Santiago', 'Contacto de empresa: Carlos|AUTOMÁTICO'),
  (82, 'Efrain Javier Aponte', 'Auto Servicio Escobar / Tigre Llanta 6003-5746', 'Coclé', '6662-8784', 'Aguadulce – Santiago', 'Contacto de empresa: Carlos|AUTOMÁTICO'),
  (83, 'Jose del Carmen Aponte', 'Auto Servicio Escobar / Tigre Llanta 6003-5746', 'Coclé', '6625-6836', 'Aguadulce – Santiago', 'Contacto de empresa: Carlos|AUTOMÁTICO'),
  (84, 'Merluy Katherine Garcia', 'Auto Servicio Escobar / Tigre Llanta 6003-5746', 'Coclé', '6634-7628', 'Aguadulce – Santiago', 'Contacto de empresa: Carlos|AUTOMÁTICO'),
  (85, 'Denis Rivera', 'Full Accesorios PTY 6858-9874', 'Panamá Oeste', '6400-7360', 'Playas / Coclé', 'Contacto de empresa: Deyler'),
  (86, 'Deiler Mosquera', 'Full Accesorios PTY 6858-9874', 'Panamá Oeste', '6878-9874', 'Playas / Coclé', 'Contacto de empresa: Deyler'),
  (87, 'Eric Cortes', 'Full Accesorios PTY 6858-9874', 'Panamá Oeste', '6409-7771', 'Playas / Coclé', 'Contacto de empresa: Deyler'),
  (88, 'Lourdes Villarreal', 'Grúas Coronado 6747-5334', 'Panamá Oeste', '6747-5334', 'Coronado', 'Contacto de empresa: Lourdes'),
  (89, 'Juan', 'CentiCats Vial Services 6271-1692', 'Panamá Oeste', '6271-1692', 'Arraiján', 'Contacto de empresa: Juan|AUTOMÁTICO|Ubicado en Arraiján'),
  (90, 'Jose', 'CentiCats Vial Services 6271-1692', 'Panamá Oeste', '6917-7304', 'Arraiján', 'Contacto de empresa: Juan|AUTOMÁTICO|Ubicado en Arraiján'),
  (91, 'Kenneth', 'CentiCats Vial Services 6271-1692', 'Panamá Oeste', '6801-2360', 'Arraiján', 'Contacto de empresa: Juan|AUTOMÁTICO|Ubicado en Arraiján'),
  (92, 'Christian', 'CentiCats Vial Services 6271-1692', 'Panamá Oeste', '6678-7987', 'Arraiján', 'Contacto de empresa: Juan|AUTOMÁTICO|Ubicado en Arraiján'),
  (93, 'Sabrina', 'CentiCats Vial Services 6271-1692', 'Panamá Oeste', '6561-7378', 'Arraiján', 'Contacto de empresa: Juan|AUTOMÁTICO|Ubicado en Arraiján'),
  (94, 'Antonio', 'CentiCats Vial Services 6271-1692', 'Panamá Oeste', '6484-0850', 'Arraiján', 'Contacto de empresa: Juan|AUTOMÁTICO|Ubicado en Arraiján'),
  (95, 'Miguel', 'CentiCats Vial Services 6271-1692', 'Panamá Oeste', '6311-6247', 'Arraiján', 'Contacto de empresa: Juan|AUTOMÁTICO|Ubicado en Arraiján'),
  (96, 'Victorino', 'CentiCats Vial Services 6271-1692', 'Panamá Oeste', '6990-0061', 'Arraiján', 'Contacto de empresa: Juan|AUTOMÁTICO|Ubicado en Arraiján'),
  (97, 'Arturo Myers', 'Auxilio Viales Izasa 6201-3030', 'Panamá Oeste', '6640-4214', 'Puerto Caimito', 'AUTOMÁTICO|Ubicado en Puerto Caimito'),
  (98, 'Francisco Castillo', 'Auxilio Viales Izasa 6201-3030', 'Panamá Oeste', '6659-0965', 'Puerto Caimito', 'AUTOMÁTICO|Ubicado en Puerto Caimito'),
  (99, 'Walberto Perez', 'Auxilio Viales Izasa 6201-3030', 'Panamá Oeste', '6104-8481', 'Puerto Caimito', 'AUTOMÁTICO|Ubicado en Puerto Caimito'),
  (100, 'Anayansi Villareal', 'Auxilio Viales Izasa 6201-3030', 'Panamá Oeste', '6619-5965', 'Puerto Caimito', 'AUTOMÁTICO|Ubicado en Puerto Caimito|Resaltado en amarillo en el original'),
  (101, 'Gabriel Arturo Villega', 'Auxilio Viales Izasa 6201-3030', 'Panamá Oeste', '6830-4548', 'Puerto Caimito', 'AUTOMÁTICO|Ubicado en Puerto Caimito'),
  (102, 'Edgar Hernandez', 'Auxilio Viales Izasa 6201-3030', 'Panamá Oeste', '6977-3489', 'Puerto Caimito', 'AUTOMÁTICO|Ubicado en Puerto Caimito'),
  (103, 'Jose Narvaez', 'Auxilio Viales Izasa 6201-3030', 'Panamá Oeste', '6014-8084', 'Puerto Caimito', 'AUTOMÁTICO|Ubicado en Puerto Caimito'),
  (104, 'Cristian Vega', 'Auxilio Viales Izasa 6201-3030', 'Panamá Oeste', '6310-4406', 'Puerto Caimito', 'AUTOMÁTICO|Ubicado en Puerto Caimito'),
  (105, 'Aurelio Vivian Lopez', 'Auxilio Viales Izasa 6201-3030', 'Panamá Oeste', '6280-6408', 'Puerto Caimito', 'AUTOMÁTICO|Ubicado en Puerto Caimito'),
  (106, 'Sheryl Rachel Morales', 'Auxilio Viales Izasa 6201-3030', 'Panamá Oeste', '6751-8683', 'Puerto Caimito', 'AUTOMÁTICO|Ubicado en Puerto Caimito'),
  (107, 'Ivanhoe Rogelio Walkes', 'Auxilio Viales Izasa 6201-3030', 'Panamá Oeste', '6626-7103', 'Puerto Caimito', 'AUTOMÁTICO|Ubicado en Puerto Caimito'),
  (108, 'Daniel Vargas', 'Auxilio Viales Izasa 6201-3030', 'Panamá Oeste', '6236-4235', 'Puerto Caimito', 'AUTOMÁTICO|Ubicado en Puerto Caimito'),
  (109, 'Jose Antonio Moreno', 'Auxilio Viales Izasa 6201-3030', 'Panamá Oeste', '6244-9445', 'Puerto Caimito', 'AUTOMÁTICO|Ubicado en Puerto Caimito'),
  (110, 'Romel Manuel Aguiar', 'Auxilio Viales Izasa 6201-3030', 'Panamá Oeste', '6203-8278', 'Puerto Caimito', 'AUTOMÁTICO|Ubicado en Puerto Caimito|Resaltado en amarillo en el original'),
  (111, 'Gerardo Carrasquilla', 'Auxilio Viales Izasa 6201-3030', 'Panamá Oeste', '6722-0950', 'Puerto Caimito', 'AUTOMÁTICO|Ubicado en Puerto Caimito'),
  (112, 'Gabriel Azael Martínez', 'Auxilio Viales Izasa 6201-3030', 'Panamá Oeste', '6357-5700', 'Puerto Caimito', 'AUTOMÁTICO|Ubicado en Puerto Caimito'),
  (113, 'Bolivar de la Espada', 'Auxilio Viales Izasa 6201-3030', 'Panamá Oeste', '6331-1368', 'Puerto Caimito', 'AUTOMÁTICO|Ubicado en Puerto Caimito'),
  (114, 'Cheryl Morales', 'Auxilio Viales Izasa 6201-3030', 'Panamá Oeste', '6621-0505', 'Puerto Caimito', 'AUTOMÁTICO|Ubicado en Puerto Caimito'),
  (115, 'Alan Antonio Lydna', 'Auxilio Viales Izasa 6201-3030', 'Panamá Oeste', '6936-5122', 'Puerto Caimito', 'AUTOMÁTICO|Ubicado en Puerto Caimito'),
  (116, 'Luis Estribi', 'Inversiones Yamal, S.A. 6781-6954', 'Colón', '6781-6954', 'Sabanitas', 'Contacto de empresa: Luis Estribi|POR COTIZACIÓN / ASIGNACIÓN MANUAL|Llamar primero a Luis Estribi (prioridad)'),
  (117, 'Roman Rios', 'Inversiones Yamal, S.A. 6781-6954', 'Colón', '6781-4952', 'Sabanitas', 'Contacto de empresa: Luis Estribi|POR COTIZACIÓN / ASIGNACIÓN MANUAL|Llamar primero a Luis Estribi (prioridad)'),
  (118, 'Luis Manuel Racero', 'Inversiones Yamal, S.A. 6781-6954', 'Colón', '6997-4629', 'Sabanitas', 'Contacto de empresa: Luis Estribi|POR COTIZACIÓN / ASIGNACIÓN MANUAL|Llamar primero a Luis Estribi (prioridad)'),
  (119, 'Javier Hurtado', 'Inversiones Yamal, S.A. 6781-6954', 'Colón', '6997-9463', 'Sabanitas', 'Contacto de empresa: Luis Estribi|POR COTIZACIÓN / ASIGNACIÓN MANUAL|Llamar primero a Luis Estribi (prioridad)'),
  (120, 'Jeferson Jaramillo', 'Inversiones Yamal, S.A. 6781-6954', 'Colón', '6379-2680', 'Sabanitas', 'Contacto de empresa: Luis Estribi|POR COTIZACIÓN / ASIGNACIÓN MANUAL|Llamar primero a Luis Estribi (prioridad)'),
  (121, 'Yasireth Chacon', 'Inversiones Yamal, S.A. 6781-6954', 'Colón', '6788-9798', 'Sabanitas', 'Contacto de empresa: Luis Estribi|POR COTIZACIÓN / ASIGNACIÓN MANUAL|Llamar primero a Luis Estribi (prioridad)'),
  (122, 'Francisco Rios', 'Inversiones Yamal, S.A. 6781-6954', 'Colón', '6447-0648', 'Sabanitas', 'Contacto de empresa: Luis Estribi|POR COTIZACIÓN / ASIGNACIÓN MANUAL|Llamar primero a Luis Estribi (prioridad)'),
  (123, 'Juan Moran', 'Master Towing, S.A. 6245-2490', 'Colón', '6207-8753', 'Cuatro Altos', 'Contacto de empresa: Yovany|Tarifa $20 + $1.25 por km'),
  (124, 'Jamaes Ortega', 'Master Towing, S.A. 6245-2490', 'Colón', '6380-3406', 'Cuatro Altos', 'Contacto de empresa: Yovany|Tarifa $20 + $1.25 por km'),
  (125, 'Edwin Peralta', 'Master Towing, S.A. 6245-2490', 'Colón', '6428-0950', 'Cuatro Altos', 'Contacto de empresa: Yovany|Tarifa $20 + $1.25 por km'),
  (126, 'Teodoro Delgado', 'Teodoro Colón 6677-8491', 'Colón', '6677-8491', 'Cuatro Altos', 'Contacto de empresa: Teodoro Delgado|Base indicada en Portobelo · Tarifa $20 + $1.25 por km'),
  (127, 'Lizbeth de Delgado', 'Teodoro Colón 6677-8491', 'Colón', '6678-4516', 'Cuatro Altos', 'Contacto de empresa: Teodoro Delgado|Base indicada en Portobelo · Tarifa $20 + $1.25 por km'),
  (128, 'Carlos Puchicama', 'Teodoro Colón 6677-8491', 'Colón', '6037-9421', 'Cuatro Altos', 'Contacto de empresa: Teodoro Delgado|Base indicada en Portobelo · Tarifa $20 + $1.25 por km'),
  (129, 'Jerel Archbold', 'Teodoro Colón 6677-8491', 'Colón', '6422-4945', 'Cuatro Altos', 'Contacto de empresa: Teodoro Delgado|Base indicada en Portobelo · Tarifa $20 + $1.25 por km'),
  (130, 'Edgardo Yanis', 'Teodoro Colón 6677-8491', 'Colón', '6816-9896', 'Cuatro Altos', 'Contacto de empresa: Teodoro Delgado|Base indicada en Portobelo · Tarifa $20 + $1.25 por km'),
  (131, 'Walther Celiz Paniagua', 'Full Time Services 6351-9597', 'Panamá Centro', '6351-9597', 'Bella Vista', 'Contacto de empresa: Walther Celiz|AUTOMÁTICO'),
  (132, 'Icel Cajar', 'Full Time Services 6351-9597', 'Panamá Centro', '6857-9977', 'Bella Vista', 'Contacto de empresa: Walther Celiz|AUTOMÁTICO'),
  (133, 'Jhon Wilker Castillo Santos', 'Full Time Services 6351-9597', 'Panamá Centro', '6161-1732', 'Bella Vista', 'Contacto de empresa: Walther Celiz|AUTOMÁTICO'),
  (134, 'Luis Efrain Gutierrez Rodriguez', 'Full Time Services 6351-9597', 'Panamá Centro', '6420-0672', 'Bella Vista', 'Contacto de empresa: Walther Celiz|AUTOMÁTICO'),
  (135, 'Ernesto Alexis Villar Pardo', 'Full Time Services 6351-9597', 'Panamá Centro', '6959-8967', 'Bella Vista', 'Contacto de empresa: Walther Celiz|AUTOMÁTICO'),
  (136, 'Jonathan Guzman', 'Full Time Services 6351-9597', 'Panamá Centro', '6141-9055', 'Bella Vista', 'Contacto de empresa: Walther Celiz|AUTOMÁTICO'),
  (137, 'Juan Jose Estribi Murillo', 'Full Time Services 6351-9597', 'Panamá Centro', '6351-2823', 'Bella Vista', 'Contacto de empresa: Walther Celiz|AUTOMÁTICO'),
  (138, 'Fanny Lisbeth Seferlis Guevara de Estribi', 'Full Time Services 6351-9597', 'Panamá Centro', '6376-6303', 'Bella Vista', 'Contacto de empresa: Walther Celiz|AUTOMÁTICO'),
  (139, 'Hernaldo Axel Hernandez Calderon', 'Full Time Services 6351-9597', 'Panamá Centro', '6638-0232', 'Bella Vista', 'Contacto de empresa: Walther Celiz|AUTOMÁTICO'),
  (140, 'Creislyn Brito Escobar', 'Full Time Services 6351-9597', 'Panamá Centro', '6660-1342', 'Bella Vista', 'Contacto de empresa: Walther Celiz|AUTOMÁTICO'),
  (141, 'Edgar Alexander Salamanca Lopez', 'Full Time Services 6351-9597', 'Panamá Centro', '6206-0221', 'Bella Vista', 'Contacto de empresa: Walther Celiz|AUTOMÁTICO|Otro tel.: 6122-8831; 1.º para chats; 2.º para llamadas'),
  (142, 'Yamil Alberto Uribe Quiñones', 'Full Time Services 6351-9597', 'Panamá Centro', '6500-9395', 'Bella Vista', 'Contacto de empresa: Walther Celiz|AUTOMÁTICO'),
  (143, 'Jim Hamilton Salazar Bustillo', 'Full Time Services 6351-9597', 'Panamá Centro', '6990-9820', 'Bella Vista', 'Contacto de empresa: Walther Celiz|AUTOMÁTICO'),
  (144, 'Carlos Alberto Almengor Cisnero', 'Full Time Services 6351-9597', 'Panamá Centro', '6170-6887', 'Bella Vista', 'Contacto de empresa: Walther Celiz|AUTOMÁTICO'),
  (145, 'Angel Enrique Vergara Urriola', 'Full Time Services 6351-9597', 'Panamá Centro', '6692-7648', 'Bella Vista', 'Contacto de empresa: Walther Celiz|AUTOMÁTICO'),
  (146, 'Wilfredo Leal Rendon', 'Full Time Services 6351-9597', 'Panamá Centro', '6745-8344', 'Bella Vista', 'Contacto de empresa: Walther Celiz|AUTOMÁTICO'),
  (147, 'Mauricio isaza', 'RESPALDO VIAL PLUS 6378-0582', 'Panamá Centro', '6378-0582', '', ''),
  (148, 'Alexis Abdel Serrano Ramírez', 'Abdel Services 6568-3028', 'Panamá Centro', '6568-3028', 'Brisas del Golf', 'Contacto de empresa: Alexis Abdel Serrano|Ubicado en San Antonio|ZONA: OESTE'),
  (149, 'Byron Jose Torrez Cordero', 'Abdel Services 6568-3028', 'Panamá Centro', '6026-1762', 'Brisas del Golf', 'Contacto de empresa: Alexis Abdel Serrano|Ubicado en San Antonio|ZONA: OESTE'),
  (150, 'Ian Michael Gonzalez Fuentes', 'Abdel Services 6568-3028', 'Panamá Centro', '6467-0910', 'Brisas del Golf', 'Contacto de empresa: Alexis Abdel Serrano|Ubicado en San Antonio|ZONA: OESTE'),
  (151, 'Janiel Avimel Urbina Blandon', 'Abdel Services 6568-3028', 'Panamá Centro', '6006-3240', 'Brisas del Golf', 'Contacto de empresa: Alexis Abdel Serrano|Ubicado en San Antonio|ZONA: OESTE'),
  (152, 'Jean Carlos Aguirre Villarreal', 'Abdel Services 6568-3028', 'Panamá Centro', '6866-8651', 'Brisas del Golf', 'Contacto de empresa: Alexis Abdel Serrano|Ubicado en San Antonio|ZONA: OESTE'),
  (153, 'Leandro Marin Guevara', 'Abdel Services 6568-3028', 'Panamá Centro', '6626-6812', 'Brisas del Golf', 'Contacto de empresa: Alexis Abdel Serrano|Ubicado en San Antonio|ZONA: OESTE'),
  (154, 'Luis Adrian Escobar Gallego', 'Abdel Services 6568-3028', 'Panamá Centro', '6050-2435', 'Brisas del Golf', 'Contacto de empresa: Alexis Abdel Serrano|Ubicado en San Antonio|ZONA: OESTE'),
  (155, 'Michael Alberto Zamora Velasquez', 'Abdel Services 6568-3028', 'Panamá Centro', '6026-1768', 'Brisas del Golf', 'Contacto de empresa: Alexis Abdel Serrano|Ubicado en San Antonio|ZONA: OESTE'),
  (156, 'Mijael Alexander Lopez Cerna', 'Abdel Services 6568-3028', 'Panamá Centro', '6086-3569', 'Brisas del Golf', 'Contacto de empresa: Alexis Abdel Serrano|Ubicado en San Antonio|ZONA: OESTE'),
  (157, 'Reynaldo Ruiz Rodriguez', 'Abdel Services 6568-3028', 'Panamá Centro', '6291-4040', 'Brisas del Golf', 'Contacto de empresa: Alexis Abdel Serrano|Ubicado en San Antonio|ZONA: OESTE'),
  (158, 'Yesid Ancizar Portilla Melo', 'Abdel Services 6568-3028', 'Panamá Centro', '6202-1472', 'Brisas del Golf', 'Contacto de empresa: Alexis Abdel Serrano|Ubicado en San Antonio|ZONA: OESTE'),
  (159, 'Abraham Alejandro Larez Carneiro', 'Servi Express Vial 6568-3028', 'Panamá Centro', '6006-3248', 'Brisas del Golf', 'Contacto de empresa: Alexis Abdel Serrano|AUTOMÁTICO|ZONA: OESTE'),
  (160, 'Anderson Sánchez Restrepo', 'Servi Express Vial 6568-3028', 'Panamá Centro', '6597-6576', 'Brisas del Golf', 'Contacto de empresa: Alexis Abdel Serrano|AUTOMÁTICO|ZONA: OESTE'),
  (161, 'Bryan Alexander Ruiz Vado', 'Servi Express Vial 6568-3028', 'Panamá Centro', '6912-2729', 'Brisas del Golf', 'Contacto de empresa: Alexis Abdel Serrano|AUTOMÁTICO|ZONA: OESTE'),
  (162, 'Dario Andres Fontalvo Osuna', 'Servi Express Vial 6568-3028', 'Panamá Centro', '6481-0912', 'Brisas del Golf', 'Contacto de empresa: Alexis Abdel Serrano|AUTOMÁTICO|ZONA: OESTE'),
  (163, 'Ericka Gabriela Villarreal Cedeño', 'Servi Express Vial 6568-3028', 'Panamá Centro', '6086-5382', 'Brisas del Golf', 'Contacto de empresa: Alexis Abdel Serrano|AUTOMÁTICO|ZONA: OESTE'),
  (164, 'Francisco Javier Torrealba Monsalve', 'Servi Express Vial 6568-3028', 'Panamá Centro', '6026-1765', 'Brisas del Golf', 'Contacto de empresa: Alexis Abdel Serrano|AUTOMÁTICO|ZONA: OESTE'),
  (165, 'Fredy Geovanny Ortiz Solarte', 'Servi Express Vial 6568-3028', 'Panamá Centro', '6451-5704', 'Brisas del Golf', 'Contacto de empresa: Alexis Abdel Serrano|AUTOMÁTICO|ZONA: OESTE'),
  (166, 'Heinstein Javier Castillo Sanchez', 'Servi Express Vial 6568-3028', 'Panamá Centro', '6141-6944', 'Brisas del Golf', 'Contacto de empresa: Alexis Abdel Serrano|AUTOMÁTICO|ZONA: OESTE'),
  (167, 'Jair Alexander Oliver Echeverria', 'Servi Express Vial 6568-3028', 'Panamá Centro', '6026-1763', 'Brisas del Golf', 'Contacto de empresa: Alexis Abdel Serrano|AUTOMÁTICO|ZONA: OESTE'),
  (168, 'Jose Elias Betanco Vasquez', 'Servi Express Vial 6568-3028', 'Panamá Centro', '6492-7964', 'Brisas del Golf', 'Contacto de empresa: Alexis Abdel Serrano|AUTOMÁTICO|ZONA: OESTE'),
  (169, 'Juan Sebastian Arango Botero', 'Servi Express Vial 6568-3028', 'Panamá Centro', '6026-1764', 'Brisas del Golf', 'Contacto de empresa: Alexis Abdel Serrano|AUTOMÁTICO|ZONA: OESTE'),
  (170, 'Norlan Jose Sánchez Calero', 'Servi Express Vial 6568-3028', 'Panamá Centro', '6086-3570', 'Brisas del Golf', 'Contacto de empresa: Alexis Abdel Serrano|AUTOMÁTICO|ZONA: OESTE'),
  (171, 'Leira Berguido', 'Golden Services 6515-2426', 'Panamá Este', '6515-2426', '24 de Diciembre', 'Contacto de empresa: Leira Berguido|AUTOMÁTICO|Otro tel.: 6235-6906'),
  (172, 'Alejandro Montenegro', 'Golden Services 6515-2426', 'Panamá Este', '6515-1534', '24 de Diciembre', 'Contacto de empresa: Leira Berguido|AUTOMÁTICO'),
  (173, 'Jorge Diaz', 'Golden Services 6515-2426', 'Panamá Este', '6589-5734', '24 de Diciembre', 'Contacto de empresa: Leira Berguido|AUTOMÁTICO'),
  (174, 'Harving Gonzalez', 'Golden Services 6515-2426', 'Panamá Este', '6383-6522', '24 de Diciembre', 'Contacto de empresa: Leira Berguido|AUTOMÁTICO'),
  (175, 'Josue Quiroz', 'Golden Services 6515-2426', 'Panamá Este', '6763-1673', '24 de Diciembre', 'Contacto de empresa: Leira Berguido|AUTOMÁTICO'),
  (176, 'Bryan Medina', 'Golden Services 6515-2426', 'Panamá Este', '6860-1673', '24 de Diciembre', 'Contacto de empresa: Leira Berguido|AUTOMÁTICO'),
  (177, 'Ariel Gomez', 'Golden Services 6515-2426', 'Panamá Este', '6845-7272', '24 de Diciembre', 'Contacto de empresa: Leira Berguido|AUTOMÁTICO'),
  (178, 'Leonel Santana', 'Golden Services 6515-2426', 'Panamá Este', '6859-6420', '24 de Diciembre', 'Contacto de empresa: Leira Berguido|AUTOMÁTICO'),
  (179, 'Jencarlos Gordon', 'Golden Services 6515-2426', 'Panamá Este', '6595-6227', '24 de Diciembre', 'Contacto de empresa: Leira Berguido|AUTOMÁTICO'),
  (180, 'Kayra Santana', 'Grúa Darién 6015-7681', 'Darién', '6015-7681', 'Metetí', 'Contacto de empresa: Kayra|POR COTIZACIÓN / ASIGNACIÓN MANUAL'),
  (181, 'Carlos Castro', 'Grúa Darién 6015-7681', 'Darién', '6454-9490', 'Metetí', 'Contacto de empresa: Kayra|POR COTIZACIÓN / ASIGNACIÓN MANUAL')
),
name_matches AS (
  SELECT DISTINCT ON (source.source_id) source.source_id, existing.id
  FROM source
  JOIN public.proveedores AS existing
    ON lower(trim(existing.nombre)) = lower(trim(source.nombre))
    AND lower(regexp_replace(trim(existing.empresa), '\s+', ' ', 'g'))
      = lower(regexp_replace(trim(source.empresa), '\s+', ' ', 'g'))
    AND source.provincia = ANY(existing.provincias)
  ORDER BY source.source_id, existing.id
),
phone_matches AS (
  SELECT DISTINCT ON (source.source_id) source.source_id, existing.id
  FROM source
  JOIN public.proveedores AS existing
    ON regexp_replace(coalesce(existing.telefono, ''), '\D', '', 'g')
      = regexp_replace(source.telefono, '\D', '', 'g')
    AND lower(regexp_replace(trim(existing.empresa), '\s+', ' ', 'g'))
      = lower(regexp_replace(trim(source.empresa), '\s+', ' ', 'g'))
    AND source.provincia = ANY(existing.provincias)
  WHERE NOT EXISTS (SELECT 1 FROM name_matches WHERE name_matches.source_id = source.source_id)
    AND NOT EXISTS (SELECT 1 FROM name_matches WHERE name_matches.id = existing.id)
  ORDER BY source.source_id, existing.id
),
matches AS (
  SELECT source_id, id FROM name_matches
  UNION ALL
  SELECT source_id, id FROM phone_matches
),
updated AS (
  UPDATE public.proveedores AS existing
  SET
    nombre = source.nombre,
    empresa = source.empresa,
    rol = CASE
      WHEN 'inspector' = ANY(existing.rol) THEN existing.rol
      ELSE array_append(existing.rol, 'inspector')
    END,
    provincias = ARRAY[source.provincia]::text[],
    telefono = source.telefono,
    zona = source.zona,
    notas = source.notas
  FROM matches
  JOIN source ON source.source_id = matches.source_id
  WHERE existing.id = matches.id
  RETURNING existing.id
),
inserted AS (
  INSERT INTO public.proveedores (nombre, empresa, rol, provincias, telefono, zona, notas)
  SELECT source.nombre, source.empresa, ARRAY['inspector']::text[], ARRAY[source.provincia]::text[],
    source.telefono, source.zona, source.notas
  FROM source
  WHERE NOT EXISTS (SELECT 1 FROM matches WHERE matches.source_id = source.source_id)
  RETURNING id
)
SELECT
  (SELECT count(*) FROM updated) AS updated_records,
  (SELECT count(*) FROM inserted) AS inserted_records;
