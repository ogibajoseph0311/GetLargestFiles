'''
    This is a very simple python script that reads a
    given directory and returns the 10 largest files ordered by MB
'''

from pathlib import Path

import click


@click.command()
@click.argument('path', default='.',
                 type=click.Path(exists=True, file_okay=False, dir_okay=True, 
                                 path_type=Path))

def glf(path: Path):
    #list file sizes in MB for Path
    click.echo(f'Inspecting {path}')

    files = {}

    #format and add to dict
    for file in path.iterdir():
        if file.is_file():
            size_mb = file.stat().st_size / (1024 * 1024)
            files[f'{file.name}'] = [f'{size_mb:.2f}']

    sorted_files = dict(sorted(files.items(), key=lambda item: item[1], reverse=True))

    for i, (file, size) in enumerate(sorted_files.items()):
        if i >= 10:
            break
        click.echo(f'{file}: {size} MB')

if __name__ == '__main__':
    glf()
