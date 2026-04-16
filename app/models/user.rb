class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  has_many :jobs, dependent: :destroy
  has_many :job_applications, dependent: :destroy
  validates :role, inclusion: { in: %w[recruiter applier] }
  validate :role_is_immutable, on: :update

  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  def recruiter?
    role == "recruiter"
  end

  def applier?
    role == "applier"
  end

  # Policies may refer to "applicant" — same as applier in this app
  alias_method :applicant?, :applier?

  private

  def role_is_immutable
    return unless will_save_change_to_role?

    errors.add(:role, "cannot be changed once set")
  end
end
