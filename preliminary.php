<html lang="ro">
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Profile Page</title>
    <link rel="stylesheet" type="text/css" href="css/style_body.css">
    <link rel="stylesheet" type="text/css" href="css/style_preliminary.css">
    <link rel="stylesheet" type="text/css" href="css/style_table.css">
    <link rel="icon" href="images/students_league.ico">
</head>

<body>

<?php
include 'connection.php';
include 'nav_bar.php';
date_default_timezone_set("Europe/Bucharest");

$query = "SELECT COUNT(NumeCompetitie) nr_sporturi FROM sporturi";
$query_run = mysqli_query($connection, $query);
$nr_sporturi = mysqli_fetch_array($query_run);

for($index = 1; $index <= $nr_sporturi["nr_sporturi"]; $index++){
    if(isset($_POST['preliminary_sport_'.$index])) {
        $query = "SELECT NumeCompetitie FROM sporturi WHERE SportID ='".$index."'";
        $query_run = mysqli_query($connection, $query);
        $nume_competitie = mysqli_fetch_array($query_run);
    ?>

    <div class="container_title">
        <h1>Preliminarii <?php echo $nume_competitie["NumeCompetitie"]?></h1>
    </div>
    <div class="card">
        <h2>Top</h2>
     <?php
        $query = "SELECT E.NumeEchipa AS Echipa, ES.Puncte AS Puncte
                FROM echipe_sporturi ES
                JOIN echipe E ON E.EchipaID = ES.EchipaID
                WHERE ES.SportID = ".(int)$index."
                AND ES.TipFaza = 'Preliminarii'
                ORDER BY ES.Puncte DESC, E.NumeEchipa";
        $query_run = mysqli_query($connection, $query);
     $all_property = array();?>
        <table>
            <thead>
            <tr>
                <?php while ($property=mysqli_fetch_field($query_run)) {?>
                    <th> <?php echo $property->name;?> </th>
                    <?php array_push($all_property, $property->name);
                }?>
            </tr>
            </thead>

            <?php while ($row = mysqli_fetch_array($query_run)) {?>
                <tr>
                    <?php foreach ($all_property as $item) { ?>
                        <td> <?php echo $row[$item]; ?></td>
                        <?php
                    }?>
                </tr>
                <?php
            }?>
        </table>
    </div>

    <div class="container_title">
        <h1>Meciuri</h1>
    </div>

    <div id="container_preliminary">
    <?php
        $query = "SELECT COALESCE(E1.NumeEchipa, 'TBA') AS Echipa1,
                        COALESCE(E2.NumeEchipa, 'TBA') AS Echipa2, M.ScorEchipa1, M.ScorEchipa2
                FROM meciuri M
                JOIN sporturi S ON S.SportID = M.SportID
                LEFT JOIN echipe E1 ON E1.EchipaID = M.Echipa1ID
                LEFT JOIN echipe E2 ON E2.EchipaID = M.Echipa2ID
                JOIN faze F ON F.FazaID = M.FazaID
                WHERE S.NumeCompetitie = '".$nume_competitie["NumeCompetitie"]."' AND F.Nume = 'Preliminarii'";
        $query_run = mysqli_query($connection, $query);
        while($row = mysqli_fetch_array($query_run)){?>
            <?php
            $scor_echipa1 = $row["ScorEchipa1"] !== null ? $row["ScorEchipa1"] : "-";
            $scor_echipa2 = $row["ScorEchipa2"] !== null ? $row["ScorEchipa2"] : "-";
            $echipa1_castigatoare = $row["ScorEchipa1"] !== null && $row["ScorEchipa2"] !== null
                && $row["ScorEchipa1"] > $row["ScorEchipa2"];
            $echipa2_castigatoare = $row["ScorEchipa1"] !== null && $row["ScorEchipa2"] !== null
                && $row["ScorEchipa2"] > $row["ScorEchipa1"];
            ?>
            <div class="match">
                <div class="row">
                    <div class="team <?php if($echipa1_castigatoare) echo "winscore" ?>">
                        <h2 class="team_name"> <?php echo $row["Echipa1"]?></h2>
                    </div>
                    <div class="score <?php if($echipa1_castigatoare) echo "winscore" ?>">
                        <h2> <?php echo $scor_echipa1?></h2>
                    </div>
                </div>
                <div class="row">
                    <div class="team <?php if($echipa2_castigatoare) echo "winscore" ?>">
                        <h2 class="team_name"><?php echo $row["Echipa2"]?></h2>
                    </div>
                    <div class="score <?php if($echipa2_castigatoare) echo "winscore" ?>">
                        <h2><?php echo $scor_echipa2?></h2>
                    </div>
                </div>
            </div>
        <?php
        }?>
    </div>
    <?php
    }
}?>
</body>
</html>