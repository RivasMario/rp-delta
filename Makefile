KB_BASE := rp_delta
REV     ?= rev_a
KB      := $(KB_BASE)/$(REV)
KM      := default
QMK     ?= $(HOME)/qmk_firmware
KB_DIR  := $(QMK)/keyboards/$(KB_BASE)
SRC     := $(CURDIR)/firmware

.PHONY: help link unlink lint compile flash-left flash-right clean validate doctor

help:
	@echo "Targets (REV=rev_a default; override with REV=rev_b):"
	@echo "  make link       - symlink firmware/ -> $(KB_DIR)"
	@echo "  make unlink     - remove symlink"
	@echo "  make validate   - JSON syntax + dup-coord check on both revs"
	@echo "  make lint       - qmk lint -kb $(KB)"
	@echo "  make compile    - qmk compile -kb $(KB) -km $(KM)"
	@echo "  make flash-left / flash-right - compile + drag-drop UF2 hint"
	@echo "  make doctor     - qmk doctor"
	@echo "  make clean      - qmk clean"
	@echo "  REV=$(REV)  QMK=$(QMK)"

validate:
	@for rev in rev_a rev_b; do \
		f=$(SRC)/$$rev/keyboard.json; \
		command -v jq >/dev/null && jq empty $$f && echo "[ok] $$f valid JSON" || echo "[skip] jq not installed"; \
		python -c "import json; d=json.load(open(r'$(SRC)/'+'$$rev'+'/keyboard.json', encoding='utf-8')); \
			layout=d['layouts']['LAYOUT_split_75']['layout']; \
			seen=set(); dups=[(k['matrix'][0],k['matrix'][1]) for k in layout if tuple(k['matrix']) in seen or seen.add(tuple(k['matrix']))]; \
			assert not dups, f'$$rev duplicate matrix coords: {dups}'; \
			rows=set(k['matrix'][0] for k in layout); cols=set(k['matrix'][1] for k in layout); \
			print(f'[ok] $$rev: {len(layout)} keys, rows={sorted(rows)}, cols={sorted(cols)}')"; \
	done

link:
	@test -d $(QMK) || (echo "QMK not found at $(QMK). Set QMK=/path/to/qmk_firmware"; exit 1)
	@mkdir -p $(QMK)/keyboards
	@test -e $(KB_DIR) && echo "[skip] $(KB_DIR) exists" || ln -s $(SRC) $(KB_DIR)
	@echo "[ok] linked $(SRC) -> $(KB_DIR)"

unlink:
	@test -L $(KB_DIR) && rm $(KB_DIR) && echo "[ok] removed symlink" || echo "[skip] not a symlink"

doctor:
	cd $(QMK) && qmk doctor

lint: link
	cd $(QMK) && qmk lint -kb $(KB)

compile: link validate
	cd $(QMK) && qmk compile -kb $(KB) -km $(KM)
	@echo "UF2 output: $(QMK)/$(KB_BASE)_$(REV)_$(KM).uf2"

flash-left: compile
	@echo "1) Hold BOOTSEL on LEFT half, plug USB"
	@echo "2) Drag $(QMK)/$(KB_BASE)_$(REV)_$(KM).uf2 onto RPI-RP2 drive"

flash-right: compile
	@echo "1) Hold BOOTSEL on RIGHT half, plug USB (disconnect left first)"
	@echo "2) Drag $(QMK)/$(KB_BASE)_$(REV)_$(KM).uf2 onto RPI-RP2 drive"

clean:
	cd $(QMK) && qmk clean
