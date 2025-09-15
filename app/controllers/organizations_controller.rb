class OrganizationsController < ApplicationController
  before_action :set_organization, only: [:show, :update, :destroy]

  # GET /organizations
  def index
    render json: current_user.organizations
  end

  # POST /organizations
  def create
    org = current_user.organizations.build(org_params)
    if org.save
      render json: org, status: :created
    else
      render json: { errors: org.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # GET /organizations/:id
  def show
    @organization = Organization.find(params[:id])
    render json: @organization
  end

  # PUT /organizations/:id
  def update
    if @organization.update(org_params)
      render json: @organization
    else
      render json: { errors: @organization.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # DELETE /organizations/:id
  def destroy
    @organization.destroy
    render json: { message: "Organization deleted successfully" }
  end

  private

  def org_params
    params.require(:organization).permit(:name, :description)
  end

  def set_organization
    @organization = current_user.organizations.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Organization not found" }, status: :not_found
  end
end

