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

var ZoneAD_17 = new CodeZoneAD("ZoneAD_17");
ZoneAD_17.ZoneID      = 17;
ZoneAD_17.ZoneWidth   = 0;
ZoneAD_17.ZoneHeight  = 0;
ZoneAD_17.ShowType    = 1;

var objAD = new ObjectAD();
objAD.ADID           = 141;
objAD.ADType         = 4;
objAD.ADName         = "推广包包";
objAD.ImgUrl         = "";
objAD.ImgWidth       = 0;
objAD.ImgHeight      = 0;
objAD.FlashWmode     = 0;
objAD.ADIntro        = "<table width=\"250\" height=\"110\" border=\"0\" cellpadding=\"0\" cellspacing=\"0\" bgcolor=\"f8f8f8\" style=\"border:1px solid #CCCCCC\">\n\r<tr>\n\r<td><table width=\"250\" border=\"0\" cellspacing=\"0\" cellpadding=\"3\">\n\r<tr>\n\r<td align=\"center\"><a href=\"http://tk.cn.yahoo.com/a/qvYjcAgESA%3D%3D\" target=\"_blank\"><img style=\"border:1px solid #efefef\" src=\"http://img08.taobao.com/bao/uploaded/i8/20071011/7c0/T1l_VaXaRBcJDtLBLX_p.jpg_sum.jpg\" width=\"80\" height=\"80\" border=\"0\" /><br />\n\r</a><span style=\"font-family: Tahoma;font-size: 14px;color: #FF0000;font-weight: bolder;\">58 元 </span></td>\n\r<td style=\"font-size:12px; line-height:130%\"><a href=\"http://tk.cn.yahoo.com/a/qvYjcAgESA%3D%3D\" target=\"_blank\">第一感超酷美少女图案手提包&热销女包<br />\n\r</a><font color=\"#666666\">第一感（新品上市）&超酷美少女图案手提包&热销女包</font></td>\n\r</tr>\n\r</table></td>\n\r</tr>\n\r</table>\n\r";
objAD.LinkUrl        = "";
objAD.LinkTarget     = 1;
objAD.LinkAlt        = "";
objAD.Priority       = 1;
objAD.CountView      = 0;
objAD.CountClick     = 0;
objAD.InstallDir     = "/";
objAD.ADDIR          = "tui";
ZoneAD_17.AddAD(objAD);

ZoneAD_17.Show();
