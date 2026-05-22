#include "Library\ImageSearch.au3"
#include <StaticConstants.au3>
#include <ButtonConstants.au3>
#include <GUIConstantsEx.au3>
#include <WindowsConstants.au3>
#include <ListViewConstants.au3>
#include <EditConstants.au3>
#include <GuiListView.au3>
#include <WinAPI.au3>
#include <Color.au3>
#include <Misc.au3>

#Region ### START Koda GUI section ### Form=Automatic Fishing.kxf
Global $Form1 = GUICreate("Automatic Fishing", 615, 309, 192, 124)
Global $Group1 = GUICtrlCreateGroup("", 8, 1, 369, 153)
Global $Button1 = GUICtrlCreateButton("Button1", 24, 17, 100, 34)
Global $Button2 = GUICtrlCreateButton("Button2", 24, 64, 100, 34)
Global $Button3 = GUICtrlCreateButton("Button3", 24, 109, 100, 34)
Global $Group4 = GUICtrlCreateGroup("", 136, 8, 233, 70)
Global $Label1 = GUICtrlCreateLabel("X: ", 201, 28, 17, 17)
Global $Label2 = GUICtrlCreateLabel("Y: ", 201, 52, 17, 17)
Global $Input1 = GUICtrlCreateInput("", 216, 23, 100, 21, BitOR($GUI_SS_DEFAULT_INPUT,$ES_CENTER), BitOR($WS_EX_CLIENTEDGE,$WS_EX_STATICEDGE))
Global $Input2 = GUICtrlCreateInput("", 216, 48, 100, 21, BitOR($GUI_SS_DEFAULT_INPUT,$ES_CENTER), BitOR($WS_EX_CLIENTEDGE,$WS_EX_STATICEDGE))
GUICtrlCreateGroup("", -99, -99, 1, 1)
Global $Group5 = GUICtrlCreateGroup("", 136, 80, 233, 70)
Global $Label4 = GUICtrlCreateLabel("Label4", 151, 100, 44, 17)
Global $Label5 = GUICtrlCreateLabel("Label5", 151, 124, 44, 17)
Global $Input4 = GUICtrlCreateInput("", 199, 96, 50, 21, BitOR($GUI_SS_DEFAULT_INPUT,$ES_CENTER), BitOR($WS_EX_CLIENTEDGE,$WS_EX_STATICEDGE))
Global $Input5 = GUICtrlCreateInput("", 251, 96, 50, 21, BitOR($GUI_SS_DEFAULT_INPUT,$ES_CENTER), BitOR($WS_EX_CLIENTEDGE,$WS_EX_STATICEDGE))
Global $Input6 = GUICtrlCreateInput("", 199, 120, 50, 21, BitOR($GUI_SS_DEFAULT_INPUT,$ES_CENTER), BitOR($WS_EX_CLIENTEDGE,$WS_EX_STATICEDGE))
Global $Input7 = GUICtrlCreateInput("", 251, 120, 50, 21, BitOR($GUI_SS_DEFAULT_INPUT,$ES_CENTER), BitOR($WS_EX_CLIENTEDGE,$WS_EX_STATICEDGE))
Global $Button11 = GUICtrlCreateButton("+", 304, 96, 50, 21)
Global $Button12 = GUICtrlCreateButton("+", 304, 120, 50, 21)
GUICtrlCreateGroup("", -99, -99, 1, 1)
GUICtrlCreateGroup("", -99, -99, 1, 1)
Global $Group2 = GUICtrlCreateGroup("", 8, 160, 369, 73)
Global $Button4 = GUICtrlCreateButton("Button4", 24, 170, 156, 26)
Global $Button5 = GUICtrlCreateButton("Button5", 24, 201, 156, 26)
Global $Button6 = GUICtrlCreateButton("Button6", 204, 170, 156, 26)
Global $Button7 = GUICtrlCreateButton("Button7", 204, 201, 156, 26)
GUICtrlCreateGroup("", -99, -99, 1, 1)
Global $Button8 = GUICtrlCreateButton("Button8", 24, 248, 100, 50)
Global $Button9 = GUICtrlCreateButton("Button9", 144, 248, 100, 50)
Global $Label3 = GUICtrlCreateLabel("Label3                ", 416, 266, 84, 17)
Global $Input3 = GUICtrlCreateInput("", 504, 263, 73, 21, BitOR($GUI_SS_DEFAULT_INPUT,$ES_CENTER), BitOR($WS_EX_CLIENTEDGE,$WS_EX_STATICEDGE))
Global $Checkbox1 = GUICtrlCreateCheckbox("Checkbox1", 260, 248, 100, 50, BitOR($GUI_SS_DEFAULT_CHECKBOX,$BS_PUSHLIKE))
Global $Group3 = GUICtrlCreateGroup("", 384, 1, 225, 232)
Global $ListView1 = GUICtrlCreateListView("name emulator", 387, 10, 217, 184, BitOR($GUI_SS_DEFAULT_LISTVIEW,$LVS_NOSCROLL), BitOR($WS_EX_CLIENTEDGE,$LVS_EX_GRIDLINES,$LVS_EX_FULLROWSELECT))
GUICtrlSendMsg(-1, $LVM_SETCOLUMNWIDTH, 0, 224)
Global $Button10 = GUICtrlCreateButton("Button10", 387, 201, 217, 26)
GUICtrlCreateGroup("", -99, -99, 1, 1)
GUISetState(@SW_SHOW)
#EndRegion ### END Koda GUI section ###

Func _Init()
	Global $tRect
	Global $titleEmulator
	Global $interrupt = 0
	Global $positionX = GUICtrlRead($Input1)
	Global $positionY = GUICtrlRead($Input2)
	Global $handleListView1 = GUICtrlGetHandle($ListView1)
	WinMove($Form1, "", 0, 0)
	GUICtrlSetData($Group4, "vị trí dấu !")
	GUICtrlSetData($Group5, "vị trí nút")
	GUICtrlSetData($Button1, "căn chỉnh")
	GUICtrlSetData($Button2, "hoàn thành")
	GUICtrlSetData($Button3, "đặt lại")
	GUICtrlSetData($Button4, "chụp túi đồ")
	GUICtrlSetData($Button5, "chụp nút nhận")
	GUICtrlSetData($Button6, "chụp nút bán")
	GUICtrlSetData($Button7, "chụp kích thước")
	GUICtrlSetData($Button8, "bắt đầu")
	GUICtrlSetData($Button9, "tạm dừng")
	GUICtrlSetData($Button10, "tải danh sách")
	GUICtrlSetData($Checkbox1, "bán cá")
	GUICtrlSetData($Label3, "số cá câu được: ")
	GUICtrlSetData($Label4, "thả cần: ")
	GUICtrlSetData($Label5, "kéo cần: ")
	GUICtrlSetData($Input1, 478)
	GUICtrlSetData($Input2, 95)
	GUICtrlSetData($Input3, 0)
	GUICtrlSetData($Input4, 713)
	GUICtrlSetData($Input5, 510)
	GUICtrlSetData($Input6, 845)
	GUICtrlSetData($Input7, 440)
	GUICtrlSetState($Button2, $GUI_DISABLE)
	GUICtrlSetState($Button3, $GUI_DISABLE)
	GUICtrlSetState($Button9, $GUI_DISABLE)
	GUICtrlSetState($Button11, $GUI_DISABLE)
	GUICtrlSetState($Button12, $GUI_DISABLE)
	GUIRegisterMsg($WM_NOTIFY, "WM_NOTIFY")
EndFunc

#Region Định nghĩa và gán các Button muốn dùng để ngắt vòng lặp
GUIRegisterMsg($WM_COMMAND, "_WM_COMMAND_BUTTON")
Func _WM_COMMAND_BUTTON($hWnd, $Msg, $wParam, $lParam)
	Switch BitAND($wParam, 0x0000FFFF)
		Case $Button9
			$interrupt = 1
	EndSwitch
	Return 'GUI_RUNDEFMSG'
EndFunc
#EndRegion

#Region Tắt GUI khi vẫn còn đang chạy vòng lặp
GUIRegisterMsg($WM_SYSCOMMAND, "_WM_COMMAND_CLOSEBUTTON")
Func _WM_COMMAND_CLOSEBUTTON($hWnd, $Msg, $wParam, $lParam)
	If BitAND($wParam, 0x0000FFFF) = 0xF060 Then
		Exit
	EndIf
	Return 'GUI_RUNDEFMSG'
EndFunc
#EndRegion

Func WM_NOTIFY($hWnd, $iMsg, $wParam, $lParam)
    Local $tNMHDR = DllStructCreate($tagNMHDR, $lParam)
    Local $code = DllStructGetData($tNMHDR, "Code")
    If $code = $LVN_ITEMCHANGED Then
        Local $tInfo = DllStructCreate($tagNMLISTVIEW, $lParam)
        Local $index = DllStructGetData($tInfo, "Item")
        If $index <> -1 Then
            $titleEmulator = _GUICtrlListView_GetItemText($handleListView1, $index)
        EndIf
    EndIf
    Return $GUI_RUNDEFMSG
EndFunc

Func _WinApiDrawRect($start_x, $start_y, $iWidth, $iHeight, $iColor)
	Local $hDC = _WinAPI_GetWindowDC(0)
	$tRect = DllStructCreate($tagRECT)
	DllStructSetData($tRect, 1, $start_x)
	DllStructSetData($tRect, 2, $start_y)
	DllStructSetData($tRect, 3, $iWidth + $start_x)
	DllStructSetData($tRect, 4, $iHeight + $start_y)
	Local $hBrush = _WinAPI_CreateSolidBrush($iColor)
	_WinAPI_FrameRect($hDC, DllStructGetPtr($tRect), $hBrush)
	_WinAPI_DeleteObject($hBrush)
	_WinAPI_ReleaseDC(0, $hDC)
EndFunc

Func _Up()
	If $positionY >= 0 Then
		$positionY = $positionY - 2
		GUICtrlSetData($Input2, GUICtrlRead($Input2) - 2)
	Else
		$positionY = 0
	EndIf
EndFunc

Func _Down()
	If $positionY <= 1080 Then
		$positionY = $positionY + 2
		GUICtrlSetData($Input2, GUICtrlRead($Input2) + 2)
	Else
		$positionY = 1080
	EndIf
EndFunc

Func _Left()
	If $positionX >= 0 Then
		$positionX = $positionX - 2
		GUICtrlSetData($Input1, GUICtrlRead($Input1) - 2)
	Else
		$positionX = 0
	EndIf
EndFunc

Func _Right()
	If $positionX <= 1920 Then
		$positionX = $positionX + 2
		GUICtrlSetData($Input1, GUICtrlRead($Input1) + 2)
	Else
		$positionX = 1920
	EndIf
EndFunc

Func _IsChecked($idControlID)
    Return BitAND(GUICtrlRead($idControlID), $GUI_CHECKED) = $GUI_CHECKED
EndFunc

Func _TapScreen($x, $y, $WorkingDir = @ScriptDir & "\Adb\")
	Run($WorkingDir & "adb.exe shell input tap "&$x&" "&$y, @ScriptDir, @SW_HIDE, $STDERR_MERGED)
EndFunc

Func _LoadListView()
	_GUICtrlListView_DeleteAllItems($handleListView1)
	$listProcess = WinList("[CLASS:LDPlayerMainFrame]")
	For $process = 1 To $listProcess[0][0]
		GUICtrlCreateListViewItem($listProcess[$process][0], $ListView1)
	Next
	_GUICtrlListView_SetItemSelected($handleListView1, 0, True)
	$titleEmulator = _GUICtrlListView_GetItemText($handleListView1, 0)
EndFunc

Func _GetPosition($form, $button, $inputX, $inputY, $positionEmulator)
	GUICtrlSetCursor($button, 3)
	$cursorInfo = GUIGetCursorInfo($form)
    If IsArray($cursorInfo) Then
        If $cursorInfo[4] = $button And _IsPressed("01") Then
            While _IsPressed("01")
				Sleep(50)
			WEnd
			$position = MouseGetPos()
			GUICtrlSetData($inputX, $position[0] - $positionEmulator[0])
			GUICtrlSetData($inputY, $position[1] - $positionEmulator[1])
        EndIf
    EndIf
EndFunc

Func _Adjust()
	$interrupt = 0
	GUICtrlSetState($Button2, $GUI_ENABLE)
	GUICtrlSetState($Button3, $GUI_ENABLE)
	GUICtrlSetState($Button11, $GUI_ENABLE)
	GUICtrlSetState($Button12, $GUI_ENABLE)
	GUICtrlSetState($Button1, $GUI_DISABLE)
	GUICtrlSetState($Button8, $GUI_DISABLE)
	GUICtrlSetState($Button9, $GUI_DISABLE)
	GUICtrlSetState($Button4, $GUI_DISABLE)
	GUICtrlSetState($Button5, $GUI_DISABLE)
	GUICtrlSetState($Button6, $GUI_DISABLE)
	GUICtrlSetState($Button7, $GUI_DISABLE)
	GUICtrlSetState($Button10, $GUI_DISABLE)
	HotKeySet("{UP}", "_Up")
	HotKeySet("{DOWN}", "_Down")
	HotKeySet("{LEFT}", "_Left")
	HotKeySet("{RIGHT}", "_Right")
	While $interrupt == 0
		$positionEmulator = WinGetPos($titleEmulator)
		If IsArray($positionEmulator) Then
			_WinAPI_RedrawWindow(_WinAPI_GetDesktopWindow(), $tRect, 0, BitOR($RDW_INVALIDATE, $RDW_ALLCHILDREN))
			_WinApiDrawRect($positionEmulator[0] + $positionX - 30, $positionEmulator[1] + $positionY + 12, 5, 5, 0x0000FF)
			_WinApiDrawRect($positionEmulator[0] + $positionX, $positionEmulator[1] + $positionY + 12, 5, 5, 0x0000FF)
			_WinApiDrawRect($positionEmulator[0] + $positionX + 30, $positionEmulator[1] + $positionY + 12, 5, 5, 0x0000FF)
			$positionX = GUICtrlRead($Input1)
			$positionY = GUICtrlRead($Input2)
			Switch GUIGetMsg()
				Case $Button2
					ExitLoop
				Case $Button3
					GUICtrlSetData($Input1, 478)
					GUICtrlSetData($Input2, 95)
					GUICtrlSetData($Input4, 713)
					GUICtrlSetData($Input5, 510)
					GUICtrlSetData($Input6, 845)
					GUICtrlSetData($Input7, 440)
					$positionX = GUICtrlRead($Input1)
					$positionY = GUICtrlRead($Input2)
			EndSwitch
			_GetPosition($Form1, $Button11, $Input4, $Input5, $positionEmulator)
			_GetPosition($Form1, $Button12, $Input6, $Input7, $positionEmulator)
		Else
			_Stop()
		EndIf
	WEnd
	HotKeySet("{UP}")
	HotKeySet("{DOWN}")
	HotKeySet("{LEFT}")
	HotKeySet("{RIGHT}")
	GUICtrlSetState($Button3, $GUI_DISABLE)
	GUICtrlSetState($Button2, $GUI_DISABLE)
	GUICtrlSetState($Button11, $GUI_DISABLE)
	GUICtrlSetState($Button12, $GUI_DISABLE)
	GUICtrlSetState($Button1, $GUI_ENABLE)
	GUICtrlSetState($Button8, $GUI_ENABLE)
	GUICtrlSetState($Button4, $GUI_ENABLE)
	GUICtrlSetState($Button5, $GUI_ENABLE)
	GUICtrlSetState($Button6, $GUI_ENABLE)
	GUICtrlSetState($Button7, $GUI_ENABLE)
	GUICtrlSetState($Button10, $GUI_ENABLE)
EndFunc

Func _Start()
	_Stop()
	$interrupt = 0
	GUICtrlSetState($Button9, $GUI_ENABLE)
	GUICtrlSetState($Input1, $GUI_DISABLE)
	GUICtrlSetState($Input2, $GUI_DISABLE)
	GUICtrlSetState($Input3, $GUI_DISABLE)
	GUICtrlSetState($Input4, $GUI_DISABLE)
	GUICtrlSetState($Input5, $GUI_DISABLE)
	GUICtrlSetState($Input6, $GUI_DISABLE)
	GUICtrlSetState($Input7, $GUI_DISABLE)
	GUICtrlSetState($Button1, $GUI_DISABLE)
	GUICtrlSetState($Button8, $GUI_DISABLE)
	GUICtrlSetState($Button4, $GUI_DISABLE)
	GUICtrlSetState($Button5, $GUI_DISABLE)
	GUICtrlSetState($Button6, $GUI_DISABLE)
	GUICtrlSetState($Button7, $GUI_DISABLE)
	GUICtrlSetState($Button10, $GUI_DISABLE)
	While $interrupt == 0
		$positionEmulator = WinGetPos($titleEmulator)
		If IsArray($positionEmulator) Then
			$buttonGet = _ImageSearch_Area("Img\nutNhan.bmp", $positionEmulator[0], $positionEmulator[1], $positionEmulator[0] + 960, $positionEmulator[1] + 540)
			$buttonBag = _ImageSearch_Area("Img\tuiDo.bmp", $positionEmulator[0], $positionEmulator[1], $positionEmulator[0] + 960, $positionEmulator[1] + 540)
			If $buttonGet[0] Then
				Sleep(500)
				$sizeFish = _ImageSearch_Area("Img\kichThuoc.bmp", $positionEmulator[0], $positionEmulator[1], $positionEmulator[0] + 960, $positionEmulator[1] + 540)
				If $sizeFish[0] Then
					Sleep(500)
					$buttonSell = _ImageSearch_Area("Img\nutBan.bmp", $positionEmulator[0], $positionEmulator[1], $positionEmulator[0] + 960, $positionEmulator[1] + 540)
					If $buttonSell[0] Then
						If GUICtrlRead($Checkbox1) = $GUI_CHECKED Then
							_TapScreen($buttonSell[1] - $positionEmulator[0], $buttonSell[2] - $positionEmulator[1])
						ElseIf GUICtrlRead($Input3) > 250 Then
							GUICtrlSetData($Input3, GUICtrlRead($Input3) + 1)
							_TapScreen($buttonSell[1] - $positionEmulator[0], $buttonSell[2] - $positionEmulator[1])
						Else
							GUICtrlSetData($Input3, GUICtrlRead($Input3) + 1)
							_TapScreen($buttonGet[1] - $positionEmulator[0], $buttonGet[2] - $positionEmulator[1])
						EndIf
					Else
						GUICtrlSetData($Input3, GUICtrlRead($Input3) + 1)
						_TapScreen($buttonGet[1] - $positionEmulator[0], $buttonGet[2] - $positionEmulator[1])
					EndIf
				Else
					_TapScreen($buttonGet[1] - $positionEmulator[0], $buttonGet[2] - $positionEmulator[1])
					Sleep(500)
				EndIf
				Sleep(500)
			ElseIf $buttonBag[0] Then
				_TapScreen(766, 327)
				Sleep(2500)
				$buttonBag = _ImageSearch_Area("Img\tuiDo.bmp", $positionEmulator[0], $positionEmulator[1], $positionEmulator[0] + 960, $positionEmulator[1] + 540)
				While Not $buttonBag[0] And $interrupt == 0
					$buttonGet = _ImageSearch_Area("Img\nutNhan.bmp", $positionEmulator[0], $positionEmulator[1], $positionEmulator[0] + 960, $positionEmulator[1] + 540)
					$buttonBag = _ImageSearch_Area("Img\tuiDo.bmp", $positionEmulator[0], $positionEmulator[1], $positionEmulator[0] + 960, $positionEmulator[1] + 540)
					$centerColor = Hex(_ColorGetRed(PixelGetColor($positionEmulator[0] + $positionX + 3, $positionEmulator[1] + $positionY + 14)), 2)
					$leftColor = Hex(_ColorGetRed(PixelGetColor($positionEmulator[0] + $positionX - 28, $positionEmulator[1] + $positionY + 14)), 2)
					$rightColor = Hex(_ColorGetRed(PixelGetColor($positionEmulator[0] + $positionX + 32, $positionEmulator[1] + $positionY + 14)), 2)
					If $buttonGet[0] Then
						Sleep(1500)
						ExitLoop
					ElseIf (($centerColor <> $rightColor) And ($centerColor <> $leftColor)) Then
						_TapScreen(845, 440)
						Sleep(2500)
						ExitLoop
					EndIf
					Sleep(200)
				WEnd
			Else
				Sleep(1000)
				_TapScreen(713, 510)
			EndIf
		Else
			_Stop()
		EndIf
	WEnd
	GUICtrlSetState($Button9, $GUI_DISABLE)
	GUICtrlSetState($Input1, $GUI_ENABLE)
	GUICtrlSetState($Input2, $GUI_ENABLE)
	GUICtrlSetState($Input3, $GUI_ENABLE)
	GUICtrlSetState($Input4, $GUI_ENABLE)
	GUICtrlSetState($Input5, $GUI_ENABLE)
	GUICtrlSetState($Input6, $GUI_ENABLE)
	GUICtrlSetState($Input7, $GUI_ENABLE)
	GUICtrlSetState($Button1, $GUI_ENABLE)
	GUICtrlSetState($Button8, $GUI_ENABLE)
	GUICtrlSetState($Button4, $GUI_ENABLE)
	GUICtrlSetState($Button5, $GUI_ENABLE)
	GUICtrlSetState($Button6, $GUI_ENABLE)
	GUICtrlSetState($Button7, $GUI_ENABLE)
	GUICtrlSetState($Button10, $GUI_ENABLE)
EndFunc

Func _Stop()
	$interrupt = 1
EndFunc

_Init()

While 1
	$nMsg = GUIGetMsg()
	Switch $nMsg
		Case $GUI_EVENT_CLOSE
			Exit
		Case $Button1
			_Adjust()
		Case $Button4
			_ImageSearch_Create_BMP("Img\tuiDo.bmp")
		Case $Button5
			_ImageSearch_Create_BMP("Img\nutNhan.bmp")
		Case $Button6
			_ImageSearch_Create_BMP("Img\nutBan.bmp")
		Case $Button7
			_ImageSearch_Create_BMP("Img\kichThuoc.bmp")
		Case $Button8
			_Start()
		Case $Button10
			_LoadListView()
	EndSwitch
WEnd
