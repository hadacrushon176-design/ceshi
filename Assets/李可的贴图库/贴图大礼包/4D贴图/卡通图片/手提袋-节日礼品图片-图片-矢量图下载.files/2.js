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

var ZoneAD_2 = new CodeZoneAD("ZoneAD_2");
ZoneAD_2.ZoneID      = 2;
ZoneAD_2.ZoneWidth   = 0;
ZoneAD_2.ZoneHeight  = 0;
ZoneAD_2.ShowType    = 1;

var objAD = new ObjectAD();
objAD.ADID           = 105;
objAD.ADType         = 4;
objAD.ADName         = "热点";
objAD.ImgUrl         = "";
objAD.ImgWidth       = 0;
objAD.ImgHeight      = 0;
objAD.FlashWmode     = 0;
objAD.ADIntro        = "<table borderColor=#ff9933 cellSpacing=0 cellPadding=0 width=750 bgColor=#ffffd2 border=0>\n\r    <tr>\n\r      <td><SPAN class=style1>[推荐]</SPAN><A href=\"http://www.zbggw.com/Soft/jc/Index.html\" target=\"_blank\"><FONT color=#ff0000>下载精选矢量图！</font></A></td>\n\r      <td><SPAN class=style3><FONT color=#1a801a>[</FONT></SPAN>注意<SPAN class=style3><FONT color=#1a801a>]</FONT><A href=\"http://tuku.zbggw.com/\" target=\"_blank\"><FONT color=#3333ff>设计没灵感？</font><FONT color=#ff0000>苦闷？？！为什么不看一下高手的作品？</A></SPAN></td>\n\r      <td><SPAN class=style5><FONT color=#ee6911>[</FONT><span class=\"style9\">服务</span><FONT color=#ee6911>]</FONT></SPAN><a href=\"http://zbggw.com/Soft/Index.html\">★网通用户点击这里访问</a> <a href=\"http://www.6disk.com/\" target=\"_blank\">免费网盘最大6G</a></td>\n\r    </tr>\n\r    <tr>\n\r      <td colspan=\"3\"><div align=\"center\"><div id=\'hasIE_level1\' style=\'background:#FFFFBB;display:none;width:100%;BORDER-top:1px double red;BORDER-BOTTOM:1px double red;\'> \n\r<div id=\'iewarning\' style=\'float:left;margin-top:2px;margin-left:3px;\'><img src=\'http://www.zbggw.com/images/safe.gif\' width=\"22\" height=\"20\" border=\'0\'></div><div id=\'closeimg\' style=\'float:right;margin-top:5px;margin-right:3px;\'><a href=\'javascript:closediv(\"hasIE_level1\");\' title=\'关闭提示\'><img src=\'http://www.zbggw.com/images/close0.jpg\' align=\'absmiddle\' border=\'0\'></a></div><div style=\'margin-top:2px;margin-bottom:2px;marign-left:4px;font-size:12px;color:#092E20\'>提示：您正在使用IE浏览器，浏览速度较慢，推荐您使用firefox高速浏览，远离病毒木马的侵扰！<a href=\'http://www.zbggw.com/firefox\' title=\'FireFox火狐浏览器2.0下载\' target=\'_blank\'><b><font color=blue>点击下载FireFox浏览器</b></a></font></div></div></div><div style=\'clear:both\'></div> \n\r<script type=\"text/javascript\"> \n\rvar hasIE_phone_home = 0; \n\rfunction writeCookie(name, value, hours){ \n\rvar expire = \"\"; \n\rif(hours != null){ \n\r  expire = new Date((new Date()).getTime() + hours * 360000000); \n\r  expire = \"; expires=\" + expire.toGMTString(); } \n\rdocument.cookie = name + \"=\" + escape(value) + expire;} \n\rfunction readCookie(name){ \n\rvar cookieValue = \"\"; \n\rvar search = name + \"=\"; \n\rif(document.cookie.length > 0){ \n\r  offset = document.cookie.indexOf(search); \n\r  if (offset != -1){ \n\r  offset += search.length; \n\r  end = document.cookie.indexOf(\";\", offset); \n\r  if (end == -1) end = document.cookie.length; \n\r  cookieValue = unescape(document.cookie.substring(offset, end))}} \n\rreturn cookieValue;} \n\rfunction hasIE_hasIE(){ \n\r  var ua = navigator.userAgent.toLowerCase(); \n\r  return ((ua.indexOf(\'msie\') != -1) && (ua.indexOf(\'opera\') == -1) && \n\r          (ua.indexOf(\'webtv\') == -1) && \n\r          (location.href.indexOf(\'seenIEPage\') == -1));} \n\rfunction hasIE_showOnlyLayer(whichLayer){ \n\rif (document.getElementById){var style2 = document.getElementById(whichLayer);} \n\relse if (document.all){var style2 = document.all[whichLayer];} \n\relse if (document.layers){var style2 = document.layers[whichLayer];} \n\rvar body = document.getElementsByTagName(\'body\'); \n\rbody[0].innerHTML = style2.innerHTML;} \n\rfunction hasIE_showLayer(whichLayer){ \n\rif (document.getElementById){var style2 = document.getElementById(whichLayer).style;style2.display = \"block\";} \n\relse if (document.all){var style2 = document.all[whichLayer].style;style2.display = \"block\";} \n\relse if (document.layers){var style2 = document.layers[whichLayer].style;style2.display = \"block\";}} \n\rfunction hasIE_moveAd(adid) { \n\rif (document.getElementById){var ad = document.getElementById(\'hasIE_ad\');var adloc = document.getElementById(adid);} \n\relse if (document.all){var ad = document.all[\'hasIE_ad\'];var adloc = document.all[adid];} \n\relse if (document.layers){var ad = document.layers[\'hasIE_ad\'];var adloc = document.layers[adid];} \n\radloc.innerHTML = ad.innerHTML;} \n\rfunction hasIE_hideAndShow(){ \n\rif (hasIE_hasIE()){hasIE_showLayer(\"hasIE_level1\"); \n\rif (hasIE_phone_home == 1)hasIE_phoneHome(\'getIE_pingimage1\');} \n\relse{if (hasIE_phone_home == 1)hasIE_phoneHome(\'getIE_pingimage0\');}} \n\rfunction hasIE_phoneHome(image){ \n\rif (document.getElementById){var img = document.getElementById(image);} \n\relse if (document.all){var img = document.all[image];} \n\relse if (document.layers){var img = document.layers[image];}} \n\rfunction hasIE_ContinueWithoutFF(){ \n\rif (location.href.indexOf(\'?\') != -1)location.href += \'&seenIEPage=1\';else location.href += \'?seenIEPage=1\';} \n\rfunction closediv(i){ \n\rwriteCookie(\"status\",\"showed24\",240);document.getElementById(i).style.display=\'none\';} \n\rif(document.referrer.indexOf(\"hao123\")==-1 && document.referrer.indexOf(\"hao222\")==-1){ \n\rif(readCookie(\"status\") != \"showed24\"){hasIE_hideAndShow();}} \n\rlastScrollY=0; \n\r</script></td>\n\r    </tr>\n\r  </table>";
objAD.LinkUrl        = "";
objAD.LinkTarget     = 1;
objAD.LinkAlt        = "";
objAD.Priority       = 1;
objAD.CountView      = 0;
objAD.CountClick     = 0;
objAD.InstallDir     = "/";
objAD.ADDIR          = "tui";
ZoneAD_2.AddAD(objAD);

ZoneAD_2.Show();
