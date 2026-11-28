Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795888611;
	b=KcOXn5Lwr0d2NKcl7SVpHjoteszYz5qMZB7fDJTmRupBnVrVxJ/FtwJQiaEZRkswohBQ
	 q3YTHMUArwIx11csAS0vCOE7qfXk2QLNG9m4S8iJnA+hxnTzpECAMt383Bk+UdmY6g38W
	 neduwka6pNwJNb68gh+uDaP3YJ3uhB+RHG2xo1Mk/AHGnzniMjfJyu0ellN1dFz6v6hfk
	 nvmGHQDcutzYw0PFyMIH+TcAX0TD37nX4Q7h8opJpFSRvlGUvn5mCvoB/04euM1weVWMl
	 qp7Xo4Siyzz62RMKLzYOSn6Uhoz+kZ5nkIOe3Wa53D2i0EpXX+K0dEOyX+h0ljBtv5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795888611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U0KU1laUbMqFeMskzPNmEhOcjD0bVqUHmv+4niN0lcs=;
	b=WuINVBR6oyt5qHpNCgkQeMtPk7NCPPPe/fZIYfWbJgiRyjy0j9rF/9BltXWKQy38h3uU
	 GPohL81WFFp6konxysdFeH/4BcvcumPNpXyxpzCKa2t4lNi5OewovTunOdvMcBU1eXR8b
	 ko79m5OHX3k12JmXe8ozUkQ9nysIWjxDSmSOfVL7tJL2OmF74XoH1O35P9uFbXWeddrZk
	 dIF4Xq5SzovQnMvZ+VFMSrne2pbV2mCJicxobqq3WzeJIZhX9umlE2SpBG/cIckN4Phw0
	 NHjKh9Rhv84Xjo6wWRs4IbTbkP4haXII0QE4mNXugf/LN6C7MPklAlL8V7i5IDyRZ8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OYUq4pnj;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F9B1606A330
	for <rust-for-linux@vger.kernel.org>; Sat, 28 Nov 2026 17:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F9B1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OYUq4pnj
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-377157fde7bso2826746eec.0
        for <rust-for-linux@vger.kernel.org>; Sat, 28 Nov 2026 09:56:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795888610; x=1796493410; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U0KU1laUbMqFeMskzPNmEhOcjD0bVqUHmv+4niN0lcs=;
        b=OYUq4pnjKKw7l4tZFDEv61/NklvQx0Vg26yHN7UhwJpLt5eGAUXWfsr15qdf2u/DPf
         BOQkFTl3rp6k0f9fANIB9ddDAFs7P3mkG+0CFEVyCwLXfIsiVwUQ0/49lMW/vvQZR7qO
         8Gm+cWMphSUavZnbDkvrjh5RoTFOzJvE50au+jhXnp9IPzZtP7yLnaJ3Nu6NpWL4JZOW
         YqvSmPWdm6M0ChijvMSNwni7/vtXQLoIL/U+byktvKvVgN7CZCJFT9uFs8dGU5SpBFcR
         V6gFNb5kSuSdoW9jSQr0kUSIIbXAtBpgxZO6MTWh+Ys0GzZvLgC6VtA/8W4HtsU6XWSa
         D8qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795888610; x=1796493410;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U0KU1laUbMqFeMskzPNmEhOcjD0bVqUHmv+4niN0lcs=;
        b=ycH5h9IW9unhnkId+5KBIBHnMT4p/PYIo59g8YNFyvc9tiivuL1aukV1c9BYU1OitG
         BR1/PXTlkmrs1BQNuhox3LrAqrbMn32pXV21TtZZdqVPX5y/voKHoMP5BEHsk1LXJ26D
         t8s/IUEuUG5zjUHeEUcYxeiPnAvRkvdK/5J0Yj570NLBM2Bbgkx9vgwVsHYLHzpxLcOp
         BOrRzj8+l8CVQKUblzxj8KCQKLWCcg7+dC1H/ZR38DzYbmVea4DmfI45093yCHH71PZZ
         8Paemdan0vpcAoiVQOG43zgAIAogg+j6NwwE8+Tc1QNAkFUjns66hWyg7xZ0RWvUkCX8
         jQEw==
X-Forwarded-Encrypted: i=1; AL+hErHRHV4InkTi+aXCTXRmzhfXgmXKhiG6uiEzDXpfB+nydkQSsKlkb+e621e1KsjMvvbfTm33hREtZ34ohoq+pQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8l1S3pzU0gRkgMwmTmdT93Sz/MfH3zYG02U3owRAHEFXAnpwdd
	Pu5vM7xIG0p8uIfB5YysiqmfSdx3rjXftYDvWbShwwqAyNu9XMlcmd/O
X-Gm-Gg: AZFdTZe8Pfe2lX4uWbicMPagBJpeZJ9o+6krimY2y6NWlBQBRm7xgN9OVgipXwH0ox7
	KZ7uBsrHCxjEsUcQoNhNNuyyFhalv1Tgz0t0f6R62zrSW7fmDugOY6UgV2xmDpKHh14KW4yf/Ap
	pmsKtwpyFwt7sO4Fo8x1zJ3sh6kuzTxz/EXxY0ktS5sUph9Tm9EBzjyexgHDSiLv30dr6kmA9ry
	0KAyz4GNyfTAkhFbJjRBnJoo/nYXJr77LUVuKbN0Kfb/fulC2+Q9hPWLtGXYMLMtC6hysAkQC3a
	AJiERVuAOLjuk02ppdz75+fv5CsYLYxhvIxQHi9vIVElcSHNGuIbR/rM4UDYzdom6GB2XPNKlPv
	F17Wd0M68f5aq9vlCdeLucsC2egnCmo4/GFH297J0LRgxNGwmVLMuxJN/8DMAAKp1XGPwIYXoXg
	wtP5EYdbxa1DdKLaYXCilMge4RUwTxgy1dXV4iFEoq2dxgmv4bmEc54k6kV1ffFQG5NUVl9h7BO
	HqaorBQmb2A9NR0V3HIYdVcCGmJhxLSukGQ+QQhcoVSDxvZgTlQTa2IKIovm2PRHgnGZQaGfqxW
	whNKQI36nfmzlJVCc1X2GziWY3iW1zYbsIGYMgQ=
X-Received: by 2002:a05:701b:240d:b0:1b5:a00c:b733 with SMTP id a92af1059eb24-1b5a00cbbaamr3109135c88.36.1795888610204;
        Sat, 28 Nov 2026 09:56:50 -0800 (PST)
Received: from WannaCry ([2405:201:a418:c1d0:90a2:f39d:9eab:aa4d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm108528534c88.9.2026.11.28.09.56.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 09:56:49 -0800 (PST)
From: Adhyansh Verma <adhyanshverma2010@gmail.com>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Carlos Llamas <cmllamas@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	rust-for-linux@vger.kernel.org
Subject: [PATCH v2] rust_binder: unfreeze process before returning on allocation failure
Date: Sat, 28 Nov 2026 23:26:31 +0530
Message-ID: <20261128175631.27887-1-adhyanshverma2010@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128154437.145585-1-adhyanshverma2010@gmail.com>
References: <20261128154437.145585-1-adhyanshverma2010@gmail.com>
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
concurrent operations observe stale IsFrozen::Yes, and failing early in
top-level ioctl_freeze() leaves other binder contexts of the process
frozen.

Unfreezing the process itself is a zero-allocation operation and must
succeed so that incoming transactions are not blocked.

Update ioctl_freeze() to:
- Reset inner.is_frozen = IsFrozen::No, inner.sync_recv = false, and
  inner.async_recv = false under lock before calling
  prepare_freeze_messages(), avoiding race windows with concurrent
  operations.
- Continue unfreezing all matching process contexts in top-level
  ioctl_freeze() even if message preparation on one context fails.
- Return Err(ENOMEM) after ensuring processes have been unfrozen if
  prepare_freeze_messages() fails.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Signed-off-by: Adhyansh Verma <adhyanshverma2010@gmail.com>
---
v1 -> v2:
- Clear inner.is_frozen, sync_recv, and async_recv under lock before
  calling prepare_freeze_messages() to prevent concurrent callers from
  observing stale IsFrozen::Yes state
- Iterate through all matching process contexts in top-level
  ioctl_freeze() during unfreeze, ensuring all contexts are unfrozen even
  if one hits an allocation error

 drivers/android/binder/process.rs | 33 +++++++++++++++++++++----------
 1 file changed, 23 insertions(+), 10 deletions(-)

diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
index 1f4cb43f1de..a0fd5538fab 100644
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -1536,14 +1536,20 @@ pub(crate) fn drop_outstanding_txn(&self) {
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
@@ -1648,10 +1654,17 @@ fn ioctl_freeze(reader: &mut UserSliceReader) -> Result {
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
