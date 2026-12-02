# Builds the homepage growth map SVG + timeline from real city coordinates
LON_MIN, LAT_MAX, K = -127.0, 56.5, 21.1
C = Math.cos(45 * Math::PI / 180)
proj = ->(lat, lon) { [((lon - LON_MIN) * C * K).round(1), ((LAT_MAX - lat) * K).round(1)] }
# id, name, label, year, lat, lon, label anchor, dx, dy
cities = [
  ['ottawa',    'Ottawa',        'Ottawa',        2014, 45.42, -75.70, 'end',   -14, -14],
  ['toronto',   'Toronto / GTA', 'Toronto / GTA', 2016, 43.65, -79.38, 'end',   -12,   6],
  ['vancouver', 'Vancouver',     'Vancouver',     2017, 49.28,-123.12, 'start',  14,   5],
  ['calgary',   'Calgary',       'Calgary',       2018, 51.05,-114.07, 'start',  14,  20],
  ['edmonton',  'Edmonton',      'Edmonton',      2020, 53.55,-113.49, 'start',  14,  -8],
  ['halifax',   'Halifax',       'Halifax',       2023, 44.65, -63.57, 'end',   -14,  24],
  ['windsor',   'Windsor',       'Windsor',       2024, 42.31, -83.04, 'start',  12,  20],
  ['denver',    'Denver',        'Denver',        2026, 39.74,-104.99, 'start',  14,   5],
  ['houston',   'Houston',       'Houston',       2026, 29.76, -95.37, 'start',  14,   5],
  ['montreal',  'Montreal',      'Montreal',      2026, 45.50, -73.57, 'start',  10, -14],
]
w = 1000; h = ((LAT_MAX - 27.0) * K).round
ox, oy = proj.(cities[0][4], cities[0][5])
out = []
out << %(<svg class="growth-svg" viewBox="0 0 #{w} #{h}" role="img" aria-label="Map of Envision offices across North America, growing outward from Ottawa since 2014">)
# graticule: soft curved parallels + meridians
out << %(  <g class="growth-graticule" aria-hidden="true">)
[30, 35, 40, 45, 50, 55].each do |lat|
  y = ((LAT_MAX - lat) * K).round(1)
  out << %(    <path d="M-40,#{(y + 26).round(1)} Q#{w / 2},#{(y - 26).round(1)} #{w + 40},#{(y + 26).round(1)}"/>)
end
[-120, -110, -100, -90, -80, -70].each do |lon|
  x = ((lon - LON_MIN) * C * K).round(1)
  bow = ((x - w / 2.0) * 0.08).round(1)
  out << %(    <path d="M#{(x - bow).round(1)},-20 Q#{(x + bow).round(1)},#{h / 2} #{(x - bow).round(1)},#{h + 20}"/>)
end
out << %(  </g>)
# arcs from Ottawa, in founding order
out << %(  <g class="growth-arcs" aria-hidden="true">)
cities.each_with_index do |c, i|
  next if i.zero?
  x, y = proj.(c[4], c[5])
  dx, dy = x - ox, y - oy
  dist = Math.hypot(dx, dy)
  # bow each arc "north" (perpendicular, towards smaller y)
  nx, ny = -dy / dist, dx / dist
  nx, ny = -nx, -ny if ny > 0
  bow = [dist * 0.22, 16].max
  cx = ((ox + x) / 2 + nx * bow).round(1); cy = ((oy + y) / 2 + ny * bow).round(1)
  out << %(    <path pathLength="1" style="--i:#{i}" d="M#{ox},#{oy} Q#{cx},#{cy} #{x},#{y}"/>)
end
out << %(  </g>)
# city points
cities.each_with_index do |c, i|
  x, y = proj.(c[4], c[5])
  cls = i.zero? ? 'growth-city growth-city--founding' : 'growth-city'
  out << %(  <a class="#{cls}" href="join.html#city-#{c[0]}" style="--i:#{i}" aria-label="#{c[1]}, since #{c[3]}">)
  out << %(    <circle class="growth-ring" cx="#{x}" cy="#{y}" r="10"/>) if i.zero?
  out << %(    <circle class="growth-dot" cx="#{x}" cy="#{y}" r="#{i.zero? ? 7 : 5.5}"/>)
  out << %(    <text x="#{(x + c[7]).round(1)}" y="#{(y + c[8]).round(1)}" text-anchor="#{c[6]}"><tspan class="growth-name">#{c[2]}</tspan><tspan class="growth-year" dx="6">#{c[3]}</tspan></text>)
  out << %(  </a>)
end
out << %(</svg>)
puts out.join("\n")
