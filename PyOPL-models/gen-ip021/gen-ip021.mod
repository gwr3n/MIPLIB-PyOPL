/* Integer material-layer procurement for radiation attenuation. */
int nMaterials = ...;
int nRadiations = ...;
range Materials = 0..nMaterials-1;
range Radiations = 0..nRadiations-1;
float unitCost[Materials] = ...;
float attenuation[Materials][Radiations] = ...;
float requiredAttenuation[Radiations] = ...;

dvar int+ layers[Materials];

minimize TotalAcquisitionCost:
  sum(m in Materials) unitCost[m] * layers[m];

subject to {
  // Meet every minimum radiation-attenuation target.
  forall(r in Radiations)
    MeetAttenuationTarget:
      sum(m in Materials) attenuation[m][r] * layers[m] >= requiredAttenuation[r];
}
