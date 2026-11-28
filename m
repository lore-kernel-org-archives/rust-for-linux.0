Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795895358;
	b=whHcwr2QckYczDL5o29LxQG0ul4QuL/PgWZW7XkCIWU4LRgq8ytBvhNnC3vi6aX7IJ2q
	 3ufHVYuNhBZVPkfNl8fdPf61eZJfYRb8kTggbJCos0C94kRmhCdmcJLvYG3QCvGEnZnKo
	 xaeTnUJ+AlO7xstsL3A8RAQnYntbRKb08TvUJlym/fCAKvWKALKpQAiJkiA5C8Rk7uZEF
	 IOrrqx+VSyk4ruv1Z2R5ixZ8IXXqZ55ZcFcvjT/CGBMjUGDLZ+B4DZ5dNCiK9OIlQAAOp
	 duwqmgVfcjCG7d7ylzQYs7dA+egaUmCIWCHAKoUj1EMay0kemkYD/f8F/EWhDFd8DTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795895358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5XEUGP1Yias/LMsAIs2lhkb+islksaK7iSpU+aZXRks=;
	b=GeNfe/Th+zlWwhv2JM+uAMafmsr53l+0yf0u9R3ZNevEsCupGNBrRX+VQnkIRRri6TQk
	 v5cvYnV9V33LhVEt+3hfBHLfwZ7+c9aed604LaXn+czuXejS6eC2rXZdmS8B1XjHTpJV3
	 ANzcVZmk/uANgmxuW2AyAASN6R5pwjRcCUkMeuOb/Bas3dQEvu2LyOpy6AgqYRpftSfGZ
	 acMDqQvg1vo4V7+d+c/CDXPgZMcDNuK/9CO/HXcpmfqKpUpFeu4GP3mdqbDiyggvejf+e
	 60qi3+XkEDIsiKD5f6duKtX0Tnw+hNB/fTFErBDhKDFrns3ulIatkvCNRHTrZRe1kvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GFJjiQb/";
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECE12606A31C
	for <rust-for-linux@vger.kernel.org>; Sat, 28 Nov 2026 19:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECE12606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GFJjiQb/
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-3869c1f4d19so2323351eec.0
        for <rust-for-linux@vger.kernel.org>; Sat, 28 Nov 2026 11:49:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795895357; x=1796500157; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5XEUGP1Yias/LMsAIs2lhkb+islksaK7iSpU+aZXRks=;
        b=GFJjiQb/IFwixaP+mD5hMdBu8gDV0M7RN3/JuSWwxvOwk1IUdKhoY3Y5lc3QykbuFR
         QfwYIKKKOMEZM9HvppUOXk+7Rb5FODWQV/A2nB8vG9XAKHC2P+v+xvG2c44mTR6SdXAk
         ibRQBxFTc5joU15Cr8Y3vNAZfJP+mVWir9Ei3Oe/MZXl+NXb8UNpEp53jDeRDYWkQLTS
         a98ZA9YON/4ZKHArCaxmLX3l01V70xWl+hLKqnsguQdrjl+VMWDwM5idXf2fVMmVEk1v
         q0lRtLO0seoQ8beZZOFw9Iq0MMBokUDbaQ9rFWM6jhU0xVfPnazal+Kio5a6X6YB+xXR
         3rmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795895357; x=1796500157;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5XEUGP1Yias/LMsAIs2lhkb+islksaK7iSpU+aZXRks=;
        b=GhbhIRbMDyyQ1/jt9rL0p5492M/p3PZRMYCWeUqEEOw0i1gYLiMncpYHGS0dMLeESX
         nHgu7ZsDmKIY0rkJg+TmdASLFHqQg3SccH9UIicJuKxzByZgFWqNp722WmBiYz+KbVUs
         b0CezWvBEpK+Y8sdmCxqSQKAAH+r2HSGN5w5dIM9z9HsRyi9X91QUS9LHsXOpKjjOYhA
         3gxq05GzrBngIPZsOemDWcP1e6dSz1GoO5fmNYHuq53c3lfF5IVbgKnwpaeyUsMz24vS
         +lxxhw5Q+tLqgzcdalRkgA4iLAKDY21kxwTP2SaQvBv7n2wYLSEg2nFFXfNM7Nik5AFk
         BcmA==
X-Forwarded-Encrypted: i=1; AL+hErHcyPv8w1R9+iF8nGHhqORJgKePyN2T6HBV0d8zn3WtErN6Ruv3egO33t0f220XC1M0HLV6c0kNohZ2KtvFmA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+0mfYQ+/PMC39VNbPDLsBp3tIuzC4kgu4LrQUGtvIDIbO4ptAJ
	TnArVakimfMfwVkFio1gzaqlCaGz7uMN5mLicKN3iTF7+F0/DXE55Tgt
X-Gm-Gg: AZFdTZfLp8ujLGDCWuh2jN3yWXesAnJeV1/uSZlheRuf05/XqcNo5sge6IUTDtYKG4I
	h1q8pXIfO+C9Mfdi6w/cBvldvKbNjVphmY0DgKqB8ff98DvwkutoXKphJs1AZGgWhXl/duLi2ev
	H5NZKC716oVMTlqkGuapnzg4OOwJwm6z5909ym0yHtvRxTJlT1ELsGWDp5SPbch2XumtXaPS/qg
	QfACHEjSXn9UVKHt+dAUTQuWPcWzvd2AfNoMuqFXNI9+H8IhkQ9F0AtEMmvbOV7zXAbYJgLNt9N
	l32SiyZxx/0PJYws7Wczu8OaaZjWgOUVHh25Dly5YR/GhJ/pLnt/aVkQMM/RKOBv6VeGEZWaNs6
	sFmxtNvx1N81v3Si99TEmOVwyCjDZPJvIPsP/oN1b9g8ryrS8J79tiG7A4/kA4RgA1HRwqFgMFE
	+0M6vEZuYsbLGQ89dwb1US0jgRtyqYsazxmtoWuq58MXBEdknGEsFdaObKU5pr9NTkaD2tRwlg7
	AhPG09GF7KgmQTxEs/olsBpjdc/IjINMt98BKUmycOaf5n+07RpK15QR32mSgaGgcavXy4SxfHz
	CLHKzy9FzMX8uR0au2dkRYlFVqLXEjjfeOIKdz4=
X-Received: by 2002:a05:701a:cc88:10b0:151:6e80:ba7e with SMTP id a92af1059eb24-1b5567dcec1mr25315445c88.4.1795895356651;
        Sat, 28 Nov 2026 11:49:16 -0800 (PST)
Received: from WannaCry ([2405:201:a418:c1d0:90a2:f39d:9eab:aa4d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55682d301sm67707208c88.10.2026.11.28.11.49.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 11:49:16 -0800 (PST)
From: Adhyansh Verma <adhyanshverma2010@gmail.com>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Carlos Llamas <cmllamas@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	rust-for-linux@vger.kernel.org
Subject: [PATCH v3] rust_binder: rollback freeze listener state on BR_FROZEN_BINDER write failure
Date: Sun, 29 Nov 2026 01:18:56 +0530
Message-ID: <20261128194856.53717-1-adhyanshverma2010@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128175608.27768-1-adhyanshverma2010@gmail.com>
References: <20261128175608.27768-1-adhyanshverma2010@gmail.com>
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

In FreezeMessage::do_work(), when delivering a BR_FROZEN_BINDER
notification to userspace, freeze.is_pending is set to true and
freeze.last_is_frozen is updated to Some(is_frozen) before dropping
node_refs and writing the command and payload to userspace via writer.

If writing BR_FROZEN_BINDER or BinderFrozenStateInfo fails (e.g. if
userspace provided an invalid or unmapped buffer), the error is
propagated to the caller. However, is_pending was left set to true and
last_is_frozen was left updated.

Because userspace never received BR_FROZEN_BINDER, it will never send
BC_FREEZE_NOTIFICATION_DONE (which is the command that clears
is_pending). As a consequence, is_pending remains permanently true,
causing all future freeze state notifications for this listener to be
silently dropped in do_work(). Furthermore, clearing the listener via
BC_CLEAR_FREEZE_NOTIFICATION also requires !listener.is_pending to send
the clear completion message, permanently wedging the listener.

Fix this by handling write errors in FreezeMessage::do_work():
- Track listener modifications with a generation counter to detect
  concurrent clear or duplicate registrations while node_refs is
  dropped across userspace writes.
- If the listener generation is unchanged, reset freeze.is_pending to
  false and roll back freeze.last_is_frozen to its previous value.
- If a duplicate registration concurrently observed is_pending == true
  and incremented num_pending_duplicates, decrement it and increment
  num_cleared_duplicates so the cleared duplicate can be completed
  without expecting a phantom BC_FREEZE_NOTIFICATION_DONE.
- Re-queue the FreezeMessage work item to thread.process.push_work() so
  that notifications or pending clears can be retried on the next read.
- Propagate the error back to the caller.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Signed-off-by: Adhyansh Verma <adhyanshverma2010@gmail.com>
---
v2 -> v3:
- Add generation counter to FreezeListener to avoid corrupting concurrent
  duplicate registrations; adjust num_pending_duplicates on write failure
v1 -> v2:
- Re-queue failed FreezeMessage to process work queue via push_work()
- Avoid race with concurrent BC_CLEAR_FREEZE_NOTIFICATION: only revert
  last_is_frozen if !freeze.is_clearing, while resetting is_pending to
  false so that requeued do_work() can deliver pending clear completion

 drivers/android/binder/freeze.rs | 43 ++++++++++++++++++++++++++++++--
 1 file changed, 41 insertions(+), 2 deletions(-)

diff --git a/drivers/android/binder/freeze.rs b/drivers/android/binder/freeze.rs
index 69e058e6d81..7138c1773c9 100644
--- a/drivers/android/binder/freeze.rs
+++ b/drivers/android/binder/freeze.rs
@@ -41,6 +41,9 @@ pub(crate) struct FreezeListener {
     num_pending_duplicates: u64,
     /// Number of cleared duplicates that can be deleted.
     num_cleared_duplicates: u64,
+    /// Generation counter incremented on clear or duplicate registration to detect concurrent
+    /// modifications while node_refs is dropped during userspace write.
+    generation: u64,
 }
 
 impl FreezeListener {
@@ -128,12 +131,45 @@ fn do_work(
             let mut state_info = BinderFrozenStateInfo::default();
             state_info.is_frozen = u32::from(is_frozen);
             state_info.cookie = freeze.cookie.0;
+            let prev_is_frozen = freeze.last_is_frozen;
+            let generation = freeze.generation;
             freeze.is_pending = true;
             freeze.last_is_frozen = Some(is_frozen);
             drop(node_refs);
 
-            writer.write_code(BR_FROZEN_BINDER)?;
-            writer.write_payload(&state_info)?;
+            let res = writer
+                .write_code(BR_FROZEN_BINDER)
+                .and_then(|()| writer.write_payload(&state_info));
+            if let Err(err) = res {
+                let should_requeue = {
+                    let mut node_refs = thread.process.node_refs.lock();
+                    if let Some(mut freeze_entry) =
+                        node_refs.freeze_listeners.find_mut(&self.cookie)
+                    {
+                        let freeze = freeze_entry.get_mut();
+                        if freeze.generation == generation {
+                            freeze.is_pending = false;
+                            freeze.last_is_frozen = prev_is_frozen;
+                        } else {
+                            if freeze.num_pending_duplicates > 0 {
+                                freeze.num_pending_duplicates -= 1;
+                                freeze.num_cleared_duplicates += 1;
+                            } else {
+                                freeze.is_pending = false;
+                            }
+                        }
+                        true
+                    } else {
+                        false
+                    }
+                };
+                if should_requeue {
+                    if let Some(msg) = Arc::into_unique_or_drop(self).map(ListArc::from) {
+                        let _ = thread.process.push_work(msg);
+                    }
+                }
+                return Err(err);
+            }
             // BR_FROZEN_BINDER notifications can cause transactions
             Ok(false)
         }
@@ -243,6 +279,7 @@ pub(crate) fn request_freeze_notif(self: &Arc<Self>, reader: &mut UserSliceReade
                         is_clearing: false,
                         num_pending_duplicates: 0,
                         num_cleared_duplicates: 0,
+                        generation: 0,
                     },
                     alloc,
                 );
@@ -257,6 +294,7 @@ pub(crate) fn request_freeze_notif(self: &Arc<Self>, reader: &mut UserSliceReade
                 dupe.last_is_frozen = None;
                 dupe.is_pending = false;
                 dupe.is_clearing = false;
+                dupe.generation = dupe.generation.wrapping_add(1);
             }
         }
 
@@ -346,6 +384,7 @@ pub(crate) fn clear_freeze_notif(self: &Arc<Self>, reader: &mut UserSliceReader)
             return Err(EINVAL);
         };
         listener.is_clearing = true;
+        listener.generation = listener.generation.wrapping_add(1);
         _to_free_fl = listener.node.remove_freeze_listener(self);
         *info.freeze() = None;
         let mut msg = None;
-- 
2.56.1
