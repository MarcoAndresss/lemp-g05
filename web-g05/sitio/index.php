
<?php
function e($valor) {
    return htmlspecialchars(
        (string)$valor, ENT_QUOTES, 'UTF-8'
    );
}

$bebidas = [];
$error = false;

try {
    $pdo = require '/etc/lemp-g05/db.php';

    $sql = "SELECT b.id, b.nombre, b.origen,
                   c.nombre AS categoria
            FROM bebidas b
            INNER JOIN categorias c
            ON b.categoria_id = c.id
            ORDER BY b.nombre";

    $bebidas = $pdo->query($sql)->fetchAll();

} catch (PDOException $ex) {
    $error = true;
}
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1">
    <title>Sabores del Ecuador</title>
    <link rel="stylesheet" href="estilos.css">
</head>
<body>

<header>
    <p>ECUADOR | CULTURA Y TRADICION</p>
    <h1>Sabores del Ecuador</h1>
    <p>Bebidas que cuentan nuestra historia</p>
</header>

<main>
    <h2>Catalogo de bebidas ecuatorianas</h2>

    <p>Descubre la historia, el origen y las
       caracteristicas de nuestras bebidas tradicionales.</p>

    <?php if ($error): ?>
        <p class="aviso">
            Base de datos temporalmente no disponible.
        </p>
    <?php else: ?>

    <table>
        <thead>
            <tr>
                <th>Bebida</th>
                <th>Origen</th>
                <th>Categoria</th>
                <th>Informacion</th>
            </tr>
        </thead>
        <tbody>
        <?php foreach ($bebidas as $bebida): ?>
            <tr>
                <td><?= e($bebida['nombre']) ?></td>
                <td><?= e($bebida['origen']) ?></td>
                <td><?= e($bebida['categoria']) ?></td>
                <td>
                    <a class="boton"
                       href="detalle.php?id=<?= e($bebida['id']) ?>">
                       Ver detalle
                    </a>
                </td>
            </tr>
        <?php endforeach; ?>
        </tbody>
    </table>

    <?php endif; ?>

    <p>Contenido cultural e informativo.
       Consumo responsable, solo para adultos.</p>
</main>

<footer>
    Universidad Politecnica Salesiana |
    Administracion de Sistemas Operativos |
    Grupo 05
</footer>

</body>
</html>

