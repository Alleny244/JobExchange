class CreateJobs < ActiveRecord::Migration[8.1]
  def change
    create_table :jobs do |t|
      t.string :link
      t.string :company_name
      t.string :job_id
      t.string :job_title
      t.string :yoe

      t.timestamps
    end
  end
end
