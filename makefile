# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: eburnet <eburnet@student.42.fr>            +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2026/05/14 11:43:58 by eburnet           #+#    #+#              #
#    Updated: 2026/05/14 11:58:14 by eburnet          ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

NAME = ft_ping
CC = cc
CFLAGS = -Wall -Wextra -Werror -g3
SRCS = main.c
OBJS = $(SRCS:.c=.o)
HEADERS = ft_ping.h

all: $(NAME)

$(NAME): $(OBJS) 
	$(CC) $(CFLAGS) $(OBJS) -o $(NAME)

%.o: %.c $(HEADERS)
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm *.o

fclean: clean
	rm -f $(NAME)

re: fclean all

.PHONY : all clean fclean re