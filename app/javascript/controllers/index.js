import { application } from "./application"

import InstrumentTypesController
  from "./instrument_types_controller"

application.register(
  "instrument-types",
  InstrumentTypesController
)