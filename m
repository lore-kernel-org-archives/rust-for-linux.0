Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345157;
	b=2NuVrKYJpdRuX0I6Rwj83zCtvIaEEe3Jz1U5/KsEPPY61XJrtEn5mumcRpY3zDwmOroP
	 iIgcwDDSxqGlgyNN+XjDOcEwoooHBOVw0/mB/kCcfjXB6D96Rtky0WJbnbj8+0ldR/QzH
	 056qRUliT1JJ8a3jyH7O+C2cquwl5bRLH+IApRAU3YckMVBK/VxY5LfD7sieuPf6TotRK
	 qx9CJnfGwqCzrmBTFzxfyMR84aRTJTkFCj/LZzg6cmA9fT8Gub+S7o3TNDoW2xoVIzXe2
	 qs44daI0u1Nes+vXa+bey4OUBaKFnUncbj+ww3uqlNJBriAqD8IDgnYPseNJukxvBRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=EV0B2ABH7cUVOQMlqLFNhoF9CDEuZCytqNhFGllDJYs=;
	b=HIhRSEypDgaF00wK6arHrSJ45JB1tTkoF7834n94zD0NcJNjUvA+crldxRnYUX8Xt8VY
	 3okK5pXX4rsezZouRPHAySJgShXJcM262ke6pfgSVdnWrCdJLAvhYzQIiDayK4aSwvWLL
	 o+D+ELzCQcvd9VV+C0RWBOgdKwfFlnMQCJxXsQMXRj3IWg6HdhI4n0MvQC4rbgcYNn2Qy
	 QH/CIREpcGuiWmLycKJYgv1rE6OYThlWsWepO94gPlM4f+vAn8nShvR6jRROHTKaQgQ+0
	 h9imH5jh7QFZOqUkn8L0L3wCjGuVhwCZMmDON+x4HWJVi9ewjy38ZNrEivuHIs9y9WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ETDGXMRW;
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE05606A681
	for <rust-for-linux@vger.kernel.org>; Tue, 15 Dec 2026 14:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BE05606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ETDGXMRW
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bc1e8d04b0so6013615e9.3
        for <rust-for-linux@vger.kernel.org>; Tue, 15 Dec 2026 06:32:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797345156; x=1797949956; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EV0B2ABH7cUVOQMlqLFNhoF9CDEuZCytqNhFGllDJYs=;
        b=ETDGXMRW2lX0EHvfagPVB80l1FzUvbhHlUA+Rl9yTR0/EzT/0HzTOFIUK2otj6zljm
         9YNcUnWnyKf0gfRQ4Z1Cqr1DQIobp3Cwd+XAK8TwagvD9zakZIello1SlTKqzmqP+I2H
         4Dc1SpNcYkqmgcUE1MXb+RlJdav7ql15mFjo/TPRyQ6TmCs1O98usePNMwC8xg4S9q95
         c1vac+rT6vlWkCEDhddTLW5zGPM0rqgbnOgcrzGXmVaBGLTkMMYm9mAXcHH2n49K45n4
         d4X1AXFbMJBYsrjSFMOw4AEcfAGqjYMgMp0dJtRAtckcVfleWR9WAYv0euqAH5sUIToH
         RfSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345156; x=1797949956;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EV0B2ABH7cUVOQMlqLFNhoF9CDEuZCytqNhFGllDJYs=;
        b=WOkNUlUm4GZl/HQLG7gVoYRNFq9qtO3DZ4+hLJeyG067WGmvn659ySGYhZIRL6kgMZ
         WkuLVxcP/Ne9c+zu68uNS4+IJs2AF3OytWqnFsSEAUm/PDbNNQDvfRLqy3MXpGWMnCbS
         N0gyEz7Aaz8kpsRFLMGm2E6f4t5fTBy+Hl2wVlsJ7/u0Iv9YPjku4Z6iE3UUakf8klFa
         4QVsjZNtpymLvXhCJkhV34euLCAdX1hMqm5Ijy57rRPWJvw3vom/gg8rBe8m173Y0xHa
         J2nrDQjlbbrTI8xYznQjmcvTs9RQZ83ctKVSmc9qqUVAi9HhCjBBpsUlFPpL2kog8si3
         BrZQ==
X-Forwarded-Encrypted: i=1; AL+hErG6graW4wVoIkFB/hLXGq29CNcHjmeLFfiIHE6wE0VGtaF1c8A8379PCHIpYquQqe6k8oPcd39HwVwm87gb2g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHpMhn3fmvD4T5Zof0YmSBEmkCV0/DhWZMptsNf53OBxkA2LmcY
	mxk3WM1Gmfo8Kwtfnbot1BPwRxHqogIM3JHYQTaRWpgS9CtVMYZv7mhJu1XuwAAKsUPjeZSlW0q
	TxJ/dfc64uBgaEe+WPA==
X-Received: from wmoq9.prod.google.com ([2002:a05:600c:46c9:b0:4bc:1d3f:4e3a])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:8012:b0:4bc:32b9:c413 with SMTP id 5b1f17b1804b1-4bc3681e7d6mr176706225e9.1.1797345155616;
 Tue, 15 Dec 2026 06:32:35 -0800 (PST)
Date: Tue, 15 Dec 2026 14:32:24 +0000
In-Reply-To: <20261215-binder-kvvec-v1-0-ff0fc90293bc@google.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215-binder-kvvec-v1-0-ff0fc90293bc@google.com>
X-Developer-Key: i=aliceryhl@google.com; a=openpgp; fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=4640; i=aliceryhl@google.com;
 h=from:subject:message-id; bh=o1yUd5qAK3YeWVlTlu8D5WY7DIc6w/WHKXqWjIqyB2M=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrIU9+hKBzr57cPLXuToxXrLEI8GUOpf20O4aE9
 oOi5Nd/8y+JAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCayFPfgAKCRAEWL7uWMY5
 RlNgD/9aBVVgy7zmvzA/QaSF0Z/FJQ1k8uK4sjPCojTeAOm7zk+7aP0pzDl+RHRV8Ti+L7yhEWY
 y+CXNRrPQ5l3q8f5PnVbPr3vCqU4XR2cnppaOIsLEs8W83QAZ/iBThN94N1PzSSQ3j0EuJAUme5
 eRMcWuorzP+5gPUVpnbNlJN3FTe21SVsX5Qa9J2amiB/q9COrlNbTUUjwXMt2cwzHEgYpHJqZuw
 CrGMlD7fsQp9N04LH2rulYlpG69/etG9rNrcXPR5oP5hUVuEiNpP9A75qb3wm+I7uyrDVEOyIdb
 KTt2CB1iO+EAgnSGZYa92MSwuhcH/2Wl6GHayC2dr0rn16dRvn0RcNXubsUQCXo1BFiEVpESuSC
 4RktIVXi2ImvSs4C63lr7/dWGpsf0XfGndiS1lUEGwuoK2QMPzifiJxGxZfYYaiHtBnhO3gpO8b
 v9iPX7i5p2OKCKQoXfM3meoBOy0BT8q898GAnDMd1i2FXySXrE9djQT+gunNMj63hYQtQJVH2qz
 u7zvy73fSr7R1lnNW2OXz3rbVCO3bbBNCCb11LKLUh5Jb50Y/hZEz476xCktvX2gLAoTTbdsgSx
 MzINj1neAEq9ax7rj/erGd/s6Eh3HIIETzHqujx4vrXEyb7q2ACtlr40b6X7kAsh0V9lllAG7lR XtVpyXLJit3Z97A==
X-Mailer: b4 0.14.3
Message-ID: <20261215-binder-kvvec-v1-1-ff0fc90293bc@google.com>
Subject: [PATCH 1/3] rust_binder: use KVVec for transaction-bounded vectors
From: Alice Ryhl <aliceryhl@google.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Carlos Llamas <cmllamas@google.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	"=?utf-8?q?Bj=C3=B6rn_Roy_Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, "=?utf-8?q?Onur_=C3=96zkan?=" <work@onurozkan.dev>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

These vectors contain values related to things embedded in a single
transaction. Since each transaction is bounded above by the 4 MiB binder
buffer limit, these arrays cannot grow unreasonably large.

But it turns out that they can still grow larger than KMALLOC_MAX_SIZE,
which can lead to a WARN_ON() in certain cases.

Thus, use kvmalloc() instead.

Cc: stable@vger.kernel.org
Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
 drivers/android/binder/allocation.rs |  8 ++++----
 drivers/android/binder/thread.rs     | 14 +++++++-------
 2 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/drivers/android/binder/allocation.rs b/drivers/android/binder/allocation.rs
index f998744f075d..4f83080f0822 100644
--- a/drivers/android/binder/allocation.rs
+++ b/drivers/android/binder/allocation.rs
@@ -218,7 +218,7 @@ pub(crate) fn translate_fds(&mut self) -> Result<TranslatedFds> {
         let files = core::mem::take(&mut file_list.files_to_translate);
 
         let num_close_on_free = files.iter().filter(|entry| entry.close_on_free).count();
-        let mut close_on_free = KVec::with_capacity(num_close_on_free, GFP_KERNEL)?;
+        let mut close_on_free = KVVec::with_capacity(num_close_on_free, GFP_KERNEL)?;
 
         let mut reservations = KVVec::with_capacity(files.len(), GFP_KERNEL)?;
         for file_info in files {
@@ -586,7 +586,7 @@ fn type_to_size(type_: u32) -> Option<usize> {
 #[derive(Default)]
 struct FileList {
     files_to_translate: KVVec<FileEntry>,
-    close_on_free: KVec<u32>,
+    close_on_free: KVVec<u32>,
 }
 
 struct FileEntry {
@@ -614,7 +614,7 @@ impl TranslatedFds {
     pub(crate) fn new() -> Self {
         Self {
             reservations: KVVec::new(),
-            close_on_free: FdsCloseOnFree(KVec::new()),
+            close_on_free: FdsCloseOnFree(KVVec::new()),
         }
     }
 
@@ -627,4 +627,4 @@ pub(crate) fn commit(self) -> FdsCloseOnFree {
     }
 }
 
-pub(crate) struct FdsCloseOnFree(KVec<u32>);
+pub(crate) struct FdsCloseOnFree(KVVec<u32>);
diff --git a/drivers/android/binder/thread.rs b/drivers/android/binder/thread.rs
index 3431e561b35a..2fa83bab442c 100644
--- a/drivers/android/binder/thread.rs
+++ b/drivers/android/binder/thread.rs
@@ -47,10 +47,10 @@ struct ScatterGatherState {
     /// A struct that tracks the amount of unused buffer space.
     unused_buffer_space: UnusedBufferSpace,
     /// Scatter-gather entries to copy.
-    sg_entries: KVec<ScatterGatherEntry>,
+    sg_entries: KVVec<ScatterGatherEntry>,
     /// Indexes into `sg_entries` corresponding to the last binder_buffer_object that
     /// was processed and all of its ancestors. The array is in sorted order.
-    ancestors: KVec<usize>,
+    ancestors: KVVec<usize>,
 }
 
 /// This entry specifies an additional buffer that should be copied using the scatter-gather
@@ -67,7 +67,7 @@ struct ScatterGatherEntry {
     /// The minimum offset of the next fixup in this buffer.
     fixup_min_offset: usize,
     /// The offsets within this buffer that contain pointers which should be translated.
-    pointer_fixups: KVec<PointerFixupEntry>,
+    pointer_fixups: KVVec<PointerFixupEntry>,
 }
 
 /// This entry specifies that a fixup should happen at `target_offset` of the
@@ -814,7 +814,7 @@ fn translate_object(
                         offset: alloc_offset,
                         sender_uaddr: obj.buffer as usize,
                         length: obj_length,
-                        pointer_fixups: KVec::new(),
+                        pointer_fixups: KVVec::new(),
                         fixup_min_offset: 0,
                     },
                     GFP_KERNEL,
@@ -920,7 +920,7 @@ fn translate_object(
                     .checked_add(parent_offset)
                     .ok_or(EINVAL)?;
 
-                let mut fda_bytes = KVec::new();
+                let mut fda_bytes = KVVec::new();
                 UserSlice::new(UserPtr::from_addr(fda_uaddr as usize), fds_len)
                     .read_all(&mut fda_bytes, GFP_KERNEL)?;
 
@@ -1102,8 +1102,8 @@ pub(crate) fn copy_transaction_data(
                     offset: offsets_end,
                     limit: offsets_end + buffers_size,
                 },
-                sg_entries: KVec::new(),
-                ancestors: KVec::new(),
+                sg_entries: KVVec::new(),
+                ancestors: KVVec::new(),
             });
 
             // Traverse the objects specified.

-- 
2.56.1.987.g2ec0ab4260-goog

