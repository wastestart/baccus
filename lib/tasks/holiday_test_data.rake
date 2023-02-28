

# Basic Job to install holiday test data


# on zsh shell need to escape the [ ] with \[ \]
desc "Test Building Test Data."
task :holiday_test_data => :environment do |_t, args|

  holidays = []
  holidays << ['EE1175', 'Absent (no show)', '22 Feb 2023', '22 Feb 2023']
  holidays << ['EE1277', 'Absent (no show)', '23 Feb 2023', '23 Feb 2023']
  holidays << ['EE1421', 'Absent (no show)', '24 Feb 2023', '24 Feb 2023']
  holidays << ['EE1638', 'Absent (no show)', '24 Feb 2023', '24 Feb 2023']
  holidays << ['EE1675', 'Absent (no show)', '23 Feb 2023', '23 Feb 2023']
  holidays << ['EE1680', 'Absent (no show)', '21 Feb 2023', '21 Feb 2023']
  holidays << ['EE1680', 'Absent (no show)', '28 Feb 2023', '28 Feb 2023']
  holidays << ['EE1687', 'Absent (no show)', '28 Feb 2023', '28 Feb 2023']
  holidays << ['EE1398', 'Holidays', '17 Mar 2023', '17 Mar 2023']
  holidays << ['EE1638', 'Compassionate leave', '21 Feb 2023', '21 Feb 2023']
  holidays << ['EE1003', 'Holidays', '26 Sep 2023', '04 Oct 2023']
  holidays << ['EE1003', 'Holidays', '15 May 2023', '25 May 2023']
  holidays << ['EE1003', 'Holidays', '17 Mar 2023', '20 Mar 2023']
  holidays << ['EE1005', 'Holidays', '17 Apr 2023', '23 Apr 2023']
  holidays << ['EE1005', 'Holidays', '19 Jun 2023', '02 Jul 2023']
  holidays << ['EE1007', 'Holidays', '03 Jul 2023', '16 Jul 2023']
  holidays << ['EE1010', 'Holidays', '29 May 2023', '11 Jun 2023']
  holidays << ['EE1015', 'Holidays', '18 May 2023', '06 Jun 2023']
  holidays << ['EE1045', 'Holidays', '28 Jun 2023', '09 Jul 2023']
  holidays << ['EE1045', 'Holidays', '20 Jul 2023', '23 Jul 2023']
  holidays << ['EE1045', 'Holidays', '01 May 2023', '03 May 2023']
  holidays << ['EE1079', 'Holidays', '20 Feb 2023', '05 Mar 2023']
  holidays << ['EE1093', 'Holidays', '03 Aug 2023', '06 Sep 2023']
  holidays << ['EE1123', 'Holidays', '09 Jun 2023', '12 Jun 2023']
  holidays << ['EE1128', 'Holidays', '15 Feb 2023', '23 Feb 2023']
  holidays << ['EE1128', 'Holidays', '03 Mar 2023', '03 Mar 2023']
  holidays << ['EE1158', 'Holidays', '24 Jul 2023', '27 Aug 2023']
  holidays << ['EE1177', 'Holidays', '27 Mar 2023', '31 Mar 2023']
  holidays << ['EE1177', 'Holidays', '24 Jul 2023', '29 Jul 2023']
  holidays << ['EE1177', 'Holidays', '21 Aug 2023', '25 Aug 2023']
  holidays << ['EE1177', 'Holidays', '28 Feb 2023', '01 Mar 2023']
  holidays << ['EE1194', 'Holidays', '29 May 2023', '02 Jun 2023']
  holidays << ['EE1194', 'Holidays', '21 Aug 2023', '29 Aug 2023']
  holidays << ['EE1199', 'Holidays', '24 Jul 2023', '06 Aug 2023']
  holidays << ['EE1199', 'Holidays', '30 Oct 2023', '05 Nov 2023']
  holidays << ['EE1205', 'Holidays', '27 Feb 2023', '27 Feb 2023']
  holidays << ['EE1205', 'Holidays', '06 Mar 2023', '06 Mar 2023']
  holidays << ['EE1205', 'Holidays', '24 Apr 2023', '24 Apr 2023']
  holidays << ['EE1205', 'Holidays', '29 May 2023', '31 May 2023']
  holidays << ['EE1205', 'Holidays', '11 Sep 2023', '18 Sep 2023']
  holidays << ['EE1218', 'Holidays', '06 Jun 2023', '18 Jun 2023']
  holidays << ['EE1240', 'Holidays', '15 May 2023', '09 Jun 2023']
  holidays << ['EE1245', 'Holidays', '09 Mar 2023', '09 Mar 2023']
  holidays << ['EE1245', 'Holidays', '13 Mar 2023', '17 Mar 2023']
  holidays << ['EE1245', 'Holidays', '17 Apr 2023', '21 Apr 2023']
  holidays << ['EE1273', 'Holidays', '08 Mar 2023', '10 Mar 2023']
  holidays << ['EE1273', 'Holidays', '24 Jul 2023', '04 Aug 2023']
  holidays << ['EE1273', 'Holidays', '30 Oct 2023', '03 Nov 2023']
  holidays << ['EE1290', 'Holidays', '03 Jul 2023', '14 Jul 2023']
  holidays << ['EE1292', 'Holidays', '22 Sep 2023', '25 Sep 2023']
  holidays << ['EE1292', 'Holidays', '07 Apr 2023', '10 Apr 2023']
  holidays << ['EE1292', 'Holidays', '17 Mar 2023', '17 Mar 2023']
  holidays << ['EE1292', 'Holidays', '13 Mar 2023', '13 Mar 2023']
  holidays << ['EE1292', 'Holidays', '22 Jun 2023', '28 Jun 2023']
  holidays << ['EE1310', 'Holidays', '14 Apr 2023', '17 Apr 2023']
  holidays << ['EE1310', 'Holidays', '26 Jun 2023', '05 Jul 2023']
  holidays << ['EE1319', 'Holidays', '07 Aug 2023', '18 Aug 2023']
  holidays << ['EE1319', 'Holidays', '20 Mar 2023', '27 Mar 2023']
  holidays << ['EE1337', 'Holidays', '10 Mar 2023', '13 Mar 2023']
  holidays << ['EE1337', 'Holidays', '28 Jul 2023', '01 Aug 2023']
  holidays << ['EE1349', 'Holidays', '25 May 2023', '02 Jun 2023']
  holidays << ['EE1349', 'Holidays', '23 Aug 2023', '08 Sep 2023']
  holidays << ['EE1397', 'Holidays', '24 Feb 2023', '24 Feb 2023']
  holidays << ['EE1397', 'Holidays', '28 Mar 2023', '28 Mar 2023']
  holidays << ['EE1398', 'Holidays', '08 Jun 2023', '23 Jun 2023']
  holidays << ['EE1398', 'Holidays', '02 Mar 2023', '03 Mar 2023']
  holidays << ['EE1430', 'Holidays', '13 Mar 2023', '17 Mar 2023']
  holidays << ['EE1435', 'Holidays', '03 Mar 2023', '03 Mar 2023']
  holidays << ['EE1437', 'Holidays', '10 Mar 2023', '13 Mar 2023']
  holidays << ['EE1444', 'Holidays', '03 Apr 2023', '03 Apr 2023']
  holidays << ['EE1467', 'Holidays', '23 Feb 2023', '24 Feb 2023']
  holidays << ['EE1481', 'Holidays', '01 Aug 2023', '22 Aug 2023']
  holidays << ['EE1483', 'Holidays', '31 Jul 2023', '11 Aug 2023']
  holidays << ['EE1483', 'Holidays', '24 Feb 2023', '27 Feb 2023']
  holidays << ['EE1483', 'Holidays', '24 Feb 2023', '24 Feb 2023']
  holidays << ['EE1486', 'Holidays', '20 Feb 2023', '24 Feb 2023']
  holidays << ['EE1495', 'Holidays', '31 Jul 2023', '18 Aug 2023']
  holidays << ['EE1534', 'Holidays', '17 Mar 2023', '24 Mar 2023']
  holidays << ['EE1548', 'Holidays', '10 Jul 2023', '21 Jul 2023']
  holidays << ['EE1560', 'Holidays', '09 Jun 2023', '09 Jun 2023']
  holidays << ['EE1560', 'Holidays', '10 Mar 2023', '10 Mar 2023']
  holidays << ['EE1586', 'Holidays', '11 Jul 2023', '25 Jul 2023']
  holidays << ['EE1589', 'Holidays', '12 Jun 2023', '23 Jun 2023']
  holidays << ['EE1604', 'Holidays', '28 Mar 2023', '02 Apr 2023']
  holidays << ['EE1611', 'Holidays', '27 Mar 2023', '27 Mar 2023']
  holidays << ['EE1611', 'Holidays', '16 Oct 2023', '27 Oct 2023']
  holidays << ['EE1611', 'Holidays', '18 Sep 2023', '22 Sep 2023']
  holidays << ['EE1615', 'Holidays', '24 Feb 2023', '27 Feb 2023']
  holidays << ['EE1615', 'Holidays', '28 Apr 2023', '09 May 2023']
  holidays << ['EE1616', 'Holidays', '02 Mar 2023', '03 Mar 2023']
  holidays << ['EE1617', 'Holidays', '10 Jul 2023', '14 Jul 2023']
  holidays << ['EE1617', 'Holidays', '03 Apr 2023', '07 Apr 2023']
  holidays << ['EE1621', 'Holidays', '15 Mar 2023', '22 Mar 2023']
  holidays << ['EE1623', 'Holidays', '02 May 2023', '09 May 2023']
  holidays << ['EE1632', 'Holidays', '04 Sep 2023', '29 Sep 2023']
  holidays << ['EE1638', 'Holidays', '01 May 2023', '03 May 2023']
  holidays << ['EE1638', 'Holidays', '29 May 2023', '29 May 2023']
  holidays << ['EE1638', 'Holidays', '22 Feb 2023', '23 Feb 2023']
  holidays << ['EE1646', 'Holidays', '15 May 2023', '28 May 2023']
  holidays << ['EE1658', 'Holidays', '27 Feb 2023', '03 Mar 2023']
  holidays << ['EE1658', 'Holidays', '10 Mar 2023', '13 Mar 2023']
  holidays << ['EE1670', 'Holidays', '19 May 2023', '23 May 2023']
  holidays << ['EE1674', 'Holidays', '01 Aug 2023', '22 Aug 2023']
  holidays << ['EE1679', 'Holidays', '23 Feb 2023', '23 Feb 2023']
  holidays << ['EE1682', 'Holidays', '10 Jul 2023', '21 Jul 2023']
  holidays << ['EE1682', 'Holidays', '23 Aug 2023', '25 Aug 2023']
  holidays << ['EE1685', 'Holidays', '30 Mar 2023', '03 Apr 2023']
  holidays << ['EE1158', 'Paternity leave', '22 May 2023', '04 Jun 2023']
  holidays << ['EE1086', 'Sick leave (certified)', '06 Feb 2023', '26 Feb 2023']
  holidays << ['EE1444', 'Sick leave (certified)', '24 Feb 2023', '02 Mar 2023']
  holidays << ['EE1643', 'Sick leave (certified)', '21 Feb 2023', '01 Mar 2023']
  holidays << ['EE1123', 'Sick leave (uncertified)', '21 Feb 2023', '21 Feb 2023']
  holidays << ['EE1337', 'Sick leave (uncertified)', '23 Feb 2023', '24 Feb 2023']
  holidays << ['EE1675', 'Unpaid Leave', '24 Feb 2023', '24 Feb 2023']  

  holidays.each do |holiday|
    print "+"
    employee = Employee.find_by(payroll_no: holiday[0])

    if employee.nil?
      puts "Employee not found: #{holiday[0]}"
      next
    end
    duty_type = DutyType.find_by(description: holiday[1])
    if duty_type.nil?
      puts "Duty type not found: #{holiday[1]}"
      next
    end
    start_date = holiday[2].to_date
    end_date = holiday[3].to_date
    PlannedAbsence.find_or_create_by(employee_id: employee.id, start_date: start_date, end_date: end_date, duty_type_id: duty_type.id)
  end
  
end