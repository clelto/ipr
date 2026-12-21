import math

def indices_python(valores, minimo, maximo):
    posicoes = []
    for i, x in enumerate(valores):
        if x is not None and math.isfinite(x) and minimo <= x <= maximo:
            posicoes.append(i)
    return posicoes
