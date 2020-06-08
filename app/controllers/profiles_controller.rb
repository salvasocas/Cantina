class ProfilesController < ApplicationController
  before_action :set_profile, only: [:show, :edit, :update, :destroy]

  def show
  end

  def new
    @profile = Profile.new
  end

  def edit
  end

  def create
    @user = User.find(current_user.id)
    @profile = @user.build_profile(profile_params)
    if @profile.save
      redirect_to @profile, notice: 'Perfil creado satisfactoriamente'
    else
      render :new
    end
  end

  def update
    if @profile.update(profile_params)
      redirect_to @profile, notice: 'Perfil actualizado satisfactoriamente'
    else
      render :edit
    end
  end

  def destroy
    @profile.destroy
    redirect_to profiles_url, notice: 'Perfil eliminado satisfactoriamente'
  end

  private
    def set_profile
      @profile = Profile.find(params[:id])
    end

    def profile_params
      params.require(:profile).permit(:first_name, :last_name, :balance, :ci)
    end

end
