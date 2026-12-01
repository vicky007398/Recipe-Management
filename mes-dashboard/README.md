# MES Live Production Dashboard

Windows and Python required. Download the repository ZIP, extract it, open `mes-dashboard`, and copy your existing `connection.local.json` into that folder (or fill out a local copy of `connection.example.json`). Double-click `start.bat` and open http://localhost:8501. The app uses Windows PowerShell SqlClient with read-only MES queries. Keep connection credentials local and never commit them.

This version displays Qty (total valid recorded defect counts) in the Top 5 Defects headings for Pre EL and Final EL, without adding rows. Multiple distinct defects on a module can contribute multiple counts. Live MES validation is required.
