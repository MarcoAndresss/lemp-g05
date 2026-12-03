
<?php
function e($valor) {
    return htmlspecialchars(
        (string)$valor, ENT_QUOTES, 'UTF-8'
    );
}

$id = filter_input(INPUT_GET, 'id', FILTER_VALIDATE_INT);
$bebida = false;
$error = false;

if (!$id || $id < 1) {
    http_response_code(400);
} else {
    try {
        $pdo = require '/etc/lemp-g05/db.php';

        $sql = "SELECT b.*, c.nombre AS categoria
                FROM bebidas b
                INNER JOIN categorias c
                ON b.categoria_id = c.id
                WHERE b.id = :id";

        $consulta = $pdo->prepare($sql);
        $consulta->execute(['id' => $id]);
        $bebida = $consulta->fetch();

        if (!$bebida) {
            http_response_code(404);
        }

    } catch (PDOException $ex) {
        $error = true;
        http_response_code(503);
    }
}
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1">
    <title>Detalle | Sabores del Ecuador</title>
    <link rel="stylesheet" href="estilos.css">
</head>
<body>

<header>
    <h1>Sabores del Ecuador</h1>
    <p>Conoce nuestras bebidas tradicionales</p>
</header>

<main>
    <div class="tarjeta">

        <?php if ($error): ?>
            <h2>Base de datos no disponible</h2>

        <?php elseif (!$bebida): ?>
            <h2>Bebida no encontrada</h2>

        <?php else: ?>
            <h2><?= e($bebida['nombre']) ?></h2>

            <p><strong>Origen:</strong>
                <?= e($bebida['origen']) ?>
            </p>

            <p><strong>Categoria:</strong>
                <?= e($bebida['categoria']) ?>
            </p>

            <h3>Descripcion</h3>

            <p><?= e($bebida['descripcion']) ?></p>

        <?php endif; ?>

        <a class="boton" href="index.php">
            Volver al catalogo
        </a>
    </div>
</main>

<footer>
    Sabores del Ecuador | UPS | Grupo 05
</footer>

</body>
</html>
