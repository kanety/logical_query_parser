require 'spec_helper'
require 'logical_query_parser/db_adapters'

describe LogicalQueryParser::DbAdapters do
  it 'resolves PostgreSQL' do
    connection = double(adapter_name: 'PostgreSQL')
    expect(described_class.resolve(connection)).to eq(LogicalQueryParser::DbAdapters::Pg)
  end

  it 'resolves PostGIS' do
    connection = double(adapter_name: 'PostGIS')
    expect(described_class.resolve(connection)).to eq(LogicalQueryParser::DbAdapters::Pg)
  end

  it 'resolves Mysql2' do
    connection = double(adapter_name: 'Mysql2')
    expect(described_class.resolve(connection)).to eq(LogicalQueryParser::DbAdapters::Mysql)
  end

  it 'resolves Trilogy' do
    connection = double(adapter_name: 'Trilogy')
    expect(described_class.resolve(connection)).to eq(LogicalQueryParser::DbAdapters::Mysql)
  end

  it 'resolves SQLite' do
    connection = double(adapter_name: 'SQLite')
    expect(described_class.resolve(connection)).to eq(LogicalQueryParser::DbAdapters::Sqlite)
  end

  it 'raises an error for an unsupported adapter' do
    connection = double(adapter_name: 'UnsupportedDB')
    expect { described_class.resolve(connection) }.to raise_error(NotImplementedError)
  end
end
