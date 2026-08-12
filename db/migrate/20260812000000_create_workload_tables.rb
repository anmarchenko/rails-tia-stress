# frozen_string_literal: true

class CreateWorkloadTables < ActiveRecord::Migration[8.1]
  def change
    create_table :accounts do |t|
      t.string :name, null: false
      t.timestamps
    end

    create_table :projects do |t|
      t.references :account, null: false, foreign_key: true
      t.string :name, null: false
      t.timestamps
    end

    create_table :synthetic_records do |t|
      t.references :project, null: false, foreign_key: true
      t.string :name, null: false
      t.string :category, null: false
      t.integer :sequence, null: false
      t.json :metadata, null: false, default: {}
      t.timestamps
    end

    add_index :synthetic_records, %i[project_id category]
  end
end
