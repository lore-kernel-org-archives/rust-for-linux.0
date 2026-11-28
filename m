Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795880722;
	b=HHlCd0apRwQsmWLVVHk86vzN8C5VidhZ3lXCogghXmfQPy1zlXz6+EcpUU552d/Ttwc1
	 dNBbjmohgljrfpvaUXMUhYcHYNaIfU+0SdLf32HOW0BpveU6ObQvjmYgyVc/qPQBWdouR
	 +MIA8MEBV8eT9G9DFuNQyH6Bkk0lPHn7WuFldR5/eROIwdwRXCcLIOZ7BckOPmyVDAUvD
	 cOTObPDJQGvO9qvZmJ0UoDBo9pM2xOVPOvUzyIe+syprU3G2Q4gInTI1Lk8NhaDNrEIcN
	 VRBhY0EkWglSfSeuY89g9qHFH05sLJmgR3KVHzbcztV90SWIMuWNSqQJq1eNCoGw8vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795880722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dkBtNZDCmhygUVWHkZAU5wgTpeoeQQA/i3qYDIPDh78=;
	b=EXRWYPDfENkP3nHTURkqX4g89PjKJgSago/oijMqjXX9ugTbH27hrgoMinsn/i2x88AZ
	 hASCXRXre2Ek8s6KT84bhr6K8UuFBeHQPjEYB+/Whm6wsYrJYV2ySSUYFvtlnHgHoSQfs
	 2aHsS1oyQiOe53BYmPOfogJrvodukQINlXQVcXIqH5q9HSpH2BuYJNox9IBSm9XfYcsOQ
	 MruQzpyAH0lMHxrJgUvKGPZXeDGeJRtz2ZbIg1lsjt61y+jD6/IVkgpVZumVpmCo14iBS
	 NsMDfPaJxvDNcFKn+qLsOdJ1fPxfTZ5HgU9PUeFc/NzS/u9WOFvOl4gVRy+P+09sZaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=clyUPhkw;
	arc=none smtp.remote-ip=74.125.229.4
Received: from mail-dy2-f4.google.com (mail-dy2-f4.google.com [74.125.229.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCDDE606A31F
	for <rust-for-linux@vger.kernel.org>; Sat, 28 Nov 2026 15:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCDDE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=clyUPhkw
Received: by mail-dy2-f4.google.com with SMTP id 5a478bee46e88-36f2f262b19so3103766eec.1
        for <rust-for-linux@vger.kernel.org>; Sat, 28 Nov 2026 07:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795880721; x=1796485521; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dkBtNZDCmhygUVWHkZAU5wgTpeoeQQA/i3qYDIPDh78=;
        b=clyUPhkwVYKq04QLBphrBqXW7r/njo7JqyYErVaEv5hsoz6eanzPjUcesDsQ1oX6Yx
         wVfE46bXzcAb4BQN01v/B+Jyd1iXXnlWcIAjw+5Ju/rAID8niNcExGp2bj9qRXEYkFL7
         5fb/sknAGCiFT4aTwJJaNh/MtK9vaKl3twLwR2Kmpi325Ay+1CEc8Md+Tq8cRQSgZXBc
         ocTm53txwKXUeW8WjoIWt5K+glFO++flQmpPq40UXRfseIABuN+8HCQFsMIZ+qtDiuNX
         0vuU1L+mkYiqodsT3+ZwXa8U8UQiPlKB42QjXtSDiJkba5LGZQElKGsyXCFeJ7OIeavv
         VqUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795880721; x=1796485521;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dkBtNZDCmhygUVWHkZAU5wgTpeoeQQA/i3qYDIPDh78=;
        b=SBhlJQJOOvWdyT2PKK4lYCmsl7cJjr5k95X1hFKiM7Hs+mjiH4//RsmS2OUgsAKJyp
         ZVDF0xoN2xhiJKz6D+2JSIuD6/FN/UKg3CbdqymImDolugZiHsxFq9Qi4QI8zvWLK6eK
         nRg4aJYlw8tZCW8PdojMCfo1YL1mHfSy+ZIx20fVb8PdF4C+4R8N8nW7TIJcMCiRbSYD
         BfG981K7KiOYncPgCHS9rVb3esRGCeUyvgMU2b/zlQYjfT5+8MklPz00jVACBfbMNeVy
         4i8zEKpn1KK2L6bn9R4tdilM/BxsbI6ZTsaG4X7Ph7oL17SytidvbaBOHnkexnW05wFn
         vO/g==
X-Forwarded-Encrypted: i=1; AL+hErGlMDjr5Xu2DFYKKs2bkn5UkPDZWpLPt71hhL3QwRd5yVbV0x/S85iTseyJilLLnJevylvDTAmTWzfxNx1K9g==@vger.kernel.org
X-Gm-Message-State: APuU4Z+wwlqrvMW0sztcw2S4AWvndWR8UYmVLYt3Uop6xOuHSUNoe/Qa
	hPFhNr0tupydx7S5pfxcIsV0nwi83aGcdlsksKCWNUcZ7DfyeiOn9hy+
X-Gm-Gg: AZFdTZf1q5/VWPiQte1WIrPwdwd0jgwQMb9HwPZdRUUZ1lY0RH7FKpfOFAmEAp2FmuS
	/oQG3Osuv1DxDxUlEbIaQ8A3gWlBqwjsnvuMMEb/Khi3HcN5O3WwNWkFaDwHg4UznMEib9yR2Wm
	iKtTVvGkC8DvdlxsaBGiPGeLliooC1o43VHnCGRnl2QucTzPaSY8123V4+kZvkKd0Tm+tsw+Jzn
	F5Vu4yUcd5oQNRE3HwCNEDEBGVyldv5VDHM/Q+c7Tj67shnmwBmHua2YHlapVBPF6IXBwX5frnT
	W0L6VfeoPY0g5Ksy6iw3JQGOLiXXn2rAiBTZqZFz8x+5l6Y+pMzPfCMeP3/zQw2XUQdPy+F/2sg
	wXf90Fa3i1EnEDQcvyggXNGFjC9mmTitlfMn3J958ryGSAgNW02lkgbDiJ6kV+qwJnYFbPVB5cJ
	7JjeW2nqxstfmTVrNBGciQ8WDruQTyhBsO4Usu+MPXm5gL6l0N6CYlwSEfCYc0awrPAyG5K9iXE
	xHSI9O6TifCyejBSxSUu+v3YY0kT++nwv1HCSN+fe7u7+4qBHXIZQHx8ZlGWk335PKjDEsoRffv
	DcCwws43CeHrlLzcQIQDYCvN+Q3d5McHXYWRa7M=
X-Received: by 2002:a05:693c:65c7:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-386cffdd34fmr10321608eec.5.1795880720274;
        Sat, 28 Nov 2026 07:45:20 -0800 (PST)
Received: from WannaCry ([2405:201:a418:c1d0:90a2:f39d:9eab:aa4d])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385d2b93dd9sm93815474eec.24.2026.11.28.07.45.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 07:45:19 -0800 (PST)
From: Adhyansh Verma <adhyanshverma2010@gmail.com>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Carlos Llamas <cmllamas@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	rust-for-linux@vger.kernel.org
Subject: [PATCH] rust_binder: rollback node refcount state on return command write failure
Date: Sat, 28 Nov 2026 21:15:12 +0530
Message-ID: <20261128154512.145762-1-adhyanshverma2010@gmail.com>
X-Mailer: git-send-email 2.56.1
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

In Node::do_work_locked(), when the node transitions from 0 to 1 weak
or strong references (weak && !has_weak or strong && !has_strong),
has_count is set to true and active_inc_refs is incremented under lock.
Similarly, when dropping references, has_count is set to false. The lock
is then dropped before writing BR_INCREFS, BR_ACQUIRE, BR_RELEASE, or
BR_DECREFS to userspace.

If any of these writes fail (for example, if userspace provides an
invalid buffer returning -EFAULT), the error is returned immediately
using "?". However, the state modifications are never rolled back.

When writing BR_INCREFS or BR_ACQUIRE fails, userspace never receives the
increment command and will therefore never reply with BC_INCREFS_DONE or
BC_ACQUIRE_DONE. Consequently, active_inc_refs remains non-zero
permanently. Because releasing references (BR_RELEASE/BR_DECREFS) and
removing the node (guard.remove_node()) require active_inc_refs == 0,
the node can never be cleaned up and decrements can never be delivered,
causing a permanent node leak in kernel memory.

Roll back has_count and decrement active_inc_refs for any unwritten
commands on write failure. Also restore has_count if a decrement write
fails so that it can be retried.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Signed-off-by: Adhyansh Verma <adhyanshverma2010@gmail.com>
---
 drivers/android/binder/node.rs | 53 +++++++++++++++++++++++++++-------
 1 file changed, 43 insertions(+), 10 deletions(-)

diff --git a/drivers/android/binder/node.rs b/drivers/android/binder/node.rs
index efdafc202e2..7f764659d84 100644
--- a/drivers/android/binder/node.rs
+++ b/drivers/android/binder/node.rs
@@ -615,12 +615,15 @@ fn do_work_locked(
         let weak = strong || inner.weak.count > 0;
         let has_weak = inner.weak.has_count;
 
-        if weak && !has_weak {
+        let inc_weak = weak && !has_weak;
+        let inc_strong = strong && !has_strong;
+
+        if inc_weak {
             inner.weak.has_count = true;
             inner.active_inc_refs += 1;
         }
 
-        if strong && !has_strong {
+        if inc_strong {
             inner.strong.has_count = true;
             inner.active_inc_refs += 1;
         }
@@ -640,17 +643,47 @@ fn do_work_locked(
         }
         drop(guard);
 
-        if weak && !has_weak {
-            self.write(writer, BR_INCREFS)?;
+        let mut write_res = Ok(());
+        let mut wrote_inc_weak = false;
+        let mut wrote_inc_strong = false;
+
+        if inc_weak {
+            write_res = self.write(writer, BR_INCREFS);
+            if write_res.is_ok() {
+                wrote_inc_weak = true;
+            }
         }
-        if strong && !has_strong {
-            self.write(writer, BR_ACQUIRE)?;
+        if write_res.is_ok() && inc_strong {
+            write_res = self.write(writer, BR_ACQUIRE);
+            if write_res.is_ok() {
+                wrote_inc_strong = true;
+            }
         }
-        if should_drop_strong {
-            self.write(writer, BR_RELEASE)?;
+        if write_res.is_ok() && should_drop_strong {
+            write_res = self.write(writer, BR_RELEASE);
         }
-        if should_drop_weak {
-            self.write(writer, BR_DECREFS)?;
+        if write_res.is_ok() && should_drop_weak {
+            write_res = self.write(writer, BR_DECREFS);
         }
+
+        if let Err(err) = write_res {
+            let mut guard = self.owner.inner.lock();
+            let inner = self.inner.access_mut(&mut guard);
+            if inc_weak && !wrote_inc_weak {
+                inner.weak.has_count = false;
+                inner.active_inc_refs -= 1;
+            }
+            if inc_strong && !wrote_inc_strong {
+                inner.strong.has_count = false;
+                inner.active_inc_refs -= 1;
+            }
+            if should_drop_strong {
+                inner.strong.has_count = true;
+            }
+            if should_drop_weak {
+                inner.weak.has_count = true;
+            }
+            return Err(err);
+        }
 
         Ok(true)
-- 
2.56.1
