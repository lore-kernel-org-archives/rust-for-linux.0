Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268203;
	b=cETLzgk5tT0jVDlMajEZNbtIiUHGPV26ID3DI7PURz4fHx8eifUcy0jtW/Y6P1p7H5Qx
	 l3bIUfMp3UxkIQV8VQSJfGw+u8U1eyMXolFH9tqi0msUjTILC8t95+twO2/8cbdXB66fB
	 ZOvPmpbUuetENVFZYgecpFfQxJpOo9fEchtUi48wtPo+1iGhRY3Um3Fa180Gp8tglIKUN
	 8YeuxmI7gZh60unYZe2j8B0es1OQQDHRnYJM8IGNKGgb/XB+LJZZSazBpKgMwwCQgQrts
	 5pOwvh9VLA6fNVH1hgjzhcvs8Mw8T92gBsnvoKn5jW3s+L3tPmpWMsmh+xhjagoRNbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6AXgy7Y+fMsrdnf8wVIDYdSmPCefyBxCfIKdDl4DmJw=;
	b=J1EDhB6nKKSXNJn64wl6LhiaIqghH5wg82SioGIwQcQHo8/C9+BCxrJi9QSyCX6Gsa+X
	 tHvMtXK8Nwzj+2UL91+0LlEK7yH+2c0NGXLjEIlLn1QOYPQmTKaTB7zPgEqRwJUxAqLlQ
	 1c1gODz43O4awC04ziJJswrmu0I3ud2+NhN2+Yq2zIP823TC8yc/e+1EXJQkATOf7uEMH
	 HXRYWM2/ggufKzQm0PUnEg6sGmlTKhrFf03MOh2j10cIfnnwtcFfxAf6C1DnMkkHxZDqa
	 YJCM4EPVVexglJ+RziSFL6jpOT8o6jHr/8FPrWe6F2C+sU+/wvbW1kIeok6Tez9ICHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="onyoZ/xD";
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9692606A32C
	for <rust-for-linux@vger.kernel.org>; Thu,  3 Dec 2026 03:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9692606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=onyoZ/xD
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cdadf7e248aso6314230a12.3
        for <rust-for-linux@vger.kernel.org>; Wed, 02 Dec 2026 19:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796268202; x=1796873002; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6AXgy7Y+fMsrdnf8wVIDYdSmPCefyBxCfIKdDl4DmJw=;
        b=onyoZ/xDV5GwxJQeNnqUMtiTUNaxIR6CNH29BYhATbojCLepIylEJ8QTZAv2yrXcAS
         vV2qEzo4VOcWmbeYiUk71r6NGQiAAhd3OThEVUxYpyiq98w7UlhN/StCG/WmA2Xi5+3N
         DU/hMfFsFt2EFSLH9ZZrDnLIevWSnaWDZFg0JhTpCFYVGVI7gH4FGU0S9YZl8cdi8ymT
         e4iGyblbR34NniMAr2mLds7CurFWy/uLyODxIYlh7/1cvWUC5x6GNX9MXCcjfy2HCmwR
         A3Cw5uYoJUUywVznJde5crzwya5u7Bmh4p+22oPnLDzDly1Dqku3KDofkLtTbScaQjea
         ma8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796268202; x=1796873002;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6AXgy7Y+fMsrdnf8wVIDYdSmPCefyBxCfIKdDl4DmJw=;
        b=MIPBlryBkLLHyziNuu70AHW2Tqt4nfCy0Z76NrcNF3hXDdIc4VgHhxNZPKgGclkFEg
         rSI4nxisQlr/AaQVZdkFlA9EE3/OsZS96arDefmDcXbX9nhRQLgGQ0/Aks5aM661jtxw
         u3Pmh1CRPIxAFMVIfyN/AVXS64UaATPlLf8ViiUQZYSqKTu1kmT55PP2jtMLyvkjM5Hp
         c4wD8A8EE08bMHzkRX9QguSFHHQbWCRU//vD3n3Tehl/O/K/6/qGRzkWh9xc7dNzoHfH
         QRTS927A+SQQBykgSXpyVPyGc4uYXKmYnGf+CUbKiZ+bZ+9GXO0pzqjzv3MwRxW6eAP/
         xYNQ==
X-Forwarded-Encrypted: i=1; AL+hErHSF6QqJ3SkmeviyT6s42gADcLSR0snuREEsAJKbq1QHfxe9f8+/FypKOKPyKLSWxzvnXW9FKWQ5M42wzJv9A==@vger.kernel.org
X-Gm-Message-State: APuU4Z8MChTSEX8fDfEmzIhOAlQYUC9H6nQZ4eUa4U2+vb+cmBqs5J3p
	SNpZA/w4meGOAka5eLv5wFy855rnR9AKsjAMD0Na2j7a2lkwrUbHxQ3U
X-Gm-Gg: AZFdTZfebl4X7lrvXo6P45tXR5Lfa2uOdThomZEQ4TpdHPYB26aQb0kpN/ikoTGiM85
	JI6ljvvPufwpQ67W5G9nN7+PPPrP8L6+85EB0rKH1l74E2wiC12BmGV+v6iMRXHI3GudnfE8UYd
	ZP9D+0kl2Y+fu+0k45ZpgJnbRQ6RjmNM2Vr2DlVVdTfR88oB9zNuV9qnKzzSKYi656Bq2esUjkI
	kEOkO/m/GlBUnUFxCX7iT1mke5mQssrRjasTsk3HZJkC+58ZgwbQcTusFFWfZnLDTkxjPm3C+Zj
	3urOYpe3pXLlq/fItCv/eEDEk/g+mi3f0+CNTkSe00lsHLuLu4J8Qq8zKsQjTcDx98VN7J70RvB
	A7K3SxPiZdhGU56NxrFp3vusAKRZrty5K394NmauQ0YK/GgagBWrCMEdeDdoDuhulPWE9ml/mUv
	RkHSWlzB0EF0NpWF4yn/RCG0y0m2NmnkJtZo1I9rxItiylrpW/NTm+RI+GeCagrcF4XlsYq2zGI
	cwzkmOzWbF84w9aY1TLFheUCu+HjjpTyAwqffrN3k717Hmi1M+0BjsOphq4X6ZMfFVah4EiWG4P
	S/ajRD+ldoimWUmtqNlAyIeDsRcq3nwSfhTO53xjxzJvsgx+QTYrNn5IQSqpRj3/F9zq+3EIDSl
	qbTBWI96MFvWYtSB4QQW01bNW
X-Received: by 2002:a17:90b:4b0e:b0:3b1:8380:a9a0 with SMTP id 98e67ed59e1d1-3b41c95c18dmr45017250a91.46.1796268202032;
        Wed, 02 Dec 2026 19:23:22 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d47c4fsm2017806a91.8.2026.12.02.19.22.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:23:21 -0800 (PST)
From: Poil Zero <poilandgginchi@gmail.com>
To: Alice Ryhl <aliceryhl@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Arve =?utf-8?q?Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Llamas <cmllamas@google.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Subject: [PATCH v4] rust_binder: unregister shrinker if binderfs initialization fails
Date: Thu,  3 Dec 2026 11:22:06 +0800
Message-ID: <20261203032206.1039135-1-poilandgginchi@gmail.com>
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
Signed-off-by: Poil Zero <poilandgginchi@gmail.com>
---
Changes in v4:
- Resend with git send-email to preserve the diff headers.

Changes in v3:
- Match the From and Signed-off-by names.
- Use Error::from_errno() via the prelude (Alice).

I build-tested the patched Rust Binder object on x86_64 at 89a312991dc6
with CONFIG_ANDROID_BINDER_IPC_RUST=y. I checked the failure path by
source inspection on v7.4-rc5 (fe6ff8d5d675).

 drivers/android/binder/page_range.rs       | 16 ++++++++++++++++
 drivers/android/binder/rust_binder_main.rs |  6 +++++-
 2 files changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/android/binder/page_range.rs b/drivers/android/binder/page_range.rs
--- a/drivers/android/binder/page_range.rs
+++ b/drivers/android/binder/page_range.rs
@@ -103,6 +103,22 @@ impl Shrinker {
 
         Ok(())
     }
+
+    /// Unregister this shrinker and destroy its LRU.
+    ///
+    /// Must only be called after a successful `register`.
+    pub(crate) fn unregister(&'static self) {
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
@@ -309,7 +309,11 @@ impl kernel::Module for BinderModule {
         BINDER_SHRINKER.register(c"android-binder")?;
 
         // SAFETY: The module is being loaded, so we can initialize binderfs.
-        unsafe { kernel::error::to_result(binderfs::init_rust_binderfs())? };
+        let ret = unsafe { binderfs::init_rust_binderfs() };
+        if ret != 0 {
+            BINDER_SHRINKER.unregister();
+            return Err(Error::from_errno(ret));
+        }
 
         Ok(Self { _netlink: netlink })
     }

base-commit: 89a312991dc6e638a36adc43ccb91dbc25504c04
-- 
Poil Zero
