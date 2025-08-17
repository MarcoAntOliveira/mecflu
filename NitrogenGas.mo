model NitrogenGas
  parameter Real M_molar = 0.0280134; // kg/mol
  parameter Real R_universal = Modelica.Constants.R;
  parameter Real R = R_universal / M_molar;
  parameter Real T = 273.23 + 20;
  parameter Real P = 200 * 101325;
  parameter Real M_gas = 5;

  output Real V; // marcar como output para simulação

equation
  V = (M_gas * R * T) / P;
end NitrogenGas;

