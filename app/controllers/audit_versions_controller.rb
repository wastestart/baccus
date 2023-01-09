class AuditVersionsController < ApplicationController
  before_action :authenticate_user!
  before_action :authenticate_admin!
  
  def index
    @query, page = ransack_query(AuditVersion, "created_at desc")

    @pagy, @audit_versions = pagy(@query.result, page: page)

    @item_types_for_select = AuditVersion.all.select(:item_type).distinct.order(:item_type).map{|av| [av.item_type, av.item_type]}
    @users_for_select = User.all.order(:last_name).map{|u| [u.name, u.id]}
  end

  def show
  end
end
