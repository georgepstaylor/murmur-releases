# Murmur releases

Signed and notarized builds of Murmur for Mac: hold a key, speak, and the words are typed into whatever app you're in. Transcription runs on your Mac; audio never leaves it.

Needs macOS 26.5 or later on Apple silicon.

Download `Murmur.zip` from the [latest release](https://github.com/georgepstaylor/murmur-releases/releases/latest), unzip it, and move Murmur to Applications. Or, in Terminal:

```bash
curl -fsSL https://raw.githubusercontent.com/georgepstaylor/murmur-releases/main/install.sh | bash
```

Murmur asks for the microphone and for Accessibility (to type into other apps) the first time it runs. Once installed, it updates itself.

This repository only hosts release builds and the update feed (`appcast.xml`). The source code is private.
