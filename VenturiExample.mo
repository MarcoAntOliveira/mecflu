model VenturiExample
  import Modelica.SIunits;
  import Modelica.Fluid.Pipes.StaticPipe;
  import Modelica.Fluid.Sources;
  import Modelica.Fluid.Sensors;

parameter Real D1(min=0.05) = 0.05 "Diâmetro entrada [m]";
parameter Real D2(min=0.03) = 0.03 "Diâmetro saída [m]";
parameter Real V1 = 2.5 "Velocidade na entrada [m/s]";
parameter Real rho = 1000 "Densidade do fluido [kg/m3]";
parameter Real A1 = Modelica.Constants.pi * D1^2 / 4 "Área entrada [m2]";
parameter Real A2 = Modelica.Constants.pi * D2^2 / 4 "Área saída [m2]";
parameter Real V2 = V1 * A1 / A2 "Velocidade saída [m/s]";



/*
  parameter Area A1 = Modelica.Constants.pi * D1^2 / 4;
  parameter Area A2 = Modelica.Constants.pi * D2^2 / 4; */

  // Velocidade calculada na saída
/*   parameter Velocity V2 = V1 * A1 / A2; */

Sources.MassFlowSource_T inlet(
    T = 293.15,
    m_flow = rho * V1 * A1,
    redeclare package Medium = Modelica.Media.Water.StandardWater
);


  StaticPipe pipe1(
    redeclare package Medium = Modelica.Media.Water.StandardWater,
    length = 0.1,
    diameter = D1
  );

  StaticPipe pipe2(
    redeclare package Medium = Modelica.Media.Water.StandardWater,
    length = 0.1,
    diameter = D2
  );

  Modelica.Fluid.Sources.FixedBoundary outlet(
      redeclare package Medium = Modelica.Media.Water.StandardWater,
      nPorts=1,
      p = 101325
  );

Modelica.Fluid.System system(
    p_start=101325,   // pressão de referência inicial
    T_start=293.15,   // temperatura inicial
    nPorts=1          // número de portas, geralmente 1
);

  Sensors.MassFlowRate mFlowSensor(redeclare package Medium = Modelica.Media.Water.StandardWater);
  Sensors.VolumeFlowRate VFlowSensor(redeclare package Medium = Modelica.Media.Water.StandardWater);

equation
/*   connect(inlet.port, pipe1.port_a);
  connect(pipe1.port_b, mFlowSensor.port_a);
  connect(mFlowSensor.port_b, VFlowSensor.port_a);
  connect(VFlowSensor.port_b, pipe2.port_a);
  connect(pipe2.port_b, outlet.port); */
  connect(inlet.ports[1], pipe1.port_a);
  connect(pipe1.port_b, mFlowSensor.port_a);
  connect(mFlowSensor.port_b, VFlowSensor.port_a);
  connect(VFlowSensor.port_b, pipe2.port_a);
  connect(pipe2.port_b, outlet.port);
end VenturiExample;
