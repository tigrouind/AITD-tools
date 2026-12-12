# PAKExtract

Extracts files from PAK files.

## Supported
* Alone in the Dark 1 / 2 / 3 (CD-ROM, floppy, demo)
* Jack in the Dark
* Time Gate: Knight's Chase (CD-ROM, demo)

## Instructions
- Copy some PAK files to GAMEDATA folder
- Run PAKExtract : all PAK files in GAMEDATA folder are extracted to new folders (eg: LISTLIFE)

You can also drop files (or folders) to be extracted into PAKExtract executable.

## Command-line arguments
```
PAKExtract [<files|folders>]
           [info [<files|folders>]]
           [background]
		   [mask [-version {AITD1|AITD1_FLOPPY|AITD1_DEMO|AITD2|AITD2_DEMO|AITD3|JACK|TIMEGATE|TIMEGATE_DEMO}]]
           [svg [-rotate {0|90|180|270}] [-zoom] [-room <rooms>] [-trigger] [-camera]]
           [archive [-timegate] [<folders>]]		   
```

### Extracting files or folders with command line
```
PAKExtract LISTLIFE.PAK LISTTRACK.PAK
PAKExtract FOLDER1 FOLDER2
```

You can also drag and drop files or folder into executables as mentionned earlier.

### Displaying archive information only (eg: compressed size, flags, ...) 
```
PAKExtract info LISTBODY.PAK
```

### Converting backgrounds, masks or textures to PNG files
Copy the necessary PAK files (`CAMERAxx.PAK`, `ITD_RESS.PAK`, `TEXTURES.PAK`) into GAMEDATA folder, then run PAKExtract again : 
```
PAKExtract background
```
Files will be exported to `BACKGROUND` folder.

### Rendering backgrounds masks as PNG files
Copy the necessary PAK files (`ETAGExx.PAK` for AITD, `MASKxx.PAK`, `NASKxx.PAK` for JACK/AITD2/AITD3, `MKxxxxxx.PAK`, `NKxxxxxx.PAK` for TIMEGATE) into GAMEDATA folder, then run PAKExtract again : 
```
PAKExtract mask -version AITD1
```
Files will be exported to `BACKGROUND` folder.

### Rendering floors as SVG files
Copy necessary PAK files (`ETAGExx.PAK`) into GAMEDATA folder, then run PAKExtract again : 
```
PAKExtract svg -rotate 90 -room 1 4 5 
```
Files will be exported to `SVG` folder.

### Creating a new PAK archive (or editing some entries)
Extract some PAK archives, edit them in their respective folders (eg: LISTLIFE), then run PAKExtract again :
```
PAKExtract archive LISTLIFE
```
> [!NOTE]
> When creating a new archive, entries are not recompressed (which might result in an archive being bigger than expected). AFAIK, there is currently no C source code available for the implode compression algorithm used by AITD. It seems to original game files have been compressed with PKZIP v1.1.
>
> If PKZIP and DOSBox are available, PAKExtract will use them for compressing back the files. `PKZIP.EXE` should be in main folder (same as PAKExtract), and DOSBox should be located in `C:\Program Files\`, `C:\Program Files (x86)\` or main folder. 
> 
> Some distributions of PKZIP are a self-extracting executable, so it might be needed to run that executable once (under DOSBox) to extract `PKZIP.EXE` out of it. You can simply drag and drop the PKZIP self-extracting executable on DOSBox. `PKZIP.EXE` should be around 40KB.

