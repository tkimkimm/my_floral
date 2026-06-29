class Employee < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  # Virtual attribute for authenticating by username, phone, or email
  attr_accessor :login

  # Overriding Devise's finder method to allow multi-field login
  def self.find_for_database_authentication(warden_conditions)
    conditions = warden_conditions.dup
    if (login = conditions.delete(:login))
      # Look for exact match on email, phone, or combination of first + last name
      where(conditions).where(
        "lower(email) = :value OR ph_no = :value OR (lower(first_name) || ' ' || lower(last_name)) = :value", 
        value: login.strip.downcase
      ).first
    elsif conditions.has_key?(:email)
      where(conditions).where(email: conditions[:email]).first
    end
  end
end
