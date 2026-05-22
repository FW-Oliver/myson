require "csv"

class Instrument < ApplicationRecord

  has_one_attached :image

  validates :name,
            presence: true

  validates :category,
            presence: true

  validates :instrument_type,
            presence: true

  CATEGORIES = [

    "Cutting & Dissecting Instruments",

    "Grasping & Holding Instruments",

    "Clamping & Occluding Instruments",

    "Retracting & Exposing Instruments",

    "Suturing & Stapling Instruments",

    "Suctioning & Aspirating Instruments",

    "Dilating & Probing Instruments",

    "Endoscopic / Minimally Invasive Instruments",

    "Orthopedic Instruments",

    "Microsurgical Instruments",

    "I AM NOT SURE"
  ]

  TYPES = [

    "Scalpel Handle",
    "Mayo Scissors",
    "Metzenbaum Scissors",
    "Tenotomy Scissors",
    "Iris Scissors",
    "Osteotome",
    "Rongeur",
    "Curette",

    "Adson Forceps",
    "Debakey Forceps",
    "Allis Clamp",
    "Babcock Clamp",
    "Tissue Forceps",
    "Thumb Forceps",
    "Sponge Forceps",

    "Kelly Clamp",
    "Crile Clamp",
    "Mosquito Hemostat",
    "Rochester-Pean",
    "Satinsky Clamp",
    "Bulldog Clamp",

    "Army-Navy Retractor",
    "Richardson Retractor",
    "Weitlaner Retractor",
    "Gelpi Retractor",
    "Bookwalter Retractor",
    "Senn Retractor",

    "Needle Holder",
    "Mayo-Hegar Needle Holder",
    "Webster Needle Holder",
    "Skin Stapler",
    "Clip Applier",

    "Yankauer Suction",
    "Frazier Suction",
    "Poole Suction",
    "Suction Cannula",

    "Hegar Dilator",
    "Pratt Dilator",
    "Probe",
    "Sound",

    "Trocar",
    "Laparoscopic Grasper",
    "Maryland Dissector",
    "Endoscopic Scissors",
    "Camera Scope",
    "Cystoscope",
    "Ureteroscope",

    "Bone Holding Forceps",
    "Mallet",
    "Bone Saw",
    "Reamer",
    "Bone Curette",
    "Reduction Clamp",

    "Micro Forceps",
    "Micro Scissors",
    "Vessel Dilator",
    "Castroviejo Needle Holder",

    "Unknown"
  ]

  def self.import(file)

    CSV.foreach(
      file.path,
      headers: true
    ) do |row|

      instrument =
        Instrument.find_or_initialize_by(
          name: row["name"]
        )

instrument.assign_attributes(row.to_hash)

instrument.manufacturer ||= "Unknown"
instrument.product_number ||= "Unknown"
instrument.category ||= "Unknown"
instrument.instrument_type ||= "Unknown"

instrument.save!
    end
  end

end
