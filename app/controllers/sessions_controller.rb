class SessionsController < ApplicationController
  def new
  end

  def create
    # Buscar por email o por teléfono
    user = User.find_by(email: params[:email]) || User.find_by(phonenumber: params[:phonenumber])

    if user&.authenticate(params[:password])
      session[:user_id] = user.id

      if user.admin?
        redirect_to admin_users_path
      else
        redirect_to user_path(user)
      end
    else
      flash.now[:alert] = "Credenciales inválidas"
      render :new
    end
  end

  def destroy
    session[:user_id] = nil
    redirect_to root_path, notice: "Sesión cerrada"
  end
end

