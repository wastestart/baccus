class Reports::AbsenceVsAdjustment < Reports::Base
  include ActiveModel::Model
  attr_accessor :absence_date, :name, :payroll_no, :location, :duty_type, :notes, :adjustment_reason, :details, :spoke_to, :amount

  def self.run(params)
    param_location = self.param_location(params)
    month_start_date = self.month_start_date(params)
    month_end_date = self.month_end_date(params)
    query = AbsenceAdjustment.where("absence_date <= ? AND absence_date >= ?", month_end_date, month_start_date)
    query = query.where(location_id: param_location.id) if param_location.present?
    query = query.where(adjustment_id: nil) unless self.param_all(params)

    rows = []
    query.order(:absence_date).each do |absence|
      rows << Reports::AbsenceVsAdjustment.new(absence_date: absence.absence_date.strftime("%d/%m/%Y"), 
                                               name: absence.name,
                                               payroll_no: absence.payroll_no,
                                               location: absence.location,
                                               duty_type: absence.duty_type,
                                               notes: absence.notes,
                                               adjustment_reason: absence.adjustment_reason,
                                               details: absence.details,
                                               spoke_to: absence.spoke_to,
                                               amount: absence.amount)
    end
    rows
  end  
end