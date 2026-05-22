class InstrumentsController < ApplicationController

  before_action :authenticate_user!

  before_action :set_instrument,
                only: [
                  :show,
                  :edit,
                  :update,
                  :destroy
                ]

  def index

    @instruments = Instrument.all

    if params[:search].present?

      search = "%#{params[:search]}%"

      @instruments =
        @instruments.where(
          "name LIKE ? OR
           manufacturer LIKE ? OR
           product_number LIKE ? OR
           category LIKE ? OR
           instrument_type LIKE ? OR
           location LIKE ?",
          search,
          search,
          search,
          search,
          search,
          search
        )
    end

    @instruments =
      @instruments
        .order(:name)
        .page(params[:page])
        .per(50)
  end

  def show
  end

  def new
    @instrument = Instrument.new
  end

  def edit
  end

  def create

    @instrument =
      Instrument.new(instrument_params)

    if @instrument.save

      redirect_to @instrument,
                  notice: "Instrument created successfully."

    else

      render :new,
             status: :unprocessable_entity

    end
  end

  def update

    if @instrument.update(instrument_params)

      redirect_to @instrument,
                  notice: "Instrument updated successfully."

    else

      render :edit,
             status: :unprocessable_entity

    end
  end

  def destroy

    unless current_user.admin?

      redirect_to instruments_path,
                  alert: "Not authorized."

      return
    end

    @instrument.destroy

    redirect_to instruments_path,
                notice: "Instrument deleted successfully."
  end

  def import

    unless current_user.admin?

      redirect_to instruments_path,
                  alert: "Not authorized."

      return
    end

    if params[:file].present?

      Instrument.import(params[:file])

      redirect_to instruments_path,
                  notice: "CSV imported successfully."

    else

      redirect_to instruments_path,
                  alert: "Please select a CSV file."

    end
  end

  def export

    unless current_user.admin?

      redirect_to instruments_path,
                  alert: "Not authorized."

      return
    end

    @instruments = Instrument.all

    csv_data =
      CSV.generate(headers: true) do |csv|

        csv << [
          "name",
          "description",
          "manufacturer",
          "product_number",
          "category",
          "instrument_type",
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
            instrument.manufacturer,
            instrument.product_number,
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
              filename:
                "instruments-#{Date.today}.csv",
              type: "text/csv"
  end

  private

  def set_instrument

    @instrument =
      Instrument.find(params[:id])
  end

  def instrument_params

    params.require(:instrument).permit(
      :name,
      :description,
      :manufacturer,
      :product_number,
      :category,
      :instrument_type,
      :location,
      :alternative_instruments,
      :sets_belonging_to,
      :tips_to_test,
      :tips_to_clean,
      :is_running_low,
      :is_missing,
      :image
    )
  end
end
