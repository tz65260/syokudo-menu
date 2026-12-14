class User < ApplicationRecord
  attr_accessor :login

  devise :database_authenticatable,
         :registerable,
         :recoverable,
         :rememberable,
         authentication_keys: [:login]

  validates :name, presence: true
  validates :student_class, presence: true

  def self.find_for_database_authentication(warden_conditions)
    conditions = warden_conditions.dup
    login = conditions.delete(:login)

    if login
      student_class, *name_parts = login.split(" ")
      name = name_parts.join(" ")

      where(
        student_class: student_class,
        name: name
      ).first
    end
  end
end