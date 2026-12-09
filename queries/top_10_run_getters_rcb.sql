SELECT batsman, SUM(batsman_runs) AS total_runs FROM deliveries WHERE batting_team LIKE 'Royal Challengers Bangalore'
GROUP BY batsman ORDER BY SUM(batsman_runs) DESC LIMIT 10;