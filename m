Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994414;
	b=LXhTKqLdPW9ivfJAOSHXgiVbt+NP6e+V5h4/sLkw782wM5hnuXAznZEPr/QT6h4+skZ2
	 BjZ0R0GE9tsXvrtJknjkQbTk8EL1f5h4qdlwO7eFH+yle89cqa5Rw1jd1K8ViRqSCUh+I
	 woiR2X/bWzqI89Nlcc5yqd/beRDDMoCfMHW/rKdwdCgY3j7PEn/Fdt3etPK0+CPejeWM+
	 zxtVkdyvY6wAKqhKGLAU890SzRz2ohOMiUZnqpPxkStoWUX304HhextHFBvCIlXCgHoGP
	 lN3Snmazh2iYq1WG5DswHDQEKd0l5p+p8/BHdI9AeTO9CNqOpES9qnk81dPdVqfHJ5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=yhpwJgr3lWbycYSvk8lHxzsJM725ktdmW4DSkjiqPVY=;
	b=pJTJhsHl/ZV9UNAmdV+wMUQatEHasjNVoL4pkEx5wctpQsiMgYg2Bly5MFE89BFEm0Fc
	 DdgD0Ahs1DwiGa6pz0KHoigMHti0ZzIJH/UYXFSg8xKZHl5D5j9Qw3knexpJWuMNNja3k
	 6VGrmbbefd0+fRn3qv24nol+/MmsPGreUab4VqXLePun6enLuprpOPeO4nY4tFKUlqkJ5
	 dXbOmvsLG5GLZW1FZugdx/dDS1QHPW/SwtWpc3Cqy+CzXmvmTLRFsZJEXdrvICYlMbFb1
	 1nyhUxgR/MmMn4A6m0hSrdiWt4xchqF4fnLEp/hzuMGxvkxKHLnS5ojqe/JiRcEPnOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F52Ncc+B;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2881606A325
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 13:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2881606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F52Ncc+B
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b402824d07so588358a91.1
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 05:06:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994413; x=1797599213; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yhpwJgr3lWbycYSvk8lHxzsJM725ktdmW4DSkjiqPVY=;
        b=F52Ncc+BYiWN+KLoEj5jz54n65MvZWBy17L+IJTpEYa7co8VuQdTShV8Q3FnEWMXhB
         D83RXPWYYFJjQrVqjvTpmXcF72/A6L4a8scPgRnrWygSnuXvu0V1h1LaYGLP2frW2UFP
         mtjL8u7ZuW/mZiw/YHDaeo8vWUAWw+cQ+ZabuCcscX4yvwbzMct8vEo7aQmU7BJDoaqg
         +l/yhey0/Pl8rdnlLxe818vnzuGfax37gHgxI/x51cCecjA6SiYNK2TzNTPhovhCCqji
         gWJGxpp9Wb5pMCJxW8bRwsLOtDGoolyzSCU4ut9Niy95E3TjvgzLirVPD24yytEPtU2b
         u27A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994413; x=1797599213;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yhpwJgr3lWbycYSvk8lHxzsJM725ktdmW4DSkjiqPVY=;
        b=H4EE8j2l8JboMiInSe/BpmhQB2PZ9j+yqfZsr7KXZBSbajCOqxH/c22LOtwTWEBsnI
         /bRBy99yDfRkS6qNjHJMJE9129UWnJ+QwawJuC4KmV0AOIhuRHEqYEMHQVe47ZoeYRO4
         sz9EpExxbyema9fheR8CI4MDEHGcJzWDo9/5VLUCjADnoewBVmu188ix+cyNMqaBhxKt
         OkWmlV/+G15M71e6DvgTirpy288Ns9jHr5lHX8JuF+QjSOoWwcovgpFZ9goh7I7QmxG6
         A/L0rZ6gQWuOiGOKYmJdXgyAqD+AAmupnR9EYkZYASh1nm2QmBTVkYG2IOI8oMv0PnTv
         ZEaA==
X-Forwarded-Encrypted: i=1; AL+hErHbx/zgjhe/jE7djVRvuWAv7It9HJio5xNnmjG5sqFRGaZTafxIUw3buesM8q2skW9YdvUX/2ms+0taim8dcQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGhquWYvEhDhpKWDRblmBOqa5k5kY/newQTkoRSYTBpuwV3I0Zu
	VR21ywz4ybW9Gu/Bqy/SVR6w532VsRzrPyMTV+AnO+24yX6cI8SobPoG
X-Gm-Gg: AZFdTZf8pQ2qUDi/9d/cQ3o2M1MdHm0UCiq/jO0utMXpWqDunJa74OBdmxvkuLWurwm
	AiPs4k0jt9AkBP2qBcdOSCgwt9LA0/a3RsfRIQT3Lb26Z7X6OjlOkF0QawbGAOS/1MK4SdQg0Iy
	9QCrNPEW6ebNhDDcXgXpgY2S3ojBdr1q1+k0+FdMJx/gVc4BZYKe0HTHkMIDd4vo1ha1sCtpA3X
	lw7fSWDdp+OTsPfDijJV/5/wo/TjUI7rR+kaoRdfh5F11uFrBoWW2CaIbX7TzlrTGBI5+IFXeWe
	mS8VhZvxQKbOC8UMJFfE5i5TLYqWn9G81McbnWoshS1XUaMBOxQLnurIdcNRV0rXfRkGkR+Q0+m
	acGIb/Dz3Jt1y72bHpEbl4WUV5s8dU2aHgKe6bK5VZHDWX+JF/qRKw2DaeSAEmJlij+b1R0gUi2
	mYqwMqI128MPES1x7pmeDqiDj2c5p2riGjgqOvKfIgmv+kYx0QsSpw2ZetsFeu/Qoa6YU4tbyNU
	q32PTtfkmel70B13KrC/snlnCgDXbwagJByrBdmirCBpd0d7o1HyuR7ZH6EbHbLCJyrNeerbIuQ
	M9HBlAeY136ZklE8HUbqfz+AlLp3ZnEZ3w2Dhn6D1kTLXmOCNi14flZh4DKopj7gYgLCmr5VqiP
	0g0Sv3pSVbbZQxqWUshjKL3Q46w==
X-Received: by 2002:a17:90b:3d88:b0:3b0:ab34:afc8 with SMTP id 98e67ed59e1d1-3b8ba6c4daemr2178719a91.20.1796994412944;
        Fri, 11 Dec 2026 05:06:52 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f1f781d5sm1754668b3a.28.2026.12.11.05.06.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:06:52 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	Matt Gilbride <mattgilbride@google.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] rust_binder: check freeze notification state before allocating
Date: Fri, 11 Dec 2026 21:06:41 +0800
Message-ID: <20261211-binder-review-19-v1-1-1e03b9c00428@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261211-binder-review-19-02ed55621aa5
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

freeze_notif_done() allocates a FreezeMessage before checking its
cookie or whether the acknowledgment needs another notification.
Under memory pressure this can return ENOMEM for an invalid cookie,
or fail an acknowledgment that only needs to clear is_pending.

Check the listener first and allocate only when a clear or updated
freeze notification is needed. Drop node_refs before allocating and
retry the checks after reacquiring it, since another thread may have
changed or removed the listener. Keep listener state unchanged if the
allocation fails.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0019
Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.

Cc: stable@vger.kernel.org

Seven source-derived host checks cover validation without allocation,
allocation failure and listener changes while the lock is dropped.
---
 drivers/android/binder/freeze.rs | 72 ++++++++++++++++++++++++----------------
 1 file changed, 43 insertions(+), 29 deletions(-)

diff --git a/drivers/android/binder/freeze.rs b/drivers/android/binder/freeze.rs
index 69e058e6d818..228fc0f8cde5 100644
--- a/drivers/android/binder/freeze.rs
+++ b/drivers/android/binder/freeze.rs
@@ -269,43 +269,57 @@ pub(crate) fn request_freeze_notif(self: &Arc<Self>, reader: &mut UserSliceReade
 
     pub(crate) fn freeze_notif_done(self: &Arc<Self>, reader: &mut UserSliceReader) -> Result {
         let cookie = FreezeCookie(reader.read()?);
-        let alloc = FreezeMessage::new(GFP_KERNEL)?;
-        let mut node_refs_guard = self.node_refs.lock();
-        let node_refs = &mut *node_refs_guard;
-        let Some(freeze) = node_refs.freeze_listeners.get_mut(&cookie) else {
-            binder_debug!(
-                UserError,
-                "BC_FREEZE_NOTIFICATION_DONE {:016x} not found",
-                cookie.0
-            );
-            return Err(EINVAL);
-        };
-        let mut clear_msg = None;
-        if freeze.num_pending_duplicates > 0 {
-            clear_msg = Some(FreezeMessage::init(alloc, cookie, self.task.pid()));
-            freeze.num_pending_duplicates -= 1;
-            freeze.num_cleared_duplicates += 1;
-        } else {
-            if !freeze.is_pending {
+        let mut alloc = None;
+        loop {
+            let mut node_refs = self.node_refs.lock();
+            let Some(freeze) = node_refs.freeze_listeners.get_mut(&cookie) else {
                 binder_debug!(
                     UserError,
-                    "BC_FREEZE_NOTIFICATION_DONE {:016x} not pending",
+                    "BC_FREEZE_NOTIFICATION_DONE {:016x} not found",
                     cookie.0
                 );
                 return Err(EINVAL);
+            };
+
+            let needs_message = if freeze.num_pending_duplicates > 0 {
+                true
+            } else {
+                if !freeze.is_pending {
+                    binder_debug!(
+                        UserError,
+                        "BC_FREEZE_NOTIFICATION_DONE {:016x} not pending",
+                        cookie.0
+                    );
+                    return Err(EINVAL);
+                }
+                let is_frozen = freeze.node.owner.inner.lock().is_frozen.is_fully_frozen();
+                freeze.is_clearing || freeze.last_is_frozen != Some(is_frozen)
+            };
+
+            let msg = if needs_message {
+                let Some(alloc) = alloc.take() else {
+                    // Allocate outside the lock, then recheck the listener before changing it.
+                    drop(node_refs);
+                    alloc = Some(FreezeMessage::new(GFP_KERNEL)?);
+                    continue;
+                };
+                Some(FreezeMessage::init(alloc, cookie, self.task.pid()))
+            } else {
+                None
+            };
+
+            if freeze.num_pending_duplicates > 0 {
+                freeze.num_pending_duplicates -= 1;
+                freeze.num_cleared_duplicates += 1;
+            } else {
+                freeze.is_pending = false;
             }
-            let is_frozen = freeze.node.owner.inner.lock().is_frozen.is_fully_frozen();
-            if freeze.is_clearing || freeze.last_is_frozen != Some(is_frozen) {
-                // Immediately send another FreezeMessage.
-                clear_msg = Some(FreezeMessage::init(alloc, cookie, self.task.pid()));
+            drop(node_refs);
+            if let Some(msg) = msg {
+                let _ = self.push_work(msg);
             }
-            freeze.is_pending = false;
+            return Ok(());
         }
-        drop(node_refs_guard);
-        if let Some(clear_msg) = clear_msg {
-            let _ = self.push_work(clear_msg);
-        }
-        Ok(())
     }
 
     pub(crate) fn clear_freeze_notif(self: &Arc<Self>, reader: &mut UserSliceReader) -> Result {

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-19-02ed55621aa5

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

