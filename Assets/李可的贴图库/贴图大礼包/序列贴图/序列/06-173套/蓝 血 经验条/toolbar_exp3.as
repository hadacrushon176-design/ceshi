package 
{
    import flash.display.*;

    dynamic public class toolbar_exp3 extends MovieClip
    {

        public function toolbar_exp3()
        {
            addFrameScript(0, this.frame1, 38, this.frame39);
            return;
        }// end function

        function frame1()
        {
            return;
        }// end function

        function frame39()
        {
            if (this.parent != null)
            {
                this.parent.removeChild(this);
                stop();
            }
            return;
        }// end function

    }
}
