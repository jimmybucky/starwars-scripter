class CreateInitialDatabase < ActiveRecord::Migration[8.1]
  def change
    create_table :films do |t|
      t.integer :key, null: false, default: 0
      t.string :code, null: :false
      
      t.string :title, null: false
      t.string :full_title, null: false

      t.integer :year, null: false
      t.integer :number, null: false
      t.integer :no_of_pages, null: false

      t.string :draft
      t.date :draft_date
      t.string :written_by, null: false

      t.text :intro_crawl, null: false

      t.timestamps
    end

    create_table :characters do |t|
      t.string :script_name, null: false
      t.string :name, null: false
      t.string :slug
      t.string :image
      t.boolean :active, null: false, default: false

      t.timestamps
    end

    # in a postgresql database this would be far better stored as a json field in the character table
    # IN DEV
    # create_table :aliases do |t|
    #   t.belongs_to :character, foreign_key: true
    #   t.string :name, null: false

    #   t.timestamps
    # end

    # create_table :categories do |t|
    #   t.belongs_to :character, foreign_key: true
    #   t.integer :key, null: false, default: 0

    #   t.timestamps
    # end

    create_table :scenes do |t|
      t.belongs_to :film, foreign_key: true

      t.integer :number, null: false
      t.string :ext
      t.string :title
      t.integer :page_number

      t.timestamps
    end

    create_table :scene_events do |t|
      t.belongs_to :scene, foreign_key: true
      t.belongs_to :character, foreign_key: true
      
      t.integer :scene_event_type, null: false, default: 0
      t.integer :scene_event_index, null: false, default: 0
      t.string :text, null: false
      t.string :emphasis
      t.boolean :voice

      t.timestamps
    end
  end
end
