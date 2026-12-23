#!/usr/bin/env python3
"""Exercise the VT420 rectangular area sequences.

Every page draws the same picture twice. The panel on the left is drawn with
the sequences being tested, and the one on the right only by printing text.
They should look the same.

  DECERA   erase                 DECCARA  change attributes
  DECSERA  selective erase       DECRARA  reverse attributes
  DECFRA   fill                  DECSACE  select what those two change
  DECCRA   copy

Keys: space or n for the next page, p for the previous one, q quits.

Use --check to have the terminal compare the panels instead. This asks for
the checksum of every cell (DECRQCRA), which covers the text and most
attributes but not colors. Ghostty only answers with this in its config:

  vt-xt-checksum-report = true

xterm fails several pages of --check, even though the panels look the same.
"""

import argparse
import os
import re
import select
import shutil
import sys
import termios
import time
import tty

WIDTH = 26  # Size of a panel.
HEIGHT = 8
TOP = 8  # Position of the panels, 1-based.
LEFT = 3
EXPECTED_LEFT = 42
MIN_COLS = EXPECTED_LEFT + WIDTH
MIN_ROWS = TOP + HEIGHT + 2

# What the letters in the `styles` of a page stand for.
STYLES = {
    ".": "",
    "b": "\x1b[1m",
    "u": "\x1b[4m",
    "i": "\x1b[7m",
    "B": "\x1b[1;4m",
    "G": "\x1b[1;32m",
    "Y": "\x1b[33m",
    "R": "\x1b[41m",
    "P": '\x1b[1"q',
}
RESET = '\x1b[m\x1b[0"q'

LETTERS = [
    "".join(chr(ord("a" if y % 2 == 0 else "A") + (x + y) % 26) for x in range(WIDTH))
    for y in range(HEIGHT)
]

PAGES = []


def page(title, *notes):
    """Register a page. The function draws on the left panel and returns the
    rows and styles of the right one."""

    def register(func):
        PAGES.append((title, notes, func))
        return func

    return register


def csi(*params, end):
    return "\x1b[" + ";".join(str(p) for p in params) + end


def rect(top, left, bottom, right):
    """Turn coordinates in the left panel into ones on the screen."""
    return top + TOP - 1, left + LEFT - 1, bottom + TOP - 1, right + LEFT - 1


def erase(*area):
    return csi(*rect(*area), end="$z")


def selective_erase(*area):
    return csi(*rect(*area), end="${")


def fill(char, *area):
    return csi(ord(char), *rect(*area), end="$x")


def copy(area, top, left):
    return csi(*rect(*area), 1, top + TOP - 1, left + LEFT - 1, 1, end="$v")


def change(area, *attrs):
    return csi(*rect(*area), *attrs, end="$r")


def reverse(area, *attrs):
    return csi(*rect(*area), *attrs, end="$t")


def extent(value):
    return csi(value, end="*x")


STREAM, RECTANGLE = 0, 2


def text(rows, left=LEFT):
    return "".join(f"\x1b[{TOP + y};{left}H{row}" for y, row in enumerate(rows))


def put(rows, top, left, new):
    """Return rows with a block of text replaced."""
    rows = list(rows)
    for y, line in enumerate(new, top - 1):
        rows[y] = rows[y][: left - 1] + line + rows[y][left - 1 + len(line) :]
    return rows


def block(rows, top, left, bottom, right):
    return [row[left - 1 : right] for row in rows[top - 1 : bottom]]


def box(char, top, left, bottom, right):
    return [char * (right - left + 1)] * (bottom - top + 1)


BLANK = [" " * WIDTH] * HEIGHT
PLAIN = ["." * WIDTH] * HEIGHT


@page("DECERA", "Erases a box from the middle of the text.")
def _():
    area = (3, 6, 6, 20)
    out = text(LETTERS) + erase(*area)
    return out, put(LETTERS, 3, 6, box(" ", *area)), PLAIN


@page("DECERA with a background color", "The erased box is red.")
def _():
    area = (3, 6, 6, 20)
    out = text(LETTERS) + "\x1b[41m" + erase(*area)
    return (
        out,
        put(LETTERS, 3, 6, box(" ", *area)),
        put(PLAIN, 3, 6, box("R", *area)),
    )


@page(
    "DECERA through wide characters",
    "Both edges of the erased box cut a column of wide characters in half.",
    "The halves outside of the box are erased too.",
)
def _():
    rows = ["ab" + "漢字" + "cdefgh" + "漢字" + "ijklmnop"] * HEIGHT
    out = text(rows) + erase(3, 6, 6, 14)
    # Columns 5-6 and 13-14 are wide characters.
    expected = list(rows)
    for y in range(2, 6):
        expected[y] = "ab漢" + " " * 10 + "字ijklmnop"
    return out, expected, PLAIN


@page(
    "DECSERA",
    "Erases everything except for the text protected with DECSCA.",
)
def _():
    word = " protected "
    out = text(LETTERS)
    for y in (3, 6):
        out += f'\x1b[{TOP + y - 1};{LEFT + 7}H\x1b[1"q{word}\x1b[0"q'
    out += selective_erase(2, 3, 7, 24)
    rows = put(LETTERS, 2, 3, box(" ", 2, 3, 7, 24))
    styles = PLAIN
    for y in (3, 6):
        rows = put(rows, y, 8, [word])
        styles = put(styles, y, 8, ["P" * len(word)])
    return out, rows, styles


@page("DECFRA", "Fills three nested boxes, each with its own style.")
def _():
    boxes = [
        ("#", "Y", (1, 1, 8, 26)),
        ("+", "G", (2, 5, 7, 22)),
        (" ", "i", (4, 9, 5, 18)),
    ]
    out, rows, styles = "", BLANK, PLAIN
    for char, style, area in boxes:
        out += RESET + STYLES[style] + fill(char, *area)
        rows = put(rows, area[0], area[1], box(char, *area))
        styles = put(styles, area[0], area[1], box(style, *area))
    return out, rows, styles


@page(
    "DECFRA with the line drawing character set",
    "Draws a frame out of single row and column fills.",
)
def _():
    out = "\x1b(0"
    for char, area in [
        ("q", (1, 1, 1, 26)),
        ("q", (8, 1, 8, 26)),
        ("x", (1, 1, 8, 1)),
        ("x", (1, 26, 8, 26)),
        ("l", (1, 1, 1, 1)),
        ("k", (1, 26, 1, 26)),
        ("m", (8, 1, 8, 1)),
        ("j", (8, 26, 8, 26)),
        ("a", (3, 5, 6, 22)),
    ]:
        out += fill(char, *area)
    out += "\x1b(B"
    side = "│" + " " * 24 + "│"
    rows = ["┌" + "─" * 24 + "┐", *[side] * 6, "└" + "─" * 24 + "┘"]
    return out, put(rows, 3, 5, box("▒", 3, 5, 6, 22)), PLAIN


@page("DECCRA", "Copies the styled box in the top left to three other places.")
def _():
    lines = ["+------+", "| copy |", "+------+"]
    out = "\x1b[1;32m" + text(lines) + RESET
    rows, styles = put(BLANK, 1, 1, lines), put(PLAIN, 1, 1, ["G" * 8] * 3)
    for top, left in [(1, 19), (6, 1), (6, 19)]:
        out += copy((1, 1, 3, 8), top, left)
        rows = put(rows, top, left, lines)
        styles = put(styles, top, left, ["G" * 8] * 3)
    return out, rows, styles


def overlapping(area, top, left):
    out = text(LETTERS) + copy(area, top, left)
    return out, put(LETTERS, top, left, block(LETTERS, *area)), PLAIN


@page(
    "DECCRA, overlapping down and right",
    "Moves most of the text by one row and three columns.",
)
def _():
    return overlapping((1, 1, 7, 23), 2, 4)


@page(
    "DECCRA, overlapping up and left",
    "Moves most of the text by one row and three columns.",
)
def _():
    return overlapping((2, 4, 8, 26), 1, 1)


@page(
    "DECCRA with wide characters and combining marks",
    "Copies the first column of text to the right. On the last rows the copy",
    "starts in the middle of a wide character, which is copied as a blank.",
)
def _():
    left = "漢字e\u0301o\u0308"  # 6 columns
    out = text([left] * HEIGHT)
    out += copy((1, 1, 5, 6), 1, 11) + copy((6, 2, 8, 6), 6, 12)
    gap = " " * 4
    whole = left + gap + left + " " * 10
    cut = left + gap + "  字e\u0301o\u0308" + " " * 10
    return out, [whole] * 5 + [cut] * 3, PLAIN


@page(
    "DECCARA, rectangle",
    "Makes a box bold, one underlined, and one inverse. They overlap, and",
    "then the middle is set back to normal.",
)
def _():
    out = text(LETTERS) + extent(RECTANGLE)
    out += change((1, 1, 5, 12), 1) + change((3, 8, 8, 19), 4)
    out += change((1, 21, 8, 25), 7) + change((4, 9, 4, 11), 0)
    styles = put(PLAIN, 1, 1, box("b", 1, 1, 5, 12))
    styles = put(styles, 3, 8, box("u", 3, 8, 8, 19))
    styles = put(styles, 3, 8, box("B", 3, 8, 5, 12))
    styles = put(styles, 1, 21, box("i", 1, 21, 8, 25))
    return out, LETTERS, put(styles, 4, 9, ["..."])


@page(
    "DECCARA, stream",
    "Makes text inverse from the middle of the second row to the middle of",
    "the sixth, like a normal selection. The gap in the text is skipped.",
)
def _():
    # The cursor moves over the gap, so that it has no text, not even spaces.
    # Erasing it wouldn't do, since xterm treats that as writing spaces.
    gap = (3, 10, 4, 16)
    out = text(put(LETTERS, 3, 10, box("_", *gap))).replace(
        "_" * 7, "\x1b[7C"
    ) + extent(STREAM)
    out += change((2, 8, 6, 18), 7)
    styles = [
        PLAIN[0],
        "." * 7 + "i" * 19,
        *["i" * 9 + "." * 7 + "i" * 10] * 2,
        "i" * 26,
        "i" * 18 + "." * 8,
        *PLAIN[6:],
    ]
    return out, put(LETTERS, 3, 10, box(" ", *gap)), styles


@page(
    "DECCARA on empty cells",
    "Underlines and inverts boxes with no text in them. In a rectangle",
    "the empty cells become spaces, so this shows.",
)
def _():
    out = extent(RECTANGLE)
    out += change((2, 3, 4, 12), 4) + change((5, 15, 7, 24), 7)
    styles = put(PLAIN, 2, 3, box("u", 2, 3, 4, 12))
    return out, BLANK, put(styles, 5, 15, box("i", 5, 15, 7, 24))


@page(
    "DECRARA",
    "The top half is bold. Reversing bold in a box over the middle makes the",
    "upper part of the box normal, and the lower part bold.",
)
def _():
    out = "\x1b[1m" + text(LETTERS[:4]) + "\x1b[m"
    out += f"\x1b[{TOP + 4};1H"
    for y in range(4, HEIGHT):
        out += f"\x1b[{TOP + y};{LEFT}H{LETTERS[y]}"
    out += extent(RECTANGLE) + reverse((3, 6, 6, 21), 1)
    styles = ["b" * WIDTH] * 4 + PLAIN[4:]
    styles = put(styles, 3, 6, box(".", 3, 6, 4, 21))
    return out, LETTERS, put(styles, 5, 6, box("b", 5, 6, 6, 21))


@page(
    "Margins and origin mode",
    "Fills a box that is given relative to the margins, in origin mode. It",
    "is too large, and is limited to the margins.",
)
def _():
    out = text(LETTERS)
    top, left, bottom, right = rect(3, 6, 5, 15)
    out += "\x1b[?69h" + csi(top, bottom, end="r") + csi(left, right, end="s")
    out += "\x1b[?6h" + csi(ord("*"), 1, 1, 4, 15, end="$x")
    out += "\x1b[?6l\x1b[s\x1b[r\x1b[?69l"
    return out, put(LETTERS, 3, 6, box("*", 3, 6, 5, 15)), PLAIN


def cells(row):
    """Split a row into characters, each with its combining marks."""
    return re.findall(r".[\u0300-\u036f]*", row)


def expected_text(rows, styles):
    out = ""
    for y, row in enumerate(rows):
        out += f"\x1b[{TOP + y};{EXPECTED_LEFT}H"
        x = 0
        for cell in cells(row):
            style = STYLES[styles[y][x]]
            out += f"{style}{cell}{RESET}" if style else cell
            x += 2 if "\u3000" <= cell[0] <= "\u9fff" else 1
    return out


class Terminal:
    """Raw mode terminal I/O on the alternate screen."""

    def __enter__(self):
        self.fd = sys.stdin.fileno()
        self.saved = termios.tcgetattr(self.fd)
        tty.setraw(self.fd)
        self.write("\x1b[?1049h\x1b[?25l")
        return self

    def __exit__(self, *_):
        self.write(RESET + extent(STREAM) + "\x1b[?25h\x1b[?1049l")
        termios.tcsetattr(self.fd, termios.TCSAFLUSH, self.saved)

    def write(self, data):
        sys.stdout.write(data)
        sys.stdout.flush()

    def read_key(self):
        return os.read(self.fd, 64).decode("latin-1")

    def draw(self, index):
        title, notes, func = PAGES[index]
        out, rows, styles = func()
        self.write(
            f"{RESET}\x1b[2J\x1b[H\x1b[1m{index + 1}/{len(PAGES)}  {title}\x1b[m"
            + "".join(f"\x1b[{3 + i};1H{note}" for i, note in enumerate(notes))
            + f"\x1b[{TOP - 1};{LEFT}H\x1b[2mRectangle sequences\x1b[m"
            + f"\x1b[{TOP - 1};{EXPECTED_LEFT}H\x1b[2mExpected\x1b[m"
            + f"\x1b[{TOP + HEIGHT + 1};1H\x1b[2mspace: next  p: previous  q: quit\x1b[m"
            # The expected panel comes last because a stream (DECSACE) covers
            # the full width of the screen.
            + out
            + RESET
            + expected_text(rows, styles)
        )

    def checksums(self, left):
        """Return the checksum of every cell in a panel, or None if the
        terminal doesn't answer."""
        self.write(
            "".join(
                csi(
                    y * WIDTH + x + 1,
                    1,
                    TOP + y,
                    left + x,
                    TOP + y,
                    left + x,
                    end="*y",
                )
                for y in range(HEIGHT)
                for x in range(WIDTH)
            )
        )
        data = ""
        found = {}
        deadline = time.monotonic() + 2
        while len(found) < WIDTH * HEIGHT:
            timeout = deadline - time.monotonic()
            if timeout <= 0 or not select.select([self.fd], [], [], timeout)[0]:
                return None
            data += os.read(self.fd, 65536).decode("latin-1")
            for match in re.finditer(r"\x1bP(\d+)!~([0-9A-F]{4})\x1b\\", data):
                found[int(match[1])] = match[2]
            data = data[data.rfind("\x1bP") :] if "\x1bP" in data else ""
        return [found[i + 1] for i in range(WIDTH * HEIGHT)]


def browse():
    with Terminal() as term:
        index = 0
        while True:
            term.draw(index)
            key = term.read_key()
            if key in ("q", "\x03", "\x04", ""):
                return
            if key in ("p", "\x7f", "\x1b[D"):
                index = max(0, index - 1)
            elif key in (" ", "n", "\r", "\x1b[C"):
                if index + 1 == len(PAGES):
                    return
                index += 1


# XTCHECKSUM values for the two checksums that are compared. Both count every
# cell, including plain spaces and cells that were never written to. The first
# one includes combining marks, and the second the full codepoint, which tells
# wide characters apart.
CHECKSUMS = (4 | 8, 4 | 8 | 16)


def check():
    """Compare the panels of every page. Returns a list of the title of each
    page and the 1-based row and column of the cells that differ, or None if
    the terminal doesn't support checksums."""
    results = []
    with Terminal() as term:
        try:
            for index, (title, _, _) in enumerate(PAGES):
                term.draw(index)
                wrong = set()
                for flags in CHECKSUMS:
                    term.write(csi(flags, end="#y"))
                    actual = term.checksums(LEFT)
                    expected = term.checksums(EXPECTED_LEFT)
                    if actual is None or expected is None:
                        return None
                    wrong |= {
                        (i // WIDTH + 1, i % WIDTH + 1)
                        for i in range(WIDTH * HEIGHT)
                        if actual[i] != expected[i]
                    }
                results.append((title, sorted(wrong)))
        finally:
            term.write("\x1b[#y")
    return results


def main():
    parser = argparse.ArgumentParser(
        description=__doc__,
        formatter_class=argparse.RawDescriptionHelpFormatter,
    )
    parser.add_argument(
        "--check",
        action="store_true",
        help="have the terminal compare the panels, and exit with 1 if any differ",
    )
    args = parser.parse_args()

    if not (sys.stdin.isatty() and sys.stdout.isatty()):
        parser.exit(2, "This has to run in a terminal.\n")
    size = shutil.get_terminal_size()
    if size.columns < MIN_COLS or size.lines < MIN_ROWS:
        parser.exit(2, f"The terminal must be at least {MIN_COLS}x{MIN_ROWS}.\n")

    if not args.check:
        browse()
        return 0

    results = check()
    if results is None:
        parser.exit(2, "The terminal didn't answer DECRQCRA. See --help.\n")
    for title, wrong in results:
        print(f"{'FAIL' if wrong else 'ok':4}  {title}")
        if wrong:
            places = ", ".join(f"{y},{x}" for y, x in wrong[:8])
            more = f" and {len(wrong) - 8} more" if len(wrong) > 8 else ""
            print(f"      differs at row,column {places}{more}")
    failed = sum(1 for _, wrong in results if wrong)
    print(f"{len(results) - failed} of {len(results)} pages match")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
