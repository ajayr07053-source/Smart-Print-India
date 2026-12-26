"use client";
import { useParams } from "next/navigation";
import Link from "next/link";
import { PDFDocument } from "pdf-lib";
type PrintFile={file:File,pages:number};
export default function ShopOrder(){
 const params=useParams<{slug:string}>(); const slug=decodeURIComponent(params.slug||"").toLowerCase();
 const [items,setItems]=useState<PrintFile[]>([]); const [copies,setCopies]=useState(1);
 const [paper,setPaper]=useState("A4"); const [colour,setColour]=useState("bw");
 const [sides,setSides]=useState("single"); const [orientation,setOrientation]=useState("portrait");
 const [range,setRange]=useState(""); const [note,setNote]=useState(""); const [busy,setBusy]=useState(false);
 const pages=items.reduce((sum,x)=>sum+x.pages,0); const billPages=pages*copies; const total=billPages*5;
 const canSend=items.length>0&&!busy;
 async function choose(files:FileList|null){
  if(!files)return;setBusy(true);
  try{
   const next:PrintFile[]=[];
   for(const file of Array.from(files)){
    if(file.size>20*1024*1024)throw new Error(file.name+" 20 MB से बड़ी है।");
    if(file.type==="application/pdf"){
     const pdf=await PDFDocument.load(await file.arrayBuffer(),{ignoreEncryption:false});
     next.push({file,pages:pdf.getPageCount()});
    }else if(["image/jpeg","image/png","image/webp"].includes(file.type))next.push({file,pages:1});
    else throw new Error("केवल PDF, JPG, PNG या WEBP फाइल स्वीकार है।");
   }
   setItems(next);
  }catch(e){alert(e instanceof Error?e.message:"फाइल पढ़ी नहीं जा सकी।");setItems([]);}
  finally{setBusy(false);}
 }
 return <main className="shell">
  <header className="top"><Link className="brand" href="/">SMART <span>PRINT</span> INDIA</Link><span className="pill">दुकान QR: {slug}</span></header>
  <section className="hero"><div><div className="eyebrow">SHOP PRINT ORDER</div><h1>अपनी फाइल यहां अपलोड करें</h1><p>आपका ऑर्डर इसी QR वाली दुकान के लिए बनेगा। ग्राहक लॉगिन की जरूरत नहीं है।</p></div><div className="pricebox"><div className="muted">प्रति पेज कीमत</div><div className="price">₹5</div><strong>₹4 दुकान · ₹1 प्लेटफॉर्म</strong></div></section>
  <section className="section card"><h2>1. PDF या फोटो चुनें</h2><p className="muted">PDF पेज संख्या ब्राउज़र में पढ़ी जाएगी। फाइल अभी केवल इस डिवाइस पर चुनी गई है; सुरक्षित अपलोड सर्वर कनेक्शन के बाद सक्रिय होगा।</p><div className="field"><label>फाइलें (PDF / JPG / PNG / WEBP, अधिकतम 20 MB प्रति फाइल)</label><input type="file" accept="application/pdf,image/jpeg,image/png,image/webp" multiple onChange={e=>choose(e.target.files)}/></div>{busy&&<p>फाइल पढ़ी जा रही है…</p>}{items.map((x,i)=><div className="listitem" key={x.file.name+i}><span>{x.file.name}</span><b>{x.pages} पेज</b></div>)}</section>
  <section className="section card"><h2>2. प्रिंट विकल्प</h2><div className="formgrid">
   <div className="field"><label>कितनी कॉपी</label><input type="number" min="1" max="100" value={copies} onChange={e=>setCopies(Math.max(1,Math.min(100,Number(e.target.value)||1)))}/></div>
   <div className="field"><label>पेपर साइज</label><select value={paper} onChange={e=>setPaper(e.target.value)}><option>A4</option><option>A3</option><option>A5</option><option>Legal</option><option>Letter</option></select></div>
   <div className="field"><label>प्रिंट रंग</label><select value={colour} onChange={e=>setColour(e.target.value)}><option value="bw">ब्लैक एंड व्हाइट</option><option value="colour">कलर</option></select></div>
   <div className="field"><label>प्रिंट साइड</label><select value={sides} onChange={e=>setSides(e.target.value)}><option value="single">एक तरफ (Single)</option><option value="duplex">दोनों तरफ (Duplex)</option></select></div>
   <div className="field"><label>पेज दिशा</label><select value={orientation} onChange={e=>setOrientation(e.target.value)}><option value="portrait">Portrait</option><option value="landscape">Landscape</option></select></div>
   <div className="field"><label>विशेष पेज रेंज (जैसे 1-3,5)</label><input value={range} onChange={e=>setRange(e.target.value)} placeholder="खाली छोड़ें = सभी पेज"/></div>
   <div className="field full"><label>दुकान के लिए निर्देश (वैकल्पिक)</label><textarea rows={3} value={note} onChange={e=>setNote(e.target.value)} placeholder="उदाहरण: स्टेपल कर दें"/></div>
  </div></section>
  <section className="section card"><h2>3. अनुमानित बिल</h2><div className="list"><div className="listitem"><span>कुल दस्तावेज पेज</span><b>{pages}</b></div><div className="listitem"><span>कॉपी</span><b>{copies}</b></div><div className="listitem"><span>कुल प्रिंट पेज</span><b>{billPages}</b></div><div className="listitem"><span>अनुमानित कुल</span><b>₹{total}</b></div></div><button className="primary" disabled={!canSend} onClick={()=>alert("ऑर्डर सबमिशन अभी सक्रिय नहीं है। सुरक्षित स्टोरेज और Smart Print India सर्वर कनेक्शन पूरा होने के बाद यहां ऑर्डर भेजा जाएगा।")}>ऑर्डर भेजें (जल्द सक्रिय होगा)</button><p className="notice">अभी कोई फाइल अपलोड नहीं होती, ऑर्डर सेव नहीं होता और पेमेंट/प्रिंट शुरू नहीं होता। यह दुकान QR ऑर्डर फॉर्म का परीक्षण संस्करण है।</p></section>
  <footer className="footer"><Link href="/legal/terms">नियम</Link> · <Link href="/legal/privacy">गोपनीयता</Link> · <Link href="/legal/refunds">रिफंड नीति</Link></footer>
 </main>
}