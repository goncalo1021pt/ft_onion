name= ft_onion

GREEN= \033[0;32m
RED= \033[0;31m
YELLOW= \033[0;33m
blue= \033[0;34m
reset= \033[0m

all: build up

build:
	@echo "$(BLUE)Building Docker images...$(RESET)"
	@docker compose build
	@echo "$(GREEN)✓ Build complete!$(RESET)"

up:
	@echo "$(BLUE)Starting containers...$(RESET)"
	@docker compose up --detach
	@echo "$(GREEN)✓ Containers are running!$(RESET)"
	@echo "$(YELLOW)Getting your .onion address...$(RESET)"
	@sleep 3
	@docker compose exec -T tor cat /var/lib/tor/hidden_service/hostname 2>/dev/null || echo "$(RED)Tor is still starting up... try 'make address' in a few seconds$(RESET)"

down:
	@echo "$(YELLOW)Stopping containers...$(RESET)"
	@docker compose down
	@echo "$(GREEN)✓ Containers stopped!$(RESET)"

clean:
	@echo "$(RED)Cleaning up containers and volumes...$(RESET)"
	@docker compose down -v
	@echo "$(GREEN)✓ Cleanup complete!$(RESET)"

fclean: clean
	@echo "$(RED)Removing all Docker images...$(RESET)"
	@docker compose down -v --rmi all
	@docker system prune -a --volumes -f
	@echo "$(GREEN)✓ Full cleanup complete!$(RESET)"

re: fclean all

logs:
	@docker compose logs -f

logs-nginx:
	@docker compose logs -f nginx

logs-tor:
	@docker compose logs -f tor

logs-ssh:
	@docker compose logs -f ssh

address:
	@echo "$(BLUE)Your .onion address:$(RESET)"
	@docker compose exec -T tor cat /var/lib/tor/hidden_service/hostname || echo "$(RED)Error: Tor container not running$(RESET)"

status:
	@docker compose ps

restart: down up

shell-nginx:
	@docker compose exec nginx sh

shell-tor:
	@docker compose exec tor sh

shell-ssh:
	@docker compose exec ssh sh

help:
	@echo "$(BLUE)ft_onion - Tor Hidden Service Project$(RESET)"
	@echo ""
	@echo "$(GREEN)Available targets:$(RESET)"
	@echo "  $(YELLOW)make$(RESET)              - Build and start all containers"
	@echo "  $(YELLOW)make build$(RESET)        - Build Docker images"
	@echo "  $(YELLOW)make up$(RESET)           - Start containers"
	@echo "  $(YELLOW)make down$(RESET)         - Stop containers"
	@echo "  $(YELLOW)make restart$(RESET)      - Restart all containers"
	@echo "  $(YELLOW)make clean$(RESET)        - Stop and remove containers + volumes"
	@echo "  $(YELLOW)make fclean$(RESET)       - Full cleanup (images + volumes)"
	@echo "  $(YELLOW)make re$(RESET)           - Rebuild everything from scratch"
	@echo ""
	@echo "$(GREEN)Monitoring:$(RESET)"
	@echo "  $(YELLOW)make logs$(RESET)         - Show all logs (live)"
	@echo "  $(YELLOW)make logs-nginx$(RESET)   - Show nginx logs"
	@echo "  $(YELLOW)make logs-tor$(RESET)     - Show tor logs"
	@echo "  $(YELLOW)make logs-ssh$(RESET)     - Show ssh logs"
	@echo "  $(YELLOW)make status$(RESET)       - Show container status"
	@echo "  $(YELLOW)make address$(RESET)      - Show your .onion address"
	@echo ""
	@echo "$(GREEN)Access:$(RESET)"
	@echo "  $(YELLOW)make shell-nginx$(RESET)  - Open shell in nginx container"
	@echo "  $(YELLOW)make shell-tor$(RESET)    - Open shell in tor container"
	@echo "  $(YELLOW)make shell-ssh$(RESET)    - Open shell in ssh container"

.PHONY: all build up down clean fclean re logs logs-nginx logs-tor logs-ssh \
		address status restart shell-nginx shell-tor shell-ssh help
