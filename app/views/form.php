<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Saisie d'une tournée</title>
</head>
<body>
    <h1>Formulaire</h1>

    <form action="/tournees" method="post">
        <table border="1">
            <tr>
                <td><label for="id_livreur">Livreur</label></td>
                <td>
                    <select name="id_livreur" id="id_livreur" required>
                        <option value="1">Rakoto Jean</option>
                        <option value="2">Randria Mamy</option>
                    </select>
                </td>
            </tr>
            <tr>
                <td><label for="id_moto">Moto</label></td>
                <td>
                    <select name="id_moto" id="id_moto" required>
                        <option value="1">1234 TBA</option>
                        <option value="2">5678 TBD</option>
                    </select>
                </td>
            </tr>
            <tr>
                <td><label for="id_zone">Zone</label></td>
                <td>
                    <select name="id_zone" id="id_zone" required>
                        <option value="1">Soarano → Analakely</option>
                        <option value="2">Soarano → Ivandry</option>
                    </select>
                </td>
            </tr>
            <tr>
                <td><label for="date_debut">Date et heure début</label></td>
                <td><input type="datetime-local" name="date_debut" id="date_debut" required></td>
            </tr>
            <tr>
                <td><label for="date_fin">Date et heure fin</label></td>
                <td><input type="datetime-local" name="date_fin" id="date_fin" required></td>
            </tr>
            <tr>
                <td><label for="frais_livraison">Recette (Ar)</label></td>
                <td><input type="number" step="0.01" min="0" name="frais_livraison" id="frais_livraison" required></td>
            </tr>
            <tr>
                <td><label for="montant_carburant">Carburant (Ar)</label></td>
                <td><input type="number" step="0.01" min="0" name="montant_carburant" id="montant_carburant" required></td>
            </tr>
        </table>
        <button type="submit">Enregistrer</button>
    </form>
</body>
</html>