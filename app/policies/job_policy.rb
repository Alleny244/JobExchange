class JobPolicy < ApplicationPolicy
  def index?
    user.recruiter? || user.applier?
  end

  def show?
    user.recruiter? || user.applier?
  end

  def create?
    user.recruiter?
  end

  def new?
    create?
  end

  def update?
    user.recruiter? && record.user == user
  end

  def edit?
    update?
  end

  def destroy?
    update?
  end

  def apply?
    user.applier? && !record.job_applications.exists?(user_id: user.id)
  end

  def applied?
    user.applier? && record.job_applications.exists?(user_id: user.id)
  end

  class Scope < ApplicationPolicy::Scope
    def resolve
      if user.recruiter?
        scope.where(user: user)
      elsif user.applier?
        scope.all
      else
        scope.none
      end
    end
  end
end
