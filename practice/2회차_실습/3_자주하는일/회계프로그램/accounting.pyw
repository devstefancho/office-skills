# -*- coding: utf-8 -*-
"""실습용 가짜 회계 프로그램: 전표 입력 화면 하나.

Computer use 장면(AI 가 화면을 직접 누르고 입력)을 연습하려고 만든 것이다.
실제 회계 데이터와 연결되지 않고, 저장을 눌러야만 같은 폴더의 CSV 로 남는다.
"""
import csv
import datetime
import os
import sys


def _use_newer_tk():
    """macOS 기본 python3(/usr/bin)에 든 Tk 8.5 는 요즘 macOS 에서 창 안을 그리지 못한다(하얀 창).
    Tk 8.6 이상이 든 python3 이 있으면 그것으로 다시 띄운다."""
    if sys.platform != "darwin" or os.environ.get("ACCOUNTING_NO_REEXEC"):
        return
    import tkinter
    if tkinter.TkVersion >= 8.6:
        return
    import glob
    import subprocess
    found = (glob.glob("/opt/homebrew/bin/python3.1[0-9]") + glob.glob("/usr/local/bin/python3.1[0-9]")
             + glob.glob("/Library/Frameworks/Python.framework/Versions/3.*/bin/python3"))
    for py in sorted(found, reverse=True):
        try:
            ok = subprocess.run([py, "-c", "import tkinter,sys;sys.exit(0 if tkinter.TkVersion>=8.6 else 1)"],
                                capture_output=True, timeout=20).returncode == 0
        except Exception:
            ok = False
        if ok:
            os.environ["ACCOUNTING_NO_REEXEC"] = "1"
            os.execv(py, [py, os.path.abspath(__file__)] + sys.argv[1:])
    sys.stderr.write("Tk 8.6 이상이 든 python3 을 찾지 못했다. 창이 하얗게 보이면 brew install python-tk@3.13 을 먼저 한다.\n")


_use_newer_tk()
import tkinter as tk  # noqa: E402
from tkinter import messagebox, ttk

FIELDS = ["전표일자", "팀", "계정과목", "거래처", "적요", "금액"]
WIDTHS = [12, 10, 12, 18, 26, 12]
HERE = os.path.dirname(os.path.abspath(__file__))


class App:
    def __init__(self, root):
        self.root = root
        root.title("스테판초 회계 - 전표 입력")
        root.geometry("980x640")
        self.rows = []

        top = ttk.Frame(root, padding=12)
        top.pack(fill="x")
        ttk.Label(top, text="전표 입력", font=("Malgun Gothic", 16, "bold")).grid(
            row=0, column=0, columnspan=6, sticky="w", pady=(0, 8))
        self.entries = {}
        for i, (name, w) in enumerate(zip(FIELDS, WIDTHS)):
            ttk.Label(top, text=name).grid(row=1, column=i, sticky="w", padx=4)
            e = ttk.Entry(top, width=w, font=("Malgun Gothic", 11))
            e.grid(row=2, column=i, padx=4, pady=2, sticky="we")
            e.bind("<Return>", lambda _ev: self.add())
            self.entries[name] = e
        ttk.Label(top, text="Tab 으로 다음 칸, Enter 로 한 건 추가. 금액은 숫자만.",
                  foreground="#666").grid(row=3, column=0, columnspan=6, sticky="w", padx=4, pady=(6, 0))

        btns = ttk.Frame(root, padding=(12, 0))
        btns.pack(fill="x")
        ttk.Button(btns, text="추가", command=self.add).pack(side="left", padx=4)
        ttk.Button(btns, text="선택한 줄 삭제", command=self.delete).pack(side="left", padx=4)
        ttk.Button(btns, text="전체 지우기", command=self.clear).pack(side="left", padx=4)
        ttk.Button(btns, text="저장", command=self.save).pack(side="right", padx=4)

        mid = ttk.Frame(root, padding=12)
        mid.pack(fill="both", expand=True)
        cols = ["번호"] + FIELDS
        self.tree = ttk.Treeview(mid, columns=cols, show="headings", height=16)
        for c, w in zip(cols, [50, 100, 90, 100, 160, 240, 110]):
            self.tree.heading(c, text=c)
            self.tree.column(c, width=w, anchor="e" if c == "금액" else "w")
        sb = ttk.Scrollbar(mid, orient="vertical", command=self.tree.yview)
        self.tree.configure(yscrollcommand=sb.set)
        self.tree.pack(side="left", fill="both", expand=True)
        sb.pack(side="right", fill="y")

        bottom = ttk.Frame(root, padding=12)
        bottom.pack(fill="x")
        self.status = tk.StringVar()
        ttk.Label(bottom, textvariable=self.status, font=("Malgun Gothic", 14, "bold")).pack(side="left")
        self.saved = tk.StringVar(value="저장 안 됨")
        ttk.Label(bottom, textvariable=self.saved, foreground="#666").pack(side="right")
        self.refresh()
        self.entries["전표일자"].focus_set()
        # 글꼴에 따라 입력 칸 여섯 개가 980 보다 넓어지면 금액 칸이 잘린다. 필요한 만큼 창을 넓힌다.
        root.update_idletasks()
        root.geometry(f"{max(980, root.winfo_reqwidth() + 8)}x640")

    def total(self):
        return sum(r[5] for r in self.rows)

    def refresh(self):
        self.tree.delete(*self.tree.get_children())
        for i, r in enumerate(self.rows, 1):
            self.tree.insert("", "end", values=[i] + r[:5] + [f"{r[5]:,}"])
        self.status.set(f"건수 {len(self.rows)}건    합계 {self.total():,}원")
        kids = self.tree.get_children()
        if kids:
            self.tree.see(kids[-1])

    def add(self):
        vals = [self.entries[f].get().strip() for f in FIELDS]
        if not all(vals):
            messagebox.showwarning("입력 확인", "빈 칸이 있습니다. 여섯 칸을 모두 채워 주세요.")
            return False
        try:
            amount = int(vals[5].replace(",", "").replace("원", ""))
        except ValueError:
            messagebox.showwarning("입력 확인", "금액은 숫자로 넣어 주세요.")
            return False
        self.rows.append(vals[:5] + [amount])
        for f in FIELDS:
            self.entries[f].delete(0, "end")
        self.saved.set("저장 안 됨")
        self.refresh()
        self.entries["전표일자"].focus_set()
        return True

    def delete(self):
        idx = sorted((self.tree.index(i) for i in self.tree.selection()), reverse=True)
        for i in idx:
            del self.rows[i]
        if idx:
            self.saved.set("저장 안 됨")
        self.refresh()

    def clear(self):
        if self.rows and messagebox.askyesno("전체 지우기", "입력한 전표를 모두 지울까요?"):
            self.rows = []
            self.saved.set("저장 안 됨")
            self.refresh()

    def save(self):
        if not self.rows:
            messagebox.showinfo("저장", "저장할 전표가 없습니다.")
            return
        if not messagebox.askyesno("저장", f"{len(self.rows)}건, 합계 {self.total():,}원을 저장할까요?"):
            return
        name = "저장된전표_" + datetime.datetime.now().strftime("%Y%m%d_%H%M%S") + ".csv"
        with open(os.path.join(HERE, name), "w", newline="", encoding="utf-8-sig") as f:
            w = csv.writer(f)
            w.writerow(FIELDS)
            w.writerows(self.rows)
        self.saved.set("저장됨: " + name)


def selftest(out):
    """창을 보이지 않게 띄워 입력과 합계를 확인한다."""
    root = tk.Tk()
    root.withdraw()
    app = App(root)
    for vals in (["2026-11-02", "구매팀", "회의비", "샐러드 그린", "업무 협의 식대", "88000"],
                 ["2026-11-02", "인사팀", "복리후생비", "도시락 한끼", "야근 식대", "258,100"]):
        for f, v in zip(FIELDS, vals):
            app.entries[f].insert(0, v)
        assert app.add()
    ok = len(app.rows) == 2 and app.total() == 346100 and "346,100" in app.status.get()
    with open(out, "w", encoding="utf-8") as f:
        f.write(("OK " if ok else "FAIL ") + app.status.get() + f"  (python {sys.version.split()[0]}, Tk {root.tk.call('info', 'patchlevel')})")
    root.destroy()


if __name__ == "__main__":
    if len(sys.argv) > 2 and sys.argv[1] == "--selftest":
        selftest(sys.argv[2])
    else:
        r = tk.Tk()
        App(r)
        r.mainloop()
