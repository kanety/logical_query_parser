require 'active_record'

case ENV.fetch('DATABASE', 'sqlite')
when 'mysql'
  ActiveRecord::Base.establish_connection(
    adapter: 'mysql2',
    database: 'lqp_test',
    host: ENV.fetch('MYSQL_HOST', '127.0.0.1'),
    username: ENV.fetch('MYSQL_USERNAME', 'mysql'),
    password: ENV.fetch('MYSQL_PASSWORD', 'mysql')
  )
when 'postgresql'
  ActiveRecord::Base.establish_connection(
    adapter: 'postgresql',
    database: 'lqp_test',
    host: ENV.fetch('PG_HOST', '127.0.0.1'),
    username: ENV.fetch('PG_USERNAME', 'postgres'),
    password: ENV.fetch('PG_PASSWORD', 'postgres')
  )
when 'sqlite'
  ActiveRecord::Base.establish_connection(
    adapter: 'sqlite3',
    database: ':memory:'
  )
else
  raise ArgumentError.new("Unknown database: #{ENV.fetch('DATABASE')}")
end

def json_column_type
  case ActiveRecord::Base.connection.adapter_name
  when 'PostgreSQL', 'PostGIS' then :jsonb
  when 'Mysql2', 'Trilogy' then :json
  else :text
  end
end

def create_test_tables
  connection = ActiveRecord::Base.connection

  connection.create_table :docs do |t|
    t.string :title
    t.string :body
    t.integer :rank
    t.column :data, json_column_type
    t.timestamps null: false
  end

  connection.create_table :tags do |t|
    t.references :doc
    t.string :name
    t.column :data, json_column_type
  end

  connection.create_table :flags do |t|
    t.references :doc
    t.string :name
  end

  connection.create_table :users do |t|
    t.references :tag
    t.string :name
  end

  connection.create_table :notes do |t|
    t.references :notable, polymorphic: true
    t.string :body
  end
end

def drop_test_tables
  connection = ActiveRecord::Base.connection
  %i[docs tags flags users notes].reverse.each do |table|
    connection.drop_table(table, if_exists: true)
  end
end

class Doc < ActiveRecord::Base
  has_many :tags
  has_many :flags
  has_many :notes, as: :notable
end

class Tag < ActiveRecord::Base
  has_many :users
  belongs_to :doc
end

class Flag < ActiveRecord::Base
  has_many :tags
  belongs_to :doc
end

class User < ActiveRecord::Base
end

class Note < ActiveRecord::Base
  belongs_to :notable, polymorphic: true
end

if defined?(RSpec)
  RSpec.configure do |config|
    config.before(:suite) do
      create_test_tables
    end

    config.after(:suite) do
      drop_test_tables
    end
  end
else
  create_test_tables
  at_exit { drop_test_tables }
end

def debug(str)
  puts str if ENV['DEBUG'] == '1'
end

def sequence(strs)
  strs.map! do |s|
    Regexp.escape(s)
  end
  Regexp.new(strs.join('[^()]*'))
end
