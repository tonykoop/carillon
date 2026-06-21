(* Wolfram Language 14.3 source: parametric, estimate-only carillon model. *)

ClearAll["Global`*"];

carillonMetadata = <|
   "instrument" -> "Carillon",
   "packet" -> "carillon",
   "modelName" -> "Estimate-only symbolic bell and action relationship model",
   "authority" -> "reference_only",
   "measurementStatus" -> "Every physical number is an estimate placeholder pending measurement, not fabrication authority."
   |>;

diameterEstimate = Quantity[1.2, "Meters"]; (* estimate -- pending measurement, not fabrication authority *)
wallThicknessEstimate = Quantity[0.08, "Meters"]; (* estimate -- pending measurement, not fabrication authority *)
densityEstimate = Quantity[8800, "Kilograms"/"Meters"^3]; (* estimate -- pending measurement, not fabrication authority *)
youngModulusEstimate = Quantity[100*^9, "Pascals"]; (* estimate -- pending measurement, not fabrication authority *)
profileModeCoefficientEstimate = 0.56; (* estimate -- pending measurement, not fabrication authority *)
tierceModeCoefficientEstimate = 1.19; (* estimate -- pending measurement, not fabrication authority *)
quintModeCoefficientEstimate = 1.50; (* estimate -- pending measurement, not fabrication authority *)
nominalModeNumberEstimate = 1; (* estimate -- pending measurement, not fabrication authority *)
clapperMassEstimate = Quantity[12, "Kilograms"]; (* estimate -- pending measurement, not fabrication authority *)
clapperVelocityEstimate = Quantity[1.6, "Meters"/"Seconds"]; (* estimate -- pending measurement, not fabrication authority *)
batonTravelEstimate = Quantity[0.06, "Meters"]; (* estimate -- pending measurement, not fabrication authority *)
clapperTravelEstimate = Quantity[0.035, "Meters"]; (* estimate -- pending measurement, not fabrication authority *)
actionEfficiencyEstimate = 0.65; (* estimate -- pending measurement, not fabrication authority *)
lowerFactorEstimate = 0.5; (* estimate -- pending measurement, not fabrication authority *)
upperFactorEstimate = 2.0; (* estimate -- pending measurement, not fabrication authority *)
efficiencyMinimumEstimate = 0.1; (* estimate -- pending measurement, not fabrication authority *)
efficiencyMaximumEstimate = 0.95; (* estimate -- pending measurement, not fabrication authority *)
stepFactorEstimate = 0.01; (* estimate -- pending measurement, not fabrication authority *)

bellRadius[diameter_] := diameter/2;

shellModeFrequency[diameter_, thickness_, youngModulus_, density_, profileCoefficient_, modeNumber_] :=
  UnitConvert[
   profileCoefficient*modeNumber*(thickness/bellRadius[diameter]^2)*Sqrt[youngModulus/density],
   "Hertz"
   ];

partialSet[diameter_, thickness_, youngModulus_, density_] := <|
   "nominalHum" -> shellModeFrequency[diameter, thickness, youngModulus, density,
     profileModeCoefficientEstimate, nominalModeNumberEstimate],
   "tierceRelationship" -> tierceModeCoefficientEstimate*
     shellModeFrequency[diameter, thickness, youngModulus, density,
      profileModeCoefficientEstimate, nominalModeNumberEstimate],
   "quintRelationship" -> quintModeCoefficientEstimate*
     shellModeFrequency[diameter, thickness, youngModulus, density,
      profileModeCoefficientEstimate, nominalModeNumberEstimate]
   |>;

clapperKineticEnergy[mass_, velocity_] := UnitConvert[(1/2)*mass*velocity^2, "Joules"];

actionTravelRatio[batonTravel_, clapperTravel_] := batonTravel/clapperTravel;

deliveredStrikeEnergy[mass_, velocity_, efficiency_] :=
  UnitConvert[efficiency*clapperKineticEnergy[mass, velocity], "Joules"];

estimateInputs = <|
   "diameterEstimate" -> diameterEstimate,
   "wallThicknessEstimate" -> wallThicknessEstimate,
   "densityEstimate" -> densityEstimate,
   "youngModulusEstimate" -> youngModulusEstimate,
   "profileModeCoefficientEstimate" -> profileModeCoefficientEstimate,
   "clapperMassEstimate" -> clapperMassEstimate,
   "clapperVelocityEstimate" -> clapperVelocityEstimate,
   "batonTravelEstimate" -> batonTravelEstimate,
   "clapperTravelEstimate" -> clapperTravelEstimate,
   "actionEfficiencyEstimate" -> actionEfficiencyEstimate
   |>;

carillonSymbolicModel = <|
   "metadata" -> carillonMetadata,
   "inputs" -> estimateInputs,
   "partials" -> partialSet[diameterEstimate, wallThicknessEstimate, youngModulusEstimate, densityEstimate],
   "actionTravelRatio" -> actionTravelRatio[batonTravelEstimate, clapperTravelEstimate],
   "deliveredStrikeEnergy" -> deliveredStrikeEnergy[clapperMassEstimate, clapperVelocityEstimate, actionEfficiencyEstimate]
   |>;

carillonExplorer = Manipulate[
 Column[{
   Style["Carillon estimate-only bell/action relationships", Bold],
   "All controls are placeholders pending measurement, not fabrication authority.",
   Grid[{
     {"nominal shell-mode relationship",
      shellModeFrequency[Quantity[diameter, "Meters"], Quantity[thickness, "Meters"],
       Quantity[youngModulus, "Pascals"], Quantity[density, "Kilograms"/"Meters"^3],
       profileCoefficient, modeNumber]},
     {"tierce relationship",
      tierceModeCoefficientEstimate*
       shellModeFrequency[Quantity[diameter, "Meters"], Quantity[thickness, "Meters"],
        Quantity[youngModulus, "Pascals"], Quantity[density, "Kilograms"/"Meters"^3],
        profileCoefficient, modeNumber]},
     {"quint relationship",
      quintModeCoefficientEstimate*
       shellModeFrequency[Quantity[diameter, "Meters"], Quantity[thickness, "Meters"],
        Quantity[youngModulus, "Pascals"], Quantity[density, "Kilograms"/"Meters"^3],
        profileCoefficient, modeNumber]},
     {"action travel ratio",
      actionTravelRatio[Quantity[batonTravel, "Meters"], Quantity[clapperTravel, "Meters"]]},
     {"delivered strike energy",
      deliveredStrikeEnergy[Quantity[clapperMass, "Kilograms"],
       Quantity[clapperVelocity, "Meters"/"Seconds"], actionEfficiency]}
     }, Alignment -> Left]
   }],
 {{diameter, QuantityMagnitude[diameterEstimate], "bell diameter estimate (m)"},
  QuantityMagnitude[lowerFactorEstimate*diameterEstimate],
  QuantityMagnitude[upperFactorEstimate*diameterEstimate]},
 {{thickness, QuantityMagnitude[wallThicknessEstimate], "wall thickness estimate (m)"},
  QuantityMagnitude[lowerFactorEstimate*wallThicknessEstimate],
  QuantityMagnitude[upperFactorEstimate*wallThicknessEstimate]},
 {{youngModulus, QuantityMagnitude[youngModulusEstimate], "Young's modulus estimate (Pa)"},
  QuantityMagnitude[lowerFactorEstimate*youngModulusEstimate],
  QuantityMagnitude[upperFactorEstimate*youngModulusEstimate]},
 {{density, QuantityMagnitude[densityEstimate], "density estimate (kg/m^3)"},
  QuantityMagnitude[lowerFactorEstimate*densityEstimate],
  QuantityMagnitude[upperFactorEstimate*densityEstimate]},
 {{profileCoefficient, profileModeCoefficientEstimate, "profile coefficient estimate"},
  lowerFactorEstimate*profileModeCoefficientEstimate,
  upperFactorEstimate*profileModeCoefficientEstimate},
 {{modeNumber, nominalModeNumberEstimate, "mode number estimate"},
  nominalModeNumberEstimate, upperFactorEstimate*nominalModeNumberEstimate, nominalModeNumberEstimate},
 {{batonTravel, QuantityMagnitude[batonTravelEstimate], "baton travel estimate (m)"},
  QuantityMagnitude[lowerFactorEstimate*batonTravelEstimate],
  QuantityMagnitude[upperFactorEstimate*batonTravelEstimate]},
 {{clapperTravel, QuantityMagnitude[clapperTravelEstimate], "clapper travel estimate (m)"},
  QuantityMagnitude[lowerFactorEstimate*clapperTravelEstimate],
  QuantityMagnitude[upperFactorEstimate*clapperTravelEstimate]},
 {{clapperMass, QuantityMagnitude[clapperMassEstimate], "clapper mass estimate (kg)"},
  QuantityMagnitude[lowerFactorEstimate*clapperMassEstimate],
  QuantityMagnitude[upperFactorEstimate*clapperMassEstimate]},
 {{clapperVelocity, QuantityMagnitude[clapperVelocityEstimate], "clapper velocity estimate (m/s)"},
  QuantityMagnitude[lowerFactorEstimate*clapperVelocityEstimate],
  QuantityMagnitude[upperFactorEstimate*clapperVelocityEstimate]},
 {{actionEfficiency, actionEfficiencyEstimate, "action efficiency estimate"},
  efficiencyMinimumEstimate, efficiencyMaximumEstimate, stepFactorEstimate}
 ]
