

# Basic Job to Clean Up database and install dublin test data


# on zsh shell need to escape the [ ] with \[ \]
desc "Test Building Test Data."
task :galway_test_data => :environment do |_t, args|

  location_id = Location.where(name: "Galway").first.id

  # Clean up the database
  #TimeLogEntry.delete_all
  Schedule.where(location_id: location_id).delete_all
  #PlanOccurrenceException.delete_all
  PlanOccurrence.where(location_id: location_id).destroy_all
  Plan.where(location_id: location_id).delete_all
  #PlannedAbsence.delete_all
  TimeLog.where(location_id: location_id).delete_all
  #Adjustment.delete_all
  Employee.where(location_id: location_id).destroy_all
  Vehicle.where(location_id: location_id).delete_all

  # Create Employees

  helper_role_id = EmployeeRole.find_or_create_by(description:'Helper').id
  driver_role_id = EmployeeRole.find_or_create_by(description:'Driver').id

  Employee.find_or_create_by(payroll_no:'EE1003', first_name:'Nigel', last_name:'Diskin', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(payroll_no:'EE1007', first_name:'Paul', last_name:'OLoughlin', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(payroll_no:'EE1045', first_name:'Mariusz', last_name:'Szafirowaski', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(payroll_no:'EE1010', first_name:'Sean', last_name:'Hansbury', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(payroll_no:'EE1005', first_name:'Kieran', last_name:'Moore', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(payroll_no:'EE1128', first_name:'Daniel', last_name:'Redmond', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(payroll_no:'EE1024', first_name:'Blazej', last_name:'Drobiec', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(payroll_no:'EE1158', first_name:'Nikola', last_name:'Dujakovic', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(payroll_no:'EE1459', first_name:'Jason', last_name:'Kenny', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(payroll_no:'EE1199', first_name:'Peter', last_name:'ODonovan', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(payroll_no:'EE1094', first_name:'Paul', last_name:'OGorman', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(payroll_no:'EE1015', first_name:'Jerzy', last_name:'Baluszynski', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(payroll_no:'EE1605', first_name:'Mantas', last_name:'Vitlibas', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(payroll_no:'EE1082', first_name:'John', last_name:'OShaughnessy', location_id: location_id, employee_role_id: driver_role_id)
  Employee.find_or_create_by(payroll_no:'EE1086', first_name:'Nemanja', last_name:'Dukakovic', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(payroll_no:'EE1337', first_name:'Andrew', last_name:'Beattie', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(payroll_no:'EE1621', first_name:'Eduards', last_name:'Gerasimovs', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(payroll_no:'EE1093', first_name:'Rajko', last_name:'Maric', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(payroll_no:'EE1079', first_name:'Brendan', last_name:'McMahon', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(payroll_no:'EE1254', first_name:'Steven', last_name:'Brennan', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(payroll_no:'EE1636', first_name:'Gavin', last_name:'Fahy', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(payroll_no:'EE1486', first_name:'Darragh', last_name:'Broderick', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(payroll_no:'EE1218', first_name:'Ivan', last_name:'Kvjatkovskis', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(payroll_no:'EE1604', first_name:'Kosta', last_name:'Ognjenocic', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(payroll_no:'EE1519', first_name:'Gerard', last_name:'Mullen', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(payroll_no:'EE1646', first_name:'Michal', last_name:'Rozanski', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(payroll_no:'EE1581', first_name:'Matthew', last_name:'Collins', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(payroll_no:'EE1615', first_name:'Alan', last_name:'Duignan', location_id: location_id, employee_role_id: helper_role_id)
  Employee.find_or_create_by(payroll_no:'EE1654', first_name:'Hugh', last_name:'Gormley', location_id: location_id, employee_role_id: helper_role_id)

  routes = []
  routes << ['CityJunk','Skip Waste','211 G 21003','Paul OGorman','','','','30 December 2022','Weekly','Junk']
  routes << ['CityJunk','Skip Waste','211 G 21003','Paul OGorman','','','','2 January 2023','Weekly','Junk']
  routes << ['CityJunk','Skip Waste','211 G 21003','Paul OGorman','','','','31 December 2022','Weekly','Junk']
  routes << ['CityJunk','Skip Waste','211 G 21003','Paul OGorman','','','','29 December 2022','Weekly','Junk']
  routes << ['CityJunk','Skip Waste','211 G 21003','Paul OGorman','','','','3 January 2023','Weekly','Junk']
  routes << ['CityJunk','Skip Waste','211 G 21003','Paul OGorman','','','','4 January 2023','Weekly','Junk']
  routes << ['Galway Zone A','GW','201 G 2363','Daniel Redmond','Gerard Mullen','Gavin Fahy','','30 December 2022','Fortnightly','Household']
  routes << ['Galway Zone A','MDR','201 G 2363','Daniel Redmond','Gerard Mullen','Gavin Fahy','','6 January 2023','Fortnightly','Household']
  routes << ['Galway Zone A','GW','201 G 2363','Daniel Redmond','Gerard Mullen','Gavin Fahy','','26 December 2022','Fortnightly','Household']
  routes << ['Galway Zone A','MDR','201 G 2363','Daniel Redmond','Gerard Mullen','Gavin Fahy','','2 January 2023','Fortnightly','Household']
  routes << ['Galway Zone A','GW','201 G 2363','Daniel Redmond','Gerard Mullen','Gavin Fahy','','29 December 2022','Fortnightly','Household']
  routes << ['Galway Zone A','MDR','201 G 2363','Daniel Redmond','Gerard Mullen','Gavin Fahy','','5 January 2023','Fortnightly','Household']
  routes << ['Galway Zone A','GW','201 G 2363','Daniel Redmond','Gerard Mullen','Gavin Fahy','','27 December 2022','Fortnightly','Household']
  routes << ['Galway Zone A','MDR','201 G 2363','Daniel Redmond','Gerard Mullen','Gavin Fahy','','3 January 2023','Fortnightly','Household']
  routes << ['Galway Zone A','GW','201 G 2363','Daniel Redmond','Gerard Mullen','Gavin Fahy','','28 December 2022','Fortnightly','Household']
  routes << ['Galway Zone A','MDR','201 G 2363','Daniel Redmond','Gerard Mullen','Gavin Fahy','','4 January 2023','Fortnightly','Household']
  routes << ['Galway Zone B','GW','222 G 268','Jason Kenny','Alan Duignan','Matthew Collins','','6 January 2023','Fortnightly','Household']
  routes << ['Galway Zone B','MDR','222 G 268','Jason Kenny','Alan Duignan','Matthew Collins','','30 December 2022','Fortnightly','Household']
  routes << ['Galway Zone B','ORG','222 G 270','Kieran Moore','Ivan Kvjatkovskis','Darragh Broderick','','30 December 2022','Fortnightly','Household']
  routes << ['Galway Zone B','ORG','171 D 16516','Kieran Moore','Ivan Kvjatkovskis','Darragh Broderick','','6 January 2023','Fortnightly','Household']
  routes << ['Galway Zone B','GW','222 G 268','Jason Kenny','Alan Duignan','Matthew Collins','','2 January 2023','Fortnightly','Household']
  routes << ['Galway Zone B','MDR','222 G 268','Jason Kenny','Alan Duignan','Matthew Collins','','26 December 2022','Fortnightly','Household']
  routes << ['Galway Zone B','ORG','222 G 270','Kieran Moore','Ivan Kvjatkovskis','Darragh Broderick','','26 December 2022','Fortnightly','Household']
  routes << ['Galway Zone B','ORG','171 D 16516','Kieran Moore','Ivan Kvjatkovskis','Darragh Broderick','','2 January 2023','Fortnightly','Household']
  routes << ['Galway Zone B','GW','222 G 268','Jason Kenny','Alan Duignan','Matthew Collins','','5 January 2023','Fortnightly','Household']
  routes << ['Galway Zone B','MDR','222 G 268','Jason Kenny','Alan Duignan','Matthew Collins','','29 December 2022','Fortnightly','Household']
  routes << ['Galway Zone B','ORG','222 G 270','Kieran Moore','Ivan Kvjatkovskis','Darragh Broderick','','29 December 2022','Fortnightly','Household']
  routes << ['Galway Zone B','ORG','171 D 16516','Kieran Moore','Ivan Kvjatkovskis','Darragh Broderick','','5 January 2023','Fortnightly','Household']
  routes << ['Galway Zone B','GW','222 G 268','Jason Kenny','Alan Duignan','Matthew Collins','','3 January 2023','Fortnightly','Household']
  routes << ['Galway Zone B','MDR','222 G 268','Jason Kenny','Alan Duignan','Matthew Collins','','27 December 2022','Fortnightly','Household']
  routes << ['Galway Zone B','ORG','222 G 270','Kieran Moore','Ivan Kvjatkovskis','Darragh Broderick','','27 December 2022','Fortnightly','Household']
  routes << ['Galway Zone B','ORG','171 D 16516','Kieran Moore','Ivan Kvjatkovskis','Darragh Broderick','','3 January 2023','Fortnightly','Household']
  routes << ['Galway Zone B','GW','222 G 268','Jason Kenny','Alan Duignan','Matthew Collins','','4 January 2023','Fortnightly','Household']
  routes << ['Galway Zone B','MDR','222 G 268','Jason Kenny','Alan Duignan','Matthew Collins','','28 December 2022','Fortnightly','Household']
  routes << ['Galway Zone B','ORG','222 G 270','Kieran Moore','Ivan Kvjatkovskis','Darragh Broderick','','28 December 2022','Fortnightly','Household']
  routes << ['Galway Zone B','ORG','171 D 16516','Kieran Moore','Ivan Kvjatkovskis','Darragh Broderick','','4 January 2023','Fortnightly','Household']
  routes << ['GB1','Bales','12 D 56123','Sean Hansbury','Brendan McMahon','','','30 December 2022','Weekly','Commercial']
  routes << ['GB1','Bales','12 D 56123','Sean Hansbury','Brendan McMahon','','','4 January 2023','Weekly','Commercial']
  routes << ['GF1/GF2','GW','192 G 1149','Paul OLoughlin','','','','30 December 2022','Weekly','Commercial']
  routes << ['GF1/GF2','GW','192 G 1149','Paul OLoughlin','','','','2 January 2023','Weekly','Commercial']
  routes << ['GF1/GF2','GW','192 G 1149','','','','','31 December 2022','Weekly','Commercial']
  routes << ['GF1/GF2','GW','192 G 1149','Paul OLoughlin','','','','29 December 2022','Weekly','Commercial']
  routes << ['GF1/GF2','GW','192 G 1149','Paul OLoughlin','','','','3 January 2023','Weekly','Commercial']
  routes << ['GF1/GF2','GW','192 G 1149','Paul OLoughlin','','','','4 January 2023','Weekly','Commercial']
  routes << ['GM','Misc','12 D 56123','Sean Hansbury','Brendan McMahon','','','2 January 2023','Weekly','Bin Movements']
  routes << ['GM','Misc','12 D 56123','Sean Hansbury','Brendan McMahon','','','29 December 2022','Weekly','Bin Movements']
  routes << ['GM','Misc','12 D 56123','Sean Hansbury','Brendan McMahon','','','3 January 2023','Weekly','Bin Movements']
  routes << ['GO1','ORG','04 G 3562','Jerzy Baluszynski','Kosta Ognjenovic','','','30 December 2022','Weekly','Commercial']
  routes << ['GO1','ORG','04 G 3562','Jerzy Baluszynski','Kosta Ognjenovic','','','2 January 2023','Weekly','Commercial']
  routes << ['GO1','ORG','04 G 3562','','','','','31 December 2022','Weekly','Commercial']
  routes << ['GO1','ORG','04 G 3562','Jerzy Baluszynski','Kosta Ognjenovic','','','29 December 2022','Weekly','Commercial']
  routes << ['GO1','ORG','04 G 3562','Jerzy Baluszynski','Kosta Ognjenovic','','','3 January 2023','Weekly','Commercial']
  routes << ['GR1','MDR','162 G 722','Nigel Diskin','Rajko Maric','Steven Brennan','','30 December 2022','Weekly','Commercial']
  routes << ['GR1','MDR','162 G 722','Nigel Diskin','Rajko Maric','Steven Brennan','','2 January 2023','Weekly','Commercial']
  routes << ['GR1','MDR','162 G 722','','Rajko Maric','','','31 December 2022','Weekly','Commercial']
  routes << ['GR1','MDR','162 G 722','Nigel Diskin','Rajko Maric','Steven Brennan','','29 December 2022','Weekly','Commercial']
  routes << ['GR1','MDR','162 G 722','Nigel Diskin','Rajko Maric','Steven Brennan','','3 January 2023','Weekly','Commercial']
  routes << ['GR1','MDR','162 G 722','Nigel Diskin','Rajko Maric','Steven Brennan','','4 January 2023','Weekly','Commercial']
  routes << ['GR3','MDR','161 D 46400','John OShaughnessy','','','','3 January 2023','Weekly','Commercial']
  routes << ['GR3','MDR','161 D 46400','John OShaughnessy','','','','4 January 2023','Weekly','Commercial']
  routes << ['GS1','Skip Waste','211 G 2350','Peter ODonovan','','','','30 December 2022','Weekly','Skip']
  routes << ['GS1','Skip Waste','211 G 2350','Peter ODonovan','','','','2 January 2023','Weekly','Skip']
  routes << ['GS1','Skip Waste','211 G 2350','Peter ODonovan','','','','29 December 2022','Weekly','Skip']
  routes << ['GS1','Skip Waste','211 G 2350','Peter ODonovan','','','','3 January 2023','Weekly','Skip']
  routes << ['GS1','Skip Waste','211 G 2350','Peter ODonovan','','','','4 January 2023','Weekly','Skip']
  routes << ['GS2','Skip Waste','142 D 27738','Mantas Vitliba','','','','7 April 2023','Weekly','Skip']
  routes << ['GS2','Skip Waste','142 D 27738','Mantas Vitliba','','','','3 April 2023','Weekly','Skip']
  routes << ['GS2','Skip Waste','142 D 27738','Mantas Vitliba','','','','6 April 2023','Weekly','Skip']
  routes << ['GS2','Skip Waste','142 D 27738','Mantas Vitliba','','','','4 April 2023','Weekly','Skip']
  routes << ['GS2','Skip Waste','142 D 27738','Mantas Vitliba','','','','5 April 2023','Weekly','Skip']
  routes << ['GW1','GW','204 G 2362','Nikola Dujakovic','Andrew Beattie','Eduards Gerasimovs','','30 December 2022','Weekly','Commercial']
  routes << ['GW1','GW','201 G 2362','Nikola Dujakovic','Andrew Beattie','Eduards Gerasimovs','','26 December 2022','Weekly','Commercial']
  routes << ['GW1','GW','205 G 2362','','','','','31 December 2022','Weekly','Commercial']
  routes << ['GW1','GW','206 G 2362','Nikola Dujakovic','Nemanja Dujakovic','','','1 January 2023','Weekly','Commercial']
  routes << ['GW1','GW','203 G 2362','Nikola Dujakovic','Andrew Beattie','Eduards Gerasimovs','','29 December 2022','Weekly','Commercial']
  routes << ['GW1','GW','201 G 2362','Nikola Dujakovic','Andrew Beattie','Eduards Gerasimovs','','27 December 2022','Weekly','Commercial']
  routes << ['GW1','GW','202 G 2362','Nikola Dujakovic','Andrew Beattie','Eduards Gerasimovs','','28 December 2022','Weekly','Commercial']
  routes << ['GW2','GW','162 G 721','Mariusz Szafirowski','Nemanja Dujakovic','','','30 December 2022','Weekly','Commercial']
  routes << ['GW2','GW','142 G 1013','Jerzy Baluszynski','Kosta Ognjenovic','','','4 January 2023','Weekly','Commercial']
  routes << ['GW5','GW','162 G 721','Mariusz Szafirowski','Nemanja Dujakovic','','','30 December 2022','Weekly','Commercial']
  routes << ['GW5','GW','162 G 721','Mariusz Szafirowski','Nemanja Dujakovic','','','2 January 2023','Weekly','Commercial']
  routes << ['GW5','GW','201 G 2362','','','','','31 December 2022','Weekly','Commercial']
  routes << ['GW5','GW','201 G 2362','Nikola Dujakovic','Nemanja Dujakovic','','','1 January 2023','Weekly','Commercial']
  routes << ['GW5','GW','162 G 721','Mariusz Szafirowski','Nemanja Dujakovic','','','29 December 2022','Weekly','Commercial']
  routes << ['GW5','GW','162 G 721','Mariusz Szafirowski','Nemanja Dujakovic','','','3 January 2023','Weekly','Commercial']
  routes << ['GW5','GW','162 G 721','Mariusz Szafirowski','Nemanja Dujakovic','','','4 January 2023','Weekly','Commercial']
  routes << ['Medtronic','Misc','211 G 21003','Paul OGorman','','','','30 December 2022','Weekly','Commercial']
  routes << ['Medtronic','Misc','211 G 21003','Paul OGorman','','','','2 January 2023','Weekly','Commercial']
  routes << ['Medtronic','Misc','211 G 21003','Paul OGorman','','','','31 December 2022','Weekly','Commercial']
  routes << ['Medtronic','Misc','211 G 21003','Paul OGorman','','','','29 December 2022','Weekly','Commercial']
  routes << ['Medtronic','Misc','211 G 21003','Paul OGorman','','','','3 January 2023','Weekly','Commercial']
  routes << ['Medtronic','Misc','211 G 21003','Paul OGorman','','','','4 January 2023','Weekly','Commercial']
  routes << ['Medtronic AM','Cardboard','08 D 50406','Sean Hansbury','Brendan McMahon','','','30 December 2022','Weekly','Commercial']
  routes << ['Medtronic AM','Cardboard','08 D 50406','Sean Hansbury','Brendan McMahon','','','2 January 2023','Weekly','Commercial']
  routes << ['Medtronic AM','Cardboard','08 D 50406','Sean Hansbury','Brendan McMahon','','','31 December 2022','Weekly','Commercial']
  routes << ['Medtronic AM','Cardboard','08 D 50406','Sean Hansbury','Brendan McMahon','','','29 December 2022','Weekly','Commercial']
  routes << ['Medtronic AM','Cardboard','08 D 50406','Sean Hansbury','Brendan McMahon','','','3 January 2023','Weekly','Commercial']
  routes << ['Medtronic AM','Cardboard','08 D 50406','Sean Hansbury','Brendan McMahon','','','4 January 2023','Weekly','Commercial']
  routes << ['Medtronic PM','Cardboard','08 D 50406','Sean Hansbury','Brendan McMahon','','','30 December 2022','Weekly','Commercial']
  routes << ['Medtronic PM','Cardboard','08 D 50406','Sean Hansbury','Brendan McMahon','','','2 January 2023','Weekly','Commercial']
  routes << ['Medtronic PM','Cardboard','08 D 50406','Sean Hansbury','Brendan McMahon','','','29 December 2022','Weekly','Commercial']
  routes << ['Medtronic PM','Cardboard','08 D 50406','Sean Hansbury','Brendan McMahon','','','3 January 2023','Weekly','Commercial']
  routes << ['Medtronic PM','Cardboard','08 D 50406','Sean Hansbury','Brendan McMahon','','','4 January 2023','Weekly','Commercial']
  routes << ['Shunting','Misc','171 D 16516','Sean Hansbury','Brendan McMahon','','','30 December 2022','Weekly','Commercial']
  routes << ['Shunting','Misc','171 D 16516','Sean Hansbury','Brendan McMahon','','','2 January 2023','Weekly','Commercial']

  routes.each do |route|
    waste = WasteType.find_or_create_by(description: route[1])
    vehicle = Vehicle.find_or_create_by(registration_no: route[2], location_id: location_id)
    frequency_id = FrequencyType.find_by(description: route[8]).id
    route_type_id = RouteType.find_or_create_by(description: route[9]).id
    puts "Driver: #{route[3].split(' ')[0]} #{route[3].split(' ')[1]}"
    driver = Employee.find_by(first_name: route[3].split(' ')[0], last_name: route[3].split(' ')[1])
    helper1 = Employee.find_by(first_name: route[4].split(' ')[0], last_name: route[4].split(' ')[1])
    helper2 = Employee.find_by(first_name: route[5].split(' ')[0], last_name: route[5].split(' ')[1])
    helper3 = Employee.find_by(first_name: route[6].split(' ')[0], last_name: route[6].split(' ')[1])
    Plan.find_or_create_by(start_date: route[7].to_date, route_type_id: route_type_id, name: route[0], location_id: location_id, waste_type_id: waste.id, frequency_type_id: frequency_id, vehicle_id: vehicle&.id, driver_id: driver&.id, helper_a_id: helper1&.id, helper_b_id: helper2&.id, helper_c_id: helper3&.id)
  end

  Employee.where(last_name: "ODonovan").update_all(last_name: "O Donovan")
  Employee.where(last_name: "OGorman").update_all(last_name: "O Gorman")
  Employee.where(last_name: "OLoughlin").update_all(last_name: "O Loughlin")
  Employee.where(last_name: "OShaughnessy").update_all(last_name: "O Shaughnessy")  
end