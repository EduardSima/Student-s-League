<html lang="ro">
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Tournament</title>
    <link rel="stylesheet" type="text/css" href="css/style_body.css">
    <link rel="stylesheet" type="text/css" href="css/tournament.css">
    <link rel="icon" href="images/students_league.ico">
</head>

<body>

<?php
include 'connection.php';
include 'nav_bar.php';

$sport_id = 0;
foreach ($_POST as $key => $value) {
    if (preg_match('/^tournament_sport_([0-9]+)$/', (string)$key, $matches)) {
        $sport_id = (int)$matches[1];
        break;
    }
}

$sport = null;
$bracket_error = null;
$bracket_rounds = array();
$team_count = 0;

if ($sport_id > 0) {
    $query = "SELECT SportID, NumeCompetitie FROM sporturi WHERE SportID = ".$sport_id;
    $query_run = mysqli_query($connection, $query);
    if ($query_run === false) {
        $bracket_error = 'Nu s-a putut incarca sportul selectat.';
    } else {
        $sport = mysqli_fetch_assoc($query_run);
    }

    if ($sport !== null && $bracket_error === null) {
        $query = "SELECT COUNT(DISTINCT EchipaID) AS NumarEchipe
                FROM echipe_sporturi
                WHERE SportID = ".$sport_id;
        $query_run = mysqli_query($connection, $query);
        if ($query_run === false) {
            $bracket_error = 'Nu s-au putut incarca echipele turneului.';
        } else {
            $team_count = (int)mysqli_fetch_assoc($query_run)["NumarEchipe"];
        }
    }

    if ($sport !== null && $bracket_error === null && $team_count > 0) {
        $query = "SELECT F.Nume AS Faza, E1.NumeEchipa AS Echipa1, E2.NumeEchipa AS Echipa2,
                        M.ScorEchipa1, M.ScorEchipa2
                FROM meciuri M
                JOIN faze F ON F.FazaID = M.FazaID
                LEFT JOIN echipe E1 ON E1.EchipaID = M.Echipa1ID
                LEFT JOIN echipe E2 ON E2.EchipaID = M.Echipa2ID
                WHERE M.SportID = ".$sport_id."
                AND F.Nume IN ('Optimi', 'Sferturi', 'Semifinale', 'Finala')
                ORDER BY M.MeciID";
        $query_run = mysqli_query($connection, $query);
        if ($query_run === false) {
            $bracket_error = 'Nu s-au putut incarca meciurile turneului.';
        } else {
            $matches_by_phase = array();
            while ($match = mysqli_fetch_assoc($query_run)) {
                $matches_by_phase[$match["Faza"]][] = $match;
            }

            $bracket_size = 2;
            while ($bracket_size < $team_count) {
                $bracket_size *= 2;
            }

            $round_count = 0;
            for ($round_matches = (int)($bracket_size / 2); $round_matches >= 1; $round_matches = (int)($round_matches / 2)) {
                if ($round_matches === 8) {
                    $phase_name = 'Optimi';
                } elseif ($round_matches === 4) {
                    $phase_name = 'Sferturi';
                } elseif ($round_matches === 2) {
                    $phase_name = 'Semifinale';
                } elseif ($round_matches === 1) {
                    $phase_name = 'Finala';
                } else {
                    $phase_name = 'Runda de '.($round_matches * 2);
                }

                $phase_matches = isset($matches_by_phase[$phase_name])
                    ? $matches_by_phase[$phase_name]
                    : array();
                $round_data = array(
                    'name' => $phase_name,
                    'match_count' => (int)$round_matches,
                    'matches' => array()
                );

                for ($match_index = 0; $match_index < $round_matches; $match_index++) {
                    $round_data["matches"][] = isset($phase_matches[$match_index])
                        ? $phase_matches[$match_index]
                        : null;
                }

                $bracket_rounds[] = $round_data;
                $round_count++;
            }
        }
    }
}
?>

<div class="container_title">
    <h1><?php echo $sport ? htmlspecialchars($sport["NumeCompetitie"], ENT_QUOTES, 'UTF-8').' - Turneu' : 'Turneu'; ?></h1>
</div>

<?php if ($sport_id === 0 || $sport === null) { ?>
    <p class="bracket-message">Selecteaza un sport din pagina turneelor.</p>
<?php } elseif ($bracket_error !== null) { ?>
    <p class="bracket-message"><?php echo htmlspecialchars($bracket_error, ENT_QUOTES, 'UTF-8'); ?></p>
<?php } elseif ($team_count === 0) { ?>
    <p class="bracket-message">Nu exista echipe alocate acestui sport.</p>
<?php } else {
    $bracket_size = 2;
    while ($bracket_size < $team_count) {
        $bracket_size *= 2;
    }
    $side_round_count = $round_count - 1;
    $column_template = $side_round_count > 0
        ? 'repeat('.$side_round_count.', minmax(150px, 1fr)) minmax(175px, 1.1fr) repeat('.$side_round_count.', minmax(150px, 1fr))'
        : 'minmax(175px, 1fr)';
    $round_columns = array();
    foreach ($bracket_rounds as $round_index => $round) {
        if ($round["match_count"] === 1) {
            $round_columns[] = array(
                'round_index' => $round_index,
                'match_indexes' => array(0),
                'grid_column' => $side_round_count + 1,
                'class' => 'bracket-round bracket-round-final'
            );
            continue;
        }

        $half_match_count = (int)($round["match_count"] / 2);
        for ($side = 0; $side < 2; $side++) {
            $match_indexes = array();
            $round_start = $side * $half_match_count;
            for ($match_index = $round_start; $match_index < $round_start + $half_match_count; $match_index++) {
                $match_indexes[] = $match_index;
            }

            $is_left = $side === 0;
            $round_columns[] = array(
                'round_index' => $round_index,
                'match_indexes' => $match_indexes,
                'grid_column' => $is_left
                    ? $round_index + 1
                    : (2 * $side_round_count) - $round_index + 1,
                'class' => 'bracket-round '.($is_left ? 'bracket-round-left' : 'bracket-round-right')
            );
        }
    }
?>
    <div class="bracket-scroll">
        <div class="bracket" style="--slot-count: <?php echo $bracket_size; ?>; grid-template-columns: <?php echo $column_template; ?>;">
            <?php foreach ($round_columns as $round_column) {
                $round = $bracket_rounds[$round_column["round_index"]];
            ?>
                <section class="<?php echo $round_column["class"]; ?>" style="grid-column: <?php echo $round_column["grid_column"]; ?>; grid-row: 1 / span <?php echo $bracket_size; ?>;">
                    <h2 class="round-title"><?php echo htmlspecialchars($round["name"], ENT_QUOTES, 'UTF-8'); ?></h2>
                    <?php foreach ($round_column["match_indexes"] as $match_index) {
                        $match = $round["matches"][$match_index];
                        $matches_per_side = max(1, (int)($round["match_count"] / 2));
                        $local_match_index = $match_index % $matches_per_side;
                        $grid_row = (int)round(
                            (($local_match_index + 0.5) * $bracket_size) / $matches_per_side
                        );
                        $team1 = $match && !empty($match["Echipa1"]) ? $match["Echipa1"] : 'TBA';
                        $team2 = $match && !empty($match["Echipa2"]) ? $match["Echipa2"] : 'TBA';
                        $score1 = $match && $match["ScorEchipa1"] !== null ? $match["ScorEchipa1"] : '-';
                        $score2 = $match && $match["ScorEchipa2"] !== null ? $match["ScorEchipa2"] : '-';
                        $team1_won = $match
                            && $match["ScorEchipa1"] !== null
                            && $match["ScorEchipa2"] !== null
                            && (int)$match["ScorEchipa1"] > (int)$match["ScorEchipa2"];
                        $team2_won = $match
                            && $match["ScorEchipa1"] !== null
                            && $match["ScorEchipa2"] !== null
                            && (int)$match["ScorEchipa2"] > (int)$match["ScorEchipa1"];
                    ?>
                        <article class="bracket-match" style="grid-row: <?php echo $grid_row; ?>;">
                            <div class="team-slot<?php echo $team1_won ? ' team-slot-winner' : ''; ?>">
                                <span><?php echo htmlspecialchars($team1, ENT_QUOTES, 'UTF-8'); ?></span>
                                <strong><?php echo htmlspecialchars((string)$score1, ENT_QUOTES, 'UTF-8'); ?></strong>
                            </div>
                            <div class="team-slot<?php echo $team2_won ? ' team-slot-winner' : ''; ?>">
                                <span><?php echo htmlspecialchars($team2, ENT_QUOTES, 'UTF-8'); ?></span>
                                <strong><?php echo htmlspecialchars((string)$score2, ENT_QUOTES, 'UTF-8'); ?></strong>
                            </div>
                        </article>
                    <?php } ?>
                </section>
            <?php } ?>
        </div>
    </div>
<?php } ?>

</body>
</html>
