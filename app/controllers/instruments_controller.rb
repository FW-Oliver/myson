class InstrumentsController < ApplicationController
  before_action :set_instrument, only: %i[
    show
    edit
    update
    destroy
  ]

  before_action :require_admin,
                only: %i[
                  destroy
                  import
                  export
                ]

  def index
    @instruments = Instrument.all

    if params[:search].present?
      @instruments = @instruments.where(
        "name LIKE :q OR
         category LIKE :q OR
         instrument_type LIKE :q OR
         location LIKE :q",
        q: "%#{params[:search]}%"
      )
    end

    sort_column = %w[
      name
      category
      instrument_type
      location
    ].include?(params[:sort]) ? params[:sort] : "name"

    @instruments = @instruments.order(sort_column)
  end

  def show
  end

  def new
    @instrument = Instrument.new
  end

  def edit
  end

  def create
    @instrument = Instrument.new(instrument_params)

    if @instrument.save
      redirect_to @instrument,
                  notice: "Instrument created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @instrument.update(instrument_params)
      redirect_to @instrument,
                  notice: "Instrument updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @instrument.destroy

    redirect_to instruments_path,
                notice: "Instrument deleted successfully."
  end

def export
  @instruments = Instrument.all

  csv_data = CSV.generate(headers: true) do |csv|
    csv << [
      "name",
      "description",
      "category",
      "type",
      "location",
      "alternative_instruments",
      "sets_belonging_to",
      "tips_to_test",
      "tips_to_clean",
      "is_running_low",
      "is_missing"
    ]

    @instruments.each do |instrument|
      csv << [
        instrument.name,
        instrument.description,
        instrument.category,
        instrument.instrument_type,
        instrument.location,
        instrument.alternative_instruments,
        instrument.sets_belonging_to,
        instrument.tips_to_test,
        instrument.tips_to_clean,
        instrument.is_running_low,
        instrument.is_missing
      ]
    end
  end

  send_data csv_data,
            filename: "instruments-#{Date.today}.csv",
            type: "text/csv"
end

def import
  if params[:file].present?
    Instrument.import(params[:file])

    redirect_to instruments_path,
                notice: "CSV imported successfully."
  else
    redirect_to instruments_path,
                alert: "Please select a CSV file."
  end
end

  private

  def set_instrument
    @instrument = Instrument.find(params[:id])
  end

  def instrument_params
    params.require(:instrument).permit(
      :name,
      :description,
      :image,
      :instrument_type,
      :category,
      :alternative_instruments,
      :sets_belonging_to,
      :tips_to_test,
      :tips_to_clean,
      :location,
      :is_running_low,
      :is_missing
    )
  end
end
