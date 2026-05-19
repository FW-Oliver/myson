json.extract! instrument, :id, :name, :description, :alternative_instruments, :sets_belonging_to, :tips_to_test, :tips_to_clean, :location, :created_at, :updated_at
json.url instrument_url(instrument, format: :json)
