# Our Task Board

Starter files for Brief 01. Read `brief.pdf` first.

## Set up a Mac (once)

Open the Terminal app (Cmd+Space, type "Terminal", Enter) and do these steps in order.

1. **Git.** Type `git --version`. If the Mac offers to install the command line developer tools, accept and wait until it finishes.
2. **Homebrew**, the app that installs PHP. Type `brew --version`. If the command is not found, install it with the command shown on <https://brew.sh>. At the end, Homebrew prints "Next steps" with commands to copy. Run them too, then close the Terminal and open it again.
3. **PHP.** A Mac does not come with PHP, so type:

   ```
   brew install php
   ```

4. **Check it.** This must print `pdo_sqlite`:

   ```
   php -m | grep pdo_sqlite
   ```

5. **The folder.** Unzip the starter files, name the folder `task-board`, and put it in your home folder, next to Documents. Then go into it:

   ```
   cd ~/task-board
   ```

## Set up GitHub (once)

1. If you don't have an account, create a free one on <https://github.com>.
2. On GitHub, open Settings, then Emails, and turn on "Keep my email addresses private". GitHub shows you an address that ends with `@users.noreply.github.com`. Copy it. Your repo will be public, and every commit shows the email address you use.
3. Tell Git who you are, with your name and the address you copied:

   ```
   git config --global user.name "Your Name"
   git config --global user.email "the address you copied"
   ```

4. Install the GitHub command and sign in. Choose GitHub.com, then HTTPS, then sign in with the browser:

   ```
   brew install gh
   gh auth login
   ```

## Put your work on GitHub

**Day 1, the first time.** Run these inside the folder:

```
git init
git add .
git commit -m "Day 1: add page structure"
gh repo create task-board --public --source=. --push
```

Type `gh repo view --web` to open your repo in the browser. Copy the link and send it to me.

**Every day after that:**

```
git add .
git commit -m "Day 2: add colours and columns"
git push
```

Start each message with the day, then say what you did.

Anyone can read a public repo, so never put a password or anything private in it. Your tasks stay on your computer, because `.gitignore` tells Git to skip `tasks.db`.

## Run the page

```
bash start.sh
```

It starts the server and opens <http://localhost:8000>. Press Control+C to stop it (Control, not Cmd).

This does the same thing by hand: `php -S localhost:8000`
/\*

## Create the database (day 4)

Run this inside the folder. It creates `tasks.db` with three sample tasks. Running it again deletes all your tasks and starts fresh.

```
php -r "(new PDO('sqlite:tasks.db'))->exec(file_get_contents('schema.sql'));"
```

To open `tasks.db`, install DB Browser for SQLite with `brew install --cask db-browser-for-sqlite`.

## Good to know on a Mac

- The brief says F12 for the browser tools. In Chrome on a Mac, press Cmd+Option+I.
- Finder hides files that start with a dot, like `.gitignore`. Press Cmd+Shift+. to see them.

## Files

| File                            | Day       |
| ------------------------------- | --------- |
| `index.html`                    | 1         |
| `style.css`                     | 2         |
| `app.js`                        | 3 and 5   |
| `schema.sql` (ready), `api.php` | 4         |
| `start.sh` (ready)              | every day |

On day 5, replace this README with your own.

## Not on a Mac?

- Windows: install XAMPP and add `C:\xampp\php` to your PATH. Run the page with `php -S localhost:8000`. If `php -m` does not list `pdo_sqlite`, open `php.ini`, remove the `;` before `extension=pdo_sqlite`, and try again. Install the GitHub command with `winget install GitHub.cli`.
- Ubuntu: `sudo apt install php-cli php-sqlite3 gh`
