Rails.application.routes.draw do
  get "dashboard/index"
  devise_for :employees, controllers: {
    sessions: 'employees/sessions',
    registrations: 'employees/registrations',
    passwords: 'employees/passwords',
    confirmations: 'employees/confirmations',
    unlocks: 'employees/unlocks'
  }
  # 1. If an employee IS logged in, this is their root page
  authenticated :employee do
    root to: "dashboard#index", as: :authenticated_root
  end

  # 2. If an employee IS NOT logged in, the sign-in page is their root page
  unauthenticated do
    devise_scope :employee do
      root to: "employees/sessions#new", as: :unauthenticated_root
    end
  end
end
