_ = function(p) return p; end


name = _('iPad DDI')


Description =
[[
Main Screen + iPad DDI
]]

--///////////////////////
--设置你的主屏幕分辨率
--///////////////////////

main_monitor_width = 3840
main_monitor_height = 2160

--///////////////////////
--设置你的副屏幕分辨率
--///////////////////////
sec_monitor_width = 2388
sec_monitor_width_end = 3840 + sec_monitor_width
sec_monitor_height = 1668

--///////////////////////
--DDI尺寸自动
--///////////////////////

DDI_bias = 20
DDI_width = (sec_monitor_width - DDI_bias * 2) / 2
DDI_height = DDI_width
DDI3_width = (sec_monitor_height - DDI_bias *2) / 2
DDI3_height = DDI3_width


--///////////////////////
--游戏画面主窗口显示在主屏幕
--///////////////////////

Viewports =
{
    Center =
    {
        x = 0;
        y = 0;
        width = 3840;
        height = 2160;
        viewDx = 0;
        viewDy = 0;
        aspect = 3840/2160;
    }
}



--///////////////////////
--iPad/副屏区域
--///////////////////////


function reconfigure_for_unit(unit_type)

    if unit_type == "A-10C" or unit_type == "A-10C_2" or unit_type == "AH-64D_BLK_II" or unit_type == "AV8BNA" then

        --///////////////////
        --A-10C
        --///////////////////
        LEFT_MFCD =
        {
            x = main_monitor_width + DDI_bias;
            y = (sec_monitor_height - DDI_height) / 2;
            width = DDI_height;
            height = DDI_height;
        }

        RIGHT_MFCD =
        {
            x = main_monitor_width + DDI_bias + DDI_height;
            y = (sec_monitor_height - DDI_height) / 2;
            width = DDI_height;
            height = DDI_height;
        }


        --///////////////////
        --FA-18C
        --///////////////////

        elseif unit_type == "FA-18C_hornet"  then

        LEFT_MFCD =
        {
            x = main_monitor_width + DDI_bias;
            y = 0;
            width = DDI3_width;
            height = DDI3_width;
        }


        RIGHT_MFCD =
        {
            x = sec_monitor_width_end - DDI_bias - DDI3_width;
            y = 0;
            width = DDI3_width;
            height = DDI3_width;
        }


        CENTER_MFCD =
        {
            x = main_monitor_width + sec_monitor_width / 2 - DDI3_width / 2;
            y = DDI3_height;
            width = DDI3_width;
            height = DDI3_width;
        }

        --///////////////////
        --F-16C
        --///////////////////

        elseif unit_type == "F-16C_50" then

        LEFT_MFCD =
        {
            x = main_monitor_width;
            y = 0;
            width = (sec_monitor_width - 500) / 2;
            height = (sec_monitor_width - 500) / 2;
        }


        RIGHT_MFCD =
        {
            x = sec_monitor_width_end - (sec_monitor_width - 500) / 2;
            y = 0;
            width = (sec_monitor_width - 500) / 2;
            height = (sec_monitor_width - 500) / 2;
        }


        EHSI =
        {
            x = main_monitor_width + (sec_monitor_width - (sec_monitor_height - sec_monitor_width / 2)) / 2;
            y = sec_monitor_width / 2;
            width = sec_monitor_height - sec_monitor_width / 2;
            height = sec_monitor_height - sec_monitor_width / 2;
        }

        --///////////////////
        --F-14/BU
        --///////////////////


        elseif unit_type == "F-14A-135-GR" or unit_type == "F-14BU" then

        --///////////////////
        --F-14/BU前座
        --///////////////////

        F14_HSD =
        {
            x = main_monitor_width + DDI_bias;
            y = (sec_monitor_height - DDI_height) / 2;
            width = DDI_height;
            height = DDI_height;
        }

        F14_VDI =
        {
            x = main_monitor_width + DDI_bias + DDI_height;
            y = (sec_monitor_height - DDI_height) / 2;
            width = DDI_height;
            height = DDI_height;
        }

        --///////////////////
        --F-14/BU后座
        --///////////////////

        F14_DDD =
        {
            x = main_monitor_width + DDI_bias;
            y = (sec_monitor_height - DDI_height) / 2;
            width = DDI_height;
            height = DDI_height;
        }


        F14_TID =
        {
            x = main_monitor_width + DDI_bias;
            y = (sec_monitor_height - DDI_height) / 2;
            width = DDI_height;
            height = DDI_height;
        }



        --///////////////////
        --JF-17
        --///////////////////

        elseif unit_type == "JF-17" then

        LEFT_MFCD =
        {
            x = main_monitor_width + DDI_bias;
            y = (sec_monitor_height - DDI_height) / 2;
            width = DDI_height;
            height = sec_monitor_height;
        }

        RIGHT_MFCD =
        {
            x = main_monitor_width + DDI_bias + DDI_height;
            y = (sec_monitor_height - DDI_height) / 2;
            width = DDI_height;
            height = sec_monitor_height;
        }


    end

end

--///////////////////////
--UI置于主屏幕
--///////////////////////

UIMainView = Viewports.Center
GU_MAIN_VIEWPORT = Viewports.Center