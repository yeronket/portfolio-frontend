# 🔧 DNS Issue Fix - Push to GitHub

## Problem: "Could not resolve host: github.com"

Your system has a DNS resolution issue. Here are the solutions:

---

## ✅ **Solution 1: Fix DNS (Recommended)**

Run these commands:

```bash
# Add Google DNS to resolve GitHub
echo "nameserver 8.8.8.8" | sudo tee /etc/resolv.conf.d/base
sudo systemctl restart systemd-resolved

# Wait 5 seconds
sleep 5

# Test GitHub connection
ping -c 2 github.com

# If ping works, push to GitHub
cd /home/gold/Desktop/portfolio
git push origin main
```

---

## ✅ **Solution 2: Add GitHub to hosts file (Quick Fix)**

```bash
# Add GitHub IP to hosts file
echo "140.82.121.4 github.com" | sudo tee -a /etc/hosts

# Now push
cd /home/gold/Desktop/portfolio
git push origin main
```

---

## ✅ **Solution 3: Wait and Retry**

Sometimes it's just a temporary network issue:

```bash
# Wait 30 seconds
sleep 30

# Try again
cd /home/gold/Desktop/portfolio
git push origin main
```

---

## ✅ **Solution 4: Check Your WiFi/Network**

1. Make sure you're connected to WiFi
2. Try opening a web browser and visiting: https://github.com
3. If GitHub loads in browser, try pushing again

---

## 🚀 **Once DNS Works, Push with:**

```bash
cd /home/gold/Desktop/portfolio
git push origin main
```

**When prompted:**
- Username: `yeronket`
- Password: `[YOUR NEW GITHUB TOKEN]`

---

## 🔍 **Test Your Connection:**

```bash
# Test internet
ping -c 2 8.8.8.8

# Test GitHub
ping -c 2 github.com

# If both work, you're good to push!
```

---

## ⚠️ **Alternative: Deploy Locally First**

While waiting for internet to stabilize, you can:

1. Test your frontend locally: `npm run dev`
2. Test your backend locally: `cd server && node index.js`
3. Make sure everything works
4. Then push when internet is stable

---

**Try Solution 2 (Quick Fix) first - it's the easiest!**
