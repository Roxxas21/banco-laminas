import json
import sys
from pathlib import Path
from PySide6.QtWidgets import QApplication, QMainWindow, QWidget, QVBoxLayout, QHBoxLayout, QLabel, QPushButton, QTableWidget, QTableWidgetItem, QMessageBox, QFileDialog, QLineEdit

ROOT = Path(__file__).resolve().parents[2]
CATALOG = ROOT / "database" / "catalog" / "catalog.json"

class MainWindow(QMainWindow):
    def __init__(self):
        super().__init__()
        self.setWindowTitle("Turf Key System — Administrador")
        self.resize(920, 580)
        self.setStyleSheet("""
        QWidget { background:#0b1220; color:#e5e7eb; }
        QLineEdit,QTableWidget { background:#111c2e; border:1px solid #26364d; padding:6px; }
        QPushButton { background:#2563eb; border:0; border-radius:6px; padding:9px; color:white; }
        """)
        self.data = self.load_data()
        root = QWidget()
        layout = QVBoxLayout(root)
        title = QLabel("TURF KEY SYSTEM  |  ADMINISTRADOR")
        title.setStyleSheet("font-size:22px;font-weight:700;padding:8px")
        layout.addWidget(title)
        self.search = QLineEdit()
        self.search.setPlaceholderText("Filtrar catálogo...")
        self.search.textChanged.connect(self.refresh)
        layout.addWidget(self.search)
        self.table = QTableWidget(0, 6)
        self.table.setHorizontalHeaderLabels(["ID","Fabricante ID","Família","Referência","Categoria","Ativo"])
        self.table.horizontalHeader().setStretchLastSection(True)
        layout.addWidget(self.table)
        row = QHBoxLayout()
        for label, callback in [("Recarregar", self.reload), ("Validar", self.validate), ("Exportar cópia", self.export)]:
            button = QPushButton(label)
            button.clicked.connect(callback)
            row.addWidget(button)
        layout.addLayout(row)
        self.setCentralWidget(root)
        self.refresh()

    def load_data(self):
        if not CATALOG.exists():
            return {"schema_version":1,"items":[]}
        return json.loads(CATALOG.read_text(encoding="utf-8"))

    def refresh(self):
        query = self.search.text().lower().strip()
        self.table.setRowCount(0)
        for item in self.data.get("items", []):
            vals = [item.get(k, "") for k in ("id","manufacturer_id","family","reference","category")]
            vals.append(item.get("active", False))
            if query and query not in " ".join(map(str, vals)).lower():
                continue
            r = self.table.rowCount()
            self.table.insertRow(r)
            for c, value in enumerate(vals):
                self.table.setItem(r,c,QTableWidgetItem(str(value)))

    def reload(self):
        try:
            self.data = self.load_data()
            self.refresh()
        except Exception as exc:
            QMessageBox.critical(self,"Erro",str(exc))

    def validate(self):
        errors, ids = [], set()
        for n, item in enumerate(self.data.get("items",[]),1):
            for key in ("id","manufacturer_id","family","reference","category","active"):
                if key not in item:
                    errors.append(f"Registro {n}: falta {key}")
            ident = item.get("id")
            if ident in ids:
                errors.append(f"ID duplicado: {ident}")
            ids.add(ident)
            if not isinstance(item.get("active"), bool):
                errors.append(f"Registro {n}: active deve ser booleano")
        QMessageBox.warning(self,"Validação","\\n".join(errors[:25])) if errors else QMessageBox.information(self,"Validação","Catálogo válido.")

    def export(self):
        filename, _ = QFileDialog.getSaveFileName(self,"Exportar catálogo","catalog.json","JSON (*.json)")
        if filename:
            Path(filename).write_text(json.dumps(self.data,ensure_ascii=False,indent=2),encoding="utf-8")
            QMessageBox.information(self,"Exportação","Cópia exportada.")

if __name__ == "__main__":
    app = QApplication(sys.argv)
    window = MainWindow()
    window.show()
    sys.exit(app.exec())
