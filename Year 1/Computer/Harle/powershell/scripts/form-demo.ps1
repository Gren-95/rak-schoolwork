Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.drawing

# vormi parameetrid

$vorm = New-Object System.Windows.Forms.Form
$vorm.Text = "vorm"
$vorm.Size = New-Object System.Drawing.Size(1000,400)
$vorm.StartPosition = "centerscreen"
$vorm.TopMost = $true

# Window Size Lock

# $silt.AutoSize = $true
$vorm.MinimizeBox = $false
$vorm.MaximizeBox = $false
# $vorm.ControlBox = $false
$vorm.FormBorderStyle = 'Fixed3D'


# Ikoon

$ikoon = New-Object System.Drawing.Icon ("C:\Users\Administrator\Documents\icon\download.ico")
$vorm.Icon = $ikoon

#Taust

#$taust = [System.Drawing.Image]::FromFile("C:\Users\Administrator\Documents\icon\hacker.png")
#$vorm.BackgroundImage = $taust
#$vorm.Location = New-Object System.Drawing.Point(34,351)
#$vorm.BackgroundImageLayout = "center"

$image = [System.Drawing.Image]::Fromfile('C:\Users\Administrator\Documents\icon\hacker.png')
$pictureBox = New-Object windows.forms.picturebox 
$pictureBox.autosize = $true
$pictureBox.Image=$image
$vorm.Controls.add($pictureBox)
$pictureBox.Location = "600,100"
$vorm.Add_Shown({$vorm.Activate()})

# OK nupp

$OKnupp = New-Object System.Windows.Forms.Button
$OKnupp.Location = New-Object System.Drawing.Point(50,120)
$OKnupp.Size = New-Object System.Drawing.Size(75,23)
$OKnupp.Text = "OK"
$OKnupp.DialogResult = [System.Windows.Forms.DialogResult]::OK
$vorm.AcceptButton = $OKnupp
$vorm.Controls.Add($OKnupp)

# nupp 1

$Install1nupp = New-Object System.Windows.Forms.Button
$Install1nupp.Location = New-Object System.Drawing.Point(50,145)
$Install1nupp.Size = New-Object System.Drawing.Size(75,23)
$Install1nupp.Text = "Powerconf"
$Install1nupp.add_click({start-process powershell -PassThru C:\Users\Administrator\Documents\Untitled1.ps1})
$vorm.Controls.add($Install1nupp)

# nupp 2

$Install1nupp = New-Object System.Windows.Forms.Button
$Install1nupp.Location = New-Object System.Drawing.Point(125,145)
$Install1nupp.Size = New-Object System.Drawing.Size(75,23)
$Install1nupp.Text = "WinVer"
$Install1nupp.add_click({winver})
$vorm.Controls.add($Install1nupp)

# Cancel nupp

$Cancelnupp = New-Object System.Windows.Forms.Button
$Cancelnupp.Location = New-Object System.Drawing.Point(125,120)
$Cancelnupp.Size = New-Object System.Drawing.Size(75,23)
$Cancelnupp.Text = "Cancel"
$Cancelnupp.DialogResult = [System.Windows.Forms.DialogResult]::Cancel
$vorm.CancelButton = $Cancelnupp
$vorm.Controls.Add($Cancelnupp)

# Slilt 1

$silt = New-Object System.Windows.Forms.Label
$silt.Location = New-Object System.Drawing.Point(50,50)
$silt.AutoSize = $true
$silt.Font = New-Object System.Drawing.Font('arial',20,[System.Drawing.FontStyle]([System.Drawing.FontStyle]::Bold))
$silt.ForeColor = "#000000"
$silt.backColor = "#b3b3b3"
$whoami = whoami
$silt.Text = "Hackerman $whoami"
$vorm.Controls.Add($silt)


# Siilt 2

$silt2 = New-Object System.Windows.Forms.Label
$silt2.Location = New-Object System.Drawing.Point(50,0)
$silt2.AutoSize = $true
$silt2.Text = get-date
$silt2.Font = New-Object System.Drawing.Font('arial',20,[System.Drawing.FontStyle]([System.Drawing.FontStyle]::Bold))
$silt2.ForeColor = "#000000"
$silt2.backColor = "#345345"
$vorm.Controls.Add($silt2)


# Siilt 3

$silt3 = New-Object System.Windows.Forms.Label
$silt3.Location = New-Object System.Drawing.Point(50,100)
$silt3.AutoSize = $true
$silt3.Text = "Buttons"
$silt3.Font = New-Object System.Drawing.Font('arial',10,[System.Drawing.FontStyle]([System.Drawing.FontStyle]::Bold))
$silt3.ForeColor = "#000000"
$silt3.backColor = "transparent"
$vorm.Controls.Add($silt3)

# Siilt 4

$silt4 = New-Object System.Windows.Forms.Label
$silt4.Location = New-Object System.Drawing.Point(50,200)
$silt4.AutoSize = $true
$silt4.Text = "Checkboxes"
$silt4.Font = New-Object System.Drawing.Font('arial',10,[System.Drawing.FontStyle]([System.Drawing.FontStyle]::Bold))
$silt4.ForeColor = "#000000"
$silt4.backColor = "transparent"
$vorm.Controls.Add($silt4)

# Siilt 5

$silt4 = New-Object System.Windows.Forms.Label
$silt4.Location = New-Object System.Drawing.Point(225,100)
$silt4.AutoSize = $true
$silt4.Text = "Textbox"
$silt4.Font = New-Object System.Drawing.Font('arial',10,[System.Drawing.FontStyle]([System.Drawing.FontStyle]::Bold))
$silt4.ForeColor = "#000000"
$silt4.backColor = "transparent"
$vorm.Controls.Add($silt4)

# Kontroll 1

$konroll1 = New-Object System.Windows.Forms.CheckBox
$konroll1.Location = New-Object System.Drawing.Size(50,225)
$konroll1.Text = "i agree"
$konroll1.AutoSize = $true
$konroll1.BackColor = "transparent"
$vorm.Controls.Add($konroll1)

# Kontroll 2

$konroll2 = New-Object System.Windows.Forms.CheckBox
$konroll2.Location = New-Object System.Drawing.Size(50,250)
$konroll2.Text = "i dont agree"
$konroll2.AutoSize = $true
$konroll2.BackColor = "transparent"
$vorm.Controls.Add($konroll2)

# Kontroll 3

$konroll3 = New-Object System.Windows.Forms.CheckBox
$konroll3.Location = New-Object System.Drawing.Size(50,275)
$konroll3.Text = "maybe?"
$konroll3.AutoSize = $true
$konroll3.BackColor = "transparent"
$vorm.Controls.Add($konroll3)

# Text Box 1

$textbox1 = New-Object System.Windows.Forms.TextBox
$textbox1.Location = New-Object System.Drawing.Size(225,125)
$textbox1.Font = New-Object System.Drawing.Font('arial',8,[System.Drawing.FontStyle]([System.Drawing.FontStyle]::Italic))
$textbox1.ForeColor = "red"
$vorm.Controls.Add($textbox1)

# Kuva dialoog

$vorm.ShowDialog()