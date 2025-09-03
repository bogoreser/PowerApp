# Readable Git commit

The Power Apps canvas commits sometimes have all code in a single line like this:  
![Unreadable commit](../../.attachments/UnreadableCommit.png)

This is caused by lines that end with trailing spaces.
E.g. lines likes these:  
![Spaces before a line break](../../.attachments/TrailingSpaces.png)

To get a readable commit again, remove every trailing whitespace.

To find these trailing spaces in the toolbar

1. Open the Search and Replace tool inside the toolbar by clicking `CTRL+H`
1. Activate the regular expression search
1. Enter the following in the search section: `\s+\n`
1. Enter the following in the replace section: `\n`
1. Replace all occurrences

It should look like this:  
![Replacing whitespaces](../../.attachments/ReplaceTrailingSpaces.png)
