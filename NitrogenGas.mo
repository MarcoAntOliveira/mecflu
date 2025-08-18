model NitrogenGas
  type Temperature = Real(unit="K");
  type Pressure = Real(unit="Pa");
  type Mass_gas = Real(unit="kg");
  type Volume = Real(unit="m3");

  parameter Real M_molar = 0.0280134 "kg/mol";
  parameter Real R_universal = Modelica.Constants.R;
  parameter Real R = R_universal / M_molar;
  parameter Temperature T = 273.23 + 20;
  parameter Pressure P = 200 * 101325;
  parameter Mass_gas M_gas = 5;

  output Volume V; // volume como saída
equation
  V = (M_gas * R * T) / P;
end NitrogenGas;
