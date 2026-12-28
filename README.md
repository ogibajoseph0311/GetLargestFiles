# GetLargestFile
This project is a simple python script that reads a specified directory on your machine and returns up to the 10 largest files, with their respective sizes in MB.

## Installation
Installation uses a simple curl script as follows:
```bash
curl -fsSL https://raw.githubusercontent.com/ogibajoseph0311/GetLargestFiles/master/latest/download/glf | bash
```
The install script can be found in root, see [install.sh](install.sh) . There are different builds depending on your OS and Architecture that can be found there as well. There is no support for windows at this time, please leave issues if you would like to see that functionality added.

## Usage
The command is simple: run `glf` and it will run in the current directory, '.' . If you choose to specify a directory, simply run `glf <TARGET_DIR>` and it will run in that directory.
As of this build there is only one flag: `glf -h` or `glf --help` --> Any additional functionality that you wish to be added, please leave an issue or make a pull request.

## Contributing
If you would like to go ahead and add functionality yourself, feel free to make a standard pull request, I will respond as quickly as I can manage.
If you would like myself to add functionality, please create an issue with the title 'FEATURE REQUEST', and I will address those as quickly as I can manage.

## License
[![GitHub License](https://img.shields.io/github/license/ogibajoseph0311/GetLargestFiles)](https://opensource.org/licenses/MIT) \n
This project is open source and free for use, distributed under the MIT License. See [`LICENSE`](LICENSE) for more information.
