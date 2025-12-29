<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="Default.aspx.vb" Inherits="convertidor_de_layout_ancho_fijo.layout_Safiro" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Convertidor TXT a Excel</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
</head>
<body>
    <form id="form1" runat="server">
      
    <div class="container mt-5">
        <h1 class="mb-4">Creación de layout para Safiro</h1>
        <input type="file" id="input-txt-file" accept=".txt" class="form-control mb-3"/>
        <button type="button" onclick="convertToExcel()" class="btn btn-primary">Convertir a Excel</button>
        <div id="progress" class="progress mt-3" style="display: none;">
            <div id="progress-bar" class="progress-bar progress-bar-striped" role="progressbar" style="width: 0;"></div>
        </div>
        <div id="notification" class="mt-3" style="display: none;">
            <div class="alert alert-success">Conversión completada. Tu descarga debería comenzar en breve.</div>
        </div>
    </div>

    <!-- Bootstrap JS y Popper.js -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/PapaParse/5.3.0/papaparse.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/xlsx/0.16.9/xlsx.full.min.js"></script>

    <script>
        function convertToExcel() {
            const fileInput = document.getElementById('input-txt-file');
            const file = fileInput.files[0];
            const progress = document.getElementById('progress');
            const progressBar = document.getElementById('progress-bar');
            const notification = document.getElementById('notification');

            if (file) {
                progress.style.display = 'block';  // Mostrar barra de progreso

                // Simular progreso
                let progressValue = 0;
                const progressInterval = setInterval(() => {
                    progressValue += 10;
                    if (progressValue > 100) {
                        clearInterval(progressInterval);
                    } else {
                        progressBar.style.width = progressValue + '%';
                    }
                }, 100);

                const reader = new FileReader();
                reader.onload = function (e) {
                    clearInterval(progressInterval);  // Detener la simulación del progreso
                    progressBar.style.width = '100%';  // Establecer el progreso a 100%

                    const content = e.target.result;
                    const lines = content.split('\n');
                    const data = lines.map(line => parseFixedWidth(line));
                    const worksheet = XLSX.utils.aoa_to_sheet(data);
                    const workbook = XLSX.utils.book_new();
                    XLSX.utils.book_append_sheet(workbook, worksheet, 'Hoja1');

                    // Obtener el nombre del archivo sin la extensión .txt
                    const fileNameWithoutExtension = file.name.replace(/\.txt$/, '');
                    const excelFileName = fileNameWithoutExtension + '.xlsx';

                    XLSX.writeFile(workbook, excelFileName);

                    progress.style.display = 'none';  // Ocultar barra de progreso
                    notification.style.display = 'block';  // Mostrar notificación
                };
                reader.readAsText(file);
            }
        }

        function parseFixedWidth(line) {
            const positions = [0, 1, 11, 21, 31, 45, 49, 74, 77, 82, 86, 87, 143, 146, 155, 224, 225, 227,245];
            const result = [];
            for (let i = 0; i < positions.length - 1; i++) {
                const item = line.substring(positions[i], positions[i + 1]).trim();
                result.push(item);
            }
            return result;
        }
    </script>
    </form>
</body>
</html>
