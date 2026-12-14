class AddDescriptionToProducts < ActiveRecord::Migration[8.0]
  def change
    add_column :products, :descripyion, :text
  end
end
