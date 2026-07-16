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

var ZoneAD_15 = new CodeZoneAD("ZoneAD_15");
ZoneAD_15.ZoneID      = 15;
ZoneAD_15.ZoneWidth   = 0;
ZoneAD_15.ZoneHeight  = 0;
ZoneAD_15.ShowType    = 1;

var objAD = new ObjectAD();
objAD.ADID           = 68;
objAD.ADType         = 4;
objAD.ADName         = "内页精彩推荐推荐专辑";
objAD.ImgUrl         = "";
objAD.ImgWidth       = 0;
objAD.ImgHeight      = 0;
objAD.FlashWmode     = 0;
objAD.ADIntro        = "<div align=\"center\">  <table width=\"758\" height=\"65\" border=\"1\" bordercolor=\"#E0DDDA\">\n\r    <tr>\n\r      <th height=\"45\" scope=\"col\"><a href=\"http://www.zbggw.com/sucai/pm/cxqd/chun/\"><img src=\"http://www.zbggw.com/sucai/UploadFiles_07/200601/20060111085103249.jpg\" alt=\"2007春天素材图片专辑\" name=\"aaaa\" width=\"110\" height=\"65\" border=\"0\"></a></th>\n\r      <td width=\"40\" scope=\"col\"><a href=\"http://www.zbggw.com/sucai/pm/cxqd/chun/\">春天图片专辑</a></td>\n\r      <th width=\"55\" scope=\"col\"><a href=\"http://www.zbggw.com/pic/\"><img src=\"http://www.zbggw.com/pic/UploadPhotos07/200703/20070301173324302_S.jpg\" alt=\"经典平面广告设计专辑\" name=\"aaaa\" width=\"110\" height=\"65\" border=\"0\"></a></th>\n\r      <td width=\"40\" scope=\"col\"><a href=\"http://www.zbggw.com/Soft/Special/love/\">经典广告欣赏</a></td>\n\r      <th width=\"55\" scope=\"col\"><a href=\"http://www.zbggw.com/Soft/Special/pig/\"><img src=\"http://www.zbggw.com/Soft/UploadSoftPic/200612/20061211110756197.jpg\" alt=\"可爱卡通猪图片专辑\" name=\"aaaa\" width=\"110\" height=\"65\" border=\"0\"></a></th>\n\r      <td width=\"40\" scope=\"col\"><a href=\"http://www.zbggw.com/Soft/Special/pig/\">卡通猪图片辑</a></td>\n\r      <td width=\"90\" scope=\"col\"><a href=\"http://www.zbggw.com/Soft/jc/tb/mm/\"><img src=\"http://www.zbggw.com/Soft/UploadSoftPic/200701/20070131214031455.jpg\" name=\"aaa\" width=\"110\" height=\"65\" border=\"0\"></a></td>\n\r      <td width=\"40\" scope=\"col\"><a href=\"http://www.zbggw.com/Soft/jc/tb/mm/\">矢量美女专辑</a></td>\n\r      <td width=\"90\" scope=\"col\"><a href=\"http://www.zbggw.com/Soft/jc/tb/fengjing/Index.html\"><img src=\"http://www.zbggw.com/Soft/UploadSoftPic/200701/20070117143155885.jpg\" alt=\"风景矢量图\" name=\"aaa\" width=\"110\" height=\"65\" border=\"0\"></a></td>\n\r      <td width=\"40\" scope=\"col\"><a href=\"http://www.zbggw.com/Soft/jc/tb/fengjing/\">风景矢量专辑</a></td>\n\r    </tr>\n\r  </table>\n\r</div>";
objAD.LinkUrl        = "";
objAD.LinkTarget     = 1;
objAD.LinkAlt        = "";
objAD.Priority       = 1;
objAD.CountView      = 0;
objAD.CountClick     = 0;
objAD.InstallDir     = "/";
objAD.ADDIR          = "tui";
ZoneAD_15.AddAD(objAD);

ZoneAD_15.Show();
