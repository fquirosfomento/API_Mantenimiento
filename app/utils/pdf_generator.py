from reportlab.lib import colors
from reportlab.lib.pagesizes import A4
from reportlab.lib.styles import getSampleStyleSheet, ParagraphStyle
from reportlab.lib.units import cm
from reportlab.platypus import SimpleDocTemplate, Paragraph, Spacer, Table, TableStyle, Image, PageBreak
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from datetime import datetime
import os

class PDFGenerator:
    def __init__(self, static_dir):
        self.static_dir = static_dir
        self.styles = getSampleStyleSheet()
        self.configure_styles()

    def configure_styles(self):
        """Configura los estilos del documento"""
        self.styles.add(ParagraphStyle(
            name='CustomTitle',
            parent=self.styles['Heading1'],
            fontSize=16,
            spaceAfter=30,
            alignment=1  # Centrado
        ))
        self.styles.add(ParagraphStyle(
            name='SectionHeader',
            parent=self.styles['Heading2'],
            fontSize=14,
            spaceBefore=20,
            spaceAfter=10
        ))
        # Usar el estilo 'Normal' existente en lugar de sobrescribirlo
        # (evita KeyError si ya está definido)
        if 'CustomNormal' not in self.styles:
            self.styles.add(ParagraphStyle(
                name='CustomNormal',
                parent=self.styles['Normal'],
                fontSize=11,
                spaceBefore=6,
                spaceAfter=6
            ))
        # Estilo para el nombre del instrumento en portada
        if 'InstrumentName' not in self.styles:
            self.styles.add(ParagraphStyle(
                name='InstrumentName',
                parent=self.styles['Heading1'],
                fontSize=22,
                leading=26,
                alignment=1,  # centrado
                spaceAfter=12
            ))

    def create_header(self, canvas, doc, logo_empresa_path=None, logo_propio_path=None, instrumento_name=None):
        """Crea el encabezado del documento con los logos y el título centrado"""
        width, height = A4
        # Logo empresa (izquierda)
        if logo_empresa_path and os.path.exists(logo_empresa_path):
            try:
                canvas.drawImage(logo_empresa_path, 1*cm, height-3*cm, width=4*cm, height=2*cm, preserveAspectRatio=True)
            except Exception:
                pass
        
        # Logo propio (derecha)
        if logo_propio_path and os.path.exists(logo_propio_path):
            try:
                canvas.drawImage(logo_propio_path, width-5*cm, height-3*cm, width=4*cm, height=2*cm, preserveAspectRatio=True)
            except Exception:
                pass

        # Texto centrado del encabezado con el nombre del instrumento
        try:
            canvas.setFont('Helvetica-Bold', 12)
            header_text = 'Informe de mantenimiento'
            if instrumento_name:
                header_text = f"Informe de mantenimiento estación {instrumento_name}"
            canvas.drawCentredString(width / 2.0, height - 2.9*cm, header_text)
        except Exception:
            pass

        # Línea separadora
        canvas.line(1*cm, height-3.5*cm, width-1*cm, height-3.5*cm)

    def create_footer(self, canvas, doc):
        """Crea el pie de página con el número de página y la fecha"""
        width, height = A4
        canvas.saveState()
        canvas.setFont('Helvetica', 9)
        fecha = datetime.now().strftime('%d/%m/%Y %H:%M')
        canvas.drawString(1*cm, 1*cm, f"Generado el: {fecha}")
        canvas.drawString(width-3*cm, 1*cm, f"Página {doc.page}")
        canvas.restoreState()

    def generate_pdf(self, data, output_path):
        """Genera el PDF con los datos del mantenimiento"""
        doc = SimpleDocTemplate(
            output_path,
            pagesize=A4,
            rightMargin=1*cm,
            leftMargin=1*cm,
            topMargin=3.5*cm,
            bottomMargin=2*cm
        )

        # Contenido del documento
        content = []

        # ------------------ PORTADA ------------------
        # Título grande en la portada
        content.append(Paragraph(f"INFORME DE MANTENIMIENTO", self.styles['CustomTitle']))
        # Nombre del instrumento destacado
        content.append(Paragraph(data.get('instrumento', ''), self.styles['InstrumentName']))

        # Información básica en portada
        info_portada = [
            ['Ticket:', data.get('ticket', '')],
            ['Instrumento:', data.get('instrumento', '')],
            ['Fecha del Ticket:', data.get('fecha_ticket', '')],
            ['Fecha de Informe:', data.get('fecha_realizacion', '')],
            ['Operarios:', ', '.join(data.get('operarios', []))],
            ['Fecha de creación PDF:', datetime.now().strftime('%d/%m/%Y %H:%M:%S')]
        ]

        t_portada = Table(info_portada, colWidths=[5*cm, 11*cm])
        t_portada.setStyle(TableStyle([
            ('FONTNAME', (0, 0), (-1, -1), 'Helvetica'),
            ('FONTSIZE', (0, 0), (-1, -1), 11),
            ('VALIGN', (0, 0), (-1, -1), 'TOP'),
            ('PADDING', (0, 0), (-1, -1), 6),
        ]))
        content.append(t_portada)
        content.append(Spacer(1, 12))

        # Lista de tareas solicitadas en la portada (solo nombres)
        tareas_nombres = [f"- {t.get('tarea', '')}" for t in data.get('tareas', [])]
        if tareas_nombres:
            content.append(Paragraph("Tareas solicitadas:", self.styles['SectionHeader']))
            for tname in tareas_nombres:
                content.append(Paragraph(tname, self.styles['CustomNormal']))

        content.append(Spacer(1, 12))

        # Intentar mostrar una fotografía general del instrumento
        general_photo = None
        # rutas a buscar relativas al static_dir
        try:
            # Nueva convención: portada/{instrumento}_general.jpg
            portada_file = os.path.join(self.static_dir, 'portada', f"{data.get('instrumento','')}_general.jpg")
            if os.path.exists(portada_file):
                general_photo = portada_file
            # fallback: buscar en fotos_informes/{instrumento}_{fecha}/ primera imagen
            if not general_photo:
                fotos_base = os.path.join(self.static_dir, 'fotos_informes')
                if os.path.isdir(fotos_base):
                    # buscar carpeta que empiece por instrumento_
                    prefix = f"{data.get('instrumento','')}_"
                    for entry in sorted(os.listdir(fotos_base)):
                        if entry.startswith(prefix):
                            sub = os.path.join(fotos_base, entry)
                            if os.path.isdir(sub):
                                # primera imagen válida
                                for fname in sorted(os.listdir(sub)):
                                    if fname.lower().endswith(('.png', '.jpg', '.jpeg')):
                                        general_photo = os.path.join(sub, fname)
                                        break
                        if general_photo:
                            break
        except Exception:
            general_photo = None

        if general_photo and os.path.exists(general_photo):
            try:
                img = Image(general_photo, width=16*cm, height=10*cm)
                content.append(Spacer(1, 10))
                content.append(img)
            except Exception:
                # si falla la imagen, la ignoramos silenciosamente
                pass

        # Forzar salto de página después de la portada
        content.append(PageBreak())

        # ------------------ PRIMERA PÁGINA (Solicitud y Mensajes) ------------------
        content.append(Paragraph("Solicitud", self.styles['SectionHeader']))
        content.append(Paragraph(data.get('solicitud', ''), self.styles['Normal']))
        content.append(Spacer(1, 8))
        content.append(Paragraph("Mensajes", self.styles['SectionHeader']))
        content.append(Paragraph(data.get('mensajes', ''), self.styles['Normal']))

        # Forzar que las tareas comiencen en la siguiente página
        content.append(PageBreak())

        # ------------------ PÁGINAS DE TAREAS ------------------
        content.append(Paragraph("Tareas Realizadas", self.styles['SectionHeader']))
        for idx, tarea in enumerate(data.get('tareas', []), 1):
            content.append(Paragraph(f"{idx}. {tarea.get('tarea', '')}", self.styles['CustomNormal']))
            content.append(Paragraph(tarea.get('texto', ''), self.styles['CustomNormal']))
            
            # Si hay fotos, las agregamos en una tabla
            if 'fotos' in tarea and tarea['fotos']:
                photo_data = []
                for i in range(0, len(tarea['fotos']), 2):
                    row = []
                    for j in range(2):
                        if i + j < len(tarea['fotos']):
                            try:
                                img = Image(tarea['fotos'][i + j], width=8*cm, height=6*cm)
                                row.append(img)
                            except Exception:
                                row.append('')
                        else:
                            row.append('')
                    photo_data.append(row)
                
                if photo_data:
                    photo_table = Table(photo_data, colWidths=[8.5*cm, 8.5*cm])
                    photo_table.setStyle(TableStyle([
                        ('ALIGN', (0, 0), (-1, -1), 'CENTER'),
                        ('VALIGN', (0, 0), (-1, -1), 'MIDDLE'),
                        ('PADDING', (0, 0), (-1, -1), 10),
                    ]))
                    content.append(photo_table)
            
            content.append(Spacer(1, 10))

        # Generar el documento
        def _draw_page(canvas, doc):
            # Usar las rutas de logo si se pasaron y el nombre del instrumento para el texto del encabezado
            instrumento_name = data.get('instrumento') if isinstance(data, dict) else None
            self.create_header(
                canvas,
                doc,
                logo_empresa_path=data.get('logo_empresa') if isinstance(data, dict) else None,
                logo_propio_path=data.get('logo_propio') if isinstance(data, dict) else None,
                instrumento_name=instrumento_name
            )
            self.create_footer(canvas, doc)

        doc.build(
            content,
            onFirstPage=_draw_page,
            onLaterPages=_draw_page
        )

        return output_path