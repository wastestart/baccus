

# Basic Job to Clean Up database and install dublin test data


# on zsh shell need to escape the [ ] with \[ \]
desc "Test Building Test Data."
task :dublin_test_data => :environment do |_t, args|


  # Clean up the database
  TimeLogEntry.delete_all
  Schedule.delete_all
  PlanOccurrenceException.delete_all
  PlanOccurrence.delete_all
  Plan.delete_all
  PlannedAbsence.delete_all
  TimeLog.delete_all
  Adjustment.delete_all
  Employee.delete_all
  Vehicle.delete_all

  location_id = Location.where(name: "Dublin").first.id
  # Vehicle.find_or_create_by(registration_no: '01 D 28928', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '04 G 4975', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '04 G 16862', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '05 D 73726', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '05 D 9291', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '05 G 10706', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '06 D 50001', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '06 D 50002', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '07 G 8005', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '08 D 74065' , location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '08 D 127647', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '08 D 50416', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '09 D 129340', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '10 D 130689', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '10 D 132292', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '10 D 132293', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '10 D 132294', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '10 D 132295', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '10 D 132837', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '10 TN 6841', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '12 D 56124', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '12 D 62550', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '131 D 1006', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '131 D 1015', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '131 D 1016', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '131 D 19135', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '131 D 8005', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '132 D 12994', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '132 D 11816', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '132 D 12507', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '132 D 12761', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '132 D 12946', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '132 D 13059', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '141 D 1243', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '141 D 1246', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '141 D 3533', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '141 D 3535', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '141 D 9263', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '141 D 9265', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '151 D 14839', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '151 D 14856', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '151 D 14865', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '151 D 43281', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '161 D 27073', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '161 D 27075', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '161 D 27076', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '162 G 722', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '171 D 16516', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '171 D 16518', location_id: location_id)
  # Vehicle.find_or_create_by(registration_no: '171 D 4841', location_id: location_id)

  helper_role_id = EmployeeRole.find_or_create_by(description: 'Helper').id
  driver_role_id = EmployeeRole.find_or_create_by(description: 'Driver').id

  Employee.find_or_create_by(first_name: 'Adam', last_name: 'McCabe', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Alan', last_name: 'Dunne', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Alan', last_name: 'Walsh', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Andrei', last_name: 'Juc', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Brian', last_name: 'ODwyer', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Chris', last_name: 'Megraw', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Ciaran', last_name: 'Weldon', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Constantin', last_name: 'Dascal', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Cristian', last_name: 'Antal', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Daniel', last_name: 'Boldojar', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Daniel', last_name: 'Hooper', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Daniel', last_name: 'Nica', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'David', last_name: 'Brennan', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Derek', last_name: 'Tierney', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Iulian', last_name: 'Oruz', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'John', last_name: 'Deveraux', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Kacper', last_name: 'Zdrojewski', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Karol', last_name: 'Baczysnki', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Kenton', last_name: 'Mayon', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Leo', last_name: 'Aungier', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Marios', last_name: 'Epure Catalin', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Marius', last_name: 'Vaskevicius', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Michael', last_name: 'Nolan', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Mikolaj', last_name: 'Zelazny', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Nechko', last_name: 'Chobanov', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Noel', last_name: 'Moran', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Patrick', last_name: 'Lawlor', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Paul', last_name: 'Foster', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Philip', last_name: 'Shanahan', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Przemyslaw', last_name: 'Procner', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Richard', last_name: 'Larkin', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Roman', last_name: 'Savan', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Sandeep', last_name: 'Sharma', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Sergiu', last_name: 'Cautisanu ', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Steven', last_name: 'Byrne', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Steven', last_name: 'Flynn', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Thomas', last_name: 'OSullivan', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Tito', last_name: 'Holandes', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Tomislav', last_name: 'Hodalj', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Trevor', last_name: 'Cross', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Vadimas', last_name: 'Tukaciauskas', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Vasile', last_name: 'Malik', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(first_name: 'Vitalie', last_name: 'Nicula', location_id: location_id, employee_role_id: driver_role_id)

  Employee.find_or_create_by(first_name: 'Andres', last_name: 'Clemenger', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Albert', last_name: 'Manescu', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Carl', last_name: 'Fay', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Bryan', last_name: 'Mason', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Billy', last_name: 'Keegan', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Ciprian', last_name: 'Ivan', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Christopher', last_name: 'Clarke', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Chris Megraw', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Ciprian', last_name: 'Ivan', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Clive', last_name: 'Dowdall', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Collins', last_name: 'Steven', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Colm', last_name: 'Meagher', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Conor', last_name: 'Callis', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Conor', last_name: 'Doyle', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Corey', last_name: 'Cramp', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Corey', last_name: 'Grehan', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Cyril', last_name: 'Cogan', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Daniel', last_name: 'Gonzalez', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'David', last_name: 'Fitzmaurice', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Ilas', last_name: 'Marcuta', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Dwayne', last_name: 'Armstrong', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Eoin', last_name: 'Ferriter', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Eric', last_name: 'Daly', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Erik', last_name: 'Diaz', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Evan', last_name: 'Metcalfe', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Florin', last_name: 'Lazor', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Gary', last_name: 'Russell', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Hayden', last_name: 'Frazer', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Ivan', last_name: 'Ciprian', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Jack', last_name: 'Walsh', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Jamie', last_name: 'Knowles', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Jamie', last_name: 'Moore', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Janko', last_name: 'Knezevic', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Jason', last_name: 'Clarke', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Jason', last_name: 'Fenlon', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Joe', last_name: 'Merriman', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Josh', last_name: 'Hall', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Karl', last_name: 'Smullen', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Adam', last_name: 'Murphy', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Andrew', last_name: 'Egan', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Graham', last_name: 'Colliton', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Kevin', last_name: 'Oswell', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Krzysztof', last_name: 'Kufel', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Liam', last_name: 'Walsh', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Luke', last_name: 'Dalton', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Mark', last_name: 'Linehan', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Martin', last_name: 'Jess', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Michael', last_name: 'Nolan', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Mircea', last_name: 'Draghici', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Nathan', last_name: 'Dillon', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Noel', last_name: 'Daly', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Patrick', last_name: 'Cullen', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Patrick', last_name: 'Donoghue', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Patrick', last_name: 'Stewart', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Paul', last_name: 'Murphy', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Robert', last_name: 'Carolan', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Ronan', last_name: 'Barry', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Richard', last_name: 'Slevin', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Ruben', last_name: 'Villa', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Ryan', last_name: 'Crowley', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Ryan', last_name: 'Mooney', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Shehzaad', last_name: 'Summun', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Stephen', last_name: 'Coey', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Stephen', last_name: 'Dargle', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Stephen', last_name: 'Walsh', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Steven', last_name: 'Kearney', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(first_name: 'Trevor', last_name: 'Walsh', location_id: location_id, employee_role_id: helper_role_id)

  routes = []
  routes << ['DW1', 'WASTE', '212 D 14960', 'Daniel Boldojar', 'Liam Walsh', 'Andrew Egan', ''] + ['5 December 2022', 'Weekly', 'Commercial']
  routes << ['DW2', 'WASTE', '132 D 12994', 'Thomas OSullivan', 'Patrick Cullen', '', ''] + ['5 December 2022', 'Weekly', 'Commercial']
  routes << ['DW3', 'WASTE', '142 D 26784', 'Sergiu Cautisanu ', 'Erik Diaz', '', ''] + ['5 December 2022', 'Weekly', 'Commercial']
  routes << ['DW4', 'WASTE', 'TBC', 'Vitalie Nicula', 'Bryan Mason', 'Ciprian Ivan', ''] + ['5 December 2022', 'Weekly', 'Commercial']
  routes << ['DW5', 'WASTE', 'TBC', 'Tomislav Hodalj', 'Daniel Gonzalez', 'TBC', ''] + ['5 December 2022', 'Weekly', 'Commercial']
  routes << ['DW6', 'WASTE', '212 D 14962', 'Trevor Cross', 'Jason Fenlon', 'Martin Jess', ''] + ['5 December 2022', 'Weekly', 'Commercial']
  routes << ['DR1', 'MDR', '08 D 74065', 'Constantin Dascal', 'Steven Kearney', '', ''] + ['5 December 2022', 'Weekly', 'Commercial']
  routes << ['DR2', 'MDR', '142 D 26894', 'Philip Shanahan', 'David Brennan', 'Mircea Draghici', ''] + ['5 December 2022', 'Weekly', 'Commercial']
  routes << ['DR5', 'MDR', 'TBC', 'Przemyslaw Procner', 'Karol Baczysnki', 'Ruben Villa', ''] + ['5 December 2022', 'Weekly', 'Commercial']
  routes << ['DO1', 'ORG', '171 D 4841', 'Marios Epure Catalin', 'Albert Manescu', '', ''] + ['5 December 2022', 'Weekly', 'Commercial']
  routes << ['DF1', 'Skip waste', '132 D 20777', 'Steven Flynn', '', '', ''] + ['5 December 2022', 'Weekly', 'Commercial']
  routes << ['DM1/DB1', 'BALES', '12 D 56124', 'Ciaran Weldon', 'Karl Smullen', '', ''] + ['5 December 2022', 'Weekly', 'Commercial']
  routes << ['DM2/DB2', 'BALES', '10 D 132837', 'Noel Moran', 'Collins Steven', '', ''] + ['5 December 2022', 'Weekly', 'Commercial']
  routes << ['DLB1', 'WASTE', '132 D 21455', 'Robert Carolan', 'Gary Russell', '', ''] + ['5 December 2022', 'Weekly', 'Commercial']
  routes << ['DLB2', 'WASTE', '161 D 54901', 'Chris Megraw', '', '', ''] + ['5 December 2022', 'Weekly', 'Commercial']
  routes << ['DCJ1', 'WASTE', '211 D 14193', 'Kenton Mayon', '', '', ''] + ['5 December 2022', 'Weekly', 'Commercial']
  routes << ['DU1', 'Ramps', '151 D 44481', 'Leo Aungier', 'Stephen Coey', '', ''] + ['5 December 2022', 'Weekly', 'Commercial']
  routes << ['DU2', 'Ramps', '191 D 37593', 'Michael Nolan', '', '', ''] + ['5 December 2022', 'Weekly', 'Commercial']
  routes << ['DS1','Skip waste','142 D 27737','Andrei Juc','Paul Foster','',''] + ['5 December 2022', 'Weekly', 'Skip']
  routes << ['I-WASTE','WASTE','10 D 132295','Tito Holandes ','Colm Meagher','Graham Colliton',''] + ['5 December 2022', 'Fortnightly', 'Domestic']
  routes << ['J-WASTE','WASTE','11 D 60471','Nechko Chobanov','Billy Keegan','Jack Walsh',''] + ['5 December 2022', 'Fortnightly', 'Domestic']
  routes << ['K-WASTE','WASTE','10 D 132293','Mikolaj Zelazny','David Fitzmaurice','Krzysztof Kufel',''] + ['5 December 2022', 'Fortnightly', 'Domestic']
  routes << ['L-WASTE','WASTE','132 D 13059','Sandeep Sharma','Cyril Cogan','Shehzaad Summun',''] + ['5 December 2022', 'Fortnightly', 'Domestic']
  routes << ['M-WASTE','WASTE','10 D 132292','Patrick Lawlor','Andres Clemenger','Evan Metcalfe',''] + ['5 December 2022', 'Fortnightly', 'Domestic']
  routes << ['N-MDR & ORG','MDR & ORG','12 LK 4310','Marius Vaskevicius','Corey Grehan','Kevin Oswell',''] + ['5 December 2022', 'Fortnightly', 'Domestic']
  routes << ['O-ORG','ORG','172 G 1758','Alan Walsh','Hayden Frazer','Eric Daly',''] + ['5 December 2022', 'Fortnightly', 'Domestic']
  routes << ['O-MDR','MDR','201 D 23423','Steven Byrne','Adam Murphy','Patrick Donoghue',''] + ['5 December 2022', 'Fortnightly', 'Domestic']
  routes << ['P-MDR & ORG','MDR & ORG','12 D 61182','Daniel Nica','Jamie Moore','Noel Daly',''] + ['5 December 2022', 'Fortnightly', 'Domestic']
  routes << ['Q-MDR & ORG','MDR & ORG','131 D 36336','Vadimas Tukaciauskas','Conor Doyle','Jason Clarke',''] + ['5 December 2022', 'Fortnightly', 'Domestic']
  routes << ['R-ORG','ORG','201 D 23422','Alan Dunne','Conor Callis','Josh Hall',''] + ['5 December 2022', 'Fortnightly', 'Domestic']
  routes << ['R-MDR','MDR','10 D 132294','Iulian Oruz','Trevor Walsh','Dwayne Armstrong',''] + ['5 December 2022', 'Fortnightly', 'Domestic']
  routes << ['X-MDR & ORG','MDR & ORG','132 D 12761','Roman Savan','Stephen Walsh','Luke Dalton',''] + ['5 December 2022', 'Fortnightly', 'Domestic']
  routes << ['DW1','WASTE','212 D 14960','Daniel Boldojar','Liam Walsh','Andrew Egan',''] + ['6 December 2022', 'Weekly', 'Commercial']
  routes << ['DW2','WASTE','132 D 12994','Thomas OSullivan','Patrick Cullen','',''] + ['6 December 2022', 'Weekly', 'Commercial']
  routes << ['DW3','WASTE','142 D 26784','Sergiu Cautisanu ','Erik Diaz','',''] + ['6 December 2022', 'Weekly', 'Commercial']
  routes << ['DW4','WASTE','TBC','Vitalie Nicula','Bryan Mason','Ciprian Ivan',''] + ['6 December 2022', 'Weekly', 'Commercial']
  routes << ['DW5','WASTE','TBC','Tomislav Hodalj','Daniel Gonzalez','Janko Knezevic',''] + ['6 December 2022', 'Weekly', 'Commercial']
  routes << ['DR6','MDR','212 D 14962','Trevor Cross','Jason Fenlon','Martin Jess',''] + ['6 December 2022', 'Weekly', 'Commercial']
  routes << ['DR1','MDR','08 D 74065','Vasile Malik','Steven Kearney','Graham Colliton',''] + ['6 December 2022', 'Weekly', 'Commercial']
  routes << ['DR2','MDR','142 D 26894','Philip Shanahan','David Brennan','Mircea Draghici',''] + ['6 December 2022', 'Weekly', 'Commercial']
  routes << ['DR5','MDR','TBC','Przemyslaw Procner','Karol Baczysnki','Ruben Villa',''] + ['6 December 2022', 'Weekly', 'Commercial']
  routes << ['DO1','ORG','171 D 4841','Marios Epure Catalin','Albert Manescu','',''] + ['6 December 2022', 'Weekly', 'Commercial']
  routes << ['DF1','Skip waste','132 D 20777','Steven Flynn','','',''] + ['6 December 2022', 'Weekly', 'Commercial']
  routes << ['DM1/DB1','BALES','12 D 56124','Ciaran Weldon','Karl Smullen','',''] + ['6 December 2022', 'Weekly', 'Commercial']
  routes << ['DM2/DB2','BALES','10 D 132837','Noel Moran','Collins Steven','',''] + ['6 December 2022', 'Weekly', 'Commercial']
  routes << ['DLB1','WASTE','132 D 21455','Robert Carolan','Gary Russell','',''] + ['6 December 2022', 'Weekly', 'Commercial']
  routes << ['DLB2','WASTE','161 D 54901','Chris Megraw','','',''] + ['6 December 2022', 'Weekly', 'Commercial']
  routes << ['DCJ1','WASTE','211 D 14193','Kenton Mayon','','',''] + ['6 December 2022', 'Weekly', 'Commercial']
  routes << ['DU1','Ramps','151 D 44481','Leo Aungier','Stephen Coey','',''] + ['6 December 2022', 'Weekly', 'Commercial']
  routes << ['DU2','Ramps','191 D 37593','Michael Nolan','','',''] + ['6 December 2022', 'Weekly', 'Commercial']
  routes << ['DS1','Skip waste','142 D 27737','Andrei Juc','Paul Foster','',''] + ['6 December 2022', 'Weekly', 'Skip']
  routes << ['I-WASTE','WASTE','10 D 132295','Tito Holandes ','Colm Meagher','Ryan Crowley ',''] + ['6 December 2022', 'Fortnightly', 'Domestic']
  routes << ['J-WASTE','WASTE','11 D 60471','Nechko Chobanov','Billy Keegan','Jack Walsh',''] + ['6 December 2022', 'Fortnightly', 'Domestic']
  routes << ['K-WASTE','WASTE','161 D 27076','Mikolaj Zelazny','David Fitzmaurice','Krzysztof Kufel',''] + ['6 December 2022', 'Fortnightly', 'Domestic']
  routes << ['L-WASTE','WASTE','10 D 132294','Sandeep Sharma','Cyril Cogan','Shehzaad Summun',''] + ['6 December 2022', 'Fortnightly', 'Domestic']
  routes << ['M-WASTE','WASTE','10 D 132292','Patrick Lawlor','Andres Clemenger','Evan Metcalfe',''] + ['6 December 2022', 'Fortnightly', 'Domestic']
  routes << ['N-MDR & ORG','MDR & ORG','12 LK 4310','Marius Vaskevicius','Corey Grehan','Kevin Oswell',''] + ['6 December 2022', 'Fortnightly', 'Domestic']
  routes << ['O-ORG','ORG','172 G 1758','Alan Walsh','Hayden Frazer','Eric Daly',''] + ['6 December 2022', 'Fortnightly', 'Domestic']
  routes << ['O-MDR','MDR','201 D 23423','Steven Byrne','Adam Murphy','Paul Murphy',''] + ['6 December 2022', 'Fortnightly', 'Domestic']
  routes << ['P-MDR & ORG','MDR & ORG','12 D 61182','Daniel Nica','Jamie Moore','Noel Daly',''] + ['6 December 2022', 'Fortnightly', 'Domestic']
  routes << ['Q-MDR & ORG','MDR & ORG','131 D 36336','Vadimas Tukaciauskas','Conor Doyle','Jason Clarke',''] + ['6 December 2022', 'Fortnightly', 'Domestic']
  routes << ['R-ORG','ORG','201 D 23422','Alan Dunne','Conor Callis','Josh Hall',''] + ['6 December 2022', 'Fortnightly', 'Domestic']
  routes << ['R-MDR','MDR','132 D 13059','Iulian Oruz','Nathan Dillon','Dwayne Armstrong',''] + ['6 December 2022', 'Fortnightly', 'Domestic']
  routes << ['X-MDR & ORG','MDR & ORG','132 D 12761','Roman Savan','Stephen Walsh','Luke Dalton',''] + ['6 December 2022', 'Fortnightly', 'Domestic']
  routes << ['DW1','WASTE','212 D 14960','Daniel Boldojar','Liam Walsh','Trevor Walsh',''] + ['7 December 2022', 'Weekly', 'Commercial']
  routes << ['DW2','WASTE','132 D 12994','Thomas OSullivan','Patrick Cullen','',''] + ['7 December 2022', 'Weekly', 'Commercial']
  routes << ['DW3','WASTE','142 D 26784','Sergiu Cautisanu ','Erik Diaz','',''] + ['7 December 2022', 'Weekly', 'Commercial']
  routes << ['DW4','WASTE','TBC','Vitalie Nicula','Bryan Mason','Ciprian Ivan',''] + ['7 December 2022', 'Weekly', 'Commercial']
  routes << ['DW5','WASTE','TBC','Tomislav Hodalj','Daniel Gonzalez','Janko Knezevic',''] + ['7 December 2022', 'Weekly', 'Commercial']
  routes << ['DR6','MDR','212 D 14962','Trevor Cross','Jason Fenlon','Martin Jess',''] + ['7 December 2022', 'Weekly', 'Commercial']
  routes << ['DR1','MDR','08 D 74065','Constantin Dascal','Steven Kearney','',''] + ['7 December 2022', 'Weekly', 'Commercial']
  routes << ['DR2','MDR','142 D 26894','Philip Shanahan','David Brennan','Mircea Draghici',''] + ['7 December 2022', 'Weekly', 'Commercial']
  routes << ['DR5','MDR','TBC','Przemyslaw Procner','Karol Baczysnki','Ruben Villa',''] + ['7 December 2022', 'Weekly', 'Commercial']
  routes << ['DO1','ORG','171 D 4841','Marios Epure Catalin','Albert Manescu','',''] + ['7 December 2022', 'Weekly', 'Commercial']
  routes << ['DF1','Skip waste','132 D 20777','Steven Flynn','','',''] + ['7 December 2022', 'Weekly', 'Commercial']
  routes << ['DM1/DB1','BALES','12 D 56124','Adam McCabe','Karl Smullen','',''] + ['7 December 2022', 'Weekly', 'Commercial']
  routes << ['DM2/DB2','BALES','10 D 132837','Noel Moran','Collins Steven','',''] + ['7 December 2022', 'Weekly', 'Commercial']
  routes << ['DLB1','WASTE','132 D 21455','Robert Carolan','Gary Russell','',''] + ['7 December 2022', 'Weekly', 'Commercial']
  routes << ['DLB2','WASTE','161 D 54901','Chris Megraw','','',''] + ['7 December 2022', 'Weekly', 'Commercial']
  routes << ['DCJ1','WASTE','211 D 14193','Kenton Mayon','Leo Aungier','',''] + ['7 December 2022', 'Weekly', 'Commercial']
  routes << ['DU1','Ramps','151 D 44481','Stephen Coey','','',''] + ['7 December 2022', 'Weekly', 'Commercial']
  routes << ['DU2','Ramps','191 D 37593','Michael Nolan','','',''] + ['7 December 2022', 'Weekly', 'Commercial']
  routes << ['DS1','Skip waste','142 D 27737','Andrei Juc','Paul Foster','',''] + ['7 December 2022', 'Weekly', 'Skip']
  routes << ['I-WASTE','WASTE','10 D 132295','Tito Holandes ','Colm Meagher','Mark Linehan','']+ ['7 December 2022', 'Fortnightly', 'Domestic']
  routes << ['J-WASTE','WASTE','11 D 60471','Nechko Chobanov','Carl Fay ','Jack Walsh','']+ ['7 December 2022', 'Fortnightly', 'Domestic']
  routes << ['K-WASTE','WASTE','161 D 27076','Mikolaj Zelazny','David Fitzmaurice','Krzysztof Kufel','']+ ['7 December 2022', 'Fortnightly', 'Domestic']
  routes << ['L-WASTE','WASTE','10 D 132294','Sandeep Sharma','Stephen Dargle','Shehzaad Summun','']+ ['7 December 2022', 'Fortnightly', 'Domestic']
  routes << ['M-WASTE','WASTE','10 D 132292','Patrick Lawlor','Graham Colliton','Evan Metcalfe','']+ ['7 December 2022', 'Fortnightly', 'Domestic']
  routes << ['N-MDR & ORG','MDR & ORG','12 LK 4310','Marius Vaskevicius','Corey Grehan','Kevin Oswell','']+ ['7 December 2022', 'Fortnightly', 'Domestic']
  routes << ['O-ORG','ORG','172 G 1758','Alan Walsh','Paul Murphy','Eric Daly','']+ ['7 December 2022', 'Fortnightly', 'Domestic']
  routes << ['O-MDR','MDR','201 D 23423','Steven Byrne','Ciaran Weldon','Adam Murphy','Patrick Donoghue']+ ['7 December 2022', 'Fortnightly', 'Domestic']
  routes << ['P-MDR & ORG','MDR & ORG','12 D 61182','Daniel Nica','Jamie Moore','Noel Daly','']+ ['7 December 2022', 'Fortnightly', 'Domestic']
  routes << ['Q-MDR & ORG','MDR & ORG','131 D 36336','Vadimas Tukaciauskas','Conor Doyle','Jason Clarke','']+ ['7 December 2022', 'Fortnightly', 'Domestic']
  routes << ['R-ORG','ORG','201 D 23422','Alan Dunne','Andrew Egan','Josh Hall','']+ ['7 December 2022', 'Fortnightly', 'Domestic']
  routes << ['R-MDR','MDR','132 D 13059','Cristian Antal','Nathan Dillon','Dwayne Armstrong','']+ ['7 December 2022', 'Fortnightly', 'Domestic']
  routes << ['X-MDR & ORG','MDR & ORG','132 D 12761','Roman Savan','Stephen Walsh','Luke Dalton',''] + ['7 December 2022', 'Fortnightly', 'Domestic']
  routes << ['DW1','WASTE','212 D 14960','Daniel Boldojar','Liam Walsh','Andrew Egan',''] + ['8 December 2022', 'Weekly', 'Commercial']
  routes << ['DW2','WASTE','132 D 12994','Thomas OSullivan','Patrick Cullen','',''] + ['8 December 2022', 'Weekly', 'Commercial']
  routes << ['DW3','WASTE','142 D 26784','Sergiu Cautisanu ','Erik Diaz','',''] + ['8 December 2022', 'Weekly', 'Commercial']
  routes << ['DW4','WASTE','TBC','Vitalie Nicula','Bryan Mason','Ciprian Ivan',''] + ['8 December 2022', 'Weekly', 'Commercial']
  routes << ['DW5','WASTE','TBC','Tomislav Hodalj','Daniel Gonzalez','Janko Knezevic',''] + ['8 December 2022', 'Weekly', 'Commercial']
  routes << ['DR6','MDR','212 D 14962','Trevor Cross','Jason Fenlon','Martin Jess',''] + ['8 December 2022', 'Weekly', 'Commercial']
  routes << ['DR1','MDR','08 D 74065','Constantin Dascal','Steven Kearney','',''] + ['8 December 2022', 'Weekly', 'Commercial']
  routes << ['DR2','MDR','142 D 26894','Philip Shanahan','David Brennan','Mircea Draghici',''] + ['8 December 2022', 'Weekly', 'Commercial']
  routes << ['DR5','MDR','TBC','Przemyslaw Procner','Karol Baczysnki','Ruben Villa',''] + ['8 December 2022', 'Weekly', 'Commercial']
  routes << ['DO1','ORG','171 D 4841','Marios Epure Catalin','Albert Manescu','',''] + ['8 December 2022', 'Weekly', 'Commercial']
  routes << ['DF1','Skip waste','132 D 20777','Steven Flynn','','',''] + ['8 December 2022', 'Weekly', 'Commercial']
  routes << ['DM1/DB1','BALES','12 D 56124','Adam McCabe','Karl Smullen','',''] + ['8 December 2022', 'Weekly', 'Commercial']
  routes << ['DM2/DB2','BALES','10 D 132837','Noel Moran','Collins Steven','',''] + ['8 December 2022', 'Weekly', 'Commercial']
  routes << ['DLB1','WASTE','132 D 21455','Robert Carolan','','',''] + ['8 December 2022', 'Weekly', 'Commercial']
  routes << ['DLB2','WASTE','161 D 54901','Chris Megraw','','',''] + ['8 December 2022', 'Weekly', 'Commercial']
  routes << ['DCJ1','WASTE','211 D 14193','Kenton Mayon','','',''] + ['8 December 2022', 'Weekly', 'Commercial']
  routes << ['DU1','Ramps','151 D 44481','Leo Aungier','Stephen Coey','',''] + ['8 December 2022', 'Weekly', 'Commercial']
  routes << ['DU2','Ramps','191 D 37593','Michael Nolan','Gary Russell','',''] + ['8 December 2022', 'Weekly', 'Commercial']
  routes << ['DS1','Skip waste','142 D 27737','Andrei Juc','Paul Foster','',''] + ['8 December 2022', 'Weekly', 'Skip']
  routes << ['I-WASTE','WASTE','10 D 132295','Tito Holandes ','Colm Meagher','Mark Linehan',''] + ['8 December 2022', 'Fortnightly', 'Domestic']
  routes << ['J-WASTE','WASTE','11 D 60471','Nechko Chobanov','Paul Murphy','Jack Walsh',''] + ['8 December 2022', 'Fortnightly', 'Domestic']
  routes << ['K-WASTE','WASTE','161 D 27076','Mikolaj Zelazny','David Fitzmaurice','Krzysztof Kufel',''] + ['8 December 2022', 'Fortnightly', 'Domestic']
  routes << ['L-WASTE','WASTE','10 D 132294','Sandeep Sharma','Shehzaad Summun','Cyril Cogan',''] + ['8 December 2022', 'Fortnightly', 'Domestic']
  routes << ['M-WASTE','WASTE','10 D 132292','Patrick Lawlor','Andres Clemenger','Evan Metcalfe',''] + ['8 December 2022', 'Fortnightly', 'Domestic']
  routes << ['N-MDR & ORG','MDR & ORG','12 LK 4310','Marius Vaskevicius','Corey Grehan','Stephen Dargle',''] + ['8 December 2022', 'Fortnightly', 'Domestic']
  routes << ['O-ORG','ORG','172 G 1758','Alan Walsh','Carl Fay','Eric Daly',''] + ['8 December 2022', 'Fortnightly', 'Domestic']
  routes << ['O-MDR','MDR','201 D 23423','Steven Byrne','Ciaran Weldon','Adam Murphy','Patrick Donoghue'] + ['8 December 2022', 'Fortnightly', 'Domestic']
  routes << ['P-MDR & ORG','MDR & ORG','12 D 61182','Daniel Nica','Jamie Moore','Noel Daly',''] + ['8 December 2022', 'Fortnightly', 'Domestic']
  routes << ['Q-MDR & ORG','MDR & ORG','131 D 36336','Vadimas Tukaciauskas','Conor Doyle','Jason Clarke',''] + ['8 December 2022', 'Fortnightly', 'Domestic']
  routes << ['R-ORG','ORG','201 D 23422','Kacper Zdrojewski','Conor Callis','',''] + ['8 December 2022', 'Fortnightly', 'Domestic']
  routes << ['R-MDR','MDR','132 D 13059','Iulian Oruz','Nathan Dillon','Dwayne Armstrong',''] + ['8 December 2022', 'Fortnightly', 'Domestic']
  routes << ['X-MDR & ORG','MDR & ORG','132 D 12761','Roman Savan','Ryan Crowley','Luke Dalton',''] + ['8 December 2022', 'Fortnightly', 'Domestic']
  routes << ['DW1','WASTE','212 D 14960','Daniel Boldojar','Liam Walsh','Andrew Egan',''] + ['9 December 2022', 'Weekly', 'Commercial']
  routes << ['DW2','WASTE','132 D 12994','Thomas OSullivan','Patrick Cullen','',''] + ['9 December 2022', 'Weekly', 'Commercial']
  routes << ['DW3','WASTE','142 D 26784','Sergiu Cautisanu ','Erik Diaz','',''] + ['9 December 2022', 'Weekly', 'Commercial']
  routes << ['DW4','WASTE','TBC','Vitalie Nicula','Bryan Mason','Ciprian Ivan',''] + ['9 December 2022', 'Weekly', 'Commercial']
  routes << ['DW5','WASTE','TBC','Tomislav Hodalj','Daniel Gonzalez','Janko Knezevic',''] + ['9 December 2022', 'Weekly', 'Commercial']
  routes << ['DR6','MDR','212 D 14962','Trevor Cross','Jason Fenlon','',''] + ['9 December 2022', 'Weekly', 'Commercial']
  routes << ['DR1','MDR','08 D 74065','Constantin Dascal','Martin Jess','',''] + ['9 December 2022', 'Weekly', 'Commercial']
  routes << ['DR2','MDR','142 D 26894','Philip Shanahan','David Brennan','Mircea Draghici',''] + ['9 December 2022', 'Weekly', 'Commercial']
  routes << ['DR5','MDR','TBC','Przemyslaw Procner','Karol Baczysnki','Ruben Villa',''] + ['9 December 2022', 'Weekly', 'Commercial']
  routes << ['DO1','ORG','171 D 4841','Marios Epure Catalin','Albert Manescu','',''] + ['9 December 2022', 'Weekly', 'Commercial']
  routes << ['DF1','Skip waste','132 D 20777','Steven Flynn','','',''] + ['9 December 2022', 'Weekly', 'Commercial']
  routes << ['DM1/DB1','BALES','12 D 56124','Adam McCabe','Karl Smullen','',''] + ['9 December 2022', 'Weekly', 'Commercial']
  routes << ['DM2/DB2','BALES','10 D 132837','Noel Moran','Collins Steven','',''] + ['9 December 2022', 'Weekly', 'Commercial']
  routes << ['DLB1','WASTE','132 D 21455','Robert Carolan','','',''] + ['9 December 2022', 'Weekly', 'Commercial']
  routes << ['DLB2','WASTE','161 D 54901','Chris Megraw','','',''] + ['9 December 2022', 'Weekly', 'Commercial']
  routes << ['DCJ1','WASTE','211 D 14193','Kenton Mayon','','',''] + ['9 December 2022', 'Weekly', 'Commercial']
  routes << ['DU1','Ramps','151 D 44481','Leo Aungier','Stephen Coey','',''] + ['9 December 2022', 'Weekly', 'Commercial']
  routes << ['DU2','Ramps','182 D 25614','Michael Nolan','Gary Russell','',''] + ['9 December 2022', 'Weekly', 'Commercial']
  routes << ['DS1','Skip waste','142 D 27737','Andrei Juc','','',''] + ['9 December 2022', 'Weekly', 'Skip']
  routes << ['DS2','Skip waste','142 D 27738','Paul Foster','','',''] + ['9 December 2022', 'Weekly', 'Skip']
  routes << ['I-WASTE','WASTE','10 D 132295','Tito Holandes ','Colm Meagher','Mark Linehan',''] + ['9 December 2022', 'Fortnightly', 'Domestic']
  routes << ['J-WASTE','WASTE','11 D 60471','Nechko Chobanov','Billy Keegan','',''] + ['9 December 2022', 'Fortnightly', 'Domestic']
  routes << ['K-WASTE','WASTE','161 D 27076','Mikolaj Zelazny','David Fitzmaurice','Krzysztof Kufel',''] + ['9 December 2022', 'Fortnightly', 'Domestic']
  routes << ['L-WASTE','WASTE','10 D 132294','Sandeep Sharma','Cyril Cogan','Shehzaad Summun',''] + ['9 December 2022', 'Fortnightly', 'Domestic']
  routes << ['M-WASTE','WASTE','10 D 132292','Patrick Lawlor','Andres Clemenger','Evan Metcalfe',''] + ['9 December 2022', 'Fortnightly', 'Domestic']
  routes << ['N-MDR & ORG','MDR & ORG','12 LK 4310','Marius Vaskevicius','Corey Grehan','Ryan Crowley',''] + ['9 December 2022', 'Fortnightly', 'Domestic']
  routes << ['O-ORG','ORG','172 G 1758','Alan Walsh','Hayden Frazer','Eric Daly',''] + ['9 December 2022', 'Fortnightly', 'Domestic']
  routes << ['O-MDR','MDR','201 D 23423','Steven Byrne','Ciaran Weldon','Adam Murphy','Patrick Donoghue'] + ['9 December 2022', 'Fortnightly', 'Domestic']
  routes << ['P-MDR & ORG','MDR & ORG','12 D 61182','Daniel Nica','Jamie Moore','Noel Daly',''] + ['9 December 2022', 'Fortnightly', 'Domestic']
  routes << ['Q-MDR & ORG','MDR & ORG','131 D 36336','Vadimas Tukaciauskas','Conor Doyle','Jason Clarke',''] + ['9 December 2022', 'Fortnightly', 'Domestic']
  routes << ['R-ORG','ORG','201 D 23422','Kacper Zdrojewski','Conor Callis','',''] + ['9 December 2022', 'Fortnightly', 'Domestic']
  routes << ['R-MDR','MDR','132 D 13059','Iulian Oruz','Nathan Dillon','Dwayne Armstrong',''] + ['9 December 2022', 'Fortnightly', 'Domestic']
  routes << ['X-MDR & ORG','MDR & ORG','132 D 12761','Roman Savan','Jack Walsh','Josh Hall',''] + ['9 December 2022', 'Fortnightly', 'Domestic']
  routes << ['DW1','Waste ','11 D 60471','Daniel Nica','Noel Daly','',''] + ['10 December 2022', 'Weekly', 'Commercial']
  routes << ['DR1','MDR','142 D 26784','Sergiu Cautisanu ','Mircea Draghici','',''] + ['10 December 2022', 'Weekly', 'Commercial']
  routes << ['DR2','MDR','212 D 14960','Daniel Boldojar','Erik Diaz','',''] + ['10 December 2022', 'Weekly', 'Commercial']
  routes << ['DLB1','Waste','132 D 21455','Robert Carolan','','',''] + ['10 December 2022', 'Weekly', 'Commercial']
  routes << ['DS1','Skip','142 D 27738','Steven Flynn','','',''] + ['10 December 2022', 'Weekly', 'Commercial']
  routes << ['DUBR CM 1','Waste','212 D 14962','Cristian Antal','Billy Keegan','',''] + ['10 December 2022', 'Weekly', 'Commercial']
  routes << ['DUBR 1','Waste','201 D 23422','Iulian Oruz','','',''] + ['10 December 2022', 'Weekly', 'Commercial']
  routes << ['DUBR 2','Waste','10 D 132292','Roman Savan','','',''] + ['10 December 2022', 'Weekly', 'Commercial']
  routes << ['DBA','Bins','211 D 21003','Collin Stevens','','',''] + ['10 December 2022', 'Weekly', 'Commercial']
  routes << ['DW5','Waste','201 D 23422','Marios Epure Catalin','Erik Diaz','',''] + ['11 December 2022', 'Weekly', 'Commercial']
  routes << ['I-ORG','ORG','10 D 132295','Tito Holandes','Colm Meagher','Ryan Crowley',''] + ['12 December 2022', 'Fortnightly', 'Domestic']
  routes << ['I-MDR','MDR','201 D 23422','Kacper Zdrojewski','Josh Hall','Conor Callis',''] + ['12 December 2022', 'Fortnightly', 'Domestic']
  routes << ['J-MDR & ORG','MDR & ORG','131 D 36336','Nechko Chobanov','Billy Keegan','Jack Walsh',''] + ['12 December 2022', 'Fortnightly', 'Domestic']
  routes << ['K-MDR & ORG','MDR & ORG','12 D 61182','Mikolaj Zelazny','David Fitzmaurice','Krzysztof Kufel',''] + ['12 December 2022', 'Fortnightly', 'Domestic']
  routes << ['L-ORG','ORG','10 D 132294','Sandeep Sharma','Cyril Cogan','Mark Linehan',''] + ['12 December 2022', 'Fortnightly', 'Domestic']
  routes << ['L-MDR','MDR','172 G 1758','Alan Walsh','Eric Daly','Hayden Frazer',''] + ['12 December 2022', 'Fortnightly', 'Domestic']
  routes << ['M-MDR & ORG','MDR & ORG','12 LK 4310','Patrick Lawlor','Andres Clemenger','Nathan Dillon',''] + ['12 December 2022', 'Fortnightly', 'Domestic']
  routes << ['N-WASTE','WASTE','132 D 13059','Marius Vaskevicius','Corey Grehan','Paul Murphy',''] + ['12 December 2022', 'Fortnightly', 'Domestic']
  routes << ['O-WASTE','WASTE','201 D 23423','Steven Byrne','Ciaran Weldon','Adam Murphy','Jamie Knowles '] + ['12 December 2022', 'Fortnightly', 'Domestic']
  routes << ['P-WASTE','WASTE','161 D 27076','Daniel Nica','Jamie Moore','Noel Daly',''] + ['12 December 2022', 'Fortnightly', 'Domestic']
  routes << ['Q-WASTE','WASTE','11 D 60471','Vadimas Tukaciauskas','Conor Doyle','Stephen Dargle',''] + ['12 December 2022', 'Fortnightly', 'Domestic']
  routes << ['R-WASTE','WASTE','161 D 27073','Iulian Oruz','Ronan Barry','Dwayne Armstrong',''] + ['12 December 2022', 'Fortnightly', 'Domestic']
  routes << ['X-MDR & ORG','MDR & ORG','132 D 12761','Roman Savan','Stephen Walsh','Luke Dalton',''] + ['12 December 2022', 'Fortnightly', 'Domestic']
  routes << ['I-ORG','ORG','10 D 132295','Tito Holandes','Colm Meagher','Ryan Crowley',''] + ['13 December 2022', 'Fortnightly', 'Domestic']
  routes << ['I-MDR','MDR','201 D 23422','Kacper Zdrojewski','Josh Hall','Conor Callis',''] + ['13 December 2022', 'Fortnightly', 'Domestic']
  routes << ['J-MDR & ORG','MDR & ORG','12 LK 4310','Nechko Chobanov','Billy Keegan','Jack Walsh',''] + ['13 December 2022', 'Fortnightly', 'Domestic']
  routes << ['K-MDR & ORG','MDR & ORG','12 D 61182','Mikolaj Zelazny','David Fitzmaurice','Krzysztof Kufel',''] + ['13 December 2022', 'Fortnightly', 'Domestic']
  routes << ['L-ORG','ORG','10 D 132294','Sandeep Sharma','Cyril Cogan','Mark Linehan',''] + ['13 December 2022', 'Fortnightly', 'Domestic']
  routes << ['L-MDR','MDR','172 G 1758','Alan Walsh','Carl Fay','Shehzaad Summun',''] + ['13 December 2022', 'Fortnightly', 'Domestic']
  routes << ['M-MDR & ORG','MDR & ORG','131 D 36336','Patrick Lawlor','Eric Daly','Evan Metcalfe',''] + ['13 December 2022', 'Fortnightly', 'Domestic']
  routes << ['N-WASTE','WASTE','132 D 13059','Marius Vaskevicius','Corey Grehan','Paul Murphy',''] + ['13 December 2022', 'Fortnightly', 'Domestic']
  routes << ['O-WASTE','WASTE','201 D 23423','Steven Byrne','Ciaran Weldon','Adam Murphy','Patrick Donoghue'] + ['13 December 2022', 'Fortnightly', 'Domestic']
  routes << ['P-WASTE','WASTE','10 D 132293','Daniel Nica','Jamie Moore','Noel Daly',''] + ['13 December 2022', 'Fortnightly', 'Domestic']
  routes << ['Q-WASTE','WASTE','11 D 60471','Vadimas Tukaciauskas','Conor Doyle','',''] + ['13 December 2022', 'Fortnightly', 'Domestic']
  routes << ['R-WASTE','WASTE','161 D 27073','Iulian Oruz','Nathan Dillon','',''] + ['13 December 2022', 'Fortnightly', 'Domestic']
  routes << ['X-MDR & ORG','MDR & ORG','132 D 12761','Roman Savan','Stephen Walsh','Dwayne Armstrong',''] + ['13 December 2022', 'Fortnightly', 'Domestic']
  routes << ['I-ORG','ORG','10 D 132295','Tito Holandes','Colm Meagher','Ryan Crowley',''] + ['14 December 2022', 'Fortnightly', 'Domestic']
  routes << ['I-MDR','MDR','201 D 23422','Kacper Zdrojewski','Josh Hall','Conor Callis',''] + ['14 December 2022', 'Fortnightly', 'Domestic']
  routes << ['J-MDR & ORG','MDR & ORG','12 LK 4310','Nechko Chobanov','Billy Keegan','Jack Walsh',''] + ['14 December 2022', 'Fortnightly', 'Domestic']
  routes << ['K-MDR & ORG','MDR & ORG','12 D 61182','Mikolaj Zelazny','David Fitzmaurice','Krzysztof Kufel',''] + ['14 December 2022', 'Fortnightly', 'Domestic']
  routes << ['L-ORG','ORG','10 D 132294','Sandeep Sharma','Cyril Cogan','Mark Linehan',''] + ['14 December 2022', 'Fortnightly', 'Domestic']
  routes << ['L-MDR','MDR','172 G 1758','Alan Walsh','Eric Daly','Shehzaad Summun',''] + ['14 December 2022', 'Fortnightly', 'Domestic']
  routes << ['M-MDR & ORG','MDR & ORG','131 D 36336','Alan Dunne','Andres Clemenger','Evan Metcalfe',''] + ['14 December 2022', 'Fortnightly', 'Domestic']
  routes << ['N-WASTE','WASTE','132 D 13059','Marius Vaskevicius','Corey Grehan','Mircea Draghici',''] + ['14 December 2022', 'Fortnightly', 'Domestic']
  routes << ['O-WASTE','WASTE','201 D 23423','Steven Byrne','Ciaran Weldon','Adam Murphy','Marius Durca'] + ['14 December 2022', 'Fortnightly', 'Domestic']
  routes << ['P-WASTE','WASTE','10 D 132293','Daniel Nica','Jamie Moore','Noel Daly',''] + ['14 December 2022', 'Fortnightly', 'Domestic']
  routes << ['Q-WASTE','WASTE','11 D 60471','Vadimas Tukaciauskas','Conor Doyle','Jason Clarke',''] + ['14 December 2022', 'Fortnightly', 'Domestic']
  routes << ['R-WASTE','WASTE','161 D 27073','Iulian Oruz','Nathan Dillon','Hayden Frazer',''] + ['14 December 2022', 'Fortnightly', 'Domestic']
  routes << ['X-MDR & ORG','MDR & ORG','132 D 12761','Roman Savan','Stephen Walsh','Luke Dalton',''] + ['14 December 2022', 'Fortnightly', 'Domestic']
  routes << ['I-ORG','ORG','10 D 132295','Tito Holandes','Colm Meagher','Ryan Crowley','Jamie Corcoran'] + ['15 December 2022', 'Fortnightly', 'Domestic']
  routes << ['I-MDR','MDR','201 D 23422','Kacper Zdrojewski','Josh Hall','Conor Callis',''] + ['15 December 2022', 'Fortnightly', 'Domestic']
  routes << ['J-MDR & ORG','MDR & ORG','12 LK 4310','Nechko Chobanov','Billy Keegan','Jack Walsh',''] + ['15 December 2022', 'Fortnightly', 'Domestic']
  routes << ['K-MDR & ORG','MDR & ORG','12 D 61182','Mikolaj Zelazny','David Fitzmaurice','Krzysztof Kufel',''] + ['15 December 2022', 'Fortnightly', 'Domestic']
  routes << ['L-ORG','ORG','10 D 132294','Sandeep Sharma','Cyril Cogan','Shehzaad Summun',''] + ['15 December 2022', 'Fortnightly', 'Domestic']
  routes << ['L-MDR','MDR','172 G 1758','Alan Walsh','Eric Daly','Hayden Frazer',''] + ['15 December 2022', 'Fortnightly', 'Domestic']
  routes << ['M-MDR & ORG','MDR & ORG','131 D 36336','Alan Dunne','Andres Clemenger','Evan Metcalfe',''] + ['15 December 2022', 'Fortnightly', 'Domestic']
  routes << ['N-WASTE','WASTE','132 D 13059','Marius Vaskevicius','Corey Grehan','Kevin Oswell',''] + ['15 December 2022', 'Fortnightly', 'Domestic']
  routes << ['O-WASTE','WASTE','201 D 23423','Steven Byrne','Ciaran Weldon','Adam Murphy','Trevor Walsh '] + ['15 December 2022', 'Fortnightly', 'Domestic']
  routes << ['P-WASTE','WASTE','10 D 132293','Daniel Nica','Jamie Moore','Noel Daly',''] + ['15 December 2022', 'Fortnightly', 'Domestic']
  routes << ['Q-WASTE','WASTE','11 D 60471','Vadimas Tukaciauskas','Conor Doyle','Jason Clarke',''] + ['15 December 2022', 'Fortnightly', 'Domestic']
  routes << ['R-WASTE','WASTE','10 D 135981','Iulian Oruz','Nathan Dillon','Mircea Draghici',''] + ['15 December 2022', 'Fortnightly', 'Domestic']
  routes << ['X-MDR & ORG','MDR & ORG','132 D 12761','Roman Savan','Marius Druga','Luke Dalton',''] + ['15 December 2022', 'Fortnightly', 'Domestic']
  routes << ['I-ORG','ORG','10 D 132295','Tito Holandes','Colm Meagher','',''] + ['16 December 2022', 'Fortnightly', 'Domestic']
  routes << ['I-MDR','MDR','201 D 23422','Kacper Zdrojewski','Conor Callis','Lee OKeeffe',''] + ['16 December 2022', 'Fortnightly', 'Domestic']
  routes << ['J-MDR & ORG','MDR & ORG','12 LK 4310','Nechko Chobanov','Billy Keegan','Jack Walsh',''] + ['16 December 2022', 'Fortnightly', 'Domestic']
  routes << ['K-MDR & ORG','MDR & ORG','12 D 61182','Mikolaj Zelazny','Kevin Oswell','Krzysztof Kufel',''] + ['16 December 2022', 'Fortnightly', 'Domestic']
  routes << ['L-ORG','ORG','10 D 132294','Sandeep Sharma','Cyril Cogan','',''] + ['16 December 2022', 'Fortnightly', 'Domestic']
  routes << ['L-MDR','MDR','172 G 1758','Alan Walsh','Eric Daly','Hayden Frazer',''] + ['16 December 2022', 'Fortnightly', 'Domestic']
  routes << ['M-MDR & ORG','MDR & ORG','131 D 36336','Alan Dunne','Andres Clemenger','',''] + ['16 December 2022', 'Fortnightly', 'Domestic']
  routes << ['N-WASTE','WASTE','132 D 13059','Marius Vaskevicius','Corey Grehan','',''] + ['16 December 2022', 'Fortnightly', 'Domestic']
  routes << ['O-WASTE','WASTE','201 D 23423','Ciaran Weldon','Steven Byrne','Trevor Walsh',''] + ['16 December 2022', 'Fortnightly', 'Domestic']
  routes << ['P-WASTE','WASTE','10 D 132293','Daniel Nica','Jamie Moore','Noel Daly',''] + ['16 December 2022', 'Fortnightly', 'Domestic']
  routes << ['Q-WASTE','WASTE','11 D 60471','Vadimas Tukaciauskas','Conor Doyle','Jason Clarke',''] + ['16 December 2022', 'Fortnightly', 'Domestic']
  routes << ['R-WASTE','WASTE','10 D 135981','Iulian Oruz','Patrick Donoghue','',''] + ['16 December 2022', 'Fortnightly', 'Domestic']
  routes << ['X-MDR & ORG','MDR & ORG','132 D 12761','Roman Savan','Mircea Draghici','Marius Druga',''] + ['16 December 2022', 'Fortnightly', 'Domestic']

  routes.each do |route|
    waste = WasteType.find_or_create_by(description: route[1])
    vehicle = Vehicle.find_or_create_by(registration_no: route[2], location_id: location_id)
    frequency_id = FrequencyType.find_by(description: route[8]).id
    route_type_id = RouteType.find_by(description: route[9]).id
    driver = Employee.find_by(first_name: route[3].split(' ')[0], last_name: route[3].split(' ')[1])
    helper1 = Employee.find_by(first_name: route[4].split(' ')[0], last_name: route[4].split(' ')[1])
    helper2 = Employee.find_by(first_name: route[5].split(' ')[0], last_name: route[5].split(' ')[1])
    helper3 = Employee.find_by(first_name: route[6].split(' ')[0], last_name: route[6].split(' ')[1])
    Plan.find_or_create_by(start_date: route[7].to_date, route_type_id: route_type_id, name: route[0], location_id: location_id, waste_type_id: waste.id, frequency_type_id: frequency_id, vehicle_id: vehicle&.id, driver_id: driver&.id, helper_a_id: helper1&.id, helper_b_id: helper2&.id, helper_c_id: helper3&.id)
  end
end