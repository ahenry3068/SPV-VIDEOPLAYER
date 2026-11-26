Option _Explicit
'$Include:'SPV-HANDLES.BM'
Dim h As Long, k As Long, shown As Long
Dim img As Long, x As Long, c As _Unsigned Long, fr As Long
Dim rr As Long, gg As Long, bb As Long, i As Long, fails As Long, f As Integer
f = FreeFile
Open "result.txt" For Output As f
h = SPVOPEN("T88B4.SPV")
If h = 0 Then
    Print #f, "OPEN FAILED: "; SPVERROR$
    Close f
    System 1
End If
Print #f, "opened: "; SPVWIDTH&(h); "x"; SPVHEIGHT&(h); " frames"; SPVFRAMES&(h); " fps"; SPVFPS#(h)
SPVPLAY h
img = SPVIMAGE&(h)
For k = 1 To 600
    SPVTICK
    _Delay 0.01
    If SPVNEWFRAME%(h) Then
        fr = SPVFRAME&(h)
        If shown < 5 And fr >= 0 Then
            _Source img
            fails = 0
            For x = 0 To 319 Step 7
                i = ((x \ 20) + fr) Mod 16
                rr = ((i * 4 + fr * 3) Mod 64) * 5: If rr > 255 Then rr = 255
                gg = ((63 - i * 4) Mod 64) * 5: If gg > 255 Then gg = 255
                bb = ((i * 8 + fr * 5) Mod 64) * 5: If bb > 255 Then bb = 255
                c = Point(x, 5)
                If c <> i Then fails = fails + 1
                c = _PaletteColor(i, img)
                If _Red32(c) <> rr Or _Green32(c) <> gg Or _Blue32(c) <> bb Then fails = fails + 1
            Next
            Print #f, "frame"; fr; " mismatches:"; fails; " idx0="; Point(0, 5); " idx25="; Point(25, 5); " row0idx0="; Point(0, 0)
            shown = shown + 1
        End If
    End If
    If shown >= 5 Then Exit For
Next
Print #f, "done, frames checked:"; shown
SPVCLOSE h
Close f
System 0
