class CreateCommunications < ActiveRecord::Migration[7.2]
  def change
    create_table :communications do |t|
      t.references :client, null: false, foreign_key: true
      t.integer :communication_type
      t.integer :status
      t.text :content

      t.timestamps
    end
  end
end
