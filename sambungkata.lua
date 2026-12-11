local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualInputManager = game:GetService("VirtualInputManager")
local VirtualUser = game:GetService("VirtualUser")
local LocalPlayer = Players.LocalPlayer

local autoPlay = false
local hardMode = true
local minimized = false
local isAnswering = false
local lastTurnSignature = ""
local usedWords = {}
local wordList = {"abadi","acak","akhir","aktif","alam","aman","anak","angin","angka","angkat","anjing","api","arah","asap","asli","atap","atas","awan","ayam","baca","badai","badan","bagus","bahasa","baik","baju","bakar","balas","balik","bambu","bangun","banjir","bantu","banyak","bapak","barang","barat","baru","basah","batu","bawa","bawah","bayar","bebas","beda","bekerja","belajar","beli","belum","benar","benci","benda","berat","berdiri","beri","berita","besar","besi","besok","biaya","bicara","bintang","biru","bisa","bodoh","bohong","bola","boleh","buah","buang","buat","buka","bukan","bukit","buku","bulan","bulat","bumi","bunga","bunuh","bunyi","burung","busuk","buta","butuh","cabang","cahaya","cair","cantik","capek","cara","cari","catat","cepat","cerah","cerdas","cerita","cinta","cipta","cium","coba","cocok","cuaca","cuci","cukup","curi","dada","daerah","daftar","daging","dalam","damai","danau","dapat","dapur","darah","darat","datang","daun","dekat","dengan","dengar","depan","desa","dingin","diri","doa","dokter","dorong","dosa","dua","duduk","dunia","ekor","emas","empat","enak","enam","energi","fajar","fakta","foto","gajah","gaji","gambar","gampang","ganti","garam","garis","gelap","gelas","gempa","gerak","gigi","gigit","gila","gula","gunung","guru","habis","hadiah","hadir","hakim","halaman","halus","hampir","hancur","hangat","hantu","hapus","harap","harga","hari","harimau","harta","harum","harus","hasil","hati","haus","hebat","hewan","hijau","hilang","hitam","hitung","hujan","hukum","hutan","ibu","ikan","ikat","ikut","ilmu","indah","ingat","ingin","ini","isi","istirahat","jalan","jam","jarak","jarang","jari","jatuh","jauh","jawab","jelas","jembatan","jendela","jenis","jeruk","jiwa","jual","jujur","jumlah","kabar","kaca","kacang","kaki","kalah","kali","kamar","kambing","kami","kamu","kanan","kantor","kapal","karena","karet","karya","kasih","kata","kaya","kayu","kecil","kejar","kelas","keluar","keluarga","kembali","kembang","kenal","kentang","kenyang","kepala","keras","kerja","kertas","ketawa","kiri","kirim","kita","kolam","kopi","kota","kotor","kuat","kucing","kuda","kue","kulit","kunci","kuning","kupu","kurang","kursi","kurus","lagu","lahir","lain","laki","laku","lalat","lama","lampu","langit","langkah","lantai","lapar","lari","laut","lawan","layar","lebar","lebih","leher","lelah","lemah","lemak","lemari","lembah","lembut","lempar","lengkap","lepas","lewat","lihat","lima","lingkaran","listrik","lobak","lompat","loncat","luas","lubang","lucu","luka","lupa","lurus","maaf","macan","mahal","main","makan","malam","malas","malu","mana","mandi","manis","manusia","marah","mari","masa","masak","masalah","masuk","mata","matahari","mati","mau","meja","merah","merdeka","mesin","minum","minyak","miskin","mobil","modal","monyet","muda","mudah","muka","mulai","mulut","murah","murid","musim","musuh","nafas","naik","nama","nasi","negara","nenek","nyaman","nyamuk","nyanyi","nyata","obat","orang","otak","padat","pagi","pahit","pakaian","paksa","paku","paling","panas","pandai","panjang","pantai","papan","pasar","pasir","pasti","patah","payung","pecah","pedas","pegang","pekerjaan","pelan","pelangi","peluk","pendek","penuh","perahu","perang","percaya","perempuan","pergi","periksa","perintah","perlu","perut","pesan","pesta","peta","pikir","pilih","pindah","pinggir","pintar","pintu","piring","pisang","pisau","pohon","polisi","potong","puas","pukul","pulang","pulau","pun","puncak","punya","putih","putus","racun","raja","rajin","ramai","rambut","rasa","rata","ratus","ribu","ringan","roda","rokok","roti","rumah","rumput","rusak","sabar","sabun","sakit","salah","salam","sama","sampah","sampai","sana","sandal","sangat","sapi","satu","saudara","sawah","sayang","sayap","sayur","sebab","sebelah","sebentar","sebut","sedang","sedih","sedikit","segar","sehat","sejarah","sekali","sekarang","sekolah","selalu","selamat","selatan","selesai","semangka","sembuh","semua","semut","senang","sendiri","sendok","senjata","sepak","sepatu","sepeda","serang","sering","sesuai","setuju","siang","siap","siapa","sibuk","sifat","sikat","siku","simpan","sinar","singa","sini","sisa","siswa","soal","sopan","sore","suara","sudah","suka","sulit","sungai","surat","susah","susu","tahu","tahun","tajam","takut","tali","taman","tambah","tanah","tanam","tangan","tangga","tangkap","tanya","tari","tarik","tas","tebal","teduh","tegak","teman","tempat","tenang","tengah","tentara","terang","terbang","terima","tertawa","terus","tetap","tidak","tidur","tiga","tikus","timur","tinggal","tinggi","tipis","toko","tolong","topi","tua","tuhan","tujuan","tujuh","tukang","tulang","tulis","tumbuh","tunggu","turun","tutup","uang","udara","ujung","ular","ulang","umur","undang","ungu","untuk","usaha","usia","utama","utara","wajah","waktu","warna","warung","yakin","zaman","zigzag","zona"}

LocalPlayer.Idled:Connect(function()
    VirtualUser:Button2Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
    task.wait(1)
    VirtualUser:Button2Up(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
end)

task.spawn(function()
    local ok, res = pcall(function()
        return game:HttpGet("https://raw.githubusercontent." .. "com/geovedi/indonesian-wordlist/master/00-indonesian-wordlist.lst")
    end)
    if ok and res and #res > 1000 then
        local newWords = {}
        for line in res:gmatch("[^\r\n]+") do
            local clean = string.lower(line:match("^%s*(.-)%s*$"))
            if #clean >= 3 and clean:match("^[a-z]+$") then
                table.insert(newWords, clean)
            end
        end
        if #newWords > 500 then wordList = newWords end
    end
end)

local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local MinBtn = Instance.new("TextButton")
local CloseBtn = Instance.new("TextButton")
local AutoBtn = Instance.new("TextButton")
local ModeBtn = Instance.new("TextButton")
local InputBox = Instance.new("TextBox")
local ManualBtn = Instance.new("TextButton")
local StatusLabel = Instance.new("TextLabel")
local Watermark = Instance.new("TextLabel")

pcall(function() ScreenGui.Parent = game:GetService("CoreGui") end)
if not ScreenGui.Parent then ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui") end
ScreenGui.ResetOnSpawn = false

MainFrame.Name = "AutoSambungKataFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(26, 26, 32)
MainFrame.BorderSizePixel = 0
MainFrame.Position = UDim2.new(0.72, 0, 0.08, 0)
MainFrame.Size = UDim2.new(0, 200, 0, 185)
MainFrame.Active = true
MainFrame.Draggable = true

Title.Parent = MainFrame
Title.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
Title.BorderSizePixel = 0
Title.Size = UDim2.new(1, 0, 0, 25)
Title.Font = Enum.Font.GothamBold
Title.Text = "  Auto Sambung Kata"
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 11

MinBtn.Parent = MainFrame
MinBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
MinBtn.BorderSizePixel = 0
MinBtn.Position = UDim2.new(1, -50, 0, 0)
MinBtn.Size = UDim2.new(0, 25, 0, 25)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.Text = "-"
MinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinBtn.TextSize = 15

CloseBtn.Parent = MainFrame
CloseBtn.BackgroundColor3 = Color3.fromRGB(185, 50, 50)
CloseBtn.BorderSizePixel = 0
CloseBtn.Position = UDim2.new(1, -25, 0, 0)
CloseBtn.Size = UDim2.new(0, 25, 0, 25)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 13

AutoBtn.Parent = MainFrame
AutoBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
AutoBtn.BorderSizePixel = 0
AutoBtn.Position = UDim2.new(0.06, 0, 0.17, 0)
AutoBtn.Size = UDim2.new(0.88, 0, 0, 30)
AutoBtn.Font = Enum.Font.GothamBold
AutoBtn.Text = "AUTO JAWAB: OFF"
AutoBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
AutoBtn.TextSize = 11

ModeBtn.Parent = MainFrame
ModeBtn.BackgroundColor3 = Color3.fromRGB(160, 70, 40)
ModeBtn.BorderSizePixel = 0
ModeBtn.Position = UDim2.new(0.06, 0, 0.37, 0)
ModeBtn.Size = UDim2.new(0.88, 0, 0, 23)
ModeBtn.Font = Enum.Font.GothamSemibold
ModeBtn.Text = "Target: KATA SULIT (Aktif)"
ModeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ModeBtn.TextSize = 10

InputBox.Parent = MainFrame
InputBox.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
InputBox.BorderSizePixel = 0
InputBox.Position = UDim2.new(0.06, 0, 0.53, 0)
InputBox.Size = UDim2.new(0.56, 0, 0, 25)
InputBox.Font = Enum.Font.GothamSemibold
InputBox.PlaceholderText = "Manual awal..."
InputBox.Text = ""
InputBox.TextColor3 = Color3.fromRGB(255, 255, 255)
InputBox.TextSize = 10

ManualBtn.Parent = MainFrame
ManualBtn.BackgroundColor3 = Color3.fromRGB(50, 120, 190)
ManualBtn.BorderSizePixel = 0
ManualBtn.Position = UDim2.new(0.65, 0, 0.53, 0)
ManualBtn.Size = UDim2.new(0.29, 0, 0, 25)
ManualBtn.Font = Enum.Font.GothamBold
ManualBtn.Text = "Jawab"
ManualBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ManualBtn.TextSize = 10

StatusLabel.Parent = MainFrame
StatusLabel.BackgroundTransparency = 1
StatusLabel.Position = UDim2.new(0.06, 0, 0.70, 0)
StatusLabel.Size = UDim2.new(0.88, 0, 0, 22)
StatusLabel.Font = Enum.Font.Gotham
StatusLabel.Text = "Status: Menunggu giliran..."
StatusLabel.TextColor3 = Color3.fromRGB(180, 230, 180)
StatusLabel.TextSize = 9

Watermark.Parent = MainFrame
Watermark.BackgroundTransparency = 1
Watermark.Position = UDim2.new(0, 0, 0.86, 0)
Watermark.Size = UDim2.new(1, 0, 0, 20)
Watermark.Font = Enum.Font.GothamSemibold
Watermark.Text = "By: Slamm"
Watermark.TextColor3 = Color3.fromRGB(150, 150, 165)
Watermark.TextSize = 10
local function isHardEnding(w)
    local l1, l2 = string.sub(w, -1), string.sub(w, -2)
    return (l1 == "x" or l1 == "z" or l1 == "q" or l1 == "f" or l1 == "v" or l1 == "y" or l1 == "w" or l2 == "ng" or l2 == "ny" or l2 == "kh" or l2 == "sy")
end

local function getMinWordLength()
    for _, obj in ipairs(LocalPlayer.PlayerGui:GetDescendants()) do
        if obj:IsA("TextLabel") and obj.Visible then
            local num = obj.Text:match("setidaknya%s*(%d+)%s*karakter") or obj.Text:match("minimal%s*(%d+)%s*huruf")
            if num then return tonumber(num) or 3 end
        end
    end
    return 4
end

local function pickBestWord(prefix)
    prefix = string.lower(prefix:match("^%s*(.-)%s*$"))
    if prefix == "" then return nil end
    local minLen = getMinWordLength()
    local bestHardLong, bestNormalLong, fallbackWord = nil, nil, nil
    for _, w in ipairs(wordList) do
        if not usedWords[w] and string.sub(w, 1, #prefix) == prefix and #w > #prefix then
            if #w >= minLen then
                if isHardEnding(w) then
                    if not bestHardLong or #w > #bestHardLong then bestHardLong = w end
                else
                    if not bestNormalLong or #w > #bestNormalLong then bestNormalLong = w end
                end
            else
                if not fallbackWord or #w > #fallbackWord then fallbackWord = w end
            end
        end
    end
    if hardMode and bestHardLong then return bestHardLong end
    return bestHardLong or bestNormalLong or fallbackWord
end

local function isGuiReallyVisible(obj)
    local p = obj
    while p and p:IsA("GuiObject") do
        if not p.Visible then return false end
        p = p.Parent
    end
    return true
end

local function clickVirtualButton(btn)
    if not btn then return false end
    pcall(function()
        if firesignal then
            firesignal(btn.MouseButton1Down)
            firesignal(btn.MouseButton1Click)
            firesignal(btn.MouseButton1Up)
            firesignal(btn.Activated)
        end
    end)
    pcall(function()
        local pos = btn.AbsolutePosition
        local size = btn.AbsoluteSize
        local cx = pos.X + (size.X / 2)
        local cy = pos.Y + (size.Y / 2) + 36
        VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, true, game, 1)
        task.wait(0.02)
        VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, false, game, 1)
    end)
    return true
end

local function findOnScreenKey(targetText)
    targetText = string.lower(targetText)
    local vp = workspace.CurrentCamera.ViewportSize
    local bestBtn = nil
    local lowestY = -1
    for _, gui in ipairs(LocalPlayer.PlayerGui:GetDescendants()) do
        if not gui:IsDescendantOf(ScreenGui) and isGuiReallyVisible(gui) then
            if gui:IsA("TextButton") or gui:IsA("ImageButton") then
                if gui.AbsolutePosition.Y > (vp.Y * 0.48) then
                    local btnTxt = ""
                    if gui:IsA("TextButton") then
                        btnTxt = gui.Text
                    else
                        local lbl = gui:FindFirstChildWhichIsA("TextLabel", true)
                        if lbl then btnTxt = lbl.Text end
                    end
                    local clean = string.lower(btnTxt:gsub("<[^>]+>", ""):match("^%s*(.-)%s*$"))
                    if clean == targetText and gui.AbsolutePosition.Y > lowestY then
                        lowestY = gui.AbsolutePosition.Y
                        bestBtn = gui
                    end
                end
            end
        end
    end
    return bestBtn
end

local function handlePickLetterPhase()
    for _, gui in ipairs(LocalPlayer.PlayerGui:GetDescendants()) do
        if gui:IsA("TextLabel") and not gui:IsDescendantOf(ScreenGui) and isGuiReallyVisible(gui) then
            if string.lower(gui.Text):find("pilih huruf") then
                for _, btn in ipairs(LocalPlayer.PlayerGui:GetDescendants()) do
                    if (btn:IsA("TextButton") or btn:IsA("ImageButton")) and isGuiReallyVisible(btn) then
                        local t = btn:IsA("TextButton") and btn.Text or (btn:FindFirstChildWhichIsA("TextLabel", true) and btn:FindFirstChildWhichIsA("TextLabel", true).Text or "")
                        local clean = t:gsub("<[^>]+>", ""):match("^%s*(.-)%s*$")
                        if clean:match("^[A-Za-z]$") and btn.AbsolutePosition.Y < (workspace.CurrentCamera.ViewportSize.Y * 0.55) then
                            clickVirtualButton(btn)
                            return true
                        end
                    end
                end
            end
        end
    end
    return false
end

local function detectPromptAnywhere()
    local vp = workspace.CurrentCamera.ViewportSize
    local camPos = workspace.CurrentCamera.CFrame.Position
    local ignoreList = {play=true, exit=true, shop=true, menu=true, toko=true, vip=true, you=true, anda=true, ni=true, me=true, on=true, off=true}

    for _, obj in ipairs(LocalPlayer.PlayerGui:GetDescendants()) do
        if obj:IsA("TextLabel") and not obj:IsDescendantOf(ScreenGui) and isGuiReallyVisible(obj) then
            local raw = obj.Text:gsub("<[^>]+>", ""):match("^%s*(.-)%s*$")
            local ext = raw:match("[:%-]%s*([A-Za-z]{1,4})%s*$")
            if ext then
                return ext:lower(), tostring(obj) .. ext
            end
            if raw:match("^[A-Za-z]{1,4}$") and obj.AbsolutePosition.Y < (vp.Y * 0.48) then
                local low = raw:lower()
                if not ignoreList[low] then
                    return low, tostring(obj) .. low
                end
            end
        end
    end

    local bestWord = nil
    local bestId = nil
    local bestDist = 9999

    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("TextLabel") or obj:IsA("TextBox") then
            local raw = obj.Text:gsub("<[^>]+>", ""):match("^%s*(.-)%s*$")
            if raw:match("^[A-Za-z]{1,4}$") then
                local low = raw:lower()
                if not ignoreList[low] then
                    local guiHolder = obj:FindFirstAncestorWhichIsA("BillboardGui") or obj:FindFirstAncestorWhichIsA("SurfaceGui")
                    local isEnabled = true
                    if guiHolder then isEnabled = guiHolder.Enabled end
                    if isEnabled then
                        local dist = 100
                        local part = guiHolder and (guiHolder.Adornee or guiHolder.Parent)
                        if part and part:IsA("BasePart") then
                            dist = (part.Position - camPos).Magnitude
                        elseif part and part:IsA("Model") and part.PrimaryPart then
                            dist = (part.PrimaryPart.Position - camPos).Magnitude
                        end
                        if dist < bestDist then
                            bestDist = dist
                            bestWord = low
                            bestId = tostring(obj) .. low
                        end
                    end
                end
            end
        end
    end

    return bestWord, bestId
end

local function typeAndSubmitWord(word, promptPrefix)
    if not word or isAnswering then return end
    isAnswering = true
    usedWords[word] = true
    StatusLabel.Text = "Mengetik: " .. string.upper(word)

    local startIdx = 1
    if promptPrefix and string.sub(word, 1, #promptPrefix) == promptPrefix then
        startIdx = #promptPrefix + 1
    end

    for i = startIdx, #word do
        local ch = string.sub(word, i, i)
        local keyBtn = findOnScreenKey(ch)
        if keyBtn then
            clickVirtualButton(keyBtn)
        end
        task.wait(math.random(12, 20) / 100)
    end

    task.wait(0.15)
    local kirimBtn = findOnScreenKey("kirim") or findOnScreenKey("send") or findOnScreenKey("enter")
    if kirimBtn then
        clickVirtualButton(kirimBtn)
    end

    for _, rem in ipairs(ReplicatedStorage:GetDescendants()) do
        if rem:IsA("RemoteEvent") then
            local n = string.lower(rem.Name)
            if string.find(n, "word") or string.find(n, "kata") or string.find(n, "submit") or string.find(n, "jawab") or string.find(n, "answer") then
                pcall(function() rem:FireServer(word) end)
            end
        end
    end

    StatusLabel.Text = "Terkirim: " .. string.upper(word)
    task.wait(1.0)
    isAnswering = false
end

task.spawn(function()
    while task.wait(0.25) do
        if autoPlay and not isAnswering then
            if handlePickLetterPhase() then
                StatusLabel.Text = "Memilih huruf awal..."
                task.wait(0.5)
            else
                local kirimBtn = findOnScreenKey("kirim") or findOnScreenKey("send")
                if kirimBtn then
                    local prompt, turnId = detectPromptAnywhere()
                    if prompt and turnId ~= lastTurnSignature then
                        lastTurnSignature = turnId
                        StatusLabel.Text = "Terbaca [" .. string.upper(prompt) .. "]..."
                        task.wait(0.35)
                        local ans = pickBestWord(prompt)
                        if ans then
                            typeAndSubmitWord(ans, prompt)
                        else
                            StatusLabel.Text = "Kata habis: " .. string.upper(prompt)
                        end
                    elseif not prompt then
                        StatusLabel.Text = "Giliranmu! Mencari soal..."
                    end
                else
                    lastTurnSignature = ""
                    StatusLabel.Text = "Menunggu giliran kamu..."
                end
            end
        end
    end
end)

AutoBtn.MouseButton1Click:Connect(function()
    autoPlay = not autoPlay
    lastTurnSignature = ""
    AutoBtn.Text = autoPlay and "AUTO JAWAB: ON" or "AUTO JAWAB: OFF"
    AutoBtn.BackgroundColor3 = autoPlay and Color3.fromRGB(46, 160, 75) or Color3.fromRGB(180, 50, 50)
    StatusLabel.Text = autoPlay and "Menunggu giliran kamu..." or "Auto Jawab dimatikan"
end)

ModeBtn.MouseButton1Click:Connect(function()
    hardMode = not hardMode
    ModeBtn.Text = hardMode and "Target: KATA SULIT (Aktif)" or "Target: Kata Bebas/Panjang"
    ModeBtn.BackgroundColor3 = hardMode and Color3.fromRGB(160, 70, 40) or Color3.fromRGB(55, 55, 70)
end)

ManualBtn.MouseButton1Click:Connect(function()
    local prefix = InputBox.Text
    local ans = pickBestWord(prefix)
    if ans then
        InputBox.Text = ""
        typeAndSubmitWord(ans, string.lower(prefix:match("^%s*(.-)%s*$")))
    else
        StatusLabel.Text = "Kata tidak ditemukan!"
    end
end)

MinBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    AutoBtn.Visible = not minimized
    ModeBtn.Visible = not minimized
    InputBox.Visible = not minimized
    ManualBtn.Visible = not minimized
    StatusLabel.Visible = not minimized
    Watermark.Visible = not minimized
    MainFrame.Size = minimized and UDim2.new(0, 200, 0, 25) or UDim2.new(0, 200, 0, 185)
    MinBtn.Text = minimized and "+" or "-"
end)

CloseBtn.MouseButton1Click:Connect(function()
    autoPlay = false
    ScreenGui:Destroy()
end)
