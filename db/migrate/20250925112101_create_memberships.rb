class CreateMemberships < ActiveRecord::Migration[8.0]
  def change
    create_table :memberships do |t|
      t.string :name
      t.integer :duration_days
      t.json :permissions

      t.timestamps
    end
  end
end
