require 'json'
require 'base64'
SITE = File.expand_path("../..", __dir__)  # repo root
OUT  = File.expand_path(__dir__)
require "fileutils"
FileUtils.mkdir_p("#{OUT}/thumbs")
js   = File.read("#{SITE}/script.js")

def thumb(src, size)
  key = src.gsub(/[^A-Za-z0-9]+/, '_') + "_#{size}.jpg"
  out = "#{OUT}/thumbs/#{key}"
  unless File.exist?(out)
    system('sips', '-Z', size.to_s, '-s', 'format', 'jpeg', '-s', 'formatOptions', '72', "#{SITE}/#{src}", '--out', out, out: File::NULL, err: File::NULL) or abort("thumb failed: #{src}")
  end
  IMGS[key] ||= "data:image/jpeg;base64," + Base64.strict_encode64(File.binread(out))
  key
end

IMGS = {}
items = []

# 1. Join collage (4:3 tiles, default center 22%, per-photo photoFocus)
photos = js[/const teamPhotos = \[(.*?)\];/m, 1].scan(/'(Photos[^']*)'/).flatten
focus = {}
js[/const photoFocus = \{(.*?)\n    \};/m, 1].scan(/'([^']+)':\s*(?:'([^']+)'|\{([^}]*)\})/).each do |path, str, obj|
  if str
    focus[path] = { pos: str }
  else
    focus[path] = { fit: obj.include?('fit: true'), zoom: obj[/zoom:\s*([\d.]+)/, 1], pos: obj[/pos:\s*'([^']+)'/, 1] || 'center top' }
  end
end
photos.each_with_index do |p, i|
  f = focus[p] || {}
  items << { id: "C#{i+1}", section: 'collage', where: 'Join a Team · city page photo collage',
             label: p.sub('Photos/Company Team Photos/', ''), aspect: '4 / 3',
             pos: f[:pos] || 'center 22%', fit: f[:fit], zoom: f[:zoom],
             custom: focus.key?(p), fresh: p.include?('/flare-'), img: thumb(p, 560) }
end

# 2. Join landing strip (≈4:3, 50% 40%)
join = File.read("#{SITE}/join.html")
strip = join[/<div class="join-landing-photos">(.*?)<\/div>/m, 1].scan(/src="([^"]+)"/).flatten
strip.each_with_index do |p, i|
  items << { id: "S#{i+1}", section: 'strip', where: 'Join a Team · photo strip at the top',
             label: p.sub('Photos/Company Team Photos/Join a Team Landing Photos/', ''), aspect: '271 / 203',
             pos: '50% 40%', img: thumb(p, 560) }
end

# 3. Team headshots (circles, per-photo pos/zoom/origin)
team = File.read("#{SITE}/team.html")
team.scan(/<img src="(Photos\/[^"?]+)(?:\?[^"]*)?" alt="([^"]+)"(?: style="([^"]*)")?>/).each_with_index.select { |(src, alt, _), _| alt.include?(' ') && !src.include?('Logo') }.each_with_index do |((src, alt, style), _), i|
  vars = (style || '').scan(/--photo-(pos|zoom|origin):\s*([^;]+);/).to_h
  items << { id: "T#{i+1}", section: 'team', where: 'Meet the Team · headshot circle', label: alt,
             shape: 'circle', aspect: '1 / 1', pos: vars['pos'] || '50% 50%',
             zoom: (vars['zoom'] || '1').strip, origin: vars['origin'] || '50% 50%',
             custom: !style.nil?, img: thumb(src, 420) }
end

# 4. City photos, four shapes each
order = js[/const cityOrder = \[(.*?)\];/m, 1].scan(/'(\w+)'/).flatten
city  = js.scan(/(\w+): {\s*name: '([^']*)',\s*photo: '([^']*)',(.*?)\n      },/m).map { |k, n, ph, rest| [k, [n, ph, rest[/bannerPos: '([^']*)'/, 1], rest[/bannerDesk: '([^']*)'/, 1]]] }.to_h
order.each do |k|
  name, ph, banner_pos, banner_desk = city[k]
  img = thumb(ph, 1100)
  label = ph.sub('Location Photos/', '')
  short = name.split(' ').first.gsub(/[^A-Za-z]/, '')
  [['BD', 'City page banner (desktop)', '1265 / 359', true],
   ['J',  'Join a Team city card',       '3 / 2',      false],
   ['BP', 'City page banner (phone)',    '375 / 240',  false]].each do |pre, where, aspect, wide|
    bpos = pre == 'BD' ? (banner_desk || banner_pos) : (pre == 'BP' ? banner_pos : nil)
    banner = !!bpos
    items << { id: "#{pre}-#{short}", section: 'city', city: name, where: where, label: label,
               aspect: aspect, pos: banner ? bpos : '50% 50%', custom: !!banner, wide: wide, img: img }
  end
end

# Stable key per photo + spot, so saved ticks survive renumbering when photos are added
items.each { |it| it[:key] = [it[:section], it[:where], it[:label]].join('|') }

template = File.read("#{OUT}/template.html")
html = template.sub('/*__DATA__*/[]') { JSON.generate(items) }.sub('/*__IMGS__*/{}') { JSON.generate(IMGS) }
File.write("#{OUT}/photo-crop-review.html", html)
counts = items.group_by { |it| it[:section] }.transform_values(&:size)
puts "items: #{items.size} #{counts}"
puts "size: #{(File.size("#{OUT}/photo-crop-review.html") / 1024.0 / 1024).round(2)} MB"
