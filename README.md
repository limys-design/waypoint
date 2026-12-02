# Waypoint

A college application tracker for students: activities, honors, essays, and the competitions and projects you plan to do.

It's a single `index.html` file. It has no build step and no server.

## Put it on GitHub Pages

1. Create a new public repository on GitHub, for example `waypoint`.
2. Click **Add file → Upload files**, drag in `index.html` (and this README), then click **Commit changes**.
3. Go to **Settings → Pages**. Under **Build and deployment**, set **Source** to *Deploy from a branch*, choose the `main` branch and the `/ (root)` folder, and click **Save**.
4. After about a minute the site is live at `https://<your-username>.github.io/waypoint/`.

## Where data is saved

Entries are saved in the visitor's own browser (localStorage). They stay private to that browser and nothing is uploaded anywhere. That also means:

- Clearing browser data, or using a private window, erases entries.
- A different device or browser starts empty.

Use **Export backup** (at the bottom of the page) to download a `.json` file, and **Import backup** to restore it on any device.

## Notes

- Activity and honor fields follow the Common App format: 10 activities, 5 honors, and character limits of 50, 100 and 150.
- Competition timings in the Explore list are typical windows, not exact dates. Confirm each one on its official site.
