json.extract! job, :id, :link, :company_name, :job_id, :job_title, :yoe, :created_at, :updated_at
json.url job_url(job, format: :json)
