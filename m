Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796090922;
	b=nhku0JEQAHmdkLLT6PluwuJqBDzMiEvf+45WVoYQO1GeWZ2YBGZ5xjApoTFXmyJ5CIXS
	 lNz79D9kWVwAht+o6w9znaYc7+Ktu5/CcyxjPvcbuwtusz1tAKmXQvR0LmQsiUMiw31KT
	 J2EEbb0Zat76FZ/NFevis2vy6iyCc653mp6tEEDIA6P9eQ4hV8qSFnXw7ox7n6RzK9YaC
	 z9yN5m0TCoMTXiCQM4R2FpmZzvc4sWfAkgdt+4uSZlxE/MQWgun0nuHzS9jfLei9Ab7Om
	 4z6haDtT2coYT3ceen09qSqJTURLj4Ac4BUzRzcz3dL4mhWT9x4/2dMNkNpLGaQOzYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=tICBorRDNCnrBYMnrQlKDQ+rJFRxDy4u/hbIEzZZVB4=;
	b=wOtJEQnCgRO2JtnDcGD9h/ECVZOmqT2EYzXUk5BwOI8k+6P76+46dqFTkb76rTQRDsTK
	 upsPAFnzNQkS+58wc7V8f1gJ+/O37wkuWpGL0uTILFAWx1tG+rMztDSH4BwNXxO3K3YIX
	 q2ruWl0f/9Pyxk9cV0G8HTdBjCHzRUvDlVtq5s87jLdScSHc3AUTrIPIIp7TIJH9n8fBZ
	 2Ce+YiDpCKo08aYQIvFEKS7nlTCYMqYf3LLz2oMMk8uM+RuKQqPpeucMHED3s6oa8GI7+
	 yfI+2bdncFYOzBBPvZHDyoqJd+zKEdxCmaw/mVoVy51PvhYT55ssX31deXVcAzRtwag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CE1U+hND;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC120606A31A
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 02:08:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC120606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CE1U+hND
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso112029425e9.1
        for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 18:08:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796090920; cv=none;
        d=google.com; s=arc-20260327;
        b=D0TJ6yY1bqTx22QNB5BilpNKYC7Bp/zEGvrEovneR2xwqzadkvj0esJ9gXK/77d/D8
         SsY7r51JQIC7ONyTUH2YEYjvtsnp4I/iMXHTwy2CT7ZVtjDnb+cnT2WPo3INeiq7uoBE
         MrX5W+1tdGosd54TVtCsxg+cpz0i9A6ImVzMFhnWU0e+dwy7Kz8ch/mTcql0qQiDZdkg
         JTmDSe9XY/bZR0evEsjpLaY6je4uCojPaHYTpkl94jnTWe61Ni0LyYtIl7vlHdupeDVU
         pIHtfbZ/mqBDSfngOOS+yFVec0aJoSpIydwInZWpJ6oaG/4MuNCt8oChJ5CTB8r/t7qI
         FSjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=tICBorRDNCnrBYMnrQlKDQ+rJFRxDy4u/hbIEzZZVB4=;
        fh=zokmIa159qy73UHxE9hhOGOkHpkQwyyt7tq8q1DX7w8=;
        b=dGBTumspXL59hrzPDzg/DvVgdDYl05P6jDBJ/FxFFA2JoSZh+y5XwM6Zbw0v5L8V0a
         fPTxQf6I8iEgwZAGwfQ9xC98aP4PoInOllSou1bbQZkgnzk0Xg5/Hk43rh3E+ZlVqf9Q
         ZEwXPgRkDNuSDOmxp9mTQmePJ25XFT+Y5oMg+tIkp5ouu78RbqiT/v/Pb4IQHXPm2TCV
         /N+FgTIlHm4QvjvlgtXExRf1oIpCh3eeGOilaqGy21R3jTKb8kaN9F7LBoHxl/B1V9xX
         HiDnPNoGdNYWfLJBHMHNQrIFF7yypbvseTNkewGwJZ4NvqSsFtJRfPWBYV49xEkrUtSm
         jksg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090920; x=1796695720; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tICBorRDNCnrBYMnrQlKDQ+rJFRxDy4u/hbIEzZZVB4=;
        b=CE1U+hNDOWYv1aEYwCQbgMUZAh+FZc3PE6cZhPixZJTMATqLS8cSZ5hTXXJGHgNTb2
         CdAmkc/cWI0tRH5KU/PzF6E1Hrp/hUjPbmwWiFABcIOGEbdnQqPmg+cThGFJVsW3eQJv
         wmGrZZZpM177dh2QUIox6RTRQsux+ky0Q2Y1ysN34AYj8oVn+4ngIBwcgvRltTvQs/dO
         McmJRZRTNVpAZ0D65jIDR+S+SRgjbUGzF6HUHHA++m/LtrUEM129fBvOhaJOKa002jVK
         dhPu5dHKYTxp6lRF8ycqVtv3fx76hH4l6i9qGGeNHXVuvBx/i5t/enH0FzOTub2R+VAe
         qf0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090920; x=1796695720;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tICBorRDNCnrBYMnrQlKDQ+rJFRxDy4u/hbIEzZZVB4=;
        b=IMCObyEl7zvaiNRtoAnx9FIlVxJ4wJNVtEIthWeF1a4mWaN7g5LGXdlHB8067pWh/I
         pBpJdO6FJv2yBhrPYiFph6Mk4qQxnpVPWhWcDs5t8b20GP/+wsN30KaW1FCFc7pd2qce
         NV9ggkmXTubNpYnHpMUdZnij+kgyf2MboHM8YlOxhWGHPU/4Yp1SSHqbX1xcWGQT/DT8
         kRMiNazdz809tg4ZwgpuE2sV7kumie7lzIisqwh6jXcrH9LYGieo9wNhPqoPq4wSEr9p
         G8nGB+NwqXcyo845NJlBn0z8I0bwHmQv6zexgaaoZvIer2syXzcOOK+x9+8P9ua91MJs
         7z4g==
X-Forwarded-Encrypted: i=1; AL+hErHwdtpHbxkUMVooduI/Y5/H39BWwjytO6GGRnFtvIJeL/tq4V6nvrSkTVB8jdn6zLkzlVnE4MGBqpWglZ0O5A==@vger.kernel.org
X-Gm-Message-State: APuU4Z876gb3y1SklKQnlIVHYXiorEtFe8YK5V8/dgOfvzj/A8Tg9YAD
	+pqOSF/UTsMhSvEbDAUqf7m4Ik7VRyFjrS7sXgKkiewfL9uhQkSlxk+7+iAYjsn2PA8LGb6Kq8m
	e3fkHHZIIjnDWeRYVVaEuAj1r1i1UaU8=
X-Gm-Gg: AZFdTZfMe4LlW0Wy9l3MFHSJfIajfzBIlrQdOS0hISdI7qsLcA+Pz0PCIzPtUU7gHko
	PKay23RoSuBqpbhrZN6MHy5wY+Xfawq6XSKx50Ul0oruqzmaEA7zPHdtW0Nfb0D1PXzv7Nwlc9a
	DSOZiAfC30rTDNuhXh7Y3uQ3g2k9zzSYPF14BguNMkUfDV15Szr84yGeIL8bbMcqPXCtdDc1R3L
	O5984j5AqDkrE/g4DdOjacy4i03QfdRePpZ1oJjPA6jkv9ilMMqXEW690JQBz/JqblStj1H0ljc
	JvYNUjaRPDvkj/72Npbd1IJl86wQCiCT6pH5EA+Ql1mEEhbTLe9OWqjyHd+EXLcTwtZ3fLndPRT
	idG/e6CeR6ioT9KKcipNYpnWTOAM4FUWL9NZ6H3Kshi55wc3U3TrGxpmcqDVpwH9R0i64TUf7
X-Received: by 2002:a05:600c:1389:b0:4bb:6519:477e with SMTP id
 5b1f17b1804b1-4bb88813b35mr719286945e9.17.1796090920245; Mon, 30 Nov 2026
 18:08:40 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 21:08:39 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 21:04:28 -0500
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 30 Nov 2026 10:13:55 -0500
From: Poil Zero <poilandgginchi@gmail.com>
Date: Mon, 30 Nov 2026 21:08:39 -0500
X-Gm-Features: Aa3M54ppAuuc62kU2iFJchUGQGnAb7-n74r01fZwmuQ2suyy-7dpQmVyoWwfrvA
Message-ID: <CAGdLfDcTi2u_VWjmM+onmrK8OUJq4-Z3r_hcdtD92TsKHwzLzw@mail.gmail.com>
Subject: [PATCH v3] rust_binder: unregister shrinker if binderfs
 initialization fails
To: Alice Ryhl <aliceryhl@google.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: =?UTF-8?B?QXJ2ZSBIasO4bm5ldsOlZw==?= <arve@android.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, 
	Carlos Llamas <cmllamas@google.com>, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

BinderModule::init() registers the Binder shrinker before initializing
binderfs. If init_rust_binderfs() fails, the driver returns an error
but leaves the shrinker registered and its list_lru allocated.

Unregister the shrinker on this error path before destroying its
list_lru so that active reclaim callbacks finish before teardown.
Return the original binderfs error.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Signed-off-by: Poil Zero <poilandgginchi@gmail.com>
---
Changes in v3:
- Match the From and Signed-off-by names.
- Use Error::from_errno() via the prelude (Alice).
- Reflow the safety comment and resend without Gmail web wrapping.

I build-tested the patched Rust Binder object on x86_64 at 89a312991dc6
with CONFIG_ANDROID_BINDER_IPC_RUST=y. I checked the failure path by
source inspection on v7.4-rc5 (fe6ff8d5d675).

 drivers/android/binder/page_range.rs       | 16 ++++++++++++++++
 drivers/android/binder/rust_binder_main.rs |  6 +++++-
 2 files changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/android/binder/page_range.rs
b/drivers/android/binder/page_range.rs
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
diff --git a/drivers/android/binder/rust_binder_main.rs
b/drivers/android/binder/rust_binder_main.rs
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
