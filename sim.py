import DyMat
import matplotlib.pyplot as plt

d = DyMat.DyMatFile("/home/marco/projects/9semestre/mecflu/sim/Tank_res.mat")

t = d.abscissa('h')[0]
h = d.data('h')

plt.plot(t, h)
plt.xlabel("Tempo [s]")
plt.ylabel("Nível h [m]")
plt.title("Simulação do Tanque")
plt.show()
