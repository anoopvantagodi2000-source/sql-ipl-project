select d.bowling_team, sum(d.extra_runs) as total_extra_runs from deliveries d
inner join matches m on m.id = d.match_id where m.season = '2016'
group by d.bowling_team order by  total_extra_runs DESC;