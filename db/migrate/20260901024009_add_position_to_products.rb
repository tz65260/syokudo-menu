class AddPositionToProducts < ActiveRecord::Migration[8.0]
  def change
    add_column :products, :position, :integer
  end
end
