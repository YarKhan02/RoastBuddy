"""History display functionality."""

from rich.console import Console
from rich.panel import Panel

console = Console()


def show_history(limit: int = 10):
    """Show roast and praise history."""
    # TODO: Implement history display
    console.print(Panel.fit(
        "[bold cyan]📜 Your History[/bold cyan]\n\n"
        "[yellow]History tracking coming soon![/yellow]\n"
        f"Will show the last {limit} roasts and praises!",
        title="History",
        border_style="cyan"
    ))
