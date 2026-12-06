# Makefile to build sema
#

.PHONY: all clean

CXX = gcc
LIBS = -lpthread
CPP_FLAGS = -g -Wall -Wextra -pedantic -pthread
EXEC = sema
SRC = sema.c
EXEC_INSTALL_DIR = /usr/bin
DOC_INSTALL_DIR = /usr/share/doc/sema

OBJS = $(SRC:.c=.o)
DOC_OBJS = AUTHORS INSTALL LICENSE README

INSTALLBIN = /usr/bin/install
INSTALL_ARGS = --compare --owner=root --group=root 
BIN_INSTALL_ARGS = --mode=0511 
DOC_INSTALL_ARGS = --mode=0444 
DIR_INSTALL_ARGS = --directory --mode=0555

%.o: %.c
	$(CXX)  $(CPP_FLAGS) -c $< -o $@

all: $(EXEC)

$(EXEC): $(OBJS)
	$(CXX)  -o $(EXEC) $(LIBS) -pthread $(OBJS)

install: all
	$(INSTALLBIN) $(INSTALL_ARGS) $(BIN_INSTALL_ARGS) $(EXEC) $(EXEC_INSTALL_DIR)
	$(INSTALLBIN) $(INSTALL_ARGS) $(DIR_INSTALL_ARGS) $(DOC_INSTALL_DIR)
	for f in $(DOC_OBJS) ; do \
		$(INSTALLBIN) $(INSTALL_ARGS) $(DOC_INSTALL_ARGS) $${f} $(DOC_INSTALL_DIR); \
	done

test: all
	./$(EXEC) -c sema-test;\
	./$(EXEC) -r sema-test;\
	./$(EXEC) -w sema-test;\
	./$(EXEC) -d sema-test;\
	if [ $$? -ne 0 ] ; then \
		echo "Unit test failed"; \
	else \
		echo "All test(s) passed"; \
	fi 	

clean:
	/bin/rm -fv $(OBJS) $(EXEC)

