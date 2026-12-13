from PIL import Image
from pathlib import Path
import hashlib
out=Image.new('RGB',(1050,6*195),'#333333')
rows=[]
for i,p in enumerate(sorted(Path('listing').glob('*'))):
 for f in sorted(p.glob('*.png'))+list((Path('review')/p.name).glob('*.png')):
  a=Image.open(f);a.load()
  w,h=a.size
  assert sorted([w,h])==sorted({'iphone':[1320,2868],'ipad':[2064,2752],'tv':[1920,1080]}[p.name.split('-')[0]])
  rows.append(f'{f} {w}x{h} {a.mode} '+hashlib.sha256(f.read_bytes()).hexdigest())
  a.thumbnail((150,194));out.paste(a,(150*min(6,int(f.name[:2])-1),195*i))
out.crop((0,0,1050,195*(i+1))).save('contact.jpg',quality=90)
Path('manifest.txt').write_text('\n'.join(rows))
print(len(rows))
