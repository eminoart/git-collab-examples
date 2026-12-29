{
const get=k=>{try{return localStorage.getItem('gc-'+k)}catch{return null}},set=(k,v)=>{try{localStorage.setItem('gc-'+k,v)}catch{}};
// YOUR-ID를 내 GitHub 사용자 이름으로 바꿔 보여 준다(이 브라우저에만 저장)
const spots=[];
const walk=document.createTreeWalker(document.body,NodeFilter.SHOW_TEXT);
while(walk.nextNode()){const n=walk.currentNode;if(n.data.includes('YOUR-ID')&&n.parentElement.closest('.b pre,details pre'))spots.push([n,n.data])}
const show=v=>spots.forEach(([n,t])=>n.data=v?t.replaceAll('YOUR-ID',v):t);
const inp=document.getElementById('gid');
const clean=v=>v.trim().replace(/^@/,'').replace(/[^A-Za-z0-9-]/g,'').slice(0,39);
const saved=clean(get('id')||'');show(saved);
if(inp){inp.value=saved;inp.addEventListener('input',()=>{const v=clean(inp.value);set('id',v);show(v)})}
document.addEventListener('click',async e=>{const b=e.target.closest('.b button');if(!b)return;
 const pre=b.closest('.b').querySelector('pre'),ls=[...pre.querySelectorAll('.l')];
 const text=(ls.length?ls.map(x=>x.textContent).join('\n'):pre.textContent.replace(/\n$/,''))+(ls.length?'':'\n');
 try{await navigator.clipboard.writeText(text);b.textContent='복사했습니다'}
 catch{const r=document.createRange();r.selectNodeContents(pre);const s=getSelection();s.removeAllRanges();s.addRange(r);b.textContent='선택했습니다'}
 setTimeout(()=>b.textContent='복사',1500)});
const ticks=[...document.querySelectorAll('.tick input')];
const paint=t=>document.querySelector('.toc a[href="#'+t.dataset.s+'"]')?.classList.toggle('ok',t.checked);
ticks.forEach(t=>{const k=t.dataset.c+'-'+t.dataset.s;t.checked=get(k)==='1';paint(t);t.addEventListener('change',()=>{set(k,t.checked?'1':'');paint(t)})});
document.querySelectorAll('.pg').forEach(p=>{const ids=p.dataset.ids.split(' '),n=ids.filter(i=>get(p.dataset.c+'-'+i)==='1').length;
 p.textContent=n===ids.length?'다 마쳤습니다':n?`${ids.length}단계 중 ${n}단계`:`${ids.length}단계`;p.classList.toggle('done',n===ids.length)});
}
