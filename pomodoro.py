import tkinter as tk
from tkinter import messagebox


class PomodoroApp:
    WORK_SECONDS = 25 * 60
    BREAK_SECONDS = 5 * 60

    def __init__(self, root):
        self.root = root
        self.root.title("番茄钟")
        self.root.geometry("360x320")
        self.root.resizable(False, False)

        self.remaining = self.WORK_SECONDS
        self.running = False
        self.is_work = True
        self.pomodoro_count = 0
        self._after_id = None

        self._build_ui()
        self._update_display()

    def _build_ui(self):
        bg = "#2b2b2b"
        fg = "#e0e0e0"
        work_color = "#e74c3c"
        break_color = "#2ecc71"

        self.root.configure(bg=bg)

        # Mode label
        self.mode_var = tk.StringVar(value="工作中")
        tk.Label(
            self.root, textvariable=self.mode_var,
            font=("Microsoft YaHei", 16), bg=bg, fg=work_color
        ).pack(pady=(30, 5))

        # Timer display
        self.time_var = tk.StringVar()
        tk.Label(
            self.root, textvariable=self.time_var,
            font=("Consolas", 48, "bold"), bg=bg, fg=fg
        ).pack(pady=10)

        # Pomodoro count
        self.count_var = tk.StringVar(value="已完成: 0 个番茄")
        tk.Label(
            self.root, textvariable=self.count_var,
            font=("Microsoft YaHei", 12), bg=bg, fg="#888888"
        ).pack(pady=(0, 15))

        # Buttons
        btn_frame = tk.Frame(self.root, bg=bg)
        btn_frame.pack()

        btn_style = dict(
            font=("Microsoft YaHei", 12), width=8,
            relief="flat", cursor="hand2", bd=0
        )

        self.start_btn = tk.Button(
            btn_frame, text="开始", bg="#27ae60", fg="white",
            activebackground="#2ecc71", command=self._toggle, **btn_style
        )
        self.start_btn.grid(row=0, column=0, padx=8)

        tk.Button(
            btn_frame, text="重置", bg="#c0392b", fg="white",
            activebackground="#e74c3c", command=self._reset, **btn_style
        ).grid(row=0, column=1, padx=8)

        tk.Button(
            btn_frame, text="跳过", bg="#2980b9", fg="white",
            activebackground="#3498db", command=self._skip, **btn_style
        ).grid(row=0, column=2, padx=8)

    def _update_display(self):
        mins, secs = divmod(self.remaining, 60)
        self.time_var.set(f"{mins:02d}:{secs:02d}")
        self.count_var.set(f"已完成: {self.pomodoro_count} 个番茄")

        color = "#e74c3c" if self.is_work else "#2ecc71"
        self.mode_var.set("工作中" if self.is_work else "休息中")
        for widget in self.root.winfo_children():
            if isinstance(widget, tk.Label) and widget.cget("textvariable") == str(self.mode_var):
                widget.configure(fg=color)

    def _toggle(self):
        if self.running:
            self._pause()
        else:
            self._start()

    def _start(self):
        self.running = True
        self.start_btn.configure(text="暂停", bg="#f39c12")
        self._tick()

    def _pause(self):
        self.running = False
        self.start_btn.configure(text="开始", bg="#27ae60")
        if self._after_id:
            self.root.after_cancel(self._after_id)
            self._after_id = None

    def _tick(self):
        if not self.running:
            return
        if self.remaining <= 0:
            self._on_finish()
            return
        self.remaining -= 1
        self._update_display()
        self._after_id = self.root.after(1000, self._tick)

    def _on_finish(self):
        self.running = False
        self.start_btn.configure(text="开始", bg="#27ae60")
        if self.is_work:
            self.pomodoro_count += 1
            self.is_work = False
            self.remaining = self.BREAK_SECONDS
            messagebox.showinfo("番茄钟", "工作结束，休息一下吧！")
        else:
            self.is_work = True
            self.remaining = self.WORK_SECONDS
            messagebox.showinfo("番茄钟", "休息结束，继续加油！")
        self._update_display()

    def _reset(self):
        self._pause()
        self.is_work = True
        self.remaining = self.WORK_SECONDS
        self._update_display()

    def _skip(self):
        self._pause()
        if self.is_work:
            self.pomodoro_count += 1
        self.is_work = not self.is_work
        self.remaining = self.BREAK_SECONDS if not self.is_work else self.WORK_SECONDS
        self._update_display()


if __name__ == "__main__":
    root = tk.Tk()
    PomodoroApp(root)
    root.mainloop()
