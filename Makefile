NAME = inception
USER = amoiseik
DATA_PATH = /home/$(USER)/data
DOCKER_COMPOSE = docker-compose -f ./srcs/docker-compose.yml

# Colors
GREEN = \033[0;32m
RED = \033[0;31m
RESET = \033[0m

all: prepare build up

prepare:
	@echo "$(GREEN)Preparing storage folders in $(DATA_PATH)...$(RESET)"
	@sudo mkdir -p $(DATA_PATH)/mariadb
	@sudo mkdir -p $(DATA_PATH)/wordpress
	@sudo chmod 777 $(DATA_PATH)/mariadb
	@sudo chmod 777 $(DATA_PATH)/wordpress
	@if ! grep -q "$(USER).42.fr" /etc/hosts; then \
		echo "$(GREEN)Adding $(USER).42.fr to /etc/hosts...$(RESET)"; \
		echo "127.0.0.1 $(USER).42.fr" | sudo tee -a /etc/hosts; \
	fi

build:
	@echo "$(GREEN)Building Docker images...$(RESET)"
	@$(DOCKER_COMPOSE) build

up:
	@echo "$(GREEN)Starting Inception containers...$(RESET)"
	@$(DOCKER_COMPOSE) up -d

down:
	@echo "$(RED)Stopping containers...$(RESET)"
	@$(DOCKER_COMPOSE) down

# Containers and network
clean:
	@echo "$(RED)Stopping and removing containers...$(RESET)"
	@$(DOCKER_COMPOSE) down --rmi all

# Containers, network, images and data
fclean: clean
	@echo "$(RED)Removing data folders and volumes...$(RESET)"
	@$(DOCKER_COMPOSE) down -v
	@sudo rm -rf $(DATA_PATH)
	@echo "$(RED)Docker system prune...$(RESET)"
	@docker system prune -af

re: fclean all

.PHONY: all prepare build up down clean fclean re