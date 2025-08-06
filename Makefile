# ******************************************************************************#
#									PHILOSOPHERS								#
# ******************************************************************************#


# ------------------------------------------------------------------------------#
#	Configuration																#
# ------------------------------------------------------------------------------#

NAME		:= philo
SRC_DIR		:= src
OBJ_DIR		:= obj
INC_DIR		:= include

CC			:= cc
CFLAGS		:= -Wall -Wextra -Werror -I$(INC_DIR) -pthread
RM			:= rm -f
FIND		:= find

SRCS		:= $(shell $(FIND) $(SRC_DIR) -type f -name '*.c')
OBJS		:= $(SRCS:$(SRC_DIR)/%.c=$(OBJ_DIR)/%.o)

# ------------------------------------------------------------------------------#
#	Rules																		#
# ------------------------------------------------------------------------------#

.PHONY: all clean fclean re

all: $(NAME)

$(NAME): $(OBJS)
	$(CC) $(CFLAGS) $(OBJS) -o $@
	@echo "\033[32m[LD]\033[0m   $@"

$(OBJ_DIR)/%.o: $(SRC_DIR)/%.c | $(OBJ_DIR)
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) -c $< -o $@
	@echo "\033[34m[CC]\033[0m   $<"

$(OBJ_DIR):
	@mkdir -p $@

clean:
	$(RM) $(OBJS)
	@rm -rf $(OBJ_DIR)
	@echo "[RM]   object files removed"

fclean: clean
	$(RM) $(NAME)
	@echo "[RM]   $(NAME) removed"

re: fclean all
