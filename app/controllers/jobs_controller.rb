class JobsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_job, only: %i[ show edit update destroy apply ]

  after_action :verify_authorized

  # GET /jobs or /jobs.json
  def index
    authorize Job
    @jobs = policy_scope(Job)
  end

  # GET /jobs/1 or /jobs/1.json
  def show
    authorize @job
  end

  # GET /jobs/new
  def new
    @job = current_user.jobs.new
    authorize @job
  end

  # GET /jobs/1/edit
  def edit
    authorize @job
  end

  # POST /jobs or /jobs.json
  def create
    @job = current_user.jobs.new(job_params)
    authorize @job

    respond_to do |format|
      if @job.save
        format.html { redirect_to @job, notice: "Job was successfully created." }
        format.json { render :show, status: :created, location: @job }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @job.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /jobs/1 or /jobs/1.json
  def update
    authorize @job

    respond_to do |format|
      if @job.update(job_params)
        format.html { redirect_to @job, notice: "Job was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @job }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @job.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /jobs/1 or /jobs/1.json
  def destroy
    authorize @job
    @job.destroy!

    respond_to do |format|
      format.html { redirect_to jobs_path, notice: "Job was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  # POST /jobs/1/apply
  def apply
    if current_user.applier? && @job.job_applications.exists?(user: current_user)
      skip_authorization
      redirect_to @job, notice: "You have already applied to this job."
      return
    end

    authorize @job, :apply?
    @job.job_applications.create!(user: current_user)
    redirect_to @job, notice: "Application submitted. The employer may follow up using the job contact details."
  rescue ActiveRecord::RecordInvalid, ActiveRecord::RecordNotUnique
    skip_authorization
    redirect_to @job, notice: "You have already applied to this job."
  end

  private

  def set_job
    @job = policy_scope(Job).find(params.expect(:id))
  end

  def job_params
    params.expect(job: [ :link, :company_name, :job_id, :job_title, :yoe ])
  end
end
