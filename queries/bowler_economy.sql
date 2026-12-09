select bowler, round(((runs_conceded * 6.0) / total_legal_balls),3) as economy 
FROM(
    select 
    d.bowler,
    sum((d.total_runs - d.legbye_runs - d.bye_runs)) as runs_conceded,
    count(d.bowler) - (sum(case when wide_runs > 0 then 1 else 0 end)
    + sum(case when noball_runs > 0 then 1 else 0 end))  as total_legal_balls
    from  deliveries d 
    inner join matches m on
    m.id = d.match_id where season = '2015'
    group by bowler order by total_legal_balls
) order by economy limit 10;
