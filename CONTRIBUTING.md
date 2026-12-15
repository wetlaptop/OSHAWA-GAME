# Editing Oshawa and Courtice

Use Unreal Engine 5.8.3. Open OshawaCourtice.uproject and edit L_OshawaCourtice. Coordinate edits to the same Blueprint, map or actor before starting. Unreal packages are binary and Git cannot combine two edits to the same asset automatically.

## Start from a bundle

Run these commands from the folder containing the downloaded file.

```sh
git clone OshawaCourtice.bundle OshawaCourtice
cd OshawaCourtice
git remote remove origin
git switch -c friend-edits
```

The bundle is a snapshot. Removing the file remote leaves the local main branch intact. For a hosted clone, keep origin and create a branch from the latest main instead.

## Send edits back

Save all changes and close Unreal. Review the changed files, including the World Partition external actors and objects under Content. Keep changes to related assets together. Set your Git author name and email locally if Git requests them.

```sh
git status --short
git add -A
git diff --cached --stat
git commit -m "Describe the map changes"
git bundle create ../OshawaCourtice-edits.bundle main..friend-edits
```

Send the edits bundle to the project owner. With a shared remote, use `git push -u origin friend-edits` and open a pull request instead.

## Review returned edits

From the original repository, with the returned file in the parent directory and a clean working tree, run the following commands.

```sh
git switch main
git bundle verify ../OshawaCourtice-edits.bundle
git fetch ../OshawaCourtice-edits.bundle friend-edits
git diff --stat main...FETCH_HEAD
```

After review, run `git merge --ff-only FETCH_HEAD`. If main has diverged, review the branches together before merging any conflicting assets. Reopen the game and check the affected areas.
