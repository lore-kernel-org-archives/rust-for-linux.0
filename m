Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795895384;
	b=G6FEangLEfA3+CDvkLrPNmWcL45/F7b7Vew6aYxFvjnoRkQmJsOtyFe4glSr7349wvMv
	 vXfznrwsok2mfYXXnibBioTUxKdJn7UFHssBevwbkjNouLa2FauVsRfmoxonDVvZHvgmF
	 WLrGtORHE/VDAzf4S1lWCJLpozKiJeg7U03Tks2SuJNtp1IFq3ZG32DXxWmnGQmLNfHVh
	 SmTP/PtfCpR/whf6nf1pKM/JnWVi+POv/PV0ulqZceZUkaO9StH/tgjYnlSPRIMogO++i
	 qPDqKcK1wE0/+uThUrSp4mU12k+ZKodWmKaGlNQ3ANiCsPsZFK9xxtyJhTe60BQPBoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795895384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PG5NV45/wyaam7PYnEUhfoEFF5Bp43zcOBj1SxrKl5M=;
	b=QL+gnLdQEjLYzFJUFiunD1T8CcKa8XcilFiFL4zuhSsA35vItEftfwqmaGf6vYb2UWYf
	 axA/SqnXQFPzGYXDtFajgjEpeLxr3icwf8Lw9y7Rmw7qpRXnYbOeJLdJAWT4f5yN9uQAI
	 fNLGcUdWsjAN+R3uacwoZEGxFMU7n5I86T+jCzbxveQqIpbaFC6LtNORpYiEf3OzC6ppg
	 DsCrmOZU4ciIfnl59Khr4qJeXBikUXY3b4kAYD9lO2SC/hMerul/owXZtR1RAHZiz5YH2
	 GNJPzAeEVj8TP2G9RY/v34EympwYl1Fdwe60rHeEpVmAVA9Y+F0VWsushzdoJ/RXoYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=paNvnTJJ;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98DF4606A31C
	for <rust-for-linux@vger.kernel.org>; Sat, 28 Nov 2026 19:49:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98DF4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=paNvnTJJ
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-386a9c93b4eso4460072eec.1
        for <rust-for-linux@vger.kernel.org>; Sat, 28 Nov 2026 11:49:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795895383; x=1796500183; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PG5NV45/wyaam7PYnEUhfoEFF5Bp43zcOBj1SxrKl5M=;
        b=paNvnTJJ4BaGsQ6HIRAf10sHX5NsaBRgArqytHM18FrrmSDuG+aZDjXLlX5X1/y6Lf
         /VIK3//uHJkMaZTmD6ZVP0Xt6BGnvUgvvoZ5zTAAvazx8BV6wdr4Ai3lwf7YNiYt0UtF
         8MzzDpWiGtth6YBzZrnFoZZWmjfFwcFSestdR4ezfRZSjl8mgH2k+ts2NVxB4WrDHWRv
         2ypwZJej5yjeIKcEZnPmYEGOHFoC8e8mitjuQI2XtpgCNh5aSUfzD1uJIRfPw7SfWlw8
         yTe4JfXri8JGdV+nI/VL+uVHzO9Aj8UIysPraCwjNd86AJaMyCen5BihI07Vo9UBNXxF
         P2fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795895383; x=1796500183;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PG5NV45/wyaam7PYnEUhfoEFF5Bp43zcOBj1SxrKl5M=;
        b=z5N8KQYaH7vRkZGGqvqigDQArBq/qZN5FMX7SnYIQS6neVIgZQiyf4KcZcwCrT0W3Q
         32FkcpwW1tq71K4906+IdfC6E6GIQy+gJk5Jzoks0at9hItyf2w77trBBKth8cKUmOHV
         ye+7hWmguTysH8EuZpocyiqNREojfvY8F4JxIy7Wx7IoHYcU1PSSz0RdKhxCyazqR+l9
         Qo9CnRRGTSYBBeRNJMlBkTZGKBFmr6WBvInPVYpxXvM+Zs9TnLhsV232CO8uPmpALu48
         CPuG+73ZTogLeKbecYYNd/a6pxBzoKonqVMk556CVIXt1icgaGLorIRhOyDMy1SJMl4U
         9uzg==
X-Forwarded-Encrypted: i=1; AL+hErFTW9gpDbrD8uVKG1hbPGhxVeLoEWAW2yK80DqITb80kDVbEWLI4aEo0GrwBOoQzNkZza8w3tYB4ZFdPG8/HA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9j9XO5fHDIW8JOpQwUjniqakBS5Sc0ces32SpkkvihI08bqSK9
	XDnxKNiLHQL8W/i9hmlfaDFTU0i4pkQtNN7don/w32KZQUDqGfTWVWra
X-Gm-Gg: AZFdTZffhxPG54BAgWxL8KjQKCig8ASRkCHvMzQdBl9eL+HW3oM3mOHry7Hff0Tv/Dx
	RLo7qB4phl0zhT2pytOttQiBsQwN5l6YAD90lWG0MEtHj+xk7OO5fvih9TDIikpIXUbCEOC+tpX
	Hk6vrRU2X4Q4rqgp4FvLMfRSUAunO+2XywCeNosYvArxnvmVB/u+ZmnHY03MXujMKcg8KVuki69
	3waasxiDHHE8yeVLzKGPrdQnAeCHcP6/XXDirddB2y1q6HJlvjkNkOkcRXV3v4630w/HgSIfMpd
	kCrZGlptloBWoT+nBpyBVCwmb6UMBIo7K3D36XIoDTon0BEmvA+RElmRH2DaWzbI+WMqTwlcsZQ
	Sys+TsG+Xe2shgRCzcaUZNx3sVFBAo05hHogJnZszkQefWwp4/4pEyD/6MTFJ8em4h2L19of28Q
	UHHtTmyNmc9LVXPbLVl/ene2J9GrrT611nhQbgv/CtnWemVgZXM97r0hCA1FYZi6oVPcQsiRASa
	QCYktccOQsEQyOAlls8vDUqEuNOVLR6Kycx197Xq8T6nO4mEGSUDevpqqGFAlBljYohf9ElyiiP
	2n2o92AglVA6vWtDrqn6vKGJCCekNmwRa99OMXu+rHoao06d1r6K76cKzQjo
X-Received: by 2002:a05:693c:8951:10b0:386:b4a1:d92a with SMTP id 5a478bee46e88-386b4a1daa3mr18503599eec.1.1795895382514;
        Sat, 28 Nov 2026 11:49:42 -0800 (PST)
Received: from WannaCry ([2405:201:a418:c1d0:90a2:f39d:9eab:aa4d])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm94635987eec.21.2026.11.28.11.49.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 11:49:42 -0800 (PST)
From: Adhyansh Verma <adhyanshverma2010@gmail.com>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Carlos Llamas <cmllamas@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	rust-for-linux@vger.kernel.org
Subject: [PATCH v3] rust_binder: unfreeze process before returning on allocation failure
Date: Sun, 29 Nov 2026 01:19:24 +0530
Message-ID: <20261128194924.53915-1-adhyanshverma2010@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128175631.27887-1-adhyanshverma2010@gmail.com>
References: <20261128175631.27887-1-adhyanshverma2010@gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

In Process::ioctl_freeze(), when info.enable == 0 (unfreeze request),
the driver calls self.prepare_freeze_messages()? before acquiring
self.inner.lock() to reset inner.is_frozen = IsFrozen::No.

If prepare_freeze_messages() fails due to memory allocation failure
(AllocError), the ? operator immediately returns Err(ENOMEM).
Consequently, inner.is_frozen is never updated to IsFrozen::No, leaving
the target process permanently frozen. Furthermore, preparing messages
with GFP_KERNEL before clearing is_frozen leaves a window where
concurrent operations observe stale IsFrozen::Yes, failing early in
top-level ioctl_freeze() leaves other binder contexts of the process
frozen, and dropping unfreeze notifications on allocation failure leaves
freeze listeners out of sync.

Unfreezing the process itself is a zero-allocation operation and must
succeed so that incoming transactions are not blocked.

Update ioctl_freeze() to:
- Reset inner.is_frozen = IsFrozen::No, inner.sync_recv = false, and
  inner.async_recv = false under lock before calling
  prepare_freeze_messages(), avoiding race windows with concurrent
  operations.
- Maintain a freeze_version counter on ProcessInner incremented on every
  is_frozen transition, allowing FreezeListener instances to detect state
  changes and avoid suppressing notifications even if an intermediate
  notification could not be allocated due to OOM.
- Continue unfreezing all matching process contexts in top-level
  ioctl_freeze() even if message preparation on one context fails.
- Return Err(ENOMEM) after ensuring processes have been unfrozen if
  prepare_freeze_messages() fails.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Signed-off-by: Adhyansh Verma <adhyanshverma2010@gmail.com>
---
v2 -> v3:
- Add freeze_version counter to ProcessInner and track last_freeze_version
  on FreezeListener so that listeners detect state transitions even if
  unfreeze notification allocation fails under OOM
v1 -> v2:
- Clear inner.is_frozen, sync_recv, and async_recv under lock before
  calling prepare_freeze_messages() to prevent concurrent callers from
  observing stale IsFrozen::Yes state
- Iterate through all matching process contexts in top-level
  ioctl_freeze() during unfreeze, ensuring all contexts are unfrozen even
  if one hits an allocation error

 drivers/android/binder/freeze.rs  | 22 ++++++++++++---
 drivers/android/binder/process.rs | 47 +++++++++++++++++++++++--------
 2 files changed, 53 insertions(+), 16 deletions(-)

diff --git a/drivers/android/binder/freeze.rs b/drivers/android/binder/freeze.rs
index 69e058e6d81..5f871963bce 100644
--- a/drivers/android/binder/freeze.rs
+++ b/drivers/android/binder/freeze.rs
@@ -29,6 +29,8 @@ pub(crate) struct FreezeListener {
     cookie: FreezeCookie,
     /// What value of `is_frozen` did we most recently tell userspace about?
     last_is_frozen: Option<bool>,
+    /// The owner's freeze_version that was last reported to userspace.
+    last_freeze_version: u64,
     /// We sent a `BR_FROZEN_BINDER` and we are waiting for `BC_FREEZE_NOTIFICATION_DONE` before
     /// sending any other commands.
     is_pending: bool,
@@ -120,8 +122,11 @@ fn do_work(
             writer.write_payload(&self.cookie.0)?;
             Ok(true)
         } else {
-            let is_frozen = freeze.node.owner.inner.lock().is_frozen.is_fully_frozen();
-            if freeze.last_is_frozen == Some(is_frozen) {
+            let (is_frozen, owner_version) = {
+                let inner = freeze.node.owner.inner.lock();
+                (inner.is_frozen.is_fully_frozen(), inner.freeze_version)
+            };
+            if freeze.last_freeze_version == owner_version {
                 return Ok(true);
             }
 
@@ -130,6 +135,7 @@ fn do_work(
             state_info.cookie = freeze.cookie.0;
             freeze.is_pending = true;
             freeze.last_is_frozen = Some(is_frozen);
+            freeze.last_freeze_version = owner_version;
             drop(node_refs);
 
             writer.write_code(BR_FROZEN_BINDER)?;
@@ -239,6 +245,7 @@ pub(crate) fn request_freeze_notif(self: &Arc<Self>, reader: &mut UserSliceReade
                         cookie,
                         node: info.node_ref().node.clone(),
                         last_is_frozen: None,
+                        last_freeze_version: 0,
                         is_pending: false,
                         is_clearing: false,
                         num_pending_duplicates: 0,
@@ -255,6 +262,7 @@ pub(crate) fn request_freeze_notif(self: &Arc<Self>, reader: &mut UserSliceReade
                     dupe.num_cleared_duplicates += 1;
                 }
                 dupe.last_is_frozen = None;
+                dupe.last_freeze_version = 0;
                 dupe.is_pending = false;
                 dupe.is_clearing = false;
             }
@@ -294,8 +302,14 @@ pub(crate) fn freeze_notif_done(self: &Arc<Self>, reader: &mut UserSliceReader)
                 );
                 return Err(EINVAL);
             }
-            let is_frozen = freeze.node.owner.inner.lock().is_frozen.is_fully_frozen();
-            if freeze.is_clearing || freeze.last_is_frozen != Some(is_frozen) {
+            let (is_frozen, owner_version) = {
+                let inner = freeze.node.owner.inner.lock();
+                (inner.is_frozen.is_fully_frozen(), inner.freeze_version)
+            };
+            if freeze.is_clearing
+                || freeze.last_freeze_version != owner_version
+                || freeze.last_is_frozen != Some(is_frozen)
+            {
                 // Immediately send another FreezeMessage.
                 clear_msg = Some(FreezeMessage::init(alloc, cookie, self.task.pid()));
             }
diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
index 1f4cb43f1de..12fcee397b9 100644
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -139,6 +139,9 @@ pub(crate) struct ProcessInner {
     outstanding_txns: u32,
     /// Process is frozen and unable to service binder transactions.
     pub(crate) is_frozen: IsFrozen,
+    /// Version counter incremented on every change to `is_frozen` to ensure freeze listeners
     /// detect state transitions even if message allocation fails under OOM.
+    pub(crate) freeze_version: u64,
     /// Process received sync transactions since last frozen.
     pub(crate) sync_recv: bool,
     /// Process received async transactions since last frozen.
@@ -165,6 +168,7 @@ fn new() -> Self {
             defer_work: DeferWorks::default(),
             outstanding_txns: 0,
             is_frozen: IsFrozen::No,
+            freeze_version: 0,
             sync_recv: false,
             async_recv: false,
             binderfs_file: None,
@@ -1536,14 +1540,21 @@ pub(crate) fn drop_outstanding_txn(&self) {
     #[export_name = "rust_binder_freeze"]
     pub(crate) fn ioctl_freeze(&self, info: &BinderFreezeInfo) -> Result {
         if info.enable == 0 {
-            let msgs = self.prepare_freeze_messages()?;
-            let mut inner = self.inner.lock();
-            inner.sync_recv = false;
-            inner.async_recv = false;
-            inner.is_frozen = IsFrozen::No;
-            drop(inner);
-            msgs.send_messages();
-            return Ok(());
+            {
+                let mut inner = self.inner.lock();
+                inner.sync_recv = false;
+                inner.async_recv = false;
+                inner.is_frozen = IsFrozen::No;
+                inner.freeze_version = inner.freeze_version.wrapping_add(1);
+            }
+            let msgs = self.prepare_freeze_messages();
+            return match msgs {
+                Ok(msgs) => {
+                    msgs.send_messages();
+                    Ok(())
+                }
+                Err(kernel::alloc::AllocError) => Err(ENOMEM),
+            };
         }
 
         let mut inner = self.inner.lock();
@@ -1583,12 +1594,17 @@ pub(crate) fn ioctl_freeze(&self, info: &BinderFreezeInfo) -> Result {
             drop(inner);
             match self.prepare_freeze_messages() {
                 Ok(batch) => {
-                    self.inner.lock().is_frozen = IsFrozen::Yes;
+                    let mut inner = self.inner.lock();
+                    inner.is_frozen = IsFrozen::Yes;
+                    inner.freeze_version = inner.freeze_version.wrapping_add(1);
+                    drop(inner);
                     batch.send_messages();
                     Ok(())
                 }
                 Err(kernel::alloc::AllocError) => {
-                    self.inner.lock().is_frozen = IsFrozen::No;
+                    let mut inner = self.inner.lock();
+                    inner.is_frozen = IsFrozen::No;
+                    inner.freeze_version = inner.freeze_version.wrapping_add(1);
                     Err(ENOMEM)
                 }
             }
@@ -1648,10 +1664,17 @@ fn ioctl_freeze(reader: &mut UserSliceReader) -> Result {
         }
     }
 
+    let mut unfreeze_res = Ok(());
     for proc in procs {
-        proc.ioctl_freeze(&info)?;
+        if let Err(err) = proc.ioctl_freeze(&info) {
+            if info.enable == 0 {
+                unfreeze_res = Err(err);
+            } else {
+                return Err(err);
+            }
+        }
     }
-    Ok(())
+    unfreeze_res
 }
 
 /// The ioctl handler.
-- 
2.56.1
