Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      resources :patients do
        resources :bmr_calculations, only: [:index, :create]
        resources :patient_doctors, only: [:index, :create, :destroy]
        post :bmi_calculation, to: 'bmi_calculations#create'
      end
      resources :doctors
        resources :patient_doctors, only: [:index, :create, :destroy]
    end
  end

  mount Rswag::Ui::Engine => '/api-docs'
  mount Rswag::Api::Engine => '/api-docs'
end