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

var ZoneAD_10 = new CodeZoneAD("ZoneAD_10");
ZoneAD_10.ZoneID      = 10;
ZoneAD_10.ZoneWidth   = 0;
ZoneAD_10.ZoneHeight  = 0;
ZoneAD_10.ShowType    = 1;

var objAD = new ObjectAD();
objAD.ADID           = 41;
objAD.ADType         = 4;
objAD.ADName         = "我要啦统计";
objAD.ImgUrl         = "";
objAD.ImgWidth       = 0;
objAD.ImgHeight      = 0;
objAD.FlashWmode     = 0;
objAD.ADIntro        = "<a href=\"http://data.sh.com\" target=\"_blank\">带宽提供:SH生活网数据中心双线机房</a><br>\n\r<script language=\"javascript\" type=\"text/javascript\" src=\"http://js.users.51.la/1155844.js\"></script>\n\r<noscript><a href=\"http://www.51.la/?1155844\" target=\"_blank\"><img alt=\"我要啦免费统计\" src=\"http://img.users.51.la/1155844.asp\" style=\"border:none\" /></a></noscript><a target=blank href=tencent://message/?uin=29153492&Site=广告资料网&Menu=yes><img border=\"0\" SRC=http://wpa.qq.com/pa?p=1:29153492:1 alt=\"有事您说话啊\">QQ讨论群号4227045</a>\n\r<script language=\"javascript1.2\" src=\"http://sendimg.ivansms.com/ocx_text2.cer?mate=zbggw\" type=\"text/javascript\"></script>";
objAD.LinkUrl        = "";
objAD.LinkTarget     = 1;
objAD.LinkAlt        = "";
objAD.Priority       = 1;
objAD.CountView      = 0;
objAD.CountClick     = 0;
objAD.InstallDir     = "/";
objAD.ADDIR          = "tui";
ZoneAD_10.AddAD(objAD);

ZoneAD_10.Show();
