# Builds the homepage growth map SVG (dotted North America + offices + arcs).
# Run: ruby tools/growth-map.rb > /tmp/map.svg, then replace the <svg class="growth-svg"> block in index.html.
LON_MIN, LAT_MAX, K = -131.0, 61.5, 18.86
C = Math.cos(45 * Math::PI / 180)
W = 1000
H = ((LAT_MAX - 24.0) * K).round
proj = ->(lat, lon) { [((lon - LON_MIN) * C * K).round(1), ((LAT_MAX - lat) * K).round(1)] }
unproj = ->(x, y) { [LAT_MAX - y / K, x / (C * K) + LON_MIN] }

# Simplified coastline (lon, lat) — continental Canada/US/northern Mexico within the map window
LAND = [
  [-140, 60], [-131, 57.5], [-130.5, 55], [-128.5, 52.5], [-127.8, 50.8], [-125.5, 49.5], [-124.6, 48.4],
  [-124.7, 47], [-124.1, 43.5], [-124.4, 42], [-124.2, 40.4], [-123.4, 38.6], [-122.5, 37.7], [-121.9, 36.6],
  [-121.3, 35.6], [-120.6, 34.6], [-118.4, 34], [-117.2, 32.7], [-116.6, 31.5], [-115.8, 30.3], [-114.6, 28.6],
  [-113.5, 26.5], [-112, 24.5], [-110, 23], [-106, 23], [-98, 23], [-97.8, 24.5], [-97.2, 26], [-97.4, 27.8],
  [-96.5, 28.4], [-95, 29.3], [-93.8, 29.7], [-92, 29.6], [-91, 29.2], [-89.4, 29], [-89.6, 30.2], [-88, 30.4],
  [-86.5, 30.4], [-85, 29.7], [-84, 30.1], [-82.8, 29], [-82.7, 27.8], [-81.8, 26.1], [-81, 25.2], [-80.4, 25.2],
  [-80, 26.8], [-80.6, 28.5], [-81.4, 30.4], [-81.1, 32], [-79.9, 32.8], [-78, 33.9], [-76.6, 34.7], [-75.5, 35.2],
  [-75.9, 36.9], [-75.1, 38.8], [-74, 40.5], [-72, 41], [-70, 41.6], [-70.6, 42.6], [-70.2, 43.7], [-68, 44.4],
  [-67, 44.8], [-66, 45.2], [-64.8, 45.4], [-64.3, 45.2], [-65.8, 43.8], [-64.4, 44.2], [-63.6, 44.6], [-61.5, 45.1],
  [-60, 45.9], [-60.4, 47], [-61.5, 45.9], [-62.6, 45.8], [-64.6, 46.4], [-64.8, 47.8], [-64.2, 48.8], [-65.5, 49.2],
  [-67.2, 49.3], [-68.6, 48.6], [-70, 47.6], [-69, 48.6], [-67, 49.4], [-64.5, 50.2], [-60, 50.2], [-57, 51.5],
  [-56, 52.8], [-57.5, 54.5], [-59.5, 55.4], [-61.5, 56.5], [-63, 58], [-70, 61], [-78, 62.5], [-77.5, 60],
  [-77.3, 57.5], [-76.6, 56], [-78.5, 54.8], [-78.9, 52.5], [-79.7, 51.3], [-80.6, 51.6], [-81.2, 52.3],
  [-82.3, 55.1], [-85, 55.3], [-88, 56.5], [-92.5, 57.2], [-94.5, 58.8], [-95, 62], [-140, 62]
]
NEWFOUNDLAND = [[-59.3, 47.6], [-59.4, 48.5], [-57.5, 50.6], [-55.6, 51.6], [-55.4, 49.6], [-53.5, 49.3],
                [-52.7, 47.6], [-53.5, 46.7], [-55.9, 47.1], [-56.2, 47.6]]
VANCOUVER_ISLAND = [[-128.4, 50.8], [-125.2, 50.3], [-123.3, 48.4], [-124.7, 48.6], [-126.6, 49.6]]
WATER = [
  [[-92.1, 46.7], [-90.4, 46.6], [-87.6, 46.5], [-84.7, 46.5], [-84.6, 46.9], [-85, 47.8], [-87.2, 48.8], [-89.3, 48.4], [-90.8, 47.3]],  # Superior
  [[-87.8, 42], [-87.2, 41.6], [-86.4, 42.4], [-86.2, 44.2], [-85.4, 45.3], [-85, 45.8], [-86.5, 45.8], [-87.6, 44.9], [-87.9, 43.2]],      # Michigan
  [[-84.7, 45.8], [-83.6, 45.9], [-81.7, 45.9], [-80.2, 45.3], [-80.6, 44.6], [-81.7, 44.8], [-82.4, 43.1], [-82.6, 43.7], [-83.4, 44.4], [-84.2, 45.6]], # Huron
  [[-83.4, 41.7], [-81.6, 41.5], [-79.8, 42.3], [-79.1, 42.8], [-80.5, 42.6], [-82.5, 42]],                                                # Erie
  [[-79.8, 43.3], [-79.2, 43.2], [-77.6, 43.3], [-76.2, 43.6], [-76.4, 44.1], [-77.6, 44], [-79.4, 43.7]],                               # Ontario
  [[-114.8, 31.8], [-113.1, 31.3], [-111.9, 29], [-110.5, 27.3], [-109.5, 25.5], [-110.5, 24.2], [-112, 26], [-113.3, 28.5], [-114.5, 30.6]] # Gulf of California
]

def inside?(pt, poly)
  x, y = pt
  c = false
  j = poly.size - 1
  poly.each_with_index do |(xi, yi), i|
    xj, yj = poly[j]
    c = !c if ((yi > y) != (yj > y)) && (x < (xj - xi) * (y - yi) / (yj - yi) + xi)
    j = i
  end
  c
end
land = ->(lat, lon) {
  p = [lon, lat]
  (inside?(p, LAND) || inside?(p, NEWFOUNDLAND) || inside?(p, VANCOUVER_ISLAND)) && WATER.none? { |w| inside?(p, w) }
}

# office cities: id, name, year, lat, lon, label anchor, dx, dy
cities = [
  ['ottawa',    'Ottawa',        2014, 45.42, -75.70, 'end',   -15, -16],
  ['toronto',   'Toronto / GTA', 2016, 43.65, -79.38, 'end',   -12,   6],
  ['vancouver', 'Vancouver',     2017, 49.28,-123.12, 'start',  14,   5],
  ['calgary',   'Calgary',       2018, 51.05,-114.07, 'start',  14,  20],
  ['edmonton',  'Edmonton',      2020, 53.55,-113.49, 'start',  14,  -8],
  ['halifax',   'Halifax',       2023, 44.65, -63.57, 'end',   -14,  27],
  ['windsor',   'Windsor',       2024, 42.31, -83.04, 'start',  12,  20],
  ['denver',    'Denver',        2026, 39.74,-104.99, 'start',  14,   5],
  ['houston',   'Houston',       2026, 29.76, -95.37, 'start',  14,   5],
  ['dallas',    'Dallas',        2026, 32.78, -96.80, 'start',  14,   5],
  ['montreal',  'Montreal',      2026, 45.50, -73.57, 'start',  10, -14],
  ['tampa',     'Tampa',         2026, 27.95, -82.46, 'start',  14,   5],
]
ox, oy = proj.(cities[0][3], cities[0][4])

out = []
out << %(<svg class="growth-svg" viewBox="0 0 #{W} #{H}" role="img" aria-label="Map of Envision offices across North America, growing outward from Ottawa since 2014">)
# smooth land silhouette: Catmull-Rom curve through the coastline points; lakes cut out (evenodd)
smooth = lambda do |poly|
  pts = poly.map { |lon, lat| proj.(lat, lon) }
  n = pts.size
  d = +"M#{pts[0][0]},#{pts[0][1]}"
  n.times do |i|
    p0, p1, p2, p3 = pts[(i - 1) % n], pts[i], pts[(i + 1) % n], pts[(i + 2) % n]
    c1 = [(p1[0] + (p2[0] - p0[0]) / 6.0).round(1), (p1[1] + (p2[1] - p0[1]) / 6.0).round(1)]
    c2 = [(p2[0] - (p3[0] - p1[0]) / 6.0).round(1), (p2[1] - (p3[1] - p1[1]) / 6.0).round(1)]
    d << "C#{c1[0]},#{c1[1]} #{c2[0]},#{c2[1]} #{p2[0]},#{p2[1]}"
  end
  d << 'Z'
end
land_d = ([LAND, NEWFOUNDLAND, VANCOUVER_ISLAND] + WATER).map { |p| smooth.(p) }.join
# soft edge: the land fades out towards the map borders instead of ending in straight cut lines
out << %(  <defs><radialGradient id="growth-fade" cx="0.5" cy="0.5" r="0.62"><stop offset="0.62" stop-color="#fff"/><stop offset="1" stop-color="#000"/></radialGradient>)
out << %(    <mask id="growth-mask" maskUnits="userSpaceOnUse" x="0" y="0" width="#{W}" height="#{H}"><rect width="#{W}" height="#{H}" fill="url(#growth-fade)"/></mask></defs>)
out << %(  <path class="growth-land" aria-hidden="true" mask="url(#growth-mask)" fill-rule="evenodd" d="#{land_d}"/>)
# arcs from Ottawa in founding order (+ a highlight copy of each, drawn on hover)
arcs_hl = []
out << %(  <g class="growth-arcs" aria-hidden="true">)
cities.each_with_index do |c, i|
  next if i.zero?
  x, y = proj.(c[3], c[4])
  dx, dy = x - ox, y - oy
  dist = Math.hypot(dx, dy)
  nx, ny = -dy / dist, dx / dist
  nx, ny = -nx, -ny if ny > 0
  bow = [dist * 0.22, 16].max
  cx = ((ox + x) / 2 + nx * bow).round(1); cy = ((oy + y) / 2 + ny * bow).round(1)
  out << %(    <path data-city="#{c[0]}" pathLength="1" style="--i:#{i}" d="M#{ox},#{oy} Q#{cx},#{cy} #{x},#{y}"/>)
  arcs_hl << %(    <path class="growth-arc-hl" data-city="#{c[0]}" pathLength="1" d="M#{ox},#{oy} Q#{cx},#{cy} #{x},#{y}"/>)
end
out << %(  </g>)
out << %(  <g class="growth-arcs-hl" aria-hidden="true">)
out.concat(arcs_hl)
out << %(  </g>)
cities.each_with_index do |c, i|
  x, y = proj.(c[3], c[4])
  cls = i.zero? ? 'growth-city growth-city--founding' : 'growth-city'
  out << %(  <a class="#{cls}" data-city="#{c[0]}" href="join.html#city-#{c[0]}" style="--i:#{i}" aria-label="#{c[1]}, since #{c[2]}">)
  out << %(    <circle class="growth-ring" cx="#{x}" cy="#{y}" r="10"/>) if i.zero?
  out << %(    <circle class="growth-dot" cx="#{x}" cy="#{y}" r="#{i.zero? ? 7 : 5.5}"/>)
  out << %(    <text x="#{(x + c[6]).round(1)}" y="#{(y + c[7]).round(1)}" text-anchor="#{c[5]}"><tspan class="growth-name">#{c[1]}</tspan><tspan class="growth-year" dx="6">#{c[2]}</tspan></text>)
  out << %(  </a>)
end
out << %(</svg>)
puts out.join("\n")
