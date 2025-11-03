# Makefile com dependências entre alvos

# Alvo principal
all: programa

# O programa depende dos arquivos objeto
programa: main.o utils.o
	gcc -o programa main.o utils.o

# Arquivos objeto dependem dos arquivos-fonte
main.o: main.c
	gcc -c main.c

utils.o: utils.c
	gcc -c utils.c

# Alvo para limpar arquivos temporários
clean:
	rm -f *.o programa

# Alvo para reconstruir tudo
rebuild: clean all