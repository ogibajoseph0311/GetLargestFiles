'''
    This is a very simple python script that reads a
    given directory and returns the 10 largest files ordered by MB
'''

from pathlib import Path

for item in Path(".").iterdir():
    print(item.name)

def main() -> None:
    print('Hello from main.py!')

if __name__ == '__main__':
    main()
