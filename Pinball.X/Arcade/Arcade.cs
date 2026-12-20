using System;
using System.IO;
using System.IO.Ports;
using System.Drawing;
using System.Drawing.Drawing2D;
using System.Drawing.Text;
using System.Windows.Forms;

class Arcade : Form {
    const string cyan="#48F4EA", pink="#FF528F", gold="#FFDA61", white="#FFF5E8", soft="#BCB6E1";
    readonly SerialPort port = new SerialPort();
    readonly ComboBox ports = new ComboBox();
    readonly Button connect = new Button();
    readonly Timer timer = new Timer();
    string pending="", link="選擇序列埠後連線";
    DateTime last=DateTime.MinValue;
    int state,mode=1,ball,lives=3,seconds=180,evt,record,count,quit,maxLives=3;
    long score,best;
    int[] points={0,100,300,500};
    bool demo;
    string diagnostic = "";
    int stage = -1;
    Graphics g;
    static Color C(string hex){return ColorTranslator.FromHtml(hex);}

    Arcade(bool preview) {
        demo=preview;
        Text="NIGHT SHIFT   /   PINBALL   •   UART Arcade";
        ClientSize=new Size(1100,740);
        MinimumSize=new Size(790,570);
        StartPosition=FormStartPosition.CenterScreen;
        BackColor=C("#0A081C"); DoubleBuffered=true;
        var bar=new Panel{Dock=DockStyle.Top,Height=44,BackColor=C("#201B37")};
        Controls.Add(bar);
        var label=new Label{Text="UART    /    9600   8N1",ForeColor=C(soft),AutoSize=true,Left=14,Top=13};
        bar.Controls.Add(label);
        ports.SetBounds(175,10,100,24);
        ports.DropDownStyle=ComboBoxStyle.DropDownList;
        ports.DropDown+=delegate {RefreshPorts();};
        bar.Controls.Add(ports);
        connect.SetBounds(283,6,102,31);
        connect.FlatStyle=FlatStyle.Flat; connect.ForeColor=C(cyan);
        connect.Text="連線";
        connect.Click+=delegate{
            if(port.IsOpen){ClosePort("已中斷連線");return;}
            if(ports.SelectedItem==null){link="找不到序列埠";return;}
            try{
                port.PortName=ports.Text;
                port.BaudRate=9600;
                port.Open();
                pending=""; last=DateTime.MinValue; stage=-1; diagnostic="";
                link="等待 PB1 訊號"; connect.Text="中斷連線"; ports.Enabled=false;
            } catch(Exception){ClosePort("無法連線，請先關閉 PuTTY 並確認連接埠");}
        };
        bar.Controls.Add(connect);
        var hint=new Label{Left=402,Top=13,AutoSize=true,ForeColor=C(white)};
        bar.Controls.Add(hint);
        RefreshPorts();
        timer.Interval=40;
        timer.Tick+=delegate{
            if(port.IsOpen){
                try{
                    pending+=port.ReadExisting();
                    int n;
                    while((n=pending.IndexOf('\n'))>=0){
                        Parse(pending.Substring(0,n).Trim());
                        pending=pending.Substring(n+1);
                    }
                    if(pending.Length>256) pending="";
                    link=Live()?"已連線   /   "+port.PortName:"等待 PB1 訊號，請確認韌體與 RC6 → RXD";
                } catch(Exception){ClosePort("連線中斷，請重新連接");}
            }
            hint.Text=link+(Live()?diagnostic:""); Invalidate();
        };
        if(!demo) timer.Start();
        FormClosed+=delegate{timer.Stop();port.Dispose();};
    }
    bool Live(){return demo || (port.IsOpen && (DateTime.UtcNow-last).TotalSeconds<1.2);}
    void ClosePort(string message){
        try{port.Close();}catch(IOException){}
        ports.Enabled=true;connect.Text="連線";link=message;last=DateTime.MinValue;
    }
    void RefreshPorts(){
        string old=ports.Text;
        ports.Items.Clear();
        ports.Items.AddRange(SerialPort.GetPortNames());
        if(ports.Items.Count>0)ports.SelectedIndex=ports.Items.Contains(old)?ports.Items.IndexOf(old):
            (ports.Items.Contains("COM4")?ports.Items.IndexOf("COM4"):0);
    }

    // A partial, malformed or out-of-range frame never changes the visible game.
    bool Parse(string line){
        string[] f=line.Split(',');
        if(f.Length==6 && f[0]=="IO"){
            int x,sw,b,s,r;
            if(!int.TryParse(f[1],out x)||!int.TryParse(f[2],out sw)||
               !int.TryParse(f[3],out b)||!int.TryParse(f[4],out s)||
               !int.TryParse(f[5],out r)||x<0||x>255||sw<0||sw>1||
               b<0||b>31||s<0||s>4||r<0||r>3)return false;
            stage=s;
            diagnostic=String.Format("    X {0:000}    SW {1}    RB3 {2}    RB4 {3}    最近發球 {4}",
                x,sw,(b>>3)&1,(b>>4)&1,new[]{"無","開局","落球","得分回收"}[r]);
            return true;
        }
        if(f.Length!=16||f[0]!="PB1")return false;
        long[] v=new long[16];
        for(int i=1;i<16;i++)
            if(!long.TryParse(f[i],out v[i])||v[i]<0||v[i]>((i==9||i==10)?4294967295L:65535L))return false;
        if(v[1]>4||v[2]<1||v[2]>2||v[3]>3||v[4]>v[15]||v[6]>4||v[7]>1||v[8]>5||v[11]>1||v[15]>255)return false;
        state=(int)v[1];mode=(int)v[2];ball=(int)v[3];lives=(int)v[4];
        seconds=(int)v[5];evt=(int)v[6];record=(int)v[7];count=(int)v[8];
        score=v[9];best=v[10];quit=(int)v[11];
        for(int i=1;i<=3;i++)points[i]=(int)v[i+11];
        maxLives=(int)v[15];last=DateTime.UtcNow;return true;
    }

    void Rect(float x,float y,float w,float h,string col){
        using(var b=new SolidBrush(C(col)))g.FillRectangle(b,x,y,w,h);
    }
    void Line(float x,float y,float u,float v,string col,float width){
        using(var pen=new Pen(C(col),width))g.DrawLine(pen,x,y,u,v);
    }
    void Txt(string s,float x,float y,float size,string col,bool mono=false){
        using(var font=new Font(mono?"Consolas":"Microsoft JhengHei UI",size,FontStyle.Bold,GraphicsUnit.Pixel))
        using(var b=new SolidBrush(C(col)))
        using(var fmt=new StringFormat{Alignment=StringAlignment.Center,LineAlignment=StringAlignment.Center})
            g.DrawString(s,font,b,x,y,fmt);
    }
    // Five-column pixel lettering for the marquee.
    void Logo(string s,int y,int scale){
        string[] glyphs={"1E11111E101010","1F04040404041F","11191915131311","1E11111E11111E","0E11111F111111","1010101010101F","0E11111111110E","11111111110A04","1F10101E10101F","1E11111E141211","0F10101711110F","111B1515111111"};
        int x=550-(s.Length*6-1)*scale/2;
        foreach(char ch in s){
            int j="PINBALOVERGM".IndexOf(ch);
            if(j>=0)for(int r=0;r<7;r++){
                int row=Convert.ToInt32(glyphs[j].Substring(2*r,2),16);
                for(int c=0;c<5;c++)if((row&(16>>c))!=0){
                    int a=x+c*scale,b=y+r*scale;
                    Rect(a+4,b+7,scale,scale,"#9D2567");
                    Rect(a,b,scale,scale,r<3?white:(r<5?gold:"#FF9459"));
                }
            }
            x+=6*scale;
        }
    }
    void Card(int x,int y,int w,int h,string color,bool hot){
        Rect(x+6,y+7,w,h,"#08071B");
        Rect(x,y,w,h,hot?color:"#4D426E");
        int edge=hot?4:2;
        Rect(x+edge,y+edge,w-2*edge,h-2*edge,hot?"#262040":"#17142C");
        if(hot)Rect(x+14,y-3,60,9,color);
    }
    void Orb(float x,float y,int radius){
        using(var path=new GraphicsPath()){
            path.AddEllipse(x-radius,y-radius,2*radius,2*radius);
            using(var b=new PathGradientBrush(path)){
                b.CenterPoint=new PointF(x-radius*.38f,y-radius*.45f);
                b.CenterColor=Color.White;b.SurroundColors=new[]{C("#543B98")};
                g.FillPath(b,path);
            }
        }
        using(var p=new Pen(C(cyan),2))g.DrawArc(p,x-radius,y-radius,2*radius,2*radius,15,140);
    }
    void Scene(){
        g.SmoothingMode=SmoothingMode.AntiAlias;
        g.TextRenderingHint=TextRenderingHint.AntiAliasGridFit;
        using(var b=new LinearGradientBrush(new Rectangle(0,0,1100,696),C("#0C0B24"),C("#311442"),90f))
            g.FillRectangle(b,0,0,1100,696);
        for(int i=0;i<83;i++)Rect((i*373)%1099,48+(i*i*79)%443,i%3+1,2,i%4==0?pink:"#6B6096");
        for(int i=-10;i<=10;i++)Line(550+i*34,485,550+i*137,696,"#58316C",1);
        for(int i=0;i<10;i++)Line(0,485+i*i*3,1100,485+i*i*3,"#59316F",1);
        Rect(0,0,1100,49,"#100D25");
        Txt("NIGHT SHIFT   //   01",145,24,18,cyan,true);
        Txt("P I N B A L L    A R C A D E",550,24,16,soft,true);
        Txt(demo?"PREVIEW":(Live()?"●  ONLINE":"○  OFFLINE"),986,24,18,Live()?cyan:gold,true);
        string name=mode==1?"CLASSIC":"TIME ATTACK";
        string help="";
        if(!Live()||state==0){
            Logo("PINBALL",95,15);
            for(int j=0;j<2;j++){
                int x=100+470*j;
                bool hot=Live()&&(stage<0||stage>=2)&&mode==j+1;
                string col=j==0?cyan:pink;
                Card(x,289,430,190,col,hot);
                Txt(hot?"►  SELECTED  ◄":"0"+(j+1),x+215,323,18,hot?gold:soft,true);
                Txt(j==0?"CLASSIC":"TIME ATTACK",x+215,381,43,col,true);
                Txt(j==0?"經典模式   /   "+maxLives+" 條命":"計時模式   /   "+seconds+" 秒",x+215,437,21,white);
            }
            Orb(112,150,31);Orb(988,150,31);
            Txt(Live()?"BEST   "+best.ToString("D6"):"請選擇 COM 埠並按「連線」",550,551,26,gold,Live());
            help=!Live()?"等待遊戲連線":stage<0?"請確認已燒錄新版韌體":
                new[]{"放開按鈕，讓搖桿回到中央","◀   左推經典    /    右推計時   ▶",
                      "已選擇模式，請將搖桿回中","按下搖桿約 0.2 秒再放開，開始倒數","放開按鈕確認開始"}[stage];
        }else if(state==4){
            Txt(name,550,129,32,cyan,true);
            Txt(count.ToString(),550,314,264,gold,true);
            Txt("GET READY",550,480,48,white,true);
            help="準備發球    /    請讓發球通道保持暢通";
        }else if(state==3){
            Logo("GAME OVER",99,13);
            Txt(name+"   /   "+(quit==1?"QUIT":seconds==0?"TIME UP":"OUT OF LIVES"),550,252,25,soft,true);
            Txt(score.ToString("D6"),550,353,108,white,true);
            Txt("BEST   "+best.ToString("D6"),550,452,33,cyan,true);
            Txt(record==1?"★  NEW HIGH SCORE  ★":"FINAL SCORE",550,531,30,gold,true);
            help=count+" 秒後返回選單";
        }else{
            Txt(name,550,99,36,cyan,true);
            Card(78,150,600,215,cyan,true);
            Txt("S C O R E",378,191,22,soft,true);
            Txt(score.ToString("D6"),378,267,score>999999?70:106,gold,true);
            Txt("BEST   "+best.ToString("D6"),378,331,20,white,true);
            Card(708,150,315,215,pink,true);
            Txt(mode==1?"L I V E S":"T I M E",865,202,24,soft,true);
            if(mode==1){
                for(int i=0;i<maxLives;i++){
                    float x=865+(i-(maxLives-1)/2f)*77;
                    if(i<lives)Orb(x,278,29);else Txt("×",x,278,51,"#807694");
                }
            }else Txt(String.Format("{0:00}:{1:00}",seconds/60,seconds%60),865,276,73,seconds<=10?pink:white,true);
            for(int i=1;i<=3;i++){
                int x=78+(i-1)*320;
                Card(x,398,305,79,cyan,evt==i);
                Txt("0"+i+"   +"+points[i],x+152,438,29,evt==i?cyan:soft,true);
            }
            Txt(new[]{"準備中","遊戲進行中","等待彈珠回收","自動發球中"}[ball],325,554,32,white);
            Txt(evt==0?"---":evt==4?(mode==1?"BALL LOST  -1":"BALL LOST"):"+"+points[evt]+" POINTS!",766,554,31,evt==4?pink:gold,true);
            help="長按搖桿按鈕 2 秒結束遊戲";
        }
        Rect(0,623,1100,73,"#0C0B20");Rect(0,623,1100,2,pink);
        Txt(help,550,659,22,white);
    }
    protected override void OnPaint(PaintEventArgs e){
        base.OnPaint(e);g=e.Graphics;
        float z=Math.Min(ClientSize.Width/1100f,(ClientSize.Height-44)/696f);
        g.TranslateTransform((ClientSize.Width-1100*z)/2,44+(ClientSize.Height-44-696*z)/2);
        g.ScaleTransform(z,z);Scene();
    }
    [STAThread] static void Main(string[] args){
        Application.EnableVisualStyles();
        bool test=args.Length==1 && args[0]=="--test";
        using(var app=new Arcade(test)){
            if(!test){Application.Run(app);return;}
            if(app.Parse("PB1,1,2")||app.Parse("PB1,1,2,4,3,0,0,0,0,0,0,0,100,300,500,3"))Environment.Exit(2);
            if(!app.Parse("IO,128,0,0,3,0")||app.Parse("IO,256,0,0,3,0"))Environment.Exit(4);
            for(int s=0;s<=4;s++){
                if(!app.Parse("PB1,"+s+","+(s==2?2:1)+",3,2,"+(s==0?180:9)+",3,1,3,1500,1500,0,100,300,500,3"))Environment.Exit(3);
                using(var bmp=new Bitmap(1100,696))
                using(var gr=Graphics.FromImage(bmp)){app.g=gr;app.Scene();bmp.Save("preview"+s+".png",System.Drawing.Imaging.ImageFormat.Png);}
            }
        }
    }
}


