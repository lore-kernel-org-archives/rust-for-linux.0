Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305446;
	b=4dLj20ekP/O3plHgFocDHtmcVv/yaYt+P133DbA9Kog+DBZV7gFdJwgSZiuelD3nyYQC
	 J4FcSa8hiEeo5790pIriSnU/D/qs2p3NP5ub2EPRrynAsak/smClwSoHk2X8q6y9R3lZg
	 fEw1X7grQwPuU97C0ZIGvNclVkBpRHwIVwIAm5I5gWoFUpARvB7+Ed4oMZnYwe78InSrj
	 0nRto4cdPzhTIgLQSITQrYfRJA3elMe9Gj/bLjf4ktm+nz5Bt4Bp2Is9ElkUT57n3zLbQ
	 t7+S10BBJYhc7STay9ACLDLt2TPn61DVL6l8qRVjXORa8GLwdrvOL9lU/KK/VqzUTJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ac5jKZYdTUX07RiBFWqvDNmZWf0NJKg8s56PmrJlIBo=;
	b=hx2+fluwuqNenH6IcnNaOVTE2Sk271xmq663rQpM1bfbsm/Q5lP85BaI3a5RBe7DZJxk
	 3aBIjFnaH/UJAWASYHOYCc0TN/NoBbZuJfcafHqdutvujDchSRG9mkLSy9yQggTHH+ECA
	 ekuWl12sDJhGwCiGc28nX2Mlc4730Ii+QJ/PCmN6UmfKFY+ct7olBmy6MonsjN1YQjqYC
	 AMu1bZ+rBgkJ7p/tSwMpnBvWBgxjKlkHUN8izJu1WtD8vAsSZ4aSUabksHd2qJ14ROIfB
	 t3nYzH/DaR0Vb/QS0qGZxVTWOY8nj2saMInWmnj4ksytcMe4UIK1eJ384icqYM6hczQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kM0G79wC;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 660FA606A332
	for <rust-for-linux@vger.kernel.org>; Thu,  3 Dec 2026 13:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 660FA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kM0G79wC
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2e9ae391a05so7513855ad.1
        for <rust-for-linux@vger.kernel.org>; Thu, 03 Dec 2026 05:44:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796305446; x=1796910246; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ac5jKZYdTUX07RiBFWqvDNmZWf0NJKg8s56PmrJlIBo=;
        b=kM0G79wCTVECWCsLPI+Coefvyrfe0CendLfpU9WjymX/95RCURyeVDgAXNb+j2aQtI
         gswya6hNdWLJ/0UN1dipxYuG/mFOGn/Vpa3UjF1ieQ/nIk+gYOxrpDRXo85YGCPYiT/A
         LYICLqUqzre04penpubial2nz3L/f3epbYK5cxbdSmMgCCyhgklTudJX1PBDlPtZLmct
         s0myGPBC3f1rZOlUv/igSXZTjkn5DUjA5qlVxvm3lLHqisJ+a1K4goKolow8li4syR5y
         Y4WpnZ/icrtOD2Bp5Z5yuVY9viJbpb21nwzqmBitsFARIlfT4D/l2spFC1gG0QYd7lXB
         mQ1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305446; x=1796910246;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ac5jKZYdTUX07RiBFWqvDNmZWf0NJKg8s56PmrJlIBo=;
        b=gsxf7S4h43ELwNkdXpDgQq8pI8+h3LzCda4h7LjwvBLREDQzRz7umKOJxU3kyLcNKf
         WwcwseBL7RtifmCf0HjAvedyXbFvSVgudo7SgTjoWpflWy0IpyVNbsXGJEqUQ3mHzziP
         65vkZ6wUbD176JsTtNwucAP6D00mL5nvjyP1DbN9sq+ZXPw2P6uSMldZEgoBKG4JSY17
         I3fSH/15zPm+TlgFnsMxW15fwYY1S3jl7ksLXDIS0PHGPX+hH0tgYt232sK88Kc6YQDa
         0e6DpnfQvLoI+S24En3cT6p80Tannaz+3VeKsBTWFPwX+4ztol5EKgBkUrb9VYvnxe0o
         Fq7g==
X-Forwarded-Encrypted: i=1; AL+hErEFlJ/ci/ccs4UzsFubC5/KqekQxNkl7ilFxtapfkWzkWyUbYMIeFmVTF3PC92ggU+EJ9WrruFZAMCwEQUcLw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8u9R3o75OECXuf5EFcqqfr0vvBDEhDk64/PCbLF1RGzHlG3W2x
	jzCoYkJg3Qvznt4X3huSfyGIc27mOIGMLBwqof4juMfo5wqz9UMu1k/Z
X-Gm-Gg: AZFdTZeUP0Fdyp80C4uxw6yYKUTioBSjBVHEYT+HnvfSzz2rh8ZJPYLIzW9nYoS5/eg
	N0j22SkiYK8E7BoH+3OaidhPMrft6IAAx4SUi5qk27Ap5U9vYCw9PfYjqRYY3VyL3P+jOwITbvs
	iCiUaYrd+xdFXf6PgRmm/eYTlOYs8R7UVXyXcigXsxO31PsShUM9t0nkDNz8moM3mNRDej64f95
	QIKmip/CKGfNG3HOZhnscgA53l4wj+8X86dw5AV7X19gRkNGOyCadBPRQAz/EDG5trapt8b3K7N
	1PPZRAfgzTNZK/UkdgcxNiUuwRnQYOQ4xbMc79wMQYYZG6z583eU8N7ZNXUPoMnOXPOmoECMXJM
	Bdgtb0/DqHo5JuQv9lyS6z9vPHcSdyRPuX6s92I6M+de6oBBwXHR1ZC2TwjMlWP3uaNK5LbCJyw
	woaZ4rIXy3aXMj4Jro5rd+mH9ZX0sokbj93B4mgodnQ9ZZLShAbqj7jePIawMsyO0KBOlKBxb6O
	vsh9lDnAyq0etIwtn9YTjodNNMDOpVDWfmAIuTAyhr3iekXGclWVd/tZFzjsLZLSGka6q1F/351
	3t3FQiXIqQ/sA/3sRJVmHnSMsI+Gik1+VIxyDKNXzavYICgXs+TzfJqZfVDR3uBRBnI3els3HT8
	JGvqAIbPmCinPf5Ki1GTGDvcPTCRz5QWlbavZjgt3yjOijg==
X-Received: by 2002:a17:903:18e:b0:2e5:1069:fc11 with SMTP id d9443c01a7336-2f197074e47mr18542055ad.1.1796305445541;
        Thu, 03 Dec 2026 05:44:05 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0fe7f9d1asm121107105ad.54.2026.12.03.05.43.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:44:05 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Alice Ryhl <aliceryhl@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Shuai Liu <847807867@qq.com>,
	Arve =?utf-8?q?Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Llamas <cmllamas@google.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Subject: [PATCH v5] rust_binder: unregister shrinker if binderfs initialization fails
Date: Thu,  3 Dec 2026 21:43:53 +0800
Message-ID: <20261203134353.528455-1-poilandgginchi@gmail.com>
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
Content-Transfer-Encoding: 8bit

BinderModule::init() registers the Binder shrinker before initializing
binderfs. If init_rust_binderfs() fails, the driver returns an error
but leaves the shrinker registered and its list_lru allocated.

Unregister the shrinker on this error path before destroying its
list_lru so that active reclaim callbacks finish before teardown.
Return the original binderfs error.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Reviewed-by: Shuai Liu <847807867@qq.com>
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Changes in v5:
- Use Shengqiang Zeng in From and Signed-off-by, as requested by Greg.
- Alice suggested extending the safety contract on Shrinker::new() or
  making unregister() unsafe. I chose the latter: only the caller knows
  whether a Binder page range can still use the LRU.
- Document the preconditions on unregister() and explain why the
  binderfs init failure path satisfies them. This follows
  ShrinkablePageRange::fill_zero() in drivers/android/binder/page_range.rs,
  which also leaves a page-lifetime check to the caller.

Review: https://lore.kernel.org/r/CAH5fLgjDuAi6-QQ9q9X20oKZdOPr_j71Ncnzpyzmk+dY2jhbxQ@mail.gmail.com/
Rust safety documentation: https://docs.kernel.org/rust/coding-guidelines.html

Changes in v4:
- Resend with git send-email to preserve the diff headers.

Changes in v3:
- Match the From and Signed-off-by names.
- Use Error::from_errno() via the prelude (Alice).

Previous revision: build-tested the Rust Binder object on x86_64 at
89a312991dc6 with CONFIG_ANDROID_BINDER_IPC_RUST=y and checked the
failure path by source inspection on v7.4-rc5 (fe6ff8d5d675).

 drivers/android/binder/page_range.rs       |   20 ++++++++++++++++++++
 drivers/android/binder/rust_binder_main.rs |    9 ++++++++-
 2 files changed, 28 insertions(+), 1 deletion(-)

diff --git a/drivers/android/binder/page_range.rs b/drivers/android/binder/page_range.rs
--- a/drivers/android/binder/page_range.rs
+++ b/drivers/android/binder/page_range.rs
@@ -103,6 +103,26 @@ impl Shrinker {
 
         Ok(())
     }
+
+    /// Unregister this shrinker and destroy its LRU.
+    ///
+    /// # Safety
+    ///
+    /// The shrinker must be registered. The caller must ensure it is
+    /// unregistered only once and that no `ShrinkablePageRange` can use it
+    /// during or after this call.
+    pub(crate) unsafe fn unregister(&'static self) {
+        // SAFETY: A successful register initialized list_lru and
+        // stored the registered shrinker in inner.
+        unsafe {
+            let shrinker = *self.inner.get();
+            if !shrinker.is_null() {
+                bindings::shrinker_free(shrinker);
+                self.inner.get().write(ptr::null_mut());
+            }
+            bindings::list_lru_destroy(self.list_lru.get());
+        }
+    }
 }
 
 /// A container that manages a page range in a vma.
diff --git a/drivers/android/binder/rust_binder_main.rs b/drivers/android/binder/rust_binder_main.rs
--- a/drivers/android/binder/rust_binder_main.rs
+++ b/drivers/android/binder/rust_binder_main.rs
@@ -309,7 +309,14 @@ impl kernel::Module for BinderModule {
         BINDER_SHRINKER.register(c"android-binder")?;
 
         // SAFETY: The module is being loaded, so we can initialize binderfs.
-        unsafe { kernel::error::to_result(binderfs::init_rust_binderfs())? };
+        let ret = unsafe { binderfs::init_rust_binderfs() };
+        if ret != 0 {
+            // SAFETY: We registered the shrinker above. Binderfs registration
+            // did not succeed, so no Binder device was exposed and no page range
+            // can use the shrinker.
+            unsafe { BINDER_SHRINKER.unregister() };
+            return Err(Error::from_errno(ret));
+        }
 
         Ok(Self { _netlink: netlink })
     }

base-commit: 89a312991dc6e638a36adc43ccb91dbc25504c04
-- 
Shengqiang Zeng
