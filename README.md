# FoldersToFlickrSyncr

A Windows desktop program that synchronizes local picture folders with Flickr albums. Each folder becomes an album with the same name.

## Read this first

- **Albums are deleted by default.** A Flickr album that does not match a local folder is deleted, unless **Do not delete Unknown albums on Flickr** is checked. The albums `Auto Upload` and `Folders to Flickr` are kept. Check the box if you also manage albums in other ways, or synchronize only part of your folders.
- **Photos are removed from albums by default.** A photo that is in an album but not in its folder is taken out of the album (it stays on Flickr), unless **Do not unlink Unknown Photos from Album** is checked.
- **Your pictures are modified.** A JPG file without a valid EXIF `ImageUniqueID` gets one written into it. It is used to recognize the photo later.
- **The `.ini` file holds your access to Flickr.** `FoldersToFlickrSyncr.ini` stores the access token of every authorized user. Do not share or commit it.
- Keep a backup of your pictures.

## Requirements

- Windows.
- A Flickr account and a Flickr [API key and secret](https://www.flickr.com/services/apps/create/).
- The OpenSSL libraries `libeay32.dll` and `ssleay32.dll` next to the program. The 32-bit ones are in the root and `Lib32`, the 64-bit ones in `Lib64`.

## First start: authorize

On the **Authentication** tab:

1. Enter your API key and secret under **Flickr API Settings**.
2. Press **Get Request-Token and Authentication-Code**. Your browser opens the Flickr authorization page. Allow the access; synchronization needs "delete" permission.
3. Copy the code Flickr shows into **Authentication-Code** and press **Get Access-Token**.

**Change (Current) or Authorize New User** switches between accounts.

## How to use

1. **Upload Setting** tab: press **Add Folder(s)**. Subfolders are included.
2. Set the rules, permissions and filters (below).
3. Optional, to see what will happen: on **Folders & Albums**, press **Scan Folders for data to be Synchronized** and **Load Albums**, and compare the two lists.
4. Press **Synchronize**. Progress is on the **Synchronization** tab, actions and errors on the **Log** tab. **Cancel Synchronization** stops.

## What is synchronized

- Only `*.jpg` files. Videos and other formats are not uploaded. Files starting with `x0x0` (thumbnails) are skipped.
- The album name is the folder name without its path. Folders with the same name are merged into one album.
- Parts of the folder name separated by ` - ` become tags, and so does a leading year. `2025 07 - Paris - Louvre` gives `2025`, `Paris` and `Louvre`.
- A changed picture replaces the one on Flickr.

## Settings

**Upload Setting** tab:

| Option | Meaning |
|---|---|
| Resize if any of the dimensions exceeds | Uploads a resized copy; the original is not resized. Checked by default |
| Save Resized Photos at Folder | Keep those copies |
| Include / Exclude Subfolders by Patterns | Regular expressions |
| Include / Exclude Photos with selected Contacts | Filter by Picasa faces |
| Process subfolder in order | Ascending or descending |
| Resume from Last incompleted Folders | Continue an interrupted run |
| Apply Permission Changes | Also change permissions of photos already on Flickr |
| Priority to Set Title for Photo | EXIF caption or file name |
| Set Description | From the EXIF image description |
| Sort Flickr Albums in order | Album order on Flickr |

**Flickr** tab: default permissions for uploaded photos (who can see, comment and add tags), safety filter and search setting. The **Placeholder Image** is needed to use "Default for Your account" permissions.

**Picasa** tab: different permissions for photos with and without faces of your Picasa contacts, in folders that have `.picasa.ini`. Set the location of `contacts.xml`. Names of people can also be collected into a separate album. **Priority to Set Permission for Photo** on the **Upload Setting** tab decides whether these or the Flickr settings win.

## Files kept in your picture folders

Each synchronized folder gets `.<FlickrUserID>_syncr.ini`. It records the album and the uploaded photos. Deleting it makes the program lose that link.

```ini
[Album]
FlickrAlbumID=...
Upload=1
Archived=0
```

- `Upload=0` – the folder is skipped.
- `Archived=1` – the folder is treated as finished: its files are not scanned and its album is left as it is. **Ignore "Archived" flag** overrides this.

## Build

With Delphi 11.3 (22.0):

```bat
FoldersToFlickrSyncr.build.me.bat
FoldersToFlickrSyncr.build.me.bat Debug
```

The script builds Win64 and takes madExcept and other third-party units from a BroadView `bin` folder (default `B:\git\bvs_develop\bin`, set `BVS_BIN` to change it). The program is written to this folder.
