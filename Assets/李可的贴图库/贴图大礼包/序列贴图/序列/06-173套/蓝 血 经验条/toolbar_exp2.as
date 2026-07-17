package 
{
    import flash.display.*;

    dynamic public class toolbar_exp2 extends MovieClip
    {
        public var mask_mc:MovieClip;
        public var enfFlash_mc:MovieClip;
        public var flash_mc:toolbar_exp1;

        public function toolbar_exp2()
        {
            addFrameScript(0, this.frame1, 66, this.frame67, 67, this.frame68);
            return;
        }// end function

        function frame1()
        {
            this.flash_mc.visible = false;
            this.enfFlash_mc.visible = false;
            return;
        }// end function

        function frame67()
        {
            return;
        }// end function

        function frame68()
        {
            stop();
            this.flash_mc.visible = false;
            this.enfFlash_mc.visible = false;
            return;
        }// end function

    }
}
