;@region OSD
imagePlay :=				A_IsCompiled ? A_ScriptFullPath ", 209" : A_ScriptDir ".\resources\play.png"
imagePause :=				A_IsCompiled ? A_ScriptFullPath ", 210" : A_ScriptDir ".\resources\pause.png"
imageNext :=				A_IsCompiled ? A_ScriptFullPath ", 211" : A_ScriptDir ".\resources\next.png"
imagePrevious :=			A_IsCompiled ? A_ScriptFullPath ", 212" : A_ScriptDir ".\resources\previous.png"
imageMute :=				A_IsCompiled ? A_ScriptFullPath ", 213" : A_ScriptDir ".\resources\mute.png"
imageUnmute :=				A_IsCompiled ? A_ScriptFullPath ", 214" : A_ScriptDir ".\resources\unmute.png"
IconStop :=					A_IsCompiled ? A_ScriptFullPath ", 215" : A_ScriptDir ".\resources\stop.png"
IconMinus :=				A_IsCompiled ? A_ScriptFullPath ", 216" : A_ScriptDir ".\resources\minus.png"
IconPlus :=					A_IsCompiled ? A_ScriptFullPath ", 217" : A_ScriptDir ".\resources\plus.png"

Global OSDGeneral           := OSDCustom()
OSDGeneral.Monitor 	        := 1
OSDGeneral.RowGap			:= 5
OSDGeneral.MinWidth         := 160
OSDGeneral.MarginX          := 8
OSDGeneral.MarginY          := 5
OSDGeneral.Position         := "x0.95 y0.90"
OSDGeneral.TimeOut          := 1800
OSDGeneral.Opacity          := 255
OSDGeneral.FontSize         := 9
OSDGeneral.FontName         := "Segoe UI"

Global OSDVolume			:= OSDCustom()
OSDVolume.Monitor			:= 1
OSDVolume.RowGap			:= 5
OSDVolume.MinWidth			:= 160
OSDVolume.MarginX			:= 8
OSDVolume.MarginY			:= 5
OSDVolume.Position			:= "x0.95 y0.90"
OSDVolume.TimeOut			:= 1800
OSDVolume.Opacity			:= 255
OSDVolume.FontSize			:= 9
OSDVolume.FontName			:= "Segoe UI"
OSDVolume.ProgressFgLight	:= "9333EA"
OSDVolume.ProgressBgLight	:= "bbadc7"
OSDVolume.ProgressFgDark	:= "9333EA"
OSDVolume.ProgressBgDark	:= "5A2A85"
OSDVolume.FontName			:= "Segoe UI"

OSD_General(image, label){
    Global OSD_General
    if OSDGeneral.IsVisible{
        try OSDGeneral.UpdateImageObject( generalimage, image)
        OSDGeneral.UpdateTextObject( generallabel, label, 2000)
        return
    }

    try OSDVolume.Destroy()

    OSDGeneral.ClearCells()
    OSDGeneral.SetCellImage( 1, 1, App.Icon, "Left", 12)
    OSDGeneral.SetCellText( 1, 1, App.Name, "Center", {FontSize: 7, FontWeight: 300},2)
    try Global generalimage := OSDGeneral.SetCellImage( 1, 2, image, "Center", 60, 2, 1)
    Global generallabel := OSDGeneral.SetCellText( 1, 3, label, "Center", {FontSize: 8, FontWeight: 800}, 2, 2)
    OSDGeneral.SetCellText( 2, 4, " ", "Center", {FontSize: 1})

    OSDGeneral.Show()
}

OSD_Volume(value, label){
    Global OSDVolume
    if OSDVolume.IsVisible{
        OSDVolume.UpdateTextObject(volumelabel, label)
        OSDVolume.UpdateProgressObject(volumeprogress,value)
        OSDVolume.UpdateTextObject(volumevalue, value, 2000)
        return
    }

    try OSDGeneral.Destroy()

    OSDVolume.ClearCells()
    OSDVolume.SetCellImage( 1, 1, App.Icon, "Left", 12)
    OSDVolume.SetCellText( 1, 1, App.Name, "Center", {FontSize: 7, FontWeight: 300},2)
    Global volumevalue := OSDVolume.SetCellText( 1, 2, value, "Center", {FontName: "Calibri", FontSize: 24, FontWeight: 700}, 1, 2)
    Global volumeprogress := OSDVolume.SetCellProgress( 1, 3, value, "Center",, 2, 1)
    Global volumelabel := OSDVolume.SetCellText( 1, 4, label, "Center", {FontSize: 8, FontWeight: 800}, 2, 2)
    OSDVolume.SetCellText( 1, 5, " ", "Center", {FontSize: 1, FontWeight: 300})

    OSDVolume.Show()
}

Global OSDGeneralSlim           := OSDCustom()
OSDGeneralSlim.Monitor 	        := 1
OSDGeneralSlim.RowGap			:= 25
OSDGeneralSlim.MarginX          := 10
OSDGeneralSlim.MarginY          := 8
OSDGeneralSlim.Position         := "x0.95 y0.93"
OSDGeneralSlim.TimeOut          := 1800
OSDGeneralSlim.Opacity 			:= 255
OSDGeneralSlim.FontSize         := 8
OSDGeneralSlim.FontWeight 		:= 700
;OSDGeneralSlim.BgColorDark		:= "272525"
;OSDGeneralSlim.BgColorDark		:= "535151"
OSDGeneralSlim.FontName         := "Segoe UI"

Global OSDVolumeSlim			:= OSDCustom()
OSDVolumeSlim.Monitor 				:= 1
;OSDVolumeSlim.RowGap				:= 5
OSDVolumeSlim.MinWidth 				:= 120
OSDVolumeSlim.Speed 				:= 2.3
OSDVolumeSlim.MarginX 				:= 10
OSDVolumeSlim.MarginY 				:= 8
OSDVolumeSlim.Position         		:= "x0.95 y0.93"
OSDVolumeSlim.TimeOut 				:= 1800
OSDVolumeSlim.Opacity 				:= 255
;OSDVolumeSlim.FontWeight 			:= 300
OSDVolumeSlim.FontSize 				:= 8
OSDVolumeSlim.TextDefaultLight  	:= "222222"
OSDVolumeSlim.TextDefaultDark  		:= "CCCCCC"
OSDVolumeSlim.ProgressFgLight		:= "9333EA"
OSDVolumeSlim.ProgressBgLight		:= "bbadc7"
OSDVolumeSlim.ProgressFgDark		:= "9333EA"
OSDVolumeSlim.ProgressBgDark		:= "5A2A85"
OSDVolumeSlim.ProgressBarHeight		:= 5
;OSDVolumeSlim.BgColorDark			:= "535151"
OSDVolumeSlim.FontName				:= "Segoe UI"

OSD_GeneralSlim(image, label){
    Global OSD_GeneralSlim
    if OSDGeneralSlim.IsVisible{
        try OSDGeneralSlim.UpdateImageObject( generalimageslim, image)
        OSDGeneralSlim.UpdateTextObject( generallabelslim, label, 2000)
        return
    }

    try OSDVolumeSlim.Destroy()
    OSDGeneralSlim.ClearCells()
    try Global generalimageslim := OSDGeneralSlim.SetCellImage( 1, 1, image, "Center", 24, 1, 1)
    Global generallabelslim := OSDGeneralSlim.SetCellText( 2, 1, label, "Left")
    OSDGeneralSlim.Show()
}

OSD_VolumeSlim(value, label){
    Global OSDVolumeSlim
    if OSDVolumeSlim.IsVisible{
        OSDVolumeSlim.UpdateTextObject(volumelabel, label)
;        OSDVolumeSlim.UpdateProgressObject(volumeprogress,value)
        OSDVolumeSlim.UpdateTextObject(volumevalue, value, 2000)
        return
    }

    try OSDGeneralSlim.Destroy()
    OSDVolumeSlim.ClearCells()
	Global volumelabel :=	OSDVolumeSlim.SetCellText(1, 1, label, "Left")
;	Global volumeprogress := OSDVolumeSlim.SetCellProgress(2, 1, value, "Center",,1)
	Global volumevalue := OSDVolumeSlim.SetCellText(2, 1, value, "Right", { FontSize: OSDVolumeSlim.FontSize + 5, FontWeight: 700 })
    OSDVolumeSlim.Show()
}

NotifyGeneral(par1, par2) {
	If General.OSDType = "None"
		return

	If General.OSDType = "Slim" {
		OSD_GeneralSlim(par1, par2)
	} else {
		OSD_General(par1, par2)
	}
}

NotifyVolume(par1, par2) {
	If General.OSDType = "None"
		return

	If General.OSDType = "Slim" {
		OSD_VolumeSlim(par1, par2)
	} else {
		OSD_Volume(par1, par2)
	}
}

;@endregion