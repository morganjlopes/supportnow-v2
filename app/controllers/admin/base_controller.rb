class Admin::BaseController < ApplicationController
  # before_action :authenticate_user!
  layout 'admin'
  add_breadcrumb "Dashboard", :root_path
end
