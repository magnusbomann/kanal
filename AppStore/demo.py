from PIL import Image,ImageDraw
import math,random
f=open('demo/demo.m3u','w')
print('#EXTM3U',file=f)
for i,title in enumerate('Fjordlys TV|Varde TV|Kystbris TV|Vidda TV|Solrand|Havdis|Lys over tindane|Vintersundet|Morgenbreen|Isrosefall|Spor i havet S01E01|Spor i havet S01E02|Spor i havet S01E03'.split('|')):
 g='Live' if i<4 else 'Films' if i<10 else 'Series'
 url='http://127.0.0.1:8742/'
 print(f'#EXTINF:-1 tvg-logo="{url}{i}.png" group-title="{g}",{title}\n{url}{i}.'+('m3u8' if i<4 else 'mp4'),file=f)
 random.seed(i)
 a=Image.new('RGB',(900,1350));d=ImageDraw.Draw(a)
 c=['#fb8059','#54cdc1','#ebaf72','#a09bff'][i%4]
 d.rectangle((0,0,900,1350),fill=c)
 x=random.randint(240,660);d.ellipse((x-180,300,x+180,660),'#fff1ce')
 for j,col in enumerate(['#59789a','#254264','#102840']):
  d.polygon([(0,1350)]+[(x,random.randint(460,770)+160*j) for x in range(0,901,150)]+[(900,1350)],col)
 a.save(f'demo/{i}.png')
