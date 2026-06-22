from pathlib import Path

source = Path('lib/main_fixed.dart')
target = Path('lib/main.dart')

target.write_text(source.read_text(), encoding='utf-8')
print(f'Copied {source} -> {target}')
print('Target contains apiBaseUrl:', 'apiBaseUrl' in target.read_text())
print('Target size:', target.stat().st_size)
