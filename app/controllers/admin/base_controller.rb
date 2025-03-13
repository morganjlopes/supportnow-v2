class Admin::BaseController < ApplicationController
  before_action :authenticate_user!
  add_breadcrumb "Dashboard", :root_path
  layout 'admin'
end
