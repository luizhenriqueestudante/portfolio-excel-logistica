produtos = ["arroz", "feijão", "leite"]
print(produtos[2])

produtos.append("café")
produtos.append("açúcar")
print(len(produtos))

for produto in produtos:
    print(produto)

quantidades = [10, 0, 5, 0, 8]
print(sum(quantidades))
print(quantidades.count(0))
