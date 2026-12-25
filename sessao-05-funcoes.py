"""Python aplicado a estoque - Sessao 5: funcoes."""


def valor_risco(qtd, custo):
    return qtd * custo


def alerta(dias):
    if dias <= 7:
        return "vencendo"
    else:
        return "ok"


def total_setores(a, b):
    return a + b


print(valor_risco(20, 3))
print(alerta(5))
print(total_setores(100, 50))
