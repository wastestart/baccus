# Basic Job to Clean Up database and install dublin test data
# Routes Excel formula:
# =CONCAT("routes << ['",B3,"', '",C3,"', '",G3,"', '",H3,"', '",I3,"', '",J3,"', '",K3,"', '",TEXT(F3,"dd mmm yyyy"),"', '",E3,"', '",D3,"', '",L3,"', '",M3,"']")

# Employees (Split name using Data -> Text to Columns + add formula for role) Excel Formula:
# =CONCAT("Employee.find_or_create_by(first_name: '",A2,"', last_name: '", B2,"', payroll_no: '",C2,"', location_id: location_id, employee_role_id: ", G2, ")")

# on zsh shell need to escape the [ ] with \[ \]
desc "Test Building Test Data."
task :dublin_test_data => :environment do |_t, args|
  # # Clean up database if you need to before running this task
  # location_id = Location.where(name: "Dublin").first.id

  # helper_role_id = EmployeeRole.find_or_create_by(description: 'Helper').id
  # driver_role_id = EmployeeRole.find_or_create_by(description: 'Driver').id

  # Employee.find_or_create_by(first_name: 'Aaron', last_name: 'Gabbett', payroll_no: 'EE1663', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Adam', last_name: 'Woods', payroll_no: 'EE1593', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Alan', last_name: 'Dunne', payroll_no: 'EE1560', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Alan', last_name: 'Walsh', payroll_no: 'EE1177', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Albert', last_name: 'Manescu', payroll_no: 'EE1154', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'John', last_name: 'Deveraux', payroll_no: 'EE1508', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Andrei', last_name: 'Juc', payroll_no: 'EE1431', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Andres', last_name: 'Clemenger', payroll_no: 'EE1437', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Andrew', last_name: 'Egan', payroll_no: 'EE1273', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Arifeldo', last_name: 'Chobanov', payroll_no: 'EE1674', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Stephen', last_name: 'Murphy', payroll_no: 'EE1677', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Carl', last_name: 'Fay', payroll_no: 'EE1359', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Ciprian', last_name: 'Ivan', payroll_no: 'EE1534', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Collin', last_name: 'Stevens', payroll_no: 'EE1240', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Colm', last_name: 'Meagher', payroll_no: 'EE1557', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Conor', last_name: 'Callis', payroll_no: 'EE1123', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Conor', last_name: 'Doyle', payroll_no: 'EE1430', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Constantin', last_name: 'Hreniuc', payroll_no: 'EE1639', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Corey', last_name: 'Grehan', payroll_no: 'EE1444', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Cristian', last_name: 'Antal', payroll_no: 'EE1290', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Daniel', last_name: 'Marin', payroll_no: 'EE1680', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Cyril', last_name: 'Cogan', payroll_no: 'EE1421', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Daniel', last_name: 'Boldojar', payroll_no: 'EE1245', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Daniel', last_name: 'Gonzalez', payroll_no: 'EE1155', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Ionut', last_name: 'Stan', payroll_no: 'EE1682', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Daniel', last_name: 'Mereuta', payroll_no: 'EE1617', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Daniel', last_name: 'Nica', payroll_no: 'EE1319', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Darren', last_name: 'Hyland', payroll_no: 'EE1623', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'David', last_name: 'Brennan', payroll_no: 'EE1072', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'David', last_name: 'Fitzmaurice', payroll_no: 'EE1095', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'David', last_name: 'O''Brien', payroll_no: 'EE1598', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Desmond', last_name: 'Crowley', payroll_no: 'EE1638', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Dominick', last_name: 'Gaughan', payroll_no: 'EE1125', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Edgar', last_name: 'Hinojosa', payroll_no: 'EE1589', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Mark', last_name: 'Coogan', payroll_no: 'EE1683', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Eric', last_name: 'Daly', payroll_no: 'EE1569', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Erik', last_name: 'Diaz', payroll_no: 'EE1146', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Florin', last_name: 'Lazar', payroll_no: 'EE1616', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Bogdan', last_name: 'Anghelescu', payroll_no: 'EE1685', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Graham', last_name: 'Colliton', payroll_no: 'EE1277', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Joshua', last_name: 'Culverwell', payroll_no: 'EE1687', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Iulian', last_name: 'Oruz', payroll_no: 'EE1349', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Alin', last_name: 'Vaduva', payroll_no: 'EE1671', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Jack', last_name: 'Walsh', payroll_no: 'EE1112', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Janko', last_name: 'Knezevic', payroll_no: 'EE1397', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Jason', last_name: 'Clarke', payroll_no: 'EE1467', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Jason', last_name: 'Fenlon', payroll_no: 'EE1205', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Cristian', last_name: 'David', payroll_no: 'EE1611', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Eoin', last_name: 'Ferriter', payroll_no: 'EE1052', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Gerard', last_name: 'Carroll', payroll_no: 'EE1689', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Jack', last_name: 'Brady', payroll_no: 'EE1679', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Kacper', last_name: 'Zdrojewski', payroll_no: 'EE1141', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Kenton', last_name: 'Mayon', payroll_no: 'EE1435', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Marek', last_name: 'Dolata', payroll_no: 'EE1586', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Marian', last_name: 'Carbunaru', payroll_no: 'EE1670', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Marius', last_name: 'Vaskevicius', payroll_no: 'EE1194', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Jian', last_name: 'Ciu', payroll_no: 'EE1690', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Martin', last_name: 'Roche', payroll_no: 'EE1632', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Michael', last_name: 'Nolan', payroll_no: 'EE1527', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Mikolaj', last_name: 'Zelazny', payroll_no: 'EE1034', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Mircea', last_name: 'Draghici', payroll_no: 'EE1548', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Nathan', last_name: 'Dillon', payroll_no: 'EE1398', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Nechko', last_name: 'Chobanov', payroll_no: 'EE1481', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Noel', last_name: 'Daly', payroll_no: 'EE1310', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'John', last_name: 'Guilfoyle', payroll_no: 'EE1675', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Patrick', last_name: 'Cullen', payroll_no: 'EE1049', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Philippe', last_name: 'Solal', payroll_no: 'EE1658', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Noel', last_name: 'Moran', payroll_no: 'EE1564', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Richard', last_name: 'Larkin', payroll_no: 'EE1483', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Robert', last_name: 'Carolan', payroll_no: 'EE1042', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Roman', last_name: 'Savan', payroll_no: 'EE1495', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Ruben', last_name: 'Villa', payroll_no: 'EE1187', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Ryan', last_name: 'Wilson', payroll_no: 'EE1666', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Sam', last_name: 'Dunne', payroll_no: 'EE1643', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Sergiu', last_name: 'Cautisanu', payroll_no: 'EE1054', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Shehzaad', last_name: 'Summun', payroll_no: 'EE1175', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Przemyslaw', last_name: 'Procner', payroll_no: 'EE1136', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Slawomir', last_name: 'Nowicki', payroll_no: 'EE1684', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Stephen', last_name: 'Hayes', payroll_no: 'EE1688', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Steven', last_name: 'Byrne', payroll_no: 'EE1292', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Steven', last_name: 'Flynn', payroll_no: 'EE1031', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Stephen', last_name: 'Kearney', payroll_no: 'EE1080', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Tito', last_name: 'Holandes', payroll_no: 'EE1067', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Trevor', last_name: 'Cross', payroll_no: 'EE1028', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Vadimas', last_name: 'Tukaciauskas', payroll_no: 'EE1135', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Vlad', last_name: 'Grzibovskis', payroll_no: 'EE1664', location_id: location_id, employee_role_id: helper_role_id)

  # routes = []
  # routes << ['DBA', 'Bins', '211 D 14193', 'Daniel Mereuta', '', '', '', '27 Feb 2023', 'Weekly', 'Bin Movements', '0', '190']
  # routes << ['DBA', 'Bins', '211 D 14193', 'Daniel Mereuta', '', '', '', '28 Feb 2023', 'Weekly', 'Bin Movements', '0', '190']
  # routes << ['DBA', 'Bins', '211 D 14193', 'Daniel Mereuta', '', '', '', '01 Mar 2023', 'Weekly', 'Bin Movements', '0', '190']
  # routes << ['DBA', 'Bins', '211 D 14193', 'Daniel Mereuta', '', '', '', '02 Mar 2023', 'Weekly', 'Bin Movements', '0', '190']
  # routes << ['DBA', 'Bins', '211 D 14193', 'Daniel Mereuta', '', '', '', '03 Mar 2023', 'Weekly', 'Bin Movements', '0', '190']
  # routes << ['DCJ1', 'Junk', '161 D 54901', 'Kenton Mayon', 'Arifeldo Chobanov', '', '', '28 Feb 2023', 'Weekly', 'Junk', '1', '240']
  # routes << ['DF1', 'FEL', '182 D 26866', 'Steven Flynn', '', '', '', '27 Feb 2023', 'Weekly', 'Commercial', '0', '70']
  # routes << ['DF1', 'FEL', '182 D 26866', 'Steven Flynn', '', '', '', '28 Feb 2023', 'Weekly', 'Commercial', '0', '70']
  # routes << ['DF1', 'FEL', '182 D 26866', 'Steven Flynn', '', '', '', '01 Mar 2023', 'Weekly', 'Commercial', '0', '70']
  # routes << ['DF1', 'FEL', '182 D 26866', 'Steven Flynn', '', '', '', '02 Mar 2023', 'Weekly', 'Commercial', '0', '70']
  # routes << ['DF1', 'FEL', '182 D 26866', 'Steven Flynn', '', '', '', '03 Mar 2023', 'Weekly', 'Commercial', '0', '70']
  # routes << ['DLB1', 'Bookies', '132 D 24155', 'Robert Carolan', '', '', '', '27 Feb 2023', 'Weekly', 'Commercial', '0', '170']
  # routes << ['DLB1', 'Bookies', '132 D 24155', 'Robert Carolan', '', '', '', '28 Feb 2023', 'Weekly', 'Commercial', '0', '170']
  # routes << ['DLB1', 'Bookies', '132 D 24155', 'Robert Carolan', '', '', '', '01 Mar 2023', 'Weekly', 'Commercial', '0', '170']
  # routes << ['DLB1', 'Bookies', '132 D 24155', 'Robert Carolan', '', '', '', '02 Mar 2023', 'Weekly', 'Commercial', '0', '170']
  # routes << ['DLB1', 'Bookies', '132 D 24155', 'Robert Carolan', '', '', '', '03 Mar 2023', 'Weekly', 'Commercial', '0', '170']
  # routes << ['DLB1', 'Bookies', '132 D 21455', 'Robert Carolan', '', '', '', '04 Mar 2023', 'Weekly', 'Commercial', '0', '170']
  # routes << ['DLB2', 'Bookies', '161 D 54901', 'Collin Stevens', 'Kenton Mayon', '', '', '27 Feb 2023', 'Weekly', 'Commercial', '1', '180']
  # routes << ['DLB2', 'Bookies', '141 D 29116', 'Collin Stevens', '', '', '', '28 Feb 2023', 'Weekly', 'Commercial', '0', '180']
  # routes << ['DLB2', 'Bookies', '141 D 29116', 'Collin Stevens', 'Kenton Mayon', '', '', '01 Mar 2023', 'Weekly', 'Commercial', '1', '180']
  # routes << ['DLB2', 'Bookies', '141 D 29116', 'Collin Stevens', 'Kenton Mayon', '', '', '02 Mar 2023', 'Weekly', 'Commercial', '1', '180']
  # routes << ['DLB2', 'Bookies', '141 D 29116', 'Collin Stevens', 'Kenton Mayon', '', '', '03 Mar 2023', 'Weekly', 'Commercial', '1', '180']
  # routes << ['DM1', 'Bins', '12 D 56124', 'Bogdan Anghelescu', 'Nathan Dillon', '', '', '27 Feb 2023', 'Weekly', 'Bin Movements', '1', '200']
  # routes << ['DM1', 'Bins', '12 D 56124', 'Gerard Carroll', 'Nathan Dillon', '', '', '28 Feb 2023', 'Weekly', 'Bin Movements', '1', '200']
  # routes << ['DM1', 'Bins', '12 D 56124', 'Gerard Carroll', 'Nathan Dillon', '', '', '01 Mar 2023', 'Weekly', 'Bin Movements', '1', '200']
  # routes << ['DM1', 'Bins', '12 D 56124', 'Gerard Carroll', 'Nathan Dillon', '', '', '02 Mar 2023', 'Weekly', 'Bin Movements', '1', '200']
  # routes << ['DM1', 'Bins', '12 D 56124', 'Gerard Carroll', 'Nathan Dillon', '', '', '03 Mar 2023', 'Weekly', 'Bin Movements', '1', '200']
  # routes << ['DB1', 'Bales', '12 D 56124', 'Bogdan Anghelescu', 'Nathan Dillon', '', '', '27 Feb 2023', 'Weekly', 'Commercial', '1', '80']
  # routes << ['DB1', 'Bales', '12 D 56124', 'Gerard Carroll', 'Nathan Dillon', '', '', '28 Feb 2023', 'Weekly', 'Commercial', '1', '80']
  # routes << ['DB1', 'Bales', '12 D 56124', 'Gerard Carroll', 'Nathan Dillon', '', '', '01 Mar 2023', 'Weekly', 'Commercial', '1', '80']
  # routes << ['DB1', 'Bales', '12 D 56124', 'Gerard Carroll', 'Nathan Dillon', '', '', '02 Mar 2023', 'Weekly', 'Commercial', '1', '80']
  # routes << ['DB1', 'Bales', '12 D 56124', 'Gerard Carroll', 'Nathan Dillon', '', '', '03 Mar 2023', 'Weekly', 'Commercial', '1', '80']
  # routes << ['DM2', 'Bins', '10 D 132837', 'Noel Moran', 'Jack Brady', '', '', '27 Feb 2023', 'Weekly', 'Bin Movements', '1', '210']
  # routes << ['DM2', 'Bins', '10 D 132837', 'Noel Moran', 'Jack Brady', '', '', '28 Feb 2023', 'Weekly', 'Bin Movements', '1', '210']
  # routes << ['DM2', 'Bins', '10 D 132837', 'Noel Moran', 'Jack Brady', '', '', '01 Mar 2023', 'Weekly', 'Bin Movements', '1', '210']
  # routes << ['DM2', 'Bins', '10 D 132837', 'Noel Moran', 'Jack Brady', '', '', '02 Mar 2023', 'Weekly', 'Bin Movements', '1', '210']
  # routes << ['DM2', 'Bins', '10 D 132837', 'Noel Moran', 'Jack Brady', '', '', '03 Mar 2023', 'Weekly', 'Bin Movements', '1', '210']
  # routes << ['DB2', 'Bales', '10 D 132837', 'Noel Moran', 'Jack Brady', '', '', '27 Feb 2023', 'Weekly', 'Commercial', '1', '90']
  # routes << ['DB2', 'Bales', '10 D 132837', 'Noel Moran', 'Jack Brady', '', '', '28 Feb 2023', 'Weekly', 'Commercial', '1', '90']
  # routes << ['DB2', 'Bales', '10 D 132837', 'Noel Moran', 'Jack Brady', '', '', '01 Mar 2023', 'Weekly', 'Commercial', '1', '90']
  # routes << ['DB2', 'Bales', '10 D 132837', 'Noel Moran', 'Jack Brady', '', '', '02 Mar 2023', 'Weekly', 'Commercial', '1', '90']
  # routes << ['DB2', 'Bales', '10 D 132837', 'Noel Moran', 'Jack Brady', '', '', '03 Mar 2023', 'Weekly', 'Commercial', '1', '90']
  # routes << ['DO1', 'ORG', '171 D 4841', 'Alan Walsh', 'Graham Colliton', '', '', '27 Feb 2023', 'Weekly', 'Commercial', '1', '100']
  # routes << ['DO1', 'ORG', '171 D 4841', 'Alan Walsh', 'Eoin Ferriter', '', '', '28 Feb 2023', 'Weekly', 'Commercial', '1', '100']
  # routes << ['DO1', 'ORG', '171 D 4841', 'Alan Walsh', 'Graham Colliton', '', '', '01 Mar 2023', 'Weekly', 'Commercial', '1', '100']
  # routes << ['DO1', 'ORG', '171 D 4841', 'Alan Walsh', 'Graham Colliton', '', '', '02 Mar 2023', 'Weekly', 'Commercial', '1', '100']
  # routes << ['DO1', 'ORG', '171 D 4841', 'Alan Walsh', 'Graham Colliton', '', '', '03 Mar 2023', 'Weekly', 'Commercial', '1', '100']
  # routes << ['DR1', 'MDR', '10 D 132293', 'Slawomir Nowicki', 'Stephen Kearney', '', '', '27 Feb 2023', 'Weekly', 'Commercial', '1', '110']
  # routes << ['DR1', 'MDR', '10 D 132293', 'Slawomir Nowicki', 'Stephen Kearney', '', '', '28 Feb 2023', 'Weekly', 'Commercial', '1', '110']
  # routes << ['DR1', 'MDR', '132 D 12946', 'Slawomir Nowicki', 'Steven Byrne', '', '', '01 Mar 2023', 'Weekly', 'Commercial', '1', '110']
  # routes << ['DR1', 'MDR', '132 D 12946', 'Slawomir Nowicki', 'Steven Byrne', '', '', '02 Mar 2023', 'Weekly', 'Commercial', '1', '110']
  # routes << ['DR1', 'MDR', '132 D 12946', 'Slawomir Nowicki', 'Steven Byrne', '', '', '03 Mar 2023', 'Weekly', 'Commercial', '1', '110']
  # routes << ['DR1', 'MDR', '221 D 31714', 'Sergiu Cautisanu', 'Mircea Draghici', '', '', '04 Mar 2023', 'Weekly', 'Commercial', '1', '110']
  # routes << ['DR2', 'MDR', '12 D 62550', 'Constantin Hreniuc', 'Dominick Gaughan', '', '', '27 Feb 2023', 'Weekly', 'Commercial', '1', '120']
  # routes << ['DR2', 'MDR', '12 D 62550', 'Constantin Hreniuc', 'Dominick Gaughan', '', '', '28 Feb 2023', 'Weekly', 'Commercial', '1', '120']
  # routes << ['DR2', 'MDR', '12 D 62550', 'Constantin Hreniuc', 'Dominick Gaughan', '', '', '01 Mar 2023', 'Weekly', 'Commercial', '1', '120']
  # routes << ['DR2', 'MDR', '12 D 62550', 'Constantin Hreniuc', 'Dominick Gaughan', '', '', '02 Mar 2023', 'Weekly', 'Commercial', '1', '120']
  # routes << ['DR2', 'MDR', '12 D 62550', 'Constantin Hreniuc', 'Dominick Gaughan', '', '', '03 Mar 2023', 'Weekly', 'Commercial', '1', '120']
  # routes << ['DR2', 'MDR', '212 D 14960', 'Daniel Boldojar', 'Erik Diaz', '', '', '04 Mar 2023', 'Weekly', 'Commercial', '1', '120']
  # routes << ['DR5', 'MDR', '', 'Cristian David', 'Daniel Gonzalez', 'John Guilfoyle', '', '27 Feb 2023', 'Weekly', 'Commercial', '2', '130']
  # routes << ['DR5', 'MDR', '132 D 12946', 'Cristian David', 'Daniel Gonzalez', 'John Guilfoyle', '', '28 Feb 2023', 'Weekly', 'Commercial', '2', '130']
  # routes << ['DR5', 'MDR', '', 'Cristian David', 'Ruben Villa', 'John Guilfoyle', '', '01 Mar 2023', 'Weekly', 'Commercial', '2', '130']
  # routes << ['DR5', 'MDR', '', 'Cristian David', 'Ruben Villa', '', '', '02 Mar 2023', 'Weekly', 'Commercial', '1', '130']
  # routes << ['DR5', 'MDR', '', 'Cristian David', 'Ruben Villa', 'John Guilfoyle', '', '03 Mar 2023', 'Weekly', 'Commercial', '2', '130']
  # routes << ['DR6', 'MDR', '201 D 23423', 'Trevor Cross', 'David Fitzmaurice', '', '', '28 Feb 2023', 'Weekly', 'Commercial', '1', '140']
  # routes << ['DR6', 'MDR', '201 D 23423', 'Trevor Cross', 'David Fitzmaurice', '', '', '02 Mar 2023', 'Weekly', 'Commercial', '1', '140']
  # routes << ['DS1', 'Skip Waste', '222 D 2710', 'Andrei Juc', '', '', '', '27 Feb 2023', 'Weekly', 'Skip', '0', '220']
  # routes << ['DS1', 'Skip Waste', '222 D 2387', 'Andrei Juc', '', '', '', '28 Feb 2023', 'Weekly', 'Skip', '0', '220']
  # routes << ['DS1', 'Skip Waste', '222 D 2387', 'Andrei Juc', '', '', '', '01 Mar 2023', 'Weekly', 'Skip', '0', '220']
  # routes << ['DS1', 'Skip Waste', '222 D 2387', 'Andrei Juc', '', '', '', '02 Mar 2023', 'Weekly', 'Skip', '0', '220']
  # routes << ['DS1', 'Skip Waste', '222 D 2387', 'Andrei Juc', '', '', '', '03 Mar 2023', 'Weekly', 'Skip', '0', '220']
  # routes << ['DS1', 'Skip Waste', '222 D 2710', 'Steven Flynn', '', '', '', '04 Mar 2023', 'Weekly', 'Skip', '0', '220']
  # routes << ['DS2', 'Skip Waste', '222 D 2387', 'Iulian Oruz', '', '', '', '04 Mar 2023', 'Weekly', 'Skip', '0', '230']
  # routes << ['DU1', 'Ramps', '151 D 43281', 'Michael Nolan', '', '', '', '27 Feb 2023', 'Weekly', 'Commercial', '0', '150']
  # routes << ['DU1', 'Ramps', '151 D 43281', 'Michael Nolan', '', '', '', '28 Feb 2023', 'Weekly', 'Commercial', '0', '150']
  # routes << ['DU1', 'Ramps', '151 D 43281', 'Michael Nolan', '', '', '', '01 Mar 2023', 'Weekly', 'Commercial', '0', '150']
  # routes << ['DU1', 'Ramps', '151 D 43281', 'Michael Nolan', '', '', '', '02 Mar 2023', 'Weekly', 'Commercial', '0', '150']
  # routes << ['DU1', 'Ramps', '151 D 43281', 'Michael Nolan', '', '', '', '03 Mar 2023', 'Weekly', 'Commercial', '0', '150']
  # routes << ['DU2', 'Ramps', '182 D 25614', 'Albert Manescu', '', '', '', '27 Feb 2023', 'Weekly', 'Commercial', '0', '160']
  # routes << ['DU2', 'Ramps', '182 D 25614', 'Albert Manescu', '', '', '', '28 Feb 2023', 'Weekly', 'Commercial', '0', '160']
  # routes << ['DU2', 'Ramps', '182 D 25614', 'Albert Manescu', '', '', '', '01 Mar 2023', 'Weekly', 'Commercial', '0', '160']
  # routes << ['DU2', 'Ramps', '182 D 25614', 'Albert Manescu', '', '', '', '02 Mar 2023', 'Weekly', 'Commercial', '0', '160']
  # routes << ['DU2', 'Ramps', '182 D 25614', 'Albert Manescu', '', '', '', '03 Mar 2023', 'Weekly', 'Commercial', '0', '160']
  # routes << ['DW1', 'GW', '221 D 29656', 'Daniel Boldojar', 'Andrew Egan', '', '', '27 Feb 2023', 'Weekly', 'Commercial', '1', '10']
  # routes << ['DW1', 'GW', '221 D 29656', 'Daniel Boldojar', 'Andrew Egan', 'Daniel Marin', '', '28 Feb 2023', 'Weekly', 'Commercial', '2', '10']
  # routes << ['DW1', 'GW', '221 D 29656', 'Daniel Boldojar', 'Andrew Egan', '', '', '01 Mar 2023', 'Weekly', 'Commercial', '1', '10']
  # routes << ['DW1', 'GW', '221 D 29656', 'Daniel Boldojar', 'Andrew Egan', '', '', '02 Mar 2023', 'Weekly', 'Commercial', '1', '10']
  # routes << ['DW1', 'GW', '221 D 29656', 'Daniel Boldojar', 'Andrew Egan', '', '', '03 Mar 2023', 'Weekly', 'Commercial', '1', '10']
  # routes << ['DW1', 'GW', '221 D 29656', 'Daniel Nica', 'Noel Daly', '', '', '04 Mar 2023', 'Weekly', 'Commercial', '1', '10']
  # routes << ['DW2', 'GW', '161 D 27073', 'David Brennan', 'Richard Larkin', 'Patrick Cullen', '', '27 Feb 2023', 'Weekly', 'Commercial', '2', '20']
  # routes << ['DW2', 'GW', '161 D 27073', 'David Brennan', 'Richard Larkin', 'Patrick Cullen', '', '28 Feb 2023', 'Weekly', 'Commercial', '2', '20']
  # routes << ['DW2', 'GW', '161 D 27073', 'David Brennan', 'Richard Larkin', 'Patrick Cullen', '', '01 Mar 2023', 'Weekly', 'Commercial', '2', '20']
  # routes << ['DW2', 'GW', '161 D 27073', 'David Brennan', 'Richard Larkin', '', '', '02 Mar 2023', 'Weekly', 'Commercial', '1', '20']
  # routes << ['DW2', 'GW', '161 D 27073', 'David Brennan', 'Richard Larkin', 'Patrick Cullen', '', '03 Mar 2023', 'Weekly', 'Commercial', '2', '20']
  # routes << ['DW2', 'GW', '201 D 23423', 'Roman Savan', 'Desmond Crowley', '', '', '04 Mar 2023', 'Weekly', 'Commercial', '1', '20']
  # routes << ['DW3', 'GW', '10 D 135981', 'Sergiu Cautisanu', 'Erik Diaz', '', '', '27 Feb 2023', 'Weekly', 'Commercial', '1', '30']
  # routes << ['DW3', 'GW', '10 D 135981', 'Sergiu Cautisanu', 'Erik Diaz', '', '', '28 Feb 2023', 'Weekly', 'Commercial', '1', '30']
  # routes << ['DW3', 'GW', '10 D 135981', 'Sergiu Cautisanu', 'Erik Diaz', '', '', '01 Mar 2023', 'Weekly', 'Commercial', '1', '30']
  # routes << ['DW3', 'GW', '10 D 135981', 'Sergiu Cautisanu', 'Erik Diaz', '', '', '02 Mar 2023', 'Weekly', 'Commercial', '1', '30']
  # routes << ['DW3', 'GW', '10 D 135981', 'Sergiu Cautisanu', 'Erik Diaz', '', '', '03 Mar 2023', 'Weekly', 'Commercial', '1', '30']
  # routes << ['DW4', 'GW', '', '', 'Ciprian Ivan', '', '', '27 Feb 2023', 'Weekly', 'Commercial', '1', '40']
  # routes << ['DW4', 'GW', '10 D 132295', 'Vadimas Tukaciauskas', 'Ciprian Ivan', '', '', '28 Feb 2023', 'Weekly', 'Commercial', '1', '40']
  # routes << ['DW4', 'GW', '10 D 132295', 'Vadimas Tukaciauskas', 'Ciprian Ivan', 'Stephen Hayes', '', '01 Mar 2023', 'Weekly', 'Commercial', '2', '40']
  # routes << ['DW4', 'GW', '10 D 132295', 'Vadimas Tukaciauskas', 'Ciprian Ivan', '', '', '02 Mar 2023', 'Weekly', 'Commercial', '1', '40']
  # routes << ['DW4', 'GW', '10 D 132295', 'Vadimas Tukaciauskas', 'Ciprian Ivan', 'Stephen Hayes', '', '03 Mar 2023', 'Weekly', 'Commercial', '2', '40']
  # routes << ['DW5', 'GW', '', 'Przemyslaw Procner', 'Jian Ciu ', 'Janko Knezevic', 'Stephen Hayes', '27 Feb 2023', 'Weekly', 'Commercial', '3', '50']
  # routes << ['DW5', 'GW', '201 D 23422', 'Przemyslaw Procner', 'Jian Ciu ', 'Janko Knezevic', 'Stephen Hayes', '28 Feb 2023', 'Weekly', 'Commercial', '3', '50']
  # routes << ['DW5', 'GW', '', 'Przemyslaw Procner', 'Jian Ciu ', 'Janko Knezevic', 'Daniel Gonzalez', '01 Mar 2023', 'Weekly', 'Commercial', '3', '50']
  # routes << ['DW5', 'GW', '', 'Przemyslaw Procner', 'Jian Ciu ', '', '', '02 Mar 2023', 'Weekly', 'Commercial', '1', '50']
  # routes << ['DW5', 'GW', '', 'Przemyslaw Procner', 'Jian Ciu ', 'Janko Knezevic', 'Daniel Gonzalez', '03 Mar 2023', 'Weekly', 'Commercial', '3', '50']
  # routes << ['DW5', 'GW', '221 D 31710', 'Cristian Antal', 'Ionut Stan', '', '', '04 Mar 2023', 'Weekly', 'Commercial', '1', '50']
  # routes << ['DW5', 'GW', '221 D 31710', 'Cristian David', 'Ruben Villa', '', '', '05 Jun 2023', 'Weekly', 'Commercial', '1', '50']
  # routes << ['DW6', 'GW', '201 D 23423', 'Trevor Cross', 'David Fitzmaurice', '', '', '27 Feb 2023', 'Weekly', 'Commercial', '1', '60']
  # routes << ['DW6', 'GW', '201 D 23423', 'Trevor Cross', 'David Fitzmaurice', '', '', '01 Mar 2023', 'Weekly', 'Commercial', '1', '60']
  # routes << ['DW6', 'GW', '201 D 23423', 'Trevor Cross', 'David Fitzmaurice', '', '', '03 Mar 2023', 'Weekly', 'Commercial', '1', '60']
  # routes << ['Yard', 'Misc', 'NA', 'Eoin Ferriter', 'Alin Vaduva', '', '', '27 Feb 2023', 'Weekly', 'Commercial', '0', '250']
  # routes << ['Yard', 'Misc', 'NA', 'Eoin Ferriter', 'Alin Vaduva', '', '', '28 Feb 2023', 'Weekly', 'Commercial', '0', '250']
  # routes << ['Yard', 'Misc', 'NA', 'Eoin Ferriter', 'Alin Vaduva', '', '', '01 Mar 2023', 'Weekly', 'Commercial', '0', '250']
  # routes << ['Yard', 'Misc', 'NA', 'Eoin Ferriter', 'Alin Vaduva', '', '', '02 Mar 2023', 'Weekly', 'Commercial', '0', '250']
  # routes << ['Yard', 'Misc', 'NA', 'Eoin Ferriter', 'Alin Vaduva', '', '', '03 Mar 2023', 'Weekly', 'Commercial', '0', '250']
  # routes << ['Shunting', 'Misc', 'NA', 'Cristian Antal', 'Cristian Antal', '', '', '27 Feb 2023', 'Weekly', 'Commercial', '0', '260']
  # routes << ['Shunting', 'Misc', 'NA', 'Cristian Antal', 'Cristian Antal', '', '', '28 Feb 2023', 'Weekly', 'Commercial', '0', '260']
  # routes << ['Shunting', 'Misc', 'NA', 'Cristian Antal', 'Cristian Antal', '', '', '01 Mar 2023', 'Weekly', 'Commercial', '0', '260']
  # routes << ['Shunting', 'Misc', 'NA', 'Cristian Antal', 'Cristian Antal', '', '', '02 Mar 2023', 'Weekly', 'Commercial', '0', '260']
  # routes << ['Shunting', 'Misc', 'NA', 'Cristian Antal', 'Cristian Antal', '', '', '03 Mar 2023', 'Weekly', 'Commercial', '0', '260']
  # routes << ['Zone I', 'ORG', '201 D 23422', 'Tito Holandes', 'Desmond Crowley', 'Ryan Wilson', '', '13 Feb 2023', 'Fortnightly', 'Household', '2', '310']
  # routes << ['Zone I', 'MDR', '10 D 132294', 'Martin Roche', 'Stephen Murphy', 'Conor Callis', '', '13 Feb 2023', 'Fortnightly', 'Household', '2', '320']
  # routes << ['Zone J', 'MDR & ORG', '10 TN 6841', 'Nechko Chobanov', 'Colm Meagher', 'Adam Woods', '', '13 Feb 2023', 'Fortnightly', 'Household', '2', '330']
  # routes << ['Zone K', 'MDR & ORG', '12 D 61182', 'Mikolaj Zelazny', 'Florin Lazar', 'Marian Carbunaru', '', '13 Feb 2023', 'Fortnightly', 'Household', '2', '340']
  # routes << ['Zone L', 'MDR', '221 D 31714', 'John Deveraux', 'Jack Walsh', 'Darren Hyland', '', '13 Feb 2023', 'Fortnightly', 'Household', '2', '350']
  # routes << ['Zone L', 'ORG', '171 D 16518', 'David O''Brien', 'Shehzaad Summun', 'Aaron Gabbett', '', '13 Feb 2023', 'Fortnightly', 'Household', '2', '360']
  # routes << ['Zone M', 'MDR & ORG', '131 D 36336', 'Marek Dolata', 'Philippe Solal', 'Arifeldo Chobanov', '', '13 Feb 2023', 'Fortnightly', 'Household', '2', '370']
  # routes << ['Zone N', 'GW', '132 D 13059', 'Marius Vaskevicius', 'Sam Dunne', 'Vlad Grzibovskis', '', '13 Feb 2023', 'Fortnightly', 'Household', '2', '380']
  # routes << ['Zone O', 'GW', '172 G 1758', 'Steven Byrne', 'Edgar Hinojosa', 'Joshua Culverwell', '', '13 Feb 2023', 'Fortnightly', 'Household', '2', '390']
  # routes << ['Zone P', 'GW', '212 D 14960', 'Daniel Nica', 'Noel Daly', 'Mark Coogan', '', '13 Feb 2023', 'Fortnightly', 'Household', '2', '400']
  # routes << ['Zone Q', 'GW', '221 D 31710', 'Alan Dunne', 'Conor Doyle', 'Jason Clarke', '', '13 Feb 2023', 'Fortnightly', 'Household', '2', '410']
  # routes << ['Zone R', 'GW', '11 D 60471', 'Iulian Oruz', 'Eric Daly', 'Daniel Marin', '', '13 Feb 2023', 'Fortnightly', 'Household', '2', '420']
  # routes << ['Zone X/Y', 'MDR & ORG', '132 D 12761', 'Roman Savan', 'Mircea Draghici', 'Ionut Stan', '', '13 Feb 2023', 'Fortnightly', 'Household', '2', '430']
  # routes << ['Zone I', 'ORG', '201 D 23422', 'Tito Holandes', 'Desmond Crowley', '', '', '14 Feb 2023', 'Fortnightly', 'Household', '1', '310']
  # routes << ['Zone I', 'MDR', '10 D 132294', 'Martin Roche', 'Stephen Murphy', 'Conor Callis', '', '14 Feb 2023', 'Fortnightly', 'Household', '2', '320']
  # routes << ['Zone J', 'MDR & ORG', '10 TN 6841', 'Nechko Chobanov', 'Colm Meagher', 'Adam Woods', '', '14 Feb 2023', 'Fortnightly', 'Household', '2', '330']
  # routes << ['Zone K', 'MDR & ORG', '12 D 61182', 'Mikolaj Zelazny', 'Florin Lazar', 'Marian Carbunaru', '', '14 Feb 2023', 'Fortnightly', 'Household', '2', '340']
  # routes << ['Zone L', 'MDR', '221 D 31714', 'Bogdan Anghelescu', 'Jack Walsh', 'Darren Hyland', '', '14 Feb 2023', 'Fortnightly', 'Household', '2', '350']
  # routes << ['Zone L', 'ORG', '171 D 16518', 'David O''Brien', 'Shehzaad Summun', 'Aaron Gabbett', '', '14 Feb 2023', 'Fortnightly', 'Household', '2', '360']
  # routes << ['Zone M', 'MDR & ORG', '131 D 36336', 'Marek Dolata', 'Philippe Solal', 'Corey Grehan', '', '14 Feb 2023', 'Fortnightly', 'Household', '2', '370']
  # routes << ['Zone N', 'GW', '132 D 13059', 'Marius Vaskevicius', 'Sam Dunne', 'Vlad Grzibovskis', '', '14 Feb 2023', 'Fortnightly', 'Household', '2', '380']
  # routes << ['Zone O', 'GW', '172 G 1758', 'Steven Byrne', 'Edgar Hinojosa', 'Joshua Culverwell', '', '14 Feb 2023', 'Fortnightly', 'Household', '2', '390']
  # routes << ['Zone P', 'GW', '212 D 14960', 'Daniel Nica', 'Noel Daly', 'Mark Coogan', '', '14 Feb 2023', 'Fortnightly', 'Household', '2', '400']
  # routes << ['Zone Q', 'GW', '221 D 31710', 'Alan Dunne', 'Conor Doyle', 'Jason Clarke', '', '14 Feb 2023', 'Fortnightly', 'Household', '2', '410']
  # routes << ['Zone R', 'GW', '11 D 60471', 'Iulian Oruz', 'Eric Daly', 'Andres Clemenger', '', '14 Feb 2023', 'Fortnightly', 'Household', '2', '420']
  # routes << ['Zone X/Y', 'MDR & ORG', '132 D 12761', 'Roman Savan', 'Mircea Draghici', 'Ionut Stan', '', '14 Feb 2023', 'Fortnightly', 'Household', '2', '430']
  # routes << ['Zone I', 'ORG', '201 D 23422', 'Tito Holandes', 'Desmond Crowley', 'Ryan Wilson', '', '15 Feb 2023', 'Fortnightly', 'Household', '2', '310']
  # routes << ['Zone I', 'MDR', '10 D 132292', 'Martin Roche', 'Stephen Murphy', 'Conor Callis', '', '15 Feb 2023', 'Fortnightly', 'Household', '2', '320']
  # routes << ['Zone J', 'MDR & ORG', '10 TN 6841', 'Nechko Chobanov', 'Colm Meagher', 'Adam Woods', '', '15 Feb 2023', 'Fortnightly', 'Household', '2', '330']
  # routes << ['Zone K', 'MDR & ORG', '12 D 61182', 'Mikolaj Zelazny', 'Florin Lazar', 'Andres Clemenger', '', '15 Feb 2023', 'Fortnightly', 'Household', '2', '340']
  # routes << ['Zone L', 'MDR', '221 D 31714', 'Bogdan Anghelescu', 'Jack Walsh', 'Darren Hyland', '', '15 Feb 2023', 'Fortnightly', 'Household', '2', '350']
  # routes << ['Zone L', 'ORG', '171 D 16518', 'David O''Brien', 'Arifeldo Chobanov', 'Marian Carbunaru', '', '15 Feb 2023', 'Fortnightly', 'Household', '2', '360']
  # routes << ['Zone M', 'MDR & ORG', '131 D 36336', 'Marek Dolata', 'Philippe Solal', 'Corey Grehan', '', '15 Feb 2023', 'Fortnightly', 'Household', '2', '370']
  # routes << ['Zone N', 'GW', '132 D 13059', 'Marius Vaskevicius', 'Sam Dunne', 'Vlad Grzibovskis', '', '15 Feb 2023', 'Fortnightly', 'Household', '2', '380']
  # routes << ['Zone O', 'GW', '172 G 1758', 'John Deveraux', 'Edgar Hinojosa', 'Shehzaad Summun', '', '15 Feb 2023', 'Fortnightly', 'Household', '2', '390']
  # routes << ['Zone P', 'GW', '212 D 14960', 'Daniel Nica', 'Noel Daly', 'Mark Coogan', '', '15 Feb 2023', 'Fortnightly', 'Household', '2', '400']
  # routes << ['Zone Q', 'GW', '221 D 31710', 'Alan Dunne', 'Conor Doyle', 'Jason Clarke', '', '15 Feb 2023', 'Fortnightly', 'Household', '2', '410']
  # routes << ['Zone R', 'GW', '11 D 60471', 'Iulian Oruz', 'Mircea Draghici', 'Daniel Marin', '', '15 Feb 2023', 'Fortnightly', 'Household', '2', '420']
  # routes << ['Zone X/Y', 'MDR & ORG', '132 D 12761', 'Roman Savan', 'Joshua Culverwell', 'Ionut Stan', '', '15 Feb 2023', 'Fortnightly', 'Household', '2', '430']
  # routes << ['Zone I', 'ORG', '201 D 23422', 'Tito Holandes', 'Desmond Crowley', 'Ryan Wilson', '', '16 Feb 2023', 'Fortnightly', 'Household', '2', '310']
  # routes << ['Zone I', 'MDR', '10 D 132292', 'Martin Roche', 'Stephen Murphy', 'Conor Callis', '', '16 Feb 2023', 'Fortnightly', 'Household', '2', '320']
  # routes << ['Zone J', 'MDR & ORG', '10 TN 6841', 'Nechko Chobanov', 'Colm Meagher', 'Adam Woods', '', '16 Feb 2023', 'Fortnightly', 'Household', '2', '330']
  # routes << ['Zone K', 'MDR & ORG', '12 D 61182', 'Mikolaj Zelazny', 'Florin Lazar', 'Andres Clemenger', '', '16 Feb 2023', 'Fortnightly', 'Household', '2', '340']
  # routes << ['Zone L', 'MDR', '221 D 31714', 'Bogdan Anghelescu', 'Jack Walsh', 'Darren Hyland', '', '16 Feb 2023', 'Fortnightly', 'Household', '2', '350']
  # routes << ['Zone L', 'ORG', '171 D 16518', 'David O''Brien', 'Arifeldo Chobanov', 'Marian Carbunaru', '', '16 Feb 2023', 'Fortnightly', 'Household', '2', '360']
  # routes << ['Zone M', 'MDR & ORG', '131 D 36336', 'Marek Dolata', 'Philippe Solal', 'Corey Grehan', '', '16 Feb 2023', 'Fortnightly', 'Household', '2', '370']
  # routes << ['Zone N', 'GW', '132 D 13059', 'Marius Vaskevicius', 'Sam Dunne', 'Vlad Grzibovskis', '', '16 Feb 2023', 'Fortnightly', 'Household', '2', '380']
  # routes << ['Zone O', 'GW', '172 G 1758', 'John Deveraux', 'Edgar Hinojosa', 'Shehzaad Summun', '', '16 Feb 2023', 'Fortnightly', 'Household', '2', '390']
  # routes << ['Zone P', 'GW', '212 D 14960', 'Daniel Nica', 'Noel Daly', 'Mark Coogan', '', '16 Feb 2023', 'Fortnightly', 'Household', '2', '400']
  # routes << ['Zone Q', 'GW', '221 D 31710', 'Alan Dunne', 'Conor Doyle', 'Jason Clarke', '', '16 Feb 2023', 'Fortnightly', 'Household', '2', '410']
  # routes << ['Zone R', 'GW', '11 D 60471', 'Iulian Oruz', 'Mircea Draghici', 'Daniel Marin', '', '16 Feb 2023', 'Fortnightly', 'Household', '2', '420']
  # routes << ['Zone X/Y', 'MDR & ORG', '132 D 12761', 'Roman Savan', 'Joshua Culverwell', 'Ionut Stan', '', '16 Feb 2023', 'Fortnightly', 'Household', '2', '430']
  # routes << ['Zone I', 'ORG', '201 D 23422', 'Tito Holandes', 'Desmond Crowley', 'Ryan Wilson', '', '17 Feb 2023', 'Fortnightly', 'Household', '2', '310']
  # routes << ['Zone I', 'MDR', '10 D 132292', 'Martin Roche', 'Stephen Murphy', 'Conor Callis', '', '17 Feb 2023', 'Fortnightly', 'Household', '2', '320']
  # routes << ['Zone J', 'MDR & ORG', '10 TN 6841', 'Nechko Chobanov', 'Colm Meagher', 'Adam Woods', '', '17 Feb 2023', 'Fortnightly', 'Household', '2', '330']
  # routes << ['Zone K', 'MDR & ORG', '12 D 61182', 'Mikolaj Zelazny', 'Florin Lazar', 'Andres Clemenger', '', '17 Feb 2023', 'Fortnightly', 'Household', '2', '340']
  # routes << ['Zone L', 'MDR', '221 D 31714', 'Bogdan Anghelescu', 'Jack Walsh', 'Darren Hyland', '', '17 Feb 2023', 'Fortnightly', 'Household', '2', '350']
  # routes << ['Zone L', 'ORG', '171 D 16518', 'David O''Brien', 'Arifeldo Chobanov', 'Marian Carbunaru', '', '17 Feb 2023', 'Fortnightly', 'Household', '2', '360']
  # routes << ['Zone M', 'MDR & ORG', '131 D 36336', 'Marek Dolata', 'Philippe Solal', 'Corey Grehan', '', '17 Feb 2023', 'Fortnightly', 'Household', '2', '370']
  # routes << ['Zone N', 'GW', '132 D 13059', 'Marius Vaskevicius', 'Sam Dunne', 'Vlad Grzibovskis', '', '17 Feb 2023', 'Fortnightly', 'Household', '2', '380']
  # routes << ['Zone O', 'GW', '172 G 1758', 'John Deveraux', 'Edgar Hinojosa', 'Shehzaad Summun', '', '17 Feb 2023', 'Fortnightly', 'Household', '2', '390']
  # routes << ['Zone P', 'GW', '212 D 14960', 'Daniel Nica', 'Noel Daly', 'Mark Coogan', '', '17 Feb 2023', 'Fortnightly', 'Household', '2', '400']
  # routes << ['Zone Q', 'GW', '221 D 31710', 'Alan Dunne', 'Conor Doyle', 'Jason Clarke', '', '17 Feb 2023', 'Fortnightly', 'Household', '2', '410']
  # routes << ['Zone R', 'GW', '11 D 60471', 'Iulian Oruz', 'Mircea Draghici', 'Daniel Marin', '', '17 Feb 2023', 'Fortnightly', 'Household', '2', '420']
  # routes << ['Zone X/Y', 'MDR & ORG', '132 D 12761', 'Roman Savan', 'Joshua Culverwell', 'Ionut Stan', '', '17 Feb 2023', 'Fortnightly', 'Household', '2', '430']
  # routes << ['DUBR', 'GW', '201 D 23422', 'Bogdan Anghelescu', '', '', '', '18 Feb 2023', 'Weekly', 'Household', '0', '480']
  # routes << ['Zone I', 'GW', '201 D 23422', 'Tito Holandes', 'Desmond Crowley', 'Ryan Wilson', '', '20 Feb 2023', 'Fortnightly', 'Household', '2', '510']
  # routes << ['Zone J', 'GW', '132 D 13059', 'Nechko Chobanov', 'Colm Meagher', 'Adam Woods', '', '20 Feb 2023', 'Fortnightly', 'Household', '2', '520']
  # routes << ['Zone K', 'GW', '221 D 25656', 'Mikolaj Zelazny', 'Jack Walsh', 'Florin Lazar', '', '20 Feb 2023', 'Fortnightly', 'Household', '2', '530']
  # routes << ['Zone L', 'GW', '171 D 16518', 'David O''Brien', 'Aaron Gabbett', 'Shehzaad Summun', '', '20 Feb 2023', 'Fortnightly', 'Household', '2', '540']
  # routes << ['Zone M', 'GW', '221 D 31710', 'Marek Dolata', 'Philippe Solal', 'Arifeldo Chobanov', '', '20 Feb 2023', 'Fortnightly', 'Household', '2', '550']
  # routes << ['Zone N', 'MDR & ORG', '10 TN 6841', 'Marius Vaskevicius', 'Vlad Grzibovskis', 'Eoin Ferriter', '', '20 Feb 2023', 'Fortnightly', 'Household', '2', '560']
  # routes << ['Zone O', 'ORG', '10 D 132294', 'Carl Fay', 'Steven Byrne', 'Darren Hyland', 'Marian Carbunaru', '20 Feb 2023', 'Fortnightly', 'Household', '3', '570']
  # routes << ['Zone O', 'MDR', '172 G 1758', 'Jason Fenlon', 'Edgar Hinojosa', 'Cyril Cogan', '', '20 Feb 2023', 'Fortnightly', 'Household', '2', '580']
  # routes << ['Zone P', 'MDR & ORG', '12 D 61182', 'Daniel Nica', 'Noel Daly', 'Mark Coogan', '', '20 Feb 2023', 'Fortnightly', 'Household', '2', '590']
  # routes << ['Zone Q', 'MDR & ORG', '131 D 36336', 'Vadimas Tukaciauskas', 'Conor Doyle', 'Jason Clarke', '', '20 Feb 2023', 'Fortnightly', 'Household', '2', '600']
  # routes << ['Zone R', 'MDR', '11 D 60471', 'Iulian Oruz', 'Eric Daly', 'Joshua Culverwell', '', '20 Feb 2023', 'Fortnightly', 'Household', '2', '610']
  # routes << ['Zone R', 'ORG', '221 D 31714', 'Kacper Zdrojewski', 'Conor Callis', 'Stephen Murphy', '', '20 Feb 2023', 'Fortnightly', 'Household', '2', '620']
  # routes << ['Zone X/Y', 'MDR & ORG', '132 D 12761', 'Roman Savan', 'Andres Clemenger', 'Ionut Stan', '', '20 Feb 2023', 'Fortnightly', 'Household', '2', '630']
  # routes << ['Zone I', 'GW', '201 D 23422', 'Tito Holandes', 'Desmond Crowley', 'Ryan Wilson', '', '21 Feb 2023', 'Fortnightly', 'Household', '2', '510']
  # routes << ['Zone J', 'GW', '132 D 13059', 'Nechko Chobanov', 'Colm Meagher', 'Adam Woods', '', '21 Feb 2023', 'Fortnightly', 'Household', '2', '520']
  # routes << ['Zone K', 'GW', '221 D 25656', 'Mikolaj Zelazny', 'Jack Walsh', 'Florin Lazar', '', '21 Feb 2023', 'Fortnightly', 'Household', '2', '530']
  # routes << ['Zone L', 'GW', '171 D 16518', 'David O''Brien', 'Aaron Gabbett', 'Shehzaad Summun', '', '21 Feb 2023', 'Fortnightly', 'Household', '2', '540']
  # routes << ['Zone M', 'GW', '221 D 31710', 'Marek Dolata', 'Philippe Solal', 'Arifeldo Chobanov', '', '21 Feb 2023', 'Fortnightly', 'Household', '2', '550']
  # routes << ['Zone N', 'MDR & ORG', '10 TN 6841', 'Marius Vaskevicius', 'Vlad Grzibovskis', 'Eoin Ferriter', '', '21 Feb 2023', 'Fortnightly', 'Household', '2', '560']
  # routes << ['Zone O', 'ORG', '10 D 132294', 'Carl Fay', 'Steven Byrne', 'Darren Hyland', 'Marian Carbunaru', '21 Feb 2023', 'Fortnightly', 'Household', '3', '570']
  # routes << ['Zone O', 'MDR', '172 G 1758', 'Jason Fenlon', 'Edgar Hinojosa', 'Cyril Cogan', '', '21 Feb 2023', 'Fortnightly', 'Household', '2', '580']
  # routes << ['Zone P', 'MDR & ORG', '12 D 61182', 'Daniel Nica', 'Noel Daly', 'Mark Coogan', '', '21 Feb 2023', 'Fortnightly', 'Household', '2', '590']
  # routes << ['Zone Q', 'MDR & ORG', '131 D 36336', 'Vadimas Tukaciauskas', 'Conor Doyle', 'Jason Clarke', '', '21 Feb 2023', 'Fortnightly', 'Household', '2', '600']
  # routes << ['Zone R', 'MDR', '11 D 60471', 'Iulian Oruz', 'Eric Daly', 'Joshua Culverwell', '', '21 Feb 2023', 'Fortnightly', 'Household', '2', '610']
  # routes << ['Zone R', 'ORG', '221 D 31714', 'Kacper Zdrojewski', 'Conor Callis', 'Stephen Murphy', '', '21 Feb 2023', 'Fortnightly', 'Household', '2', '620']
  # routes << ['Zone X/Y', 'MDR & ORG', '132 D 12761', 'Roman Savan', 'Andres Clemenger', 'Ionut Stan', '', '21 Feb 2023', 'Fortnightly', 'Household', '2', '630']
  # routes << ['Zone I', 'GW', '201 D 23422', 'Tito Holandes', 'Desmond Crowley', 'Ryan Wilson', '', '22 Feb 2023', 'Fortnightly', 'Household', '2', '510']
  # routes << ['Zone J', 'GW', '132 D 13059', 'Nechko Chobanov', 'Colm Meagher', 'Adam Woods', '', '22 Feb 2023', 'Fortnightly', 'Household', '2', '520']
  # routes << ['Zone K', 'GW', '221 D 25656', 'Mikolaj Zelazny', 'Jack Walsh', 'Florin Lazar', '', '22 Feb 2023', 'Fortnightly', 'Household', '2', '530']
  # routes << ['Zone L', 'GW', '171 D 16518', 'David O''Brien', 'Aaron Gabbett', 'Shehzaad Summun', '', '22 Feb 2023', 'Fortnightly', 'Household', '2', '540']
  # routes << ['Zone M', 'GW', '221 D 31710', 'Marek Dolata', 'Philippe Solal', 'Arifeldo Chobanov', '', '22 Feb 2023', 'Fortnightly', 'Household', '2', '550']
  # routes << ['Zone N', 'MDR & ORG', '10 TN 6841', 'Marius Vaskevicius', 'Vlad Grzibovskis', 'Eoin Ferriter', '', '22 Feb 2023', 'Fortnightly', 'Household', '2', '560']
  # routes << ['Zone O', 'ORG', '10 D 132294', 'Carl Fay', 'Steven Byrne', 'Darren Hyland', 'Marian Carbunaru', '22 Feb 2023', 'Fortnightly', 'Household', '3', '570']
  # routes << ['Zone O', 'MDR', '172 G 1758', 'Jason Fenlon', 'Edgar Hinojosa', 'Cyril Cogan', '', '22 Feb 2023', 'Fortnightly', 'Household', '2', '580']
  # routes << ['Zone P', 'MDR & ORG', '12 D 61182', 'Daniel Nica', 'Noel Daly', 'Mark Coogan', '', '22 Feb 2023', 'Fortnightly', 'Household', '2', '590']
  # routes << ['Zone Q', 'MDR & ORG', '131 D 36336', 'Vadimas Tukaciauskas', 'Conor Doyle', 'Jason Clarke', '', '22 Feb 2023', 'Fortnightly', 'Household', '2', '600']
  # routes << ['Zone R', 'MDR', '11 D 60471', 'Iulian Oruz', 'Eric Daly', 'Joshua Culverwell', '', '22 Feb 2023', 'Fortnightly', 'Household', '2', '610']
  # routes << ['Zone R', 'ORG', '221 D 31714', 'Kacper Zdrojewski', 'Conor Callis', 'Stephen Murphy', '', '22 Feb 2023', 'Fortnightly', 'Household', '2', '620']
  # routes << ['Zone X/Y', 'MDR & ORG', '132 D 12761', 'Roman Savan', 'Andres Clemenger', 'Ionut Stan', '', '22 Feb 2023', 'Fortnightly', 'Household', '2', '630']
  # routes << ['Zone I', 'GW', '201 D 23422', 'Tito Holandes', 'Desmond Crowley', 'Ryan Wilson', '', '23 Feb 2023', 'Fortnightly', 'Household', '2', '510']
  # routes << ['Zone J', 'GW', '132 D 13059', 'Nechko Chobanov', 'Colm Meagher', 'Adam Woods', '', '23 Feb 2023', 'Fortnightly', 'Household', '2', '520']
  # routes << ['Zone K', 'GW', '221 D 25656', 'Mikolaj Zelazny', 'Jack Walsh', 'Florin Lazar', '', '23 Feb 2023', 'Fortnightly', 'Household', '2', '530']
  # routes << ['Zone L', 'GW', '171 D 16518', 'David O''Brien', 'Aaron Gabbett', 'Shehzaad Summun', '', '23 Feb 2023', 'Fortnightly', 'Household', '2', '540']
  # routes << ['Zone M', 'GW', '221 D 31710', 'Marek Dolata', 'Philippe Solal', 'Arifeldo Chobanov', '', '23 Feb 2023', 'Fortnightly', 'Household', '2', '550']
  # routes << ['Zone N', 'MDR & ORG', '10 TN 6841', 'Marius Vaskevicius', 'Vlad Grzibovskis', 'Eoin Ferriter', '', '23 Feb 2023', 'Fortnightly', 'Household', '2', '560']
  # routes << ['Zone O', 'ORG', '10 D 132294', 'Carl Fay', 'Steven Byrne', 'Darren Hyland', 'Marian Carbunaru', '23 Feb 2023', 'Fortnightly', 'Household', '3', '570']
  # routes << ['Zone O', 'MDR', '172 G 1758', 'Jason Fenlon', 'Edgar Hinojosa', 'Cyril Cogan', '', '23 Feb 2023', 'Fortnightly', 'Household', '2', '580']
  # routes << ['Zone P', 'MDR & ORG', '12 D 61182', 'Daniel Nica', 'Noel Daly', 'Mark Coogan', '', '23 Feb 2023', 'Fortnightly', 'Household', '2', '590']
  # routes << ['Zone Q', 'MDR & ORG', '131 D 36336', 'Vadimas Tukaciauskas', 'Conor Doyle', 'Jason Clarke', '', '23 Feb 2023', 'Fortnightly', 'Household', '2', '600']
  # routes << ['Zone R', 'MDR', '11 D 60471', 'Iulian Oruz', 'Eric Daly', 'Joshua Culverwell', '', '23 Feb 2023', 'Fortnightly', 'Household', '2', '610']
  # routes << ['Zone R', 'ORG', '221 D 31714', 'Kacper Zdrojewski', 'Conor Callis', 'Stephen Murphy', '', '23 Feb 2023', 'Fortnightly', 'Household', '2', '620']
  # routes << ['Zone X/Y', 'MDR & ORG', '132 D 12761', 'Roman Savan', 'Andres Clemenger', 'Ionut Stan', '', '23 Feb 2023', 'Fortnightly', 'Household', '2', '630']
  # routes << ['Zone I', 'GW', '201 D 23422', 'Tito Holandes', 'Desmond Crowley', 'Ryan Wilson', '', '24 Feb 2023', 'Fortnightly', 'Household', '2', '510']
  # routes << ['Zone J', 'GW', '132 D 13059', 'Nechko Chobanov', 'Colm Meagher', 'Adam Woods', '', '24 Feb 2023', 'Fortnightly', 'Household', '2', '520']
  # routes << ['Zone K', 'GW', '221 D 25656', 'Mikolaj Zelazny', 'Jack Walsh', 'Florin Lazar', '', '24 Feb 2023', 'Fortnightly', 'Household', '2', '530']
  # routes << ['Zone L', 'GW', '171 D 16518', 'David O''Brien', 'Aaron Gabbett', 'Shehzaad Summun', '', '24 Feb 2023', 'Fortnightly', 'Household', '2', '540']
  # routes << ['Zone M', 'GW', '221 D 31710', 'Marek Dolata', 'Philippe Solal', 'Arifeldo Chobanov', '', '24 Feb 2023', 'Fortnightly', 'Household', '2', '550']
  # routes << ['Zone N', 'MDR & ORG', '10 TN 6841', 'Marius Vaskevicius', 'Vlad Grzibovskis', 'Eoin Ferriter', '', '24 Feb 2023', 'Fortnightly', 'Household', '2', '560']
  # routes << ['Zone O', 'ORG', '10 D 132294', 'Carl Fay', 'Steven Byrne', 'Darren Hyland', 'Marian Carbunaru', '24 Feb 2023', 'Fortnightly', 'Household', '3', '570']
  # routes << ['Zone O', 'MDR', '172 G 1758', 'Jason Fenlon', 'Edgar Hinojosa', 'Cyril Cogan', '', '24 Feb 2023', 'Fortnightly', 'Household', '2', '580']
  # routes << ['Zone P', 'MDR & ORG', '12 D 61182', 'Daniel Nica', 'Noel Daly', 'Mark Coogan', '', '24 Feb 2023', 'Fortnightly', 'Household', '2', '590']
  # routes << ['Zone Q', 'MDR & ORG', '131 D 36336', 'Vadimas Tukaciauskas', 'Conor Doyle', 'Jason Clarke', '', '24 Feb 2023', 'Fortnightly', 'Household', '2', '600']
  # routes << ['Zone R', 'MDR', '11 D 60471', 'Iulian Oruz', 'Eric Daly', 'Joshua Culverwell', '', '24 Feb 2023', 'Fortnightly', 'Household', '2', '610']
  # routes << ['Zone R', 'ORG', '221 D 31714', 'Kacper Zdrojewski', 'Conor Callis', 'Stephen Murphy', '', '24 Feb 2023', 'Fortnightly', 'Household', '2', '620']
  # routes << ['Zone X/Y', 'MDR & ORG', '132 D 12761', 'Roman Savan', 'Andres Clemenger', 'Ionut Stan', '', '24 Feb 2023', 'Fortnightly', 'Household', '2', '630']

  # routes.each do |route|
  #   print "."
  #   waste = WasteType.find_or_create_by(description: route[1])
  #   vehicle = Vehicle.find_or_create_by(registration_no: route[2], location_id: location_id)
  #   frequency_id = FrequencyType.find_by(description: route[8]).id
  #   route_type_id = RouteType.find_or_create_by(description: route[9]).id
  #   driver = Employee.find_by(first_name: route[3].split(' ')[0], last_name: route[3].split(' ')[1])
  #   helper1 = Employee.find_by(first_name: route[4].split(' ')[0], last_name: route[4].split(' ')[1])
  #   helper2 = Employee.find_by(first_name: route[5].split(' ')[0], last_name: route[5].split(' ')[1])
  #   helper3 = Employee.find_by(first_name: route[6].split(' ')[0], last_name: route[6].split(' ')[1])

  #   if driver.nil? && !route[3].empty?
  #     puts "Driver not found: #{route[3]}"
  #   end
  #   if helper1.nil? && !route[4].empty?
  #     puts "Helper1 not found: #{route[4]}"
  #   end
  #   if helper2.nil? && !route[5].empty?
  #     puts "Helper2 not found: #{route[5]}"
  #   end
  #   if helper3.nil? && !route[6].empty?
  #     puts "Helper3 not found: #{route[6]}"
  #   end

  #   pos = route[11].to_i
  #   helper_number = route[10].to_i
  #   Plan.find_or_create_by(start_date: route[7].to_date,
  #                          route_type_id: route_type_id,
  #                          name: route[0],
  #                          location_id: location_id,
  #                          waste_type_id: waste.id,
  #                          frequency_type_id: frequency_id,
  #                          vehicle_id: vehicle&.id,
  #                          driver_id: driver&.id,
  #                          helper_a_id: helper1&.id,
  #                          helper_b_id: helper2&.id,
  #                          helper_c_id: helper3&.id,
  #                          position: pos,
  #                          helper_number: helper_number)
  # end
end
