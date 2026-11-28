Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795886879;
	b=pRswQj/VJFxNDXp/Dm+uHXGmmUrvJn0YERX42lj7i1RJi50OGCAAso9rrBfzxmHAg9gH
	 INzdwWIetu9fq4VgeYJGn70RQWFdvu7nz7/OZ8Rzk/Q8W/DIU3zPsa7rMl/8qXq+6ijhC
	 qzpEETPkv1lgWCtnYxPPRmlaUWOVS3ZE6vm2ccaRv7Yx2qt6H750+P000/FX6bpSgGH+2
	 ZjYa8SvDe9E6TqdIriqUvHTNt/m3SK0UrvGC/Vte9vdVX6SdnQ0iP8oYpjOhm7IE30j6D
	 sJotzR/Us17PkhAaEq5RIXOjI9XVufSwe+NcV1BqHJSzVgIRJQev/nvJ3j7E5Eh++Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795886879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/2SMkcSMRQ8Rh8OVw3ZI7F2F33DtvuoTI8KJo4WeabI=;
	b=NP1JVzVHGUP0503ujIaMmbQ5YSImfFBVXwQpyxoMSBc3css0jTgHW9Flr7ke36VBe7xE
	 Fug62iDcsa9AVkZlzskOpj+YiXp7NYMphuETXsUHCdF801BR5jlAU94TdyiwfneMmKESz
	 StVgjeyyskS3YjEtVduqAQStz/k60Af3pWAhvAqzkwJGiwfUZMnZFMdyD1OilfEkL7riy
	 TwSsmQfx3T8uBOlZz69o0R12WqVsiRLnd6ALSCwUJ2Z7Cltgmy7x17AdDSjXWaerXWoVV
	 XcfmKwRYgLT301xRTb3EowBYpE2pKWLS/DJ3E9i/NVNjO9mhQh7fiPTrORq6MRibSBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wJodXOXF;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E00DA606A31C
	for <rust-for-linux@vger.kernel.org>; Sat, 28 Nov 2026 17:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E00DA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wJodXOXF
Received: by mail-pj2-f4.google.com with SMTP id d9443c01a7336-2f066a193bbso49705555ad.0
        for <rust-for-linux@vger.kernel.org>; Sat, 28 Nov 2026 09:27:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795886878; x=1796491678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/2SMkcSMRQ8Rh8OVw3ZI7F2F33DtvuoTI8KJo4WeabI=;
        b=wJodXOXFRwScRy9ShPfK7bgA6NPpx1asJdnf/FMXm9dj/P3aAa/77fMeTtf9Mz8v/D
         CjNME8xzMi+Xv8b/7rFs9NoLIgKdN5zqpplJX1sRo9fJgFHXdSXNOUJzGfD1mblRplD3
         cwqGR6l4dvk20ke073hSbgrvzk5uT7PhGjJCHBjjr8Ick8UquWrKpO2t3zvx+gLxLado
         VgAQyTGM4wlNTjDaHKHL3fEA0T402G6dR3AHFXRQ5OZfcvl0Kgjy9hDd+rG8f94yMuY5
         ustQUJb/uSMbEmh2mFORbsoVv/zMH1jaQNzwfY6p7W73/1ZaQQZBnbA21hYYstZSPgLK
         +8jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795886878; x=1796491678;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/2SMkcSMRQ8Rh8OVw3ZI7F2F33DtvuoTI8KJo4WeabI=;
        b=QeeZtDoU+8Y0AkVZq7+sdnTKczq2CTkc1zQsSaAje0R9Io5hY4catZh+jyxl0wxY/H
         wOxStyP5M4HTye+ZmBXLNjtFshJ8nxF5oYFhdbADipkmw/dBuAm+q3WGj+IqudY0ZaRz
         yvuLxrvhqidqEkrBlEddksTUoGQ1DB1h84JFlDpKTdtYt/1GT7eeIcTumJzN3iFYbLg5
         ER7nCGsrEykhBNL1YEUkjN1pJXEjLW9giR/RRdPFjJhacaQlpB7F0dLEfGWikaOeGolU
         8egY9SGJl4eiVeD0+2dm0/J9aNCcb5SaFWvGkoXDTw9VzgE5Sp3w+jfJtLay/acVE4ny
         +8Vw==
X-Forwarded-Encrypted: i=1; AL+hErGhoXFMYrqea/8inkmNoDHhOTJMElVoD9XZOZty+kWkNuTqTix0Y/193G5QOEkU4j6zG4BbuJ6O6xZkaljbBg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+KtwhyCF6VeP96M51ZW8Y+kV4GufWqRjFYEBDhqDzoikZgIaOG
	chTB9VMU8d+LofuR4zFaVRpQznbhg9Qm7A3869jCWcTj/udR4kVgqFcw
X-Gm-Gg: AZFdTZe+s+Sz+3LJ27kAB3LPLq3i9YBYUln3oBT4cUTmaLO4ADyth2CQyLrH4eBqQPt
	wqk06mf70KH1j7hEgPDvs/zNr277kZdObyDL14ef3fFWg7gKrWWmLhvylQ3ffWMGH0XCXSP14n5
	86lp59PSkbxX29e1nEbA2s3mduPPYOzyG+4cOfpBqKGbWGkRCwN793K/7GUCPXvIYUD8S5RnkJZ
	i0HpXVoHZhQzwM03vB1T2lTM8xaWhx30F0E3GeyPqg6BVIhQLVk/MJTt2H4/xePfzHSr3YHxQjB
	h7ojaonS0Yy0lFC6dQv+Xb1lW83FrNlQTOmVxiB+xXsbduhrLHkspNTze/jOt8GQSed9mVYZTu7
	XwKf0rMjR3Jbhulo1sUxqNQID2QvdGyIjlMrf6bdzyfXqM/ZGAhkzz5zNp6cevxubb6EapuQYkp
	vVvOTA3jGIxITjvYEcGldLVTFDZ/PDIV6ir8vywPa22SUmOBQOxBwitvb/QO8BAt5fDipeYW2Jc
	ytGsFjNG7QMyRNfLW+r8vT+3UJ5xeQASwQpSAxbwY5oldy3FYllN7ZCbBABZJQcpPMfA8/Aw9v5
	fCmrI0yPkM40pu/F/Emwi6Ho7czAJeAQ9xRBsOVK+Y2Ih680Bo6ZgoA+ZEwj
X-Received: by 2002:a05:6a20:7351:b0:3eb:a4ae:3aa9 with SMTP id adf61e73a8af0-4014db5890emr33219822637.63.1795886878012;
        Sat, 28 Nov 2026 09:27:58 -0800 (PST)
Received: from WannaCry ([2405:201:a418:c1d0:90a2:f39d:9eab:aa4d])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d0100ccsm14727515a12.17.2026.11.28.09.27.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 09:27:57 -0800 (PST)
From: Adhyansh Verma <adhyanshverma2010@gmail.com>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Carlos Llamas <cmllamas@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	rust-for-linux@vger.kernel.org
Subject: [PATCH v2] rust_binder: rollback delivered_deaths and requeue on death notification write failure
Date: Sat, 28 Nov 2026 22:57:38 +0530
Message-ID: <20261128172738.11747-1-adhyanshverma2010@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128154528.145825-1-adhyanshverma2010@gmail.com>
References: <20261128154528.145825-1-adhyanshverma2010@gmail.com>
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

In NodeDeath::do_work(), when delivering a death notification (cmd ==
BR_DEAD_BINDER), the death item is inserted into the process's
delivered_deaths list via death_delivered() before writing the command
and cookie to the userspace buffer.

If writer.write_code() or writer.write_payload() subsequently fails
(e.g., due to -EFAULT on an invalid user buffer), the error was
propagated immediately via '?'. This causes multiple issues:
1. The death item was already placed in delivered_deaths, but userspace
   never received the BR_DEAD_BINDER notification. Userspace will never
   send BC_DEAD_BINDER_DONE to clear it, leaving the item permanently
   wedged in delivered_deaths and leaking kernel memory.
2. If userspace later attempts to unregister the death notification via
   BC_CLEAR_DEATH_NOTIFICATION, the driver checks inner.notification_done,
   which remains false because BC_DEAD_BINDER_DONE was never received.
   Consequently, the driver skips queueing
   BR_CLEAR_DEATH_NOTIFICATION_DONE, leaving userspace waiting
   indefinitely.
3. Because the item was popped from the work list prior to do_work(),
   returning an error caused it to be dropped, preventing the death
   notification from ever being delivered even if userspace retries with
   a valid buffer.

Fix this by catching write errors in NodeDeath::do_work(). If writing
fails:
- If cmd == BR_DEAD_BINDER, attempt to remove the item from
  delivered_deaths. If it was already removed by a concurrent
  BC_DEAD_BINDER_DONE or if inner.aborted is set, do not requeue it.
- Re-queue unhandled BR_DEAD_BINDER notifications to the process work
  queue so any looper thread can deliver them, or to the thread-local
  looper queue for BR_CLEAR_DEATH_NOTIFICATION_DONE.
- Propagate the error back to the caller.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Signed-off-by: Adhyansh Verma <adhyanshverma2010@gmail.com>
---
v1 -> v2:
- Add Fixes tag for eafedbc7c050 ("rust_binder: add Rust Binder driver")
- Avoid race with BC_DEAD_BINDER_DONE: remove_from_delivered_deaths() returns
  bool; do not requeue if entry was already consumed by dead_binder_done()
- Check !inner.aborted before requeueing
- Requeue failed BR_DEAD_BINDER to process work queue via process.push_work()
  matching NodeDeath::set_dead(), rather than private thread work queue

 drivers/android/binder/node.rs    | 31 ++++++++++++++++++++++++++++---
 drivers/android/binder/process.rs |  5 ++---
 2 files changed, 30 insertions(+), 6 deletions(-)

diff --git a/drivers/android/binder/node.rs b/drivers/android/binder/node.rs
index efdafc202e2..42bff225d7a 100644
--- a/drivers/android/binder/node.rs
+++ b/drivers/android/binder/node.rs
@@ -1097,7 +1097,7 @@ impl ListItem<2> for DTRWrap<NodeDeath> {
 impl DeliverToRead for NodeDeath {
     fn do_work(
         self: DArc<Self>,
-        _thread: &Thread,
+        thread: &Thread,
         writer: &mut BinderReturnWriter<'_>,
     ) -> Result<bool> {
         let done = {
@@ -1129,8 +1129,33 @@ fn do_work(
             BR_DEAD_BINDER
         };
 
-        writer.write_code(cmd)?;
-        writer.write_payload(&cookie)?;
+        let res = (|| -> Result {
+            writer.write_code(cmd)?;
+            writer.write_payload(&cookie)?;
+            Ok(())
+        })();
+
+        if res.is_err() {
+            let should_requeue = if cmd == BR_DEAD_BINDER {
+                self.process.remove_from_delivered_deaths(&self) && !self.inner.lock().aborted
+            } else {
+                !self.inner.lock().aborted
+            };
+
+            if should_requeue {
+                let process = self.process.clone();
+                if let Some(death) = ListArc::try_from_arc_or_drop(self) {
+                    if cmd == BR_DEAD_BINDER {
+                        let _ = process.push_work(death);
+                    } else {
+                        let _ = thread.push_work_if_looper(death);
+                    }
+                }
+            }
+        }
+
+        res?;
+
         // DEAD_BINDER notifications can cause transactions, so stop processing work items when we
         // get to a death notification.
         Ok(cmd != BR_DEAD_BINDER)
diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
index 1f4cb43f1de..546cf1ec481 100644
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -957,12 +957,11 @@ pub(crate) fn get_node_from_handle(&self, handle: u32, strong: bool) -> Result<N
             .clone(strong)
     }
 
-    pub(crate) fn remove_from_delivered_deaths(&self, death: &DArc<NodeDeath>) {
+    pub(crate) fn remove_from_delivered_deaths(&self, death: &DArc<NodeDeath>) -> bool {
         let mut inner = self.inner.lock();
         // SAFETY: By the invariant on the `delivered_links` field, this is the right linked list.
         let removed = unsafe { inner.delivered_deaths.remove(death) };
-        drop(inner);
-        drop(removed);
+        removed.is_some()
     }
 
     pub(crate) fn update_ref(
-- 
2.56.1
