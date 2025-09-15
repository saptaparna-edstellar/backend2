
# db/migrate/20250912123456_create_organizations.rb
class CreateOrganizations < ActiveRecord::Migration[7.1]
  def change
    create_table :organizations do |t|
      t.string :name
      t.text :description
      t.references :user, null: false, foreign_key: true  # <-- here

      t.timestamps
    end
  end
end
