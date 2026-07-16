function ObjectAD() {
  /* Define Variables*/
  this.ADID        = 0;
  this.ADType      = 0;
  this.ADName      = "";
  this.ImgUrl      = "";
  this.ImgWidth    = 0;
  this.ImgHeight   = 0;
  this.FlashWmode  = 0;
  this.LinkUrl     = "";
  this.LinkTarget  = 0;
  this.LinkAlt     = "";
  this.Priority    = 0;
  this.CountView   = 0;
  this.CountClick  = 0;
  this.InstallDir  = "";
  this.ADDIR       = "";
}

function CodeZoneAD(_id) {
  /* Define Common Variables*/
  this.ID          = _id;
  this.ZoneID      = 0;

  /* Define Unique Variables*/

  /* Define Objects */
  this.AllAD       = new Array();
  this.ShowAD      = null;

  /* Define Functions */
  this.AddAD       = CodeZoneAD_AddAD;
  this.GetShowAD   = CodeZoneAD_GetShowAD;
  this.Show        = CodeZoneAD_Show;

}

function CodeZoneAD_AddAD(_AD) {
  this.AllAD[this.AllAD.length] = _AD;
}

function CodeZoneAD_GetShowAD() {
  if (this.ShowType > 1) {
    this.ShowAD = this.AllAD[0];
    return;
  }
  var num = this.AllAD.length;
  var sum = 0;
  for (var i = 0; i < num; i++) {
    sum = sum + this.AllAD[i].Priority;
  }
  if (sum <= 0) {return ;}
  var rndNum = Math.random() * sum;
  i = 0;
  j = 0;
  while (true) {
    j = j + this.AllAD[i].Priority;
    if (j >= rndNum) {break;}
    i++;
  }
  this.ShowAD = this.AllAD[i];
}

function CodeZoneAD_Show() {
  if (!this.AllAD) {
    return;
  } else {
    this.GetShowAD();
  }

  if (this.ShowAD == null) return false;
  document.write(this.ShowAD.ADIntro);
}

var ZoneAD_35 = new CodeZoneAD("ZoneAD_35");
ZoneAD_35.ZoneID      = 35;
ZoneAD_35.ZoneWidth   = 0;
ZoneAD_35.ZoneHeight  = 0;
ZoneAD_35.ShowType    = 1;

var objAD = new ObjectAD();
objAD.ADID           = 70;
objAD.ADType         = 4;
objAD.ADName         = "收藏";
objAD.ImgUrl         = "";
objAD.ImgWidth       = 0;
objAD.ImgHeight      = 0;
objAD.FlashWmode     = 0;
objAD.ADIntro        = "<SPAN style=\"BORDER-RIGHT: #d2d2d2 1px solid; PADDING-RIGHT: 3px; BORDER-TOP: #d2d2d2 1px solid; PADDING-LEFT: 3px; FONT-SIZE: 12px; PADDING-BOTTOM: 1px; MARGIN-LEFT: 10px; BORDER-LEFT: #d2d2d2 1px solid; CURSOR: pointer; COLOR: #355ed5; PADDING-TOP: 1px; BORDER-BOTTOM: #d2d2d2 1px solid\"><IMG style=\"VERTICAL-ALIGN: bottom\" alt=马上收藏此页以备以后寻找 src=\"http://www.zbggw.com/images/shoucang.jpg\" border=0><a href=\"http://www.zbggw.com/firefox\"><font color=\"#0000FF\">不怕病毒的浏览器！</font></a></SPAN><a href=\"javascript:window.external.AddFavorite(document.location.href,document.title)\" style=\"text-decoration:none;font-size:12px;font-weight:normal\"><SPAN style=\"BORDER-RIGHT: #d2d2d2 1px solid; PADDING-RIGHT: 3px; BORDER-TOP: #d2d2d2 1px solid; PADDING-LEFT: 3px; FONT-SIZE: 12px; PADDING-BOTTOM: 1px; MARGIN-LEFT: 10px; BORDER-LEFT: #d2d2d2 1px solid; CURSOR: pointer; PADDING-TOP: 1px; BORDER-BOTTOM: #d2d2d2 1px solid\"><font color=\"#FF6600\">点击收藏备用!</font></SPAN></a>";
objAD.LinkUrl        = "";
objAD.LinkTarget     = 1;
objAD.LinkAlt        = "";
objAD.Priority       = 1;
objAD.CountView      = 0;
objAD.CountClick     = 0;
objAD.InstallDir     = "/";
objAD.ADDIR          = "tui";
ZoneAD_35.AddAD(objAD);

ZoneAD_35.Show();
