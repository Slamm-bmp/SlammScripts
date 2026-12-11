local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualInputManager = game:GetService("VirtualInputManager")
local LocalPlayer = Players.LocalPlayer

local autoPlay = false
local hardMode = true
local minimized = false
local isAnswering = false
local answeredThisTurn = false
local usedWords = {}
local wordList = {"abadi","acak","akhir","aktif","alam","aman","anak","angin","angka","angkat","anjing","api","arah","asap","asli","atap","atas","awan","ayam","baca","badai","badan","bagus","bahasa","baik","baju","bakar","balas","balik","bambu","bangun","banjir","bantu","banyak","bapak","barang","barat","baru","basah","batu","bawa","bawah","bayar","bebas","beda","bekerja","belajar","beli","belum","benar","benci","benda","berat","berdiri","beri","berita","besar","besi","besok","biaya","bicara","bintang","biru","bisa","bodoh","bohong","bola","boleh","buah","buang","buat","buka","bukan","bukit","buku","bulan","bulat","bumi","bunga","bunuh","bunyi","burung","busuk","buta","butuh","cabang","cahaya","cair","cantik","capek","cara","cari","catat","cepat","cerah","cerdas","cerita","cinta","cipta","cium","coba","cocok","cuaca","cuci","cukup","curi","dada","daerah","daftar","daging","dalam","damai","danau","dapat","dapur","darah","darat","datang","daun","dekat","dengan","dengar","depan","desa","dingin","diri","doa","dokter","dorong","dosa","dua","duduk","dunia","ekor","emas","empat","enak","enam","energi","fajar","fakta","foto","gajah","gaji","gambar","gampang","ganti","garam","garis","gelap","gelas","gempa","gerak","gigi","gigit","gila","gula","gunung","guru","habis","hadiah","hadir","hakim","halaman","halus","hampir","hancur","hangat","hantu","hapus","harap","harga","hari","harimau","harta","harum","harus","hasil","hati","haus","hebat","hewan","hijau","hilang","hitam","hitung","hujan","hukum","hutan","ibu","ikan","ikat","ikut","ilmu","indah","ingat","ingin","ini","isi","istirahat","jalan","jam","jarak","jarang","jari","jatuh","jauh","jawab","jelas","jembatan","jendela","jenis","jeruk","jiwa","jual","jujur","jumlah","kabar","kaca","kacang","kaki","kalah","kali","kamar","kambing","kami","kamu","kanan","kantor","kapal","karena","karet","karya","kasih","kata","kaya","kayu","kecil","kejar","kelas","keluar","keluarga","kembali","kembang","kenal","kentang","kenyang","kepala","keras","kerja","kertas","ketawa","kiri","kirim","kita","kolam","kopi","kota","kotor","kuat","kucing","kuda","kue","kulit","kunci","kuning","kupu","kurang","kursi","kurus","lagu","lahir","lain","laki","laku","lalat","lama","lampu","langit","langkah","lantai","lapar","lari","laut","lawan","layar","lebar","lebih","leher","lelah","lemah","lemak","lemari","lembah","lembut","lempar","lengkap","lepas","lewat","lihat","lima","lingkaran","listrik","lobak","lompat","loncat","luas","lubang","lucu","luka","lupa","lurus","maaf","macan","mahal","main","makan","malam","malas","malu","mana","mandi","manis","manusia","marah","mari","masa","masak","masalah","masuk","mata","matahari","mati","mau","meja","merah","merdeka","mesin","minum","minyak","miskin","mobil","modal","monyet","muda","mudah","muka","mulai","mulut","murah","murid","musim","musuh","nafas","naik","nama","nasi","negara","nenek","nyaman","nyamuk","nyanyi","nyata","obat","orang","otak","padat","pagi","pahit","pakaian","paksa","paku","paling","panas","pandai","panjang","pantai","papan","pasar","pasir","pasti","patah","payung","pecah","pedas","pegang","pekerjaan","pelan","pelangi","peluk","pendek","penuh","perahu","perang","percaya","perempuan","pergi","periksa","perintah","perlu","perut","pesan","pesta","peta","pikir","pilih","pindah","pinggir","pintar","pintu","piring","pisang","pisau","pohon","polisi","potong","puas","pukul","pulang","pulau","pun","puncak","punya","putih","putus","racun","raja","rajin","ramai","rambut","rasa","rata","ratus","ribu","ringan","roda","rokok","roti","rumah","rumput","rusak","sabar","sabun","sakit","salah","salam","sama","sampah","sampai","sana","sandal","sangat","sapi","satu","saudara","sawah","sayang","sayap","sayur","sebab","sebelah","sebentar","sebut","sedang","sedih","sedikit","segar","sehat","sejarah","sekali","sekarang","sekolah","selalu","selamat","selatan","selesai","semangka","sembuh","semua","semut","senang","sendiri","sendok","senjata","sepak","sepatu","sepeda","serang","sering","sesuai","setuju","siang","siap","siapa","sibuk","sifat","sikat","siku","simpan","sinar","singa","sini","sisa","siswa","soal","sopan","sore","suara","sudah","suka","sulit","sungai","surat","susah","susu","tahu","tahun","tajam","takut","tali","taman","tambah","tanah","tanam","tangan","tangga","tangkap","tanya","tari","tarik","tas","tebal","teduh","tegak","teman","tempat","tenang","tengah","tentara","terang","terbang","terima","tertawa","terus","tetap","tidak","tidur","tiga","tikus","timur","tinggal","tinggi","tipis","toko","tolong","topi","tua","tuhan","tujuan","tujuh","tukang","tulang","tulis","tumbuh","tunggu","turun","tutup","uang","udara","ujung","ular","ulang","umur","undang","ungu","untuk","usaha","usia","utama","utara","wajah","waktu","warna","warung","yakin","zaman","zigzag","zona"}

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
MainFrame.Position = UDim2.new(0.05, 0, 0.22, 0)
MainFrame.Size = UDim2.new(0, 215, 0, 195)
MainFrame.Active = true
MainFrame.Draggable = true

Title.Parent = MainFrame
Title.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
Title.BorderSizePixel = 0
Title.Size = UDim2.new(1, 0, 0, 26)
Title.Font = Enum.Font.GothamBold
Title.Text = "  Auto Sambung Kata"
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 12

MinBtn.Parent = MainFrame
MinBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
MinBtn.BorderSizePixel = 0
MinBtn.Position = UDim2.new(1, -52, 0, 0)
MinBtn.Size = UDim2.new(0, 26, 0, 26)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.Text = "-"
MinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinBtn.TextSize = 16

CloseBtn.Parent = MainFrame
CloseBtn.BackgroundColor3 = Color3.fromRGB(185, 50, 50)
CloseBtn.BorderSizePixel = 0
CloseBtn.Position = UDim2.new(1, -26, 0, 0)
CloseBtn.Size = UDim2.new(0, 26, 0, 26)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 14

AutoBtn.Parent = MainFrame
AutoBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
AutoBtn.BorderSizePixel = 0
AutoBtn.Position = UDim2.new(0.06, 0, 0.17, 0)
AutoBtn.Size = UDim2.new(0.88, 0, 0, 32)
AutoBtn.Font = Enum.Font.GothamBold
AutoBtn.Text = "AUTO JAWAB: OFF"
AutoBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
AutoBtn.TextSize = 12

ModeBtn.Parent = MainFrame
ModeBtn.BackgroundColor3 = Color3.fromRGB(160, 70, 40)
ModeBtn.BorderSizePixel = 0
ModeBtn.Position = UDim2.new(0.06, 0, 0.37, 0)
ModeBtn.Size = UDim2.new(0.88, 0, 0, 24)
ModeBtn.Font = Enum.Font.GothamSemibold
ModeBtn.Text = "Target: KATA SULIT (Aktif)"
ModeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ModeBtn.TextSize = 10

InputBox.Parent = MainFrame
InputBox.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
InputBox.BorderSizePixel = 0
InputBox.Position = UDim2.new(0.06, 0, 0.53, 0)
InputBox.Size = UDim2.new(0.56, 0, 0, 26)
InputBox.Font = Enum.Font.GothamSemibold
InputBox.PlaceholderText = "Manual awal..."
InputBox.Text = ""
InputBox.TextColor3 = Color3.fromRGB(255, 255, 255)
InputBox.TextSize = 11

ManualBtn.Parent = MainFrame
ManualBtn.BackgroundColor3 = Color3.fromRGB(50, 120, 190)
ManualBtn.BorderSizePixel = 0
ManualBtn.Position = UDim2.new(0.65, 0, 0.53, 0)
ManualBtn.Size = UDim2.new(0.29, 0, 0, 26)
ManualBtn.Font = Enum.Font.GothamBold
ManualBtn.Text = "Jawab"
ManualBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ManualBtn.TextSize = 11

StatusLabel.Parent = MainFrame
StatusLabel.BackgroundTransparency = 1
StatusLabel.Position = UDim2.new(0.06, 0, 0.70, 0)
StatusLabel.Size = UDim2.new(0.88, 0, 0, 22)
StatusLabel.Font = Enum.Font.Gotham
StatusLabel.Text = "Status: Menunggu giliran..."
StatusLabel.TextColor3 = Color3.fromRGB(180, 230, 180)
StatusLabel.TextSize = 10

Watermark.Parent = MainFrame
Watermark.BackgroundTransparency = 1
Watermark.Position = UDim2.new(0, 0, 0.86, 0)
Watermark.Size = UDim2.new(1, 0, 0, 20)
Watermark.Font = Enum.Font.GothamSemibold
Watermark.Text = "By: Slamm"
Watermark.TextColor3 = Color3.fromRGB(150, 150, 165)
Watermark.TextSize = 11
local function isHardEnding(w)
    local l1, l2 = string.sub(w, -1), string.sub(w, -2)
    return (l1 == "x" or l1 == "z" or l1 == "q" or l1 == "f" or l1 == "v" or l1 == "y" or l1 == "w" or l2 == "ng" or l2 == "ny" or l2 == "kh" or l2 == "sy")
end

local function pickBestWord(prefix)
    prefix = string.lower(prefix:match("^%s*(.-)%s*$"))
    if prefix == "" then return nil end
    local bestHard, bestNormal = nil, nil
    for _, w in ipairs(wordList) do
        if not usedWords[w] and string.sub(w, 1, #prefix) == prefix and #w > #prefix then
            if isHardEnding(w) then
                if not bestHard or #w > #bestHard then bestHard = w end
            else
                if not bestNormal or #w > #bestNormal then bestNormal = w end
            end
        end
    end
    if hardMode and bestHard then return bestHard end
    return bestHard or bestNormal
end

local function isGuiReallyVisible(obj)
    local p = obj
    while p and p:IsA("GuiObject") do
        if not p.Visible then return false end
        p = p.Parent
    end
    return true
end

local function findOnScreenKey(targetText)
    targetText = string.lower(targetText)
    for _, gui in ipairs(LocalPlayer.PlayerGui:GetDescendants()) do
        if not gui:IsDescendantOf(ScreenGui) and isGuiReallyVisible(gui) then
            if gui:IsA("TextButton") or gui:IsA("ImageButton") then
                local btnTxt = ""
                if gui:IsA("TextButton") then
                    btnTxt = gui.Text
                else
                    local lbl = gui:FindFirstChildWhichIsA("TextLabel", true)
                    if lbl then btnTxt = lbl.Text end
                end
                local clean = string.lower(btnTxt:gsub("<[^>]+>", ""):match("^%s*(.-)%s*$"))
                if clean == targetText then
                    return gui
                end
            end
        end
    end
    return nil
end

local function clickVirtualButton(btn)
    if not btn then return false end
    pcall(function()
        if firesignal then
            firesignal(btn.MouseButton1Click)
            firesignal(btn.Activated)
        end
    end)
    pcall(function()
        local pos = btn.AbsolutePosition
        local size = btn.AbsoluteSize
        local cx = pos.X + (size.X / 2)
        local cy = pos.Y + (size.Y / 2) + 36
        VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, true, game, 1)
        task.wait(0.03)
        VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, false, game, 1)
    end)
    return true
end

local function checkIsMyTurn()
    local kirimBtn = findOnScreenKey("kirim") or findOnScreenKey("send") or findOnScreenKey("enter")
    if kirimBtn then return true end
    for _, gui in ipairs(LocalPlayer.PlayerGui:GetDescendants()) do
        if gui:IsA("TextLabel") and not gui:IsDescendantOf(ScreenGui) and isGuiReallyVisible(gui) then
            local txt = string.lower(gui.Text:gsub("<[^>]+>", ""))
            if txt:find("tulis kata yang diawali") or txt:find("giliranmu") or txt:find("your turn") then
                return true
            end
        end
    end
    return false
end

local function detectGamePrompt()
    local bestPrompt = nil
    local highestScore = -1
    for _, gui in ipairs(LocalPlayer.PlayerGui:GetDescendants()) do
        if gui:IsA("TextLabel") and not gui:IsDescendantOf(ScreenGui) and isGuiReallyVisible(gui) then
            local raw = gui.Text:gsub("<[^>]+>", ""):match("^%s*(.-)%s*$")
            if raw ~= "" then
                local isKeyboardLetter = false
                if gui.Parent and (gui.Parent:IsA("TextButton") or gui.Parent:IsA("ImageButton")) then
                    isKeyboardLetter = true
                end
                if gui.AbsolutePosition.Y > (workspace.CurrentCamera.ViewportSize.Y * 0.52) then
                    isKeyboardLetter = true
                end
                if not isKeyboardLetter then
                    local candidate = nil
                    local score = gui.TextSize or 14
                    if raw:match("^[A-Za-z]{1,4}$") then
                        local low = raw:lower()
                        if low ~= "play" and low ~= "exit" and low ~= "shop" and low ~= "menu" and low ~= "batal" and low ~= "hapus" and low ~= "kirim" then
                            candidate = low
                            score = score + 50
                        end
                    end
                    local ext = raw:match("[:%-]%s*([A-Za-z]{1,4})%s*$")
                    if ext then
                        candidate = ext:lower()
                        score = score + 60
                    end
                    if candidate and score > highestScore then
                        highestScore = score
                        bestPrompt = candidate
                    end
                end
            end
        end
    end
    return bestPrompt
end

local function typeAndSubmitWord(word, promptPrefix)
    if not word or isAnswering then return end
    isAnswering = true
    answeredThisTurn = true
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
        else
            pcall(function()
                local keyCode = Enum.KeyCode[string.upper(ch)]
                if keyCode then
                    VirtualInputManager:SendKeyEvent(true, keyCode, false, game)
                    task.wait(0.03)
                    VirtualInputManager:SendKeyEvent(false, keyCode, false, game)
                end
            end)
        end
        task.wait(math.random(12, 24) / 100)
    end

    task.wait(0.18)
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
    task.wait(0.8)
    isAnswering = false
end

task.spawn(function()
    while task.wait(0.25) do
        if autoPlay and not isAnswering then
            local myTurn = checkIsMyTurn()
            if myTurn then
                if not answeredThisTurn then
                    local prompt = detectGamePrompt()
                    if prompt then
                        StatusLabel.Text = "Awalan [" .. string.upper(prompt) .. "]..."
                        task.wait(0.35)
                        local ans = pickBestWord(prompt)
                        if ans then
                            typeAndSubmitWord(ans, prompt)
                        else
                            StatusLabel.Text = "Tidak ada kata: " .. string.upper(prompt)
                        end
                    else
                        StatusLabel.Text = "Giliranmu! Mencari huruf..."
                    end
                else
                    StatusLabel.Text = "Menunggu giliran lawan..."
                end
            else
                if answeredThisTurn then
                    answeredThisTurn = false
                end
                StatusLabel.Text = "Menunggu giliran kamu..."
            end
        end
    end
end)

AutoBtn.MouseButton1Click:Connect(function()
    autoPlay = not autoPlay
    answeredThisTurn = false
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
    MainFrame.Size = minimized and UDim2.new(0, 215, 0, 26) or UDim2.new(0, 215, 0, 195)
    MinBtn.Text = minimized and "+" or "-"
end)

CloseBtn.MouseButton1Click:Connect(function()
    autoPlay = false
    ScreenGui:Destroy()
end)
