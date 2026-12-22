# Makefile de conveniência para i3 + picom + terminator
#
# Uso:
#   make            -> recarrega o i3 E reinicia o picom
#   make reload     -> idem
#   make picom      -> apenas reinicia o picom
#   make term       -> fecha e reabre o Terminator
#   make check      -> valida a sintaxe do config do i3
#   make restart    -> reinicia o i3 preservando a sessão

PICOM_CONF := $(HOME)/.config/picom/picom.conf
I3_CONFIG  := $(HOME)/.config/i3/config

.PHONY: all reload picom term check restart

all: reload

# Recarrega o i3 e reinicia o picom com o config
reload:
	@i3-msg reload >/dev/null 2>&1 || true
	@$(MAKE) --no-print-directory picom
	@echo ">> i3 recarregado e picom reiniciado."

# (Re)inicia o picom em background
picom:
	@-pkill -x picom 2>/dev/null; sleep 0.3
	@setsid picom --config $(PICOM_CONF) -b 2>/dev/null
	@echo ">> picom reiniciado."

# Fecha e reabre o Terminator (para aplicar o config novo)
term:
	@-pkill -x terminator 2>/dev/null
	@sleep 0.5
	@setsid terminator >/dev/null 2>&1 &
	@echo ">> Terminator reiniciado."

# Valida a sintaxe do config do i3
check:
	@i3 -C -c $(I3_CONFIG) && echo ">> i3 config OK"

# Reinicia o i3 preservando a sessão (lê o config do zero)
restart:
	@i3-msg restart >/dev/null 2>&1 || true
	@echo ">> i3 reiniciado."
