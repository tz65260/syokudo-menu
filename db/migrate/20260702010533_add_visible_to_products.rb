class AddVisibleToProducts < ActiveRecord::Migration[8.0]
  def change
    add_column :products, :visible, :boolean, default: true, null: false
  end
end
