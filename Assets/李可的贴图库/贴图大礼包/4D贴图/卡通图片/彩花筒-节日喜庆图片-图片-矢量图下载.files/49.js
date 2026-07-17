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

var ZoneAD_49 = new CodeZoneAD("ZoneAD_49");
ZoneAD_49.ZoneID      = 49;
ZoneAD_49.ZoneWidth   = 0;
ZoneAD_49.ZoneHeight  = 0;
ZoneAD_49.ShowType    = 1;

var objAD = new ObjectAD();
objAD.ADID           = 126;
objAD.ADType         = 4;
objAD.ADName         = "psd文字位";
objAD.ImgUrl         = "";
objAD.ImgWidth       = 0;
objAD.ImgHeight      = 0;
objAD.FlashWmode     = 0;
objAD.ADIntro        = "<a href=\"http://tuku.zbggw.com/psd2007\" target=\"_blank\"><strong><font color=\"#FF0000\">3000页经典PSD源图欣赏</font></strong></a><br>\n\r<a href=\"http://ask.zbggw.com/\" target=\"_blank\"><strong>怎样才能做好平面设计？？</strong></a><br>\n\r<script type=\"text/javascript\"><!--\n\rgoogle_ad_client = \"pub-3695086524496905\";\n\rgoogle_ad_output = \"textlink\";\n\rgoogle_ad_format = \"ref_text\";\n\rgoogle_cpa_choice = \"CAAQ2OWNggIaCFHmh7n7nRRPKJDctIQB\";\n\rgoogle_ad_channel = \"\";\n\r//--></script>\n\r                              <script type=\"text/javascript\" src=\"http://pagead2.googlesyndication.com/pagead/show_ads.js\">\n\r                              </script>\n\r";
objAD.LinkUrl        = "";
objAD.LinkTarget     = 1;
objAD.LinkAlt        = "";
objAD.Priority       = 1;
objAD.CountView      = 0;
objAD.CountClick     = 0;
objAD.InstallDir     = "/";
objAD.ADDIR          = "tui";
ZoneAD_49.AddAD(objAD);

ZoneAD_49.Show();
