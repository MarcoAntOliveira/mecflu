model Tank
  parameter Real A = 1 "Área da seção [m2]";
  parameter Real q_in = 1 "Vazão de entrada [m3/s]";
  parameter Real R = 0.5 "Resistência hidráulica [s/m2]";

  Real h(start=0) "nível do líquido [m]";
equation
  A*der(h) = q_in - h/R;
end Tank;
