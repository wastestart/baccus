# Basic Job to Clean Up database and install dublin test data

# on zsh shell need to escape the [ ] with \[ \]
desc "Test Building Test Data."
task :galway_test_data => :environment do |_t, args|
  # location_id = Location.where(name: "Galway").first.id

  # Clean up the database if you need to before running this

  # Create Employees

  # helper_role_id = EmployeeRole.find_or_create_by(description:'Helper').id
  # driver_role_id = EmployeeRole.find_or_create_by(description:'Driver').id
  # Employee.find_or_create_by(first_name: 'Alan', last_name: 'Duignan', payroll_no: 'EE1615', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Andrew', last_name: 'Beattie', payroll_no: 'EE1337', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Blazej', last_name: 'Drobiec', payroll_no: 'EE1024', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Brendan', last_name: 'McMahon', payroll_no: 'EE1079', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Daniel', last_name: 'Redmond', payroll_no: 'EE1128', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Darragh', last_name: 'Broderick', payroll_no: 'EE1486', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Eduards', last_name: 'Gerasimovs', payroll_no: 'EE1621', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Gavin', last_name: 'Fahy', payroll_no: 'EE1636', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Gerard', last_name: 'Mullen', payroll_no: 'EE1519', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Hugh', last_name: 'Gormley', payroll_no: 'EE1654', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Ivan', last_name: 'Kvjatkovskis', payroll_no: 'EE1218', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Jason', last_name: 'Kenny', payroll_no: 'EE1459', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Jerzy', last_name: 'Baluszynski', payroll_no: 'EE1015', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'John', last_name: 'OShaughnessy', payroll_no: 'EE1082', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Kieran', last_name: 'Moore', payroll_no: 'EE1005', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Kosta', last_name: 'Ognjenovic', payroll_no: 'EE1604', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Mantas', last_name: 'Vitliba', payroll_no: 'EE1605', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Mariusz', last_name: 'Szafirowski', payroll_no: 'EE1045', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Matthew', last_name: 'Collins', payroll_no: 'EE1581', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Michal', last_name: 'Rozanski', payroll_no: 'EE1646', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Nemanja', last_name: 'Dujakovic', payroll_no: 'EE1086', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Nigel', last_name: 'Diskin', payroll_no: 'EE1003', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Nikola', last_name: 'Dujakovic', payroll_no: 'EE1158', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Paul', last_name: 'OGorman', payroll_no: 'EE1094', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Paul', last_name: 'OLoughlin', payroll_no: 'EE1007', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Peter', last_name: 'ODonovan', payroll_no: 'EE1199', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Rajko', last_name: 'Maric', payroll_no: 'EE1093', location_id: location_id, employee_role_id: helper_role_id)
  # Employee.find_or_create_by(first_name: 'Sean', last_name: 'Hansbury', payroll_no: 'EE1010', location_id: location_id, employee_role_id: driver_role_id)
  # Employee.find_or_create_by(first_name: 'Steven', last_name: 'Brennan', payroll_no: 'EE1254', location_id: location_id, employee_role_id: helper_role_id)

  # routes = []

  # routes << ['CityJunk', 'Skip Waste', '211 G 21003', 'Paul OGorman', '', '', '', '30 Dec 2022', 'Weekly', 'Junk', '0', '180']
  # routes << ['CityJunk', 'Skip Waste', '211 G 21003', 'Paul OGorman', '', '', '', '02 Jan 2023', 'Weekly', 'Junk', '0', '180']
  # routes << ['CityJunk', 'Skip Waste', '211 G 21003', 'Paul OGorman', '', '', '', '31 Dec 2022', 'Weekly', 'Junk', '0', '180']
  # routes << ['CityJunk', 'Skip Waste', '211 G 21003', 'Paul OGorman', '', '', '', '29 Dec 2022', 'Weekly', 'Junk', '0', '180']
  # routes << ['CityJunk', 'Skip Waste', '211 G 21003', 'Paul OGorman', '', '', '', '03 Jan 2023', 'Weekly', 'Junk', '0', '180']
  # routes << ['CityJunk', 'Skip Waste', '211 G 21003', 'Paul OGorman', '', '', '', '04 Jan 2023', 'Weekly', 'Junk', '0', '180']
  # routes << ['Galway Zone A', 'GW', '201 G 2363', 'Daniel Redmond', 'Gerard Mullen', 'Gavin Fahy', '', '30 Dec 2022', 'Fortnightly', 'Household', '2', '310']
  # routes << ['Galway Zone A', 'MDR', '201 G 2363', 'Daniel Redmond', 'Gerard Mullen', 'Gavin Fahy', '', '06 Jan 2023', 'Fortnightly', 'Household', '2', '330']
  # routes << ['Galway Zone A', 'GW', '201 G 2363', 'Daniel Redmond', 'Gerard Mullen', 'Gavin Fahy', '', '26 Dec 2022', 'Fortnightly', 'Household', '2', '310']
  # routes << ['Galway Zone A', 'MDR', '201 G 2363', 'Daniel Redmond', 'Gerard Mullen', 'Gavin Fahy', '', '02 Jan 2023', 'Fortnightly', 'Household', '2', '330']
  # routes << ['Galway Zone A', 'GW', '201 G 2363', 'Daniel Redmond', 'Gerard Mullen', 'Gavin Fahy', '', '29 Dec 2022', 'Fortnightly', 'Household', '2', '310']
  # routes << ['Galway Zone A', 'MDR', '201 G 2363', 'Daniel Redmond', 'Gerard Mullen', 'Gavin Fahy', '', '05 Jan 2023', 'Fortnightly', 'Household', '2', '330']
  # routes << ['Galway Zone A', 'GW', '201 G 2363', 'Daniel Redmond', 'Gerard Mullen', 'Gavin Fahy', '', '27 Dec 2022', 'Fortnightly', 'Household', '2', '310']
  # routes << ['Galway Zone A', 'MDR', '201 G 2363', 'Daniel Redmond', 'Gerard Mullen', 'Gavin Fahy', '', '03 Jan 2023', 'Fortnightly', 'Household', '2', '330']
  # routes << ['Galway Zone A', 'GW', '201 G 2363', 'Daniel Redmond', 'Gerard Mullen', 'Gavin Fahy', '', '28 Dec 2022', 'Fortnightly', 'Household', '2', '310']
  # routes << ['Galway Zone A', 'MDR', '201 G 2363', 'Daniel Redmond', 'Gerard Mullen', 'Gavin Fahy', '', '04 Jan 2023', 'Fortnightly', 'Household', '2', '330']
  # routes << ['Galway Zone B', 'GW', '222 G 268', 'Jason Kenny', 'Alan Duignan', 'Matthew Collins', '', '06 Jan 2023', 'Fortnightly', 'Household', '2', '320']
  # routes << ['Galway Zone B', 'MDR', '222 G 268', 'Jason Kenny', 'Alan Duignan', 'Matthew Collins', '', '30 Dec 2022', 'Fortnightly', 'Household', '2', '340']
  # routes << ['Galway Zone B', 'ORG', '222 G 270', 'Kieran Moore', 'Ivan Kvjatkovskis', 'Darragh Broderick', '', '30 Dec 2022', 'Fortnightly', 'Household', '2', '350']
  # routes << ['Galway Zone B', 'ORG', '171 D 16516', 'Kieran Moore', 'Ivan Kvjatkovskis', 'Darragh Broderick', '', '06 Jan 2023', 'Fortnightly', 'Household', '2', '360']
  # routes << ['Galway Zone B', 'GW', '222 G 268', 'Jason Kenny', 'Alan Duignan', 'Matthew Collins', '', '02 Jan 2023', 'Fortnightly', 'Household', '2', '320']
  # routes << ['Galway Zone B', 'MDR', '222 G 268', 'Jason Kenny', 'Alan Duignan', 'Matthew Collins', '', '26 Dec 2022', 'Fortnightly', 'Household', '2', '340']
  # routes << ['Galway Zone B', 'ORG', '222 G 270', 'Kieran Moore', 'Ivan Kvjatkovskis', 'Darragh Broderick', '', '26 Dec 2022', 'Fortnightly', 'Household', '2', '350']
  # routes << ['Galway Zone B', 'ORG', '171 D 16516', 'Kieran Moore', 'Ivan Kvjatkovskis', 'Darragh Broderick', '', '02 Jan 2023', 'Fortnightly', 'Household', '2', '360']
  # routes << ['Galway Zone B', 'GW', '222 G 268', 'Jason Kenny', 'Alan Duignan', 'Matthew Collins', '', '05 Jan 2023', 'Fortnightly', 'Household', '2', '320']
  # routes << ['Galway Zone B', 'MDR', '222 G 268', 'Jason Kenny', 'Alan Duignan', 'Matthew Collins', '', '29 Dec 2022', 'Fortnightly', 'Household', '2', '340']
  # routes << ['Galway Zone B', 'ORG', '222 G 270', 'Kieran Moore', 'Ivan Kvjatkovskis', 'Darragh Broderick', '', '29 Dec 2022', 'Fortnightly', 'Household', '2', '350']
  # routes << ['Galway Zone B', 'ORG', '171 D 16516', 'Kieran Moore', 'Ivan Kvjatkovskis', 'Darragh Broderick', '', '05 Jan 2023', 'Fortnightly', 'Household', '2', '360']
  # routes << ['Galway Zone B', 'GW', '222 G 268', 'Jason Kenny', 'Alan Duignan', 'Matthew Collins', '', '03 Jan 2023', 'Fortnightly', 'Household', '2', '320']
  # routes << ['Galway Zone B', 'MDR', '222 G 268', 'Jason Kenny', 'Alan Duignan', 'Matthew Collins', '', '27 Dec 2022', 'Fortnightly', 'Household', '2', '340']
  # routes << ['Galway Zone B', 'ORG', '222 G 270', 'Kieran Moore', 'Ivan Kvjatkovskis', 'Darragh Broderick', '', '27 Dec 2022', 'Fortnightly', 'Household', '2', '350']
  # routes << ['Galway Zone B', 'ORG', '171 D 16516', 'Kieran Moore', 'Ivan Kvjatkovskis', 'Darragh Broderick', '', '03 Jan 2023', 'Fortnightly', 'Household', '2', '360']
  # routes << ['Galway Zone B', 'GW', '222 G 268', 'Jason Kenny', 'Alan Duignan', 'Matthew Collins', '', '04 Jan 2023', 'Fortnightly', 'Household', '2', '320']
  # routes << ['Galway Zone B', 'MDR', '222 G 268', 'Jason Kenny', 'Alan Duignan', 'Matthew Collins', '', '28 Dec 2022', 'Fortnightly', 'Household', '2', '340']
  # routes << ['Galway Zone B', 'ORG', '222 G 270', 'Kieran Moore', 'Ivan Kvjatkovskis', 'Darragh Broderick', '', '28 Dec 2022', 'Fortnightly', 'Household', '2', '350']
  # routes << ['Galway Zone B', 'ORG', '171 D 16516', 'Kieran Moore', 'Ivan Kvjatkovskis', 'Darragh Broderick', '', '04 Jan 2023', 'Fortnightly', 'Household', '2', '360']
  # routes << ['GB1', 'Bales', '12 D 56123', 'Sean Hansbury', 'Brendan McMahon', '', '', '30 Dec 2022', 'Weekly', 'Commercial', '1', '40']
  # routes << ['GB1', 'Bales', '12 D 56123', 'Sean Hansbury', 'Brendan McMahon', '', '', '04 Jan 2023', 'Weekly', 'Commercial', '1', '40']
  # routes << ['GF1/GF2', 'GW', '192 G 1149', 'Paul OLoughlin', '', '', '', '30 Dec 2022', 'Weekly', 'Commercial', '0', '50']
  # routes << ['GF1/GF2', 'GW', '192 G 1149', 'Paul OLoughlin', '', '', '', '02 Jan 2023', 'Weekly', 'Commercial', '0', '50']
  # routes << ['GF1/GF2', 'GW', '192 G 1149', '', '', '', '', '31 Dec 2022', 'Weekly', 'Commercial', '0', '50']
  # routes << ['GF1/GF2', 'GW', '192 G 1149', 'Paul OLoughlin', '', '', '', '29 Dec 2022', 'Weekly', 'Commercial', '0', '50']
  # routes << ['GF1/GF2', 'GW', '192 G 1149', 'Paul OLoughlin', '', '', '', '03 Jan 2023', 'Weekly', 'Commercial', '0', '50']
  # routes << ['GF1/GF2', 'GW', '192 G 1149', 'Paul OLoughlin', '', '', '', '04 Jan 2023', 'Weekly', 'Commercial', '0', '50']
  # routes << ['GM', 'Bins', '12 D 56123', 'Sean Hansbury', 'Brendan McMahon', '', '', '02 Jan 2023', 'Weekly', 'Bin Movements', '1', '120']
  # routes << ['GM', 'Bins', '12 D 56123', 'Sean Hansbury', 'Brendan McMahon', '', '', '29 Dec 2022', 'Weekly', 'Bin Movements', '1', '120']
  # routes << ['GM', 'Bins', '12 D 56123', 'Sean Hansbury', 'Brendan McMahon', '', '', '03 Jan 2023', 'Weekly', 'Bin Movements', '1', '120']
  # routes << ['GO1', 'ORG', '04 G 3562', 'Jerzy Baluszynski', 'Kosta Ognjenovic', '', '', '30 Dec 2022', 'Weekly', 'Commercial', '1', '60']
  # routes << ['GO1', 'ORG', '04 G 3562', 'Jerzy Baluszynski', 'Kosta Ognjenovic', '', '', '02 Jan 2023', 'Weekly', 'Commercial', '1', '60']
  # routes << ['GO1', 'ORG', '04 G 3562', '', '', '', '', '31 Dec 2022', 'Weekly', 'Commercial', '0', '60']
  # routes << ['GO1', 'ORG', '04 G 3562', 'Jerzy Baluszynski', 'Kosta Ognjenovic', '', '', '29 Dec 2022', 'Weekly', 'Commercial', '1', '60']
  # routes << ['GO1', 'ORG', '04 G 3562', 'Jerzy Baluszynski', 'Kosta Ognjenovic', '', '', '03 Jan 2023', 'Weekly', 'Commercial', '1', '60']
  # routes << ['GR1', 'MDR', '162 G 722', 'Nigel Diskin', 'Rajko Maric', 'Steven Brennan', '', '30 Dec 2022', 'Weekly', 'Commercial', '2', '70']
  # routes << ['GR1', 'MDR', '162 G 722', 'Nigel Diskin', 'Rajko Maric', 'Steven Brennan', '', '02 Jan 2023', 'Weekly', 'Commercial', '2', '70']
  # routes << ['GR1', 'MDR', '162 G 722', '', 'Rajko Maric', '', '', '31 Dec 2022', 'Weekly', 'Commercial', '1', '70']
  # routes << ['GR1', 'MDR', '162 G 722', 'Nigel Diskin', 'Rajko Maric', 'Steven Brennan', '', '29 Dec 2022', 'Weekly', 'Commercial', '2', '70']
  # routes << ['GR1', 'MDR', '162 G 722', 'Nigel Diskin', 'Rajko Maric', 'Steven Brennan', '', '03 Jan 2023', 'Weekly', 'Commercial', '2', '70']
  # routes << ['GR1', 'MDR', '162 G 722', 'Nigel Diskin', 'Rajko Maric', 'Steven Brennan', '', '04 Jan 2023', 'Weekly', 'Commercial', '2', '70']
  # routes << ['GR3', 'MDR', '161 D 46400', 'John OShaughnessy', '', '', '', '03 Jan 2023', 'Weekly', 'Commercial', '0', '80']
  # routes << ['GR3', 'MDR', '161 D 46400', 'John OShaughnessy', '', '', '', '04 Jan 2023', 'Weekly', 'Commercial', '0', '80']
  # routes << ['GS1', 'Skip Waste', '211 G 2350', 'Peter ODonovan ', '', '', '', '30 Dec 2022', 'Weekly', 'Skip', '0', '150']
  # routes << ['GS1', 'Skip Waste', '211 G 2350', 'Peter ODonovan ', '', '', '', '02 Jan 2023', 'Weekly', 'Skip', '0', '150']
  # routes << ['GS1', 'Skip Waste', '211 G 2350', 'Peter ODonovan ', '', '', '', '29 Dec 2022', 'Weekly', 'Skip', '0', '150']
  # routes << ['GS1', 'Skip Waste', '211 G 2350', 'Peter ODonovan ', '', '', '', '03 Jan 2023', 'Weekly', 'Skip', '0', '150']
  # routes << ['GS1', 'Skip Waste', '211 G 2350', 'Peter ODonovan ', '', '', '', '04 Jan 2023', 'Weekly', 'Skip', '0', '150']
  # routes << ['GS2', 'Skip Waste', '142 D 27738', 'Mantas Vitliba', '', '', '', '07 Apr 2023', 'Weekly', 'Skip', '0', '160']
  # routes << ['GS2', 'Skip Waste', '142 D 27738', 'Mantas Vitliba', '', '', '', '03 Apr 2023', 'Weekly', 'Skip', '0', '160']
  # routes << ['GS2', 'Skip Waste', '142 D 27738', 'Mantas Vitliba', '', '', '', '06 Apr 2023', 'Weekly', 'Skip', '0', '160']
  # routes << ['GS2', 'Skip Waste', '142 D 27738', 'Mantas Vitliba', '', '', '', '04 Apr 2023', 'Weekly', 'Skip', '0', '160']
  # routes << ['GS2', 'Skip Waste', '142 D 27738', 'Mantas Vitliba', '', '', '', '05 Apr 2023', 'Weekly', 'Skip', '0', '160']
  # routes << ['GW1', 'GW', '204 G 2362', 'Nikola Dujakovic', 'Andrew Beattie', 'Eduards Gerasimovs', '', '30 Dec 2022', 'Weekly', 'Commercial', '2', '10']
  # routes << ['GW1', 'GW', '201 G 2362', 'Nikola Dujakovic', 'Andrew Beattie', 'Eduards Gerasimovs', '', '26 Dec 2022', 'Weekly', 'Commercial', '2', '10']
  # routes << ['GW1', 'GW', '205 G 2362', '', '', '', '', '31 Dec 2022', 'Weekly', 'Commercial', '0', '10']
  # routes << ['GW1', 'GW', '206 G 2362', 'Nikola Dujakovic', 'Nemanja Dujakovic ', '', '', '01 Jan 2023', 'Weekly', 'Commercial', '1', '10']
  # routes << ['GW1', 'GW', '203 G 2362', 'Nikola Dujakovic', 'Andrew Beattie', 'Eduards Gerasimovs', '', '29 Dec 2022', 'Weekly', 'Commercial', '2', '10']
  # routes << ['GW1', 'GW', '201 G 2362', 'Nikola Dujakovic', 'Andrew Beattie', 'Eduards Gerasimovs', '', '27 Dec 2022', 'Weekly', 'Commercial', '2', '10']
  # routes << ['GW1', 'GW', '202 G 2362', 'Nikola Dujakovic', 'Andrew Beattie', 'Eduards Gerasimovs', '', '28 Dec 2022', 'Weekly', 'Commercial', '2', '10']
  # routes << ['GW2', 'GW', '162 G 721', 'Mariusz Szafirowski  ', 'Nemanja Dujakovic ', '', '', '30 Dec 2022', 'Weekly', 'Commercial', '1', '20']
  # routes << ['GW2', 'GW', '142 G 1013', 'Jerzy Baluszynski', 'Kosta Ognjenovic', '', '', '04 Jan 2023', 'Weekly', 'Commercial', '1', '20']
  # routes << ['GW5', 'GW', '162 G 721', 'Mariusz Szafirowski  ', 'Nemanja Dujakovic ', '', '', '30 Dec 2022', 'Weekly', 'Commercial', '1', '30']
  # routes << ['GW5', 'GW', '162 G 721', 'Mariusz Szafirowski  ', 'Nemanja Dujakovic ', '', '', '02 Jan 2023', 'Weekly', 'Commercial', '1', '30']
  # routes << ['GW5', 'GW', '201 G 2362', '', '', '', '', '31 Dec 2022', 'Weekly', 'Commercial', '0', '30']
  # routes << ['GW5', 'GW', '201 G 2362', 'Nikola Dujakovic', 'Nemanja Dujakovic ', '', '', '01 Jan 2023', 'Weekly', 'Commercial', '1', '30']
  # routes << ['GW5', 'GW', '162 G 721', 'Mariusz Szafirowski  ', 'Nemanja Dujakovic ', '', '', '29 Dec 2022', 'Weekly', 'Commercial', '1', '30']
  # routes << ['GW5', 'GW', '162 G 721', 'Mariusz Szafirowski  ', 'Nemanja Dujakovic ', '', '', '03 Jan 2023', 'Weekly', 'Commercial', '1', '30']
  # routes << ['GW5', 'GW', '162 G 721', 'Mariusz Szafirowski  ', 'Nemanja Dujakovic ', '', '', '04 Jan 2023', 'Weekly', 'Commercial', '1', '30']
  # routes << ['Medtronic', 'Misc', '211 G 21003', 'Paul OGorman', '', '', '', '30 Dec 2022', 'Weekly', 'Commercial', '0', '90']
  # routes << ['Medtronic', 'Misc', '211 G 21003', 'Paul OGorman', '', '', '', '02 Jan 2023', 'Weekly', 'Commercial', '0', '90']
  # routes << ['Medtronic', 'Misc', '211 G 21003', 'Paul OGorman', '', '', '', '31 Dec 2022', 'Weekly', 'Commercial', '0', '90']
  # routes << ['Medtronic', 'Misc', '211 G 21003', 'Paul OGorman', '', '', '', '29 Dec 2022', 'Weekly', 'Commercial', '0', '90']
  # routes << ['Medtronic', 'Misc', '211 G 21003', 'Paul OGorman', '', '', '', '03 Jan 2023', 'Weekly', 'Commercial', '0', '90']
  # routes << ['Medtronic', 'Misc', '211 G 21003', 'Paul OGorman', '', '', '', '04 Jan 2023', 'Weekly', 'Commercial', '0', '90']
  # routes << ['Medtronic AM', 'Misc', '08 D 50406', 'Sean Hansbury', 'Brendan McMahon', '', '', '30 Dec 2022', 'Weekly', 'Commercial', '1', '100']
  # routes << ['Medtronic AM', 'Misc', '08 D 50406', 'Sean Hansbury', 'Brendan McMahon', '', '', '02 Jan 2023', 'Weekly', 'Commercial', '1', '100']
  # routes << ['Medtronic AM', 'Misc', '08 D 50406', 'Sean Hansbury', 'Brendan McMahon', '', '', '31 Dec 2022', 'Weekly', 'Commercial', '1', '100']
  # routes << ['Medtronic AM', 'Misc', '08 D 50406', 'Sean Hansbury', 'Brendan McMahon', '', '', '29 Dec 2022', 'Weekly', 'Commercial', '1', '100']
  # routes << ['Medtronic AM', 'Misc', '08 D 50406', 'Sean Hansbury', 'Brendan McMahon', '', '', '03 Jan 2023', 'Weekly', 'Commercial', '1', '100']
  # routes << ['Medtronic AM', 'Misc', '08 D 50406', 'Sean Hansbury', 'Brendan McMahon', '', '', '04 Jan 2023', 'Weekly', 'Commercial', '1', '100']
  # routes << ['Medtronic PM', 'Misc', '08 D 50406', 'Sean Hansbury', 'Brendan McMahon', '', '', '30 Dec 2022', 'Weekly', 'Commercial', '1', '110']
  # routes << ['Medtronic PM', 'Misc', '08 D 50406', 'Sean Hansbury', 'Brendan McMahon', '', '', '02 Jan 2023', 'Weekly', 'Commercial', '1', '110']
  # routes << ['Medtronic PM', 'Misc', '08 D 50406', 'Sean Hansbury', 'Brendan McMahon', '', '', '29 Dec 2022', 'Weekly', 'Commercial', '1', '110']
  # routes << ['Medtronic PM', 'Misc', '08 D 50406', 'Sean Hansbury', 'Brendan McMahon', '', '', '03 Jan 2023', 'Weekly', 'Commercial', '1', '110']
  # routes << ['Medtronic PM', 'Misc', '08 D 50406', 'Sean Hansbury', 'Brendan McMahon', '', '', '04 Jan 2023', 'Weekly', 'Commercial', '1', '110']
  # routes << ['Shunting', 'Misc', '171 D 16516', 'Sean Hansbury', 'Brendan McMahon', '', '', '30 Dec 2022', 'Weekly', 'Commercial', '1', '210']
  # routes << ['Shunting', 'Misc', '171 D 16516', 'Sean Hansbury', 'Brendan McMahon', '', '', '02 Jan 2023', 'Weekly', 'Commercial', '1', '210']

  # routes.each do |route|
  #      print "."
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

  # holidays = []

  # holidays << ['Daniel Redmond', 	'15 Feb 2023',  '22 Feb 2023']
  # holidays << ['Brendan McMahon', 	'20 Feb 2023',  '5 Mar 2023']
  # holidays << ['Darragh Broderick', 	'20 Feb 2023',  '24 Feb 2023']
  # holidays << ['Alan Duignan',	'24 Feb 2023',  '27 Feb 2023']
  # holidays << ['Andrew Beattie', 	'10 Mar 2023',  '13 Mar 2023']
  # holidays << ['Eduards Gerasimovs',	'15 Mar 2023',  '22 Mar 2023']
  # holidays << ['Nigel Diskin', 	'17 Mar 2023',  '20 Mar 2023']
  # holidays << ['Kosta Ognjenocic',	'28 Mar 2023',  '2 Apr 2023']
  # holidays << ['Kieran Moore', 	'17 Apr 2023',  '23 Apr 2023']
  # holidays << ['Alan Duignan',	'24 Apr 2023',  '9 May 2023']
  # holidays << ['Nigel Diskin', 	'15 May 2023',  '25 May 2023']
  # holidays << ['Michal Rozanski',	'15 May 2023',  '28 May 2023']
  # holidays << ['Jerzy Baluszynski', 	'19 May 2023',  '7 Jun 2023']
  # holidays << ['Nikola Dujakovic', 	'22 May 2023',  '4 Jun 2023']
  # holidays << ['Sean Hansbury', 	'29 May 2023',  '11 Jun 2023']
  # holidays << ['Ivan Kvjatkovskis',	'6 Jun 2023',  '18 Jun 2023']
  # holidays << ['Kieran Moore', 	'19 Jun 2023',  '2 Jul 2023']
  # holidays << ['Mariusz Szafirowaski', 	'28 Jun 2023',  '9 Jul 2023']
  # holidays << ['Nikola Dujakovic', 	'24 Jul 2023',  '27 Aug 2023']
  # holidays << ['Peter ODonovan', 	'24 Jul 2023',  '6 Aug 2023']
  # holidays << ['Andrew Beattie', 	'28 Jul 2023',  '1 Aug 2023']
  # holidays << ['Rajko Maric', 	'3 Aug 2023',	'6 Sep 2023']
  # holidays << ['Nigel Diskin', 	'26 Sep 2023',	'4 Oct 2023']
  # holidays << ['Peter ODonovan', 	'30 Oct 2023',	'5 Nov 2023']

  # duty_type = DutyType.find_by(description: 'Holiday')

  # holidays.each do |holiday|
  #   print "+"
  #   employee = Employee.find_by(first_name: holiday[0].split(' ')[0], last_name: holiday[0].split(' ')[1])

  #   if employee.nil?
  #     puts "Employee not found: #{holiday[0]}"
  #     next
  #   end
  #   start_date = holiday[1].to_date
  #   end_date = holiday[2].to_date
  #   PlannedAbsence.find_or_create_by(employee_id: employee.id, start_date: start_date, end_date: end_date, duty_type_id: duty_type.id)
  # end

  # Employee.where(last_name: "ODonovan").update_all(last_name: "O Donovan")
  # Employee.where(last_name: "OGorman").update_all(last_name: "O Gorman")
  # Employee.where(last_name: "OLoughlin").update_all(last_name: "O Loughlin")
  # Employee.where(last_name: "OShaughnessy").update_all(last_name: "O Shaughnessy")
end
