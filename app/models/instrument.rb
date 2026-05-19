require "csv"

class Instrument < ApplicationRecord

  has_one_attached :image

  CATEGORY_TYPES = {

    "Cutting & Dissecting Instruments" => [
      "Scalpel Handle",
      "Mayo Scissors",
      "Metzenbaum Scissors",
      "Tenotomy Scissors",
      "Iris Scissors",
      "Osteotome",
      "Rongeur",
      "Curette",
      "Unknown"
    ],

    "Grasping & Holding Instruments" => [
      "Adson Forceps",
      "Debakey Forceps",
      "Allis Clamp",
      "Babcock Clamp",
      "Tissue Forceps",
      "Thumb Forceps",
      "Sponge Forceps",
      "Unknown"
    ],

    "Clamping & Occluding Instruments" => [
      "Kelly Clamp",
      "Crile Clamp",
      "Mosquito Hemostat",
      "Rochester-Pean",
      "Satinsky Clamp",
      "Bulldog Clamp",
      "Unknown"
    ],

    "Retracting & Exposing Instruments" => [
      "Army-Navy Retractor",
      "Richardson Retractor",
      "Weitlaner Retractor",
      "Gelpi Retractor",
      "Bookwalter Retractor",
      "Senn Retractor",
      "Unknown"
    ],

    "Suturing & Stapling Instruments" => [
      "Needle Holder",
      "Mayo-Hegar Needle Holder",
      "Webster Needle Holder",
      "Skin Stapler",
      "Clip Applier",
      "Unknown"
    ],

    "Suctioning & Aspirating Instruments" => [
      "Yankauer Suction",
      "Frazier Suction",
      "Poole Suction",
      "Suction Cannula",
      "Unknown"
    ],

    "Dilating & Probing Instruments" => [
      "Hegar Dilator",
      "Pratt Dilator",
      "Probe",
      "Sound",
      "Unknown"
    ],

    "Endoscopic / Minimally Invasive Instruments" => [
      "Trocar",
      "Laparoscopic Grasper",
      "Maryland Dissector",
      "Endoscopic Scissors",
      "Camera Scope",
      "Cystoscope",
      "Ureteroscope",
      "Unknown"
    ],

    "Orthopedic Instruments" => [
      "Bone Holding Forceps",
      "Mallet",
      "Bone Saw",
      "Reamer",
      "Bone Curette",
      "Reduction Clamp",
      "Unknown"
    ],

    "Microsurgical Instruments" => [
      "Micro Forceps",
      "Micro Scissors",
      "Vessel Dilator",
      "Castroviejo Needle Holder",
      "Unknown"
    ],

    "I AM NOT SURE" => [
      "Unknown"
    ]

  }

  CATEGORIES = CATEGORY_TYPES.keys

  validates :category,
    inclusion: {
      in: CATEGORIES
    },
    allow_blank: true

  def self.to_csv

    attributes = %w[
      name
      description
      instrument_type
      category
      alternative_instruments
      sets_belonging_to
      tips_to_test
      tips_to_clean
      location
      is_running_low
      is_missing
    ]

    CSV.generate(headers: true) do |csv|

      csv << attributes

      all.each do |instrument|

        csv << attributes.map do |attr|
          instrument.send(attr)
        end

      end

    end

  end

  def self.import(file)

    CSV.foreach(file.path, headers: true) do |row|

      instrument = find_or_initialize_by(
        name: row["name"]
      )

      instrument.update(

        description: row["description"],
        instrument_type: row["instrument_type"],
        category: row["category"],
        alternative_instruments: row["alternative_instruments"],
        sets_belonging_to: row["sets_belonging_to"],
        tips_to_test: row["tips_to_test"],
        tips_to_clean: row["tips_to_clean"],
        location: row["location"],
        is_running_low: row["is_running_low"],
        is_missing: row["is_missing"]

      )

    end

  end

end
