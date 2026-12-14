class RenameDescripyionToDescription < ActiveRecord::Migration[8.0]
  def change
    rename_column :products, :descripyion, :description
  end
end
