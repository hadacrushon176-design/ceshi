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

var ZoneAD_45 = new CodeZoneAD("ZoneAD_45");
ZoneAD_45.ZoneID      = 45;
ZoneAD_45.ZoneWidth   = 0;
ZoneAD_45.ZoneHeight  = 0;
ZoneAD_45.ShowType    = 1;

var objAD = new ObjectAD();
objAD.ADID           = 93;
objAD.ADType         = 4;
objAD.ADName         = "百度在栏目小类页面的竖幅";
objAD.ImgUrl         = "";
objAD.ImgWidth       = 0;
objAD.ImgHeight      = 0;
objAD.FlashWmode     = 0;
objAD.ADIntro        = "<script type=\"text/javascript\"> \n\rcpro_client=\'yibeicpr\';\n\rcpro_cbd=\'#E6945D\'; \n\rcpro_cbg=\'#f7f7f7\'; \n\rcpro_ctitle=\'#F9603A\'; \n\rcpro_cdesc=\'#010121\'; \n\rcpro_curl=\'#FFFFFF\'; \n\rcpro_clink=\'#000000\'; \n\rcpro_flush=4; \n\rcpro_w=160; \n\rcpro_h=600; \n\rcpro_template=\'text_noframe_160_600\'; \n\r</script>\n\r<script language=\"JavaScript\" type=\"text/javascript\" src=\"http://cpro.baidu.com/cpro/ui/cp.js\"></script>";
objAD.LinkUrl        = "";
objAD.LinkTarget     = 1;
objAD.LinkAlt        = "";
objAD.Priority       = 1;
objAD.CountView      = 0;
objAD.CountClick     = 0;
objAD.InstallDir     = "/";
objAD.ADDIR          = "tui";
ZoneAD_45.AddAD(objAD);

ZoneAD_45.Show();
