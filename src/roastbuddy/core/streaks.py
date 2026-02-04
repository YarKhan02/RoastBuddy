"""Streak tracking functionality."""

from rich.console import Console
from rich.panel import Panel

console = Console()


def show_streaks(streak_type: str = "all"):
    """Show coding streaks."""
    # TODO: Implement streak tracking
    console.print(Panel.fit(
        "[bold magenta]🔥 Your Streaks[/bold magenta]\n\n"
        "[yellow]Streak tracking coming soon![/yellow]\n"
        "This will track:\n"
        "• Clean commit streaks\n"
        "• Daily coding streaks\n"
        "• Test passing streaks\n"
        "• Personal records",
        title=f"Streaks ({streak_type})",
        border_style="magenta"
    ))
