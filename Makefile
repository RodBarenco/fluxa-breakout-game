# Configurações do Repositório e Arquivos
FLUXA_REPO = https://github.com/RodBarenco/fluxa-lang.git
FLUXA_DIR = fluxa-lang
FLUXA_BIN = $(FLUXA_DIR)/fluxa
GAME_FILE = breakout.flx

.PHONY: all run clean setup-linux

# O comando padrão 'make' irá compilar o runtime (se necessário) e rodar o jogo
all: run

# Clona o repositório do Fluxa se a pasta não existir
$(FLUXA_DIR):
	@echo "=> Baixando o runtime do Fluxa..."
	git clone $(FLUXA_REPO) $(FLUXA_DIR)

# Compila o Fluxa com suporte ao Raylib habilitado
$(FLUXA_BIN): $(FLUXA_DIR)
	@echo "=> Compilando o Fluxa com suporte a gráficos (Raylib)..."
	cd $(FLUXA_DIR) && make FLUXA_GRAPH_RAYLIB=1 build

# Executa o jogo (agora com o comando 'run' correto!)
run: $(FLUXA_BIN)
	@echo "=> Iniciando Fluxa Breakout..."
	./$(FLUXA_BIN) run $(GAME_FILE)

# Limpa os arquivos baixados e o banco de dados local
clean:
	@echo "=> Limpando arquivos..."
	rm -rf $(FLUXA_DIR)
	rm -f scores.db

# Atalho para instalar as dependências no Ubuntu/Debian
setup-linux:
	@echo "=> Instalando dependências (Ubuntu/Debian)..."
	sudo apt update
	sudo apt install -y python3 build-essential git libsqlite3-dev libraylib-dev