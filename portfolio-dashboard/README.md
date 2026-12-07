# Open Source Programming Portfolio Dashboard (BSIT)

A modern, minimalist personal portfolio dashboard located in its own separate folder (`portfolio-dashboard/`) inside `c:\portfoliokaysirbilly`, showcasing the six sibling project folders (`bbs/`, `boardinghouse/`, `event_management/`, `furever_pawmily/`, `online_enrollment/`, `vehicle_db/`) without modifying any original files.

## Folder Structure

```text
c:\portfoliokaysirbilly\
├── bbs\                  # Original project folder (preserved)
├── boardinghouse\        # Original project folder (preserved)
├── event_management\     # Original project folder (preserved)
├── furever_pawmily\      # Original project folder (preserved)
├── online_enrollment\    # Original project folder (preserved)
├── vehicle_db\           # Original project folder (preserved)
├── .gitignore            # Protects raw .ibd/.frm files from Git commits
└── portfolio-dashboard\  # Separate portfolio dashboard app
    ├── index.html
    ├── package.json
    ├── server.js
    ├── README.md
    ├── assets\
    └── src\
```

## Running the Portfolio Dashboard

From `c:\portfoliokaysirbilly\portfolio-dashboard`:

```powershell
node server.js
```

Or using Python:

```powershell
python -m http.server 8080
```

Then open <http://127.0.0.1:8080> in your browser.

## Adding Your Profile Photo

1. Save your portrait image inside `portfolio-dashboard/assets/` (e.g., `portfolio-dashboard/assets/profile.jpg`).
2. In `portfolio-dashboard/index.html`, update the `src` attribute of `#profile-photo` from `./assets/profile-placeholder.svg` to `./assets/profile.jpg`.
3. You can also test-preview an image locally in the browser using the **Preview Photo** button below the portrait frame.

## Discovered Workspace Projects & Missing Items

All six sibling folders (`bbs/`, `boardinghouse/`, `event_management/`, `furever_pawmily/`, `online_enrollment/`, `vehicle_db/`) contain **MariaDB 10.4.32 / InnoDB binary database directories** (`.frm`, `.ibd`, `db.opt`, plus `.TRG`/`.TRN` in `event_management/`) and do **not** yet include:
- Application source code (such as PHP/HTML/JS from `htdocs`)
- Individual project `README.md` files or setup instructions
- Application UI screenshots
- Sanitized schema-only `.sql` exports

## Security Reminder

Five folders (`boardinghouse`, `event_management`, `furever_pawmily`, `online_enrollment`, `vehicle_db`) contain email-like records inside `.ibd` binary files alongside `password` columns with 0 bcrypt hashes detected. Do **not** publish raw `.ibd` files to GitHub; the workspace `.gitignore` ignores `*.ibd`, `*.frm`, `*.opt`, `*.TRG`, and `*.TRN`.
