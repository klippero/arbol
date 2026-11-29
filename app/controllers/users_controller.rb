class UsersController < ApplicationController
  before_action :authenticate_user!
  skip_before_action :require_person!, only: [:complete_profile, :update_profile]
  before_action :require_admin!, only: [:index, :edit, :update, :destroy]
  before_action :set_user, only: [:edit, :update, :destroy]

  # listado de usuarios registrados, solo visible para el administrador (de depuración)
  def index
    @users = User.includes(:person).order(:email)
  end

  def edit
  end

  def update
    if @user.update(admin_user_params)
      redirect_to users_path, notice: "Usuario actualizado."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @user == current_user
      redirect_to users_path, alert: "No puedes eliminar tu propia cuenta."
      return
    end
    @user.destroy
    redirect_to users_path, notice: "Usuario eliminado."
  end

  def complete_profile
    redirect_to tree_fechas_path if current_user.person_id.present?
  end

  def update_profile
    if person_params[:person_id].present? && current_user.update(person_params)
      redirect_to tree_fechas_path, notice: "¡Gracias! Ya puedes usar la aplicación."
    else
      @error = "Tienes que indicar quién eres para continuar."
      render :complete_profile, status: :unprocessable_entity
    end
  end

  private

  def person_params
    params.require(:user).permit(:person_id)
  end

  def admin_user_params
    params.require(:user).permit(:email, :person_id)
  end

  def set_user
    @user = User.find(params[:id])
  end

  def require_admin!
    redirect_to tree_fechas_path unless puede_suplantar?
  end
end
