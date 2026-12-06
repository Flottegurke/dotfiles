import os
import subprocess
from pathlib import Path

from kittens.tui.handler import result_handler
from kitty.constants import config_dir
from kitty.window import CwdRequest
from kitty.session import has_session_extension


def git_root(cwd):
    if not cwd:
        return None
    try:
        result = subprocess.run(
            ["git", "-C", cwd, "rev-parse", "--show-toplevel"],
            capture_output=True,
            text=True,
            check=True,
            timeout=2,
        )
        return Path(result.stdout.strip())
    except (subprocess.SubprocessError, OSError):
        return None

def find_sessions(directory):
    if directory is None or not directory.is_dir():
        return []
    return sorted(
        (
            path
            for path in directory.iterdir()
            if path.is_file()
            and has_session_extension(path.name)
        ),
        key=lambda path: path.name.lower(),
    )


def main(args):
    pass


@result_handler(no_ui=True)
def handle_result(args, answer, target_window_id, boss):
    window = boss.window_id_map.get(target_window_id)

    if window is None:
        return
    repo = None

    if not window.child_is_remote and not window.ssh_kitten_cmdline():
        repo = git_root(CwdRequest(window).cwd_of_child)

    general_dir = Path(config_dir) / "sessions"
    experimental_dir = (
        Path(
            os.environ.get("XDG_DATA_HOME", Path.home() / ".local/share",)
        ) / "kitty" / "sessions"
    )

    categories = [
        (f"Repository: {repo.name}" if repo else "Repository", repo,),
        ("General sessions", general_dir),
        ("Experimental sessions", experimental_dir),
    ]

    entries = []

    for label, directory in categories:
        sessions = find_sessions(directory)

        if not sessions:
            continue

        entries.append((None, label))

        for path in sessions:
            entries.append((str(path.absolute()), path.stem))

    if not entries:
        boss.show_error("No sessions found", "No Kitty session files are available.",)
        return

    def selected(path):
        if path:
            boss.goto_session(path)

    boss.choose_entry("Select a session", entries, selected,)
