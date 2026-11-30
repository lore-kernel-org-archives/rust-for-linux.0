Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796028403;
	b=1xsNcLa/6rNEacCya/Mdns7VxOHELV1teZb1NIjqjTb2omTtuIMJXj5gDaNAzWRrZRWR
	 tFVpphjJBkP1WpCXdKljl8zACgu1e7hqOdn8lfsreUiuS034Qq0eFKWtTW/4G91ZO4NbK
	 lU34+vQqmrdF3G7DF65wIJ3weMyHtGFKwZTp71+XZmcLbTRWHzUELjMBvCKxu03Hubo9o
	 ACt1exyblyx5G3lNDLXo0RVKrfXhb+4ONCS2u+ij37NHqBA8y5Zn5Ym72Tlqk7xPtVuQD
	 XQ2MyN4sfzDJXK+eNbRvszSm7UQRBM230hXClFep9Hg51djGoGSq2ghqjmJ6LUw37yQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=AftkWupc/hbODObZoJOJSALWdKNAyh6s6A5i0ItW/aU=;
	b=Hi6u2sfOEnYbnNP/2/SnixrjN5Hk4bEGgH93itmougVMNrpnRevOMSO6z1tajeVmJGfZ
	 NRr1pa9vROdnc2kQ5EngXem9Vjq4gRnOta4GAwGgx4qq04HtsqneAwWtwDp51m3M5octO
	 RfB1lj9AjtZWuEqL62rbncnGhTqGqOQVzpoE0UUUNiGqPEfDJdXLjSKXidCLX7QK7ZZFG
	 zfxZImqBRJT5gtBLtH07iakQvzmwgQsm0mFOosECUJB0chsXXYGT7VnNKRU/MvGBtbjOV
	 2xGyQ8/kZUNNlIj2Tw7V+FcghIFZTeoJ+RrwzBoiPbdKbHN3XzQ79spHwXhR0tjlRVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MpsQP14G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FCC8606A33B
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 08:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FCC8606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MpsQP14G
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso631634f8f.3
        for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 00:46:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796028400; cv=none;
        d=google.com; s=arc-20260327;
        b=ZVnG+SzrQnatmC/8ZhVxULjSyzI4grrBCwNnYIEUCubVBm8IPlXQkYFf72djfZT/MT
         0YRYdoW/PUYTKC2XIeO0P500rleUDkGH2t/X9Nzuwb1dawi5rGTQ2s0ZKXEiujSbq4o7
         FZX27/DHJiFwqWinBL+kn2SrwPjv33UqHy1nn9W4zDXvZYc0lps/CZZGEyeE2XWzylUx
         5lj9PR69v5fbB6LbVUrTYh/SD3A502CTMwNcunpx1Pt8A9pSdkLdbiZntRXEK3JPOXTa
         eMYxKLc75av7axRVzieFXs6XR4cxGWm9oEhJ69yt/2zqN/jYDYWxYepgG1FFCWm20GOq
         dFQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=AftkWupc/hbODObZoJOJSALWdKNAyh6s6A5i0ItW/aU=;
        fh=GaHY3sqz8H5H+C6hvnfxvOClrL8wrXznItjwphBSZUg=;
        b=KL5On7x0MTtNsJQ5zxQ8bkm+pPjrxpkaKIBfVAT+DilpJi1I7mmkY+YSg1zEVdq0ak
         ItywlkGk63PRfYKFCB0YrJ9KLI1r4LateUQuVk8nPFA3nepm1SYgN5lFT/m1McQGnVjw
         FBPOUPNHWqnFRQCKlGa5UPF3St2XZGAGOmP05As8DlAQZqDoDJbvT0zCw8P8HiAmKPhb
         3g4j7VSM8rqDJxkgKQNvdCD7Jxb3QMxLYBR87fmORHt5+57413OnzYUdPJjVsrcyjS/E
         cFs7INRMAP31kconJkUwT5G2NV8LjFsR0R0xYuSfimWwSGi9oXVLcwga3Cn3DjaCQRyn
         3w8g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028400; x=1796633200; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AftkWupc/hbODObZoJOJSALWdKNAyh6s6A5i0ItW/aU=;
        b=MpsQP14GQVjYTfmIye5Zx/EN0d+E/WvcaOEKv8EJyQq32WuODgqn/IMFq6i+vDXbxA
         tMQesyjbtURff1nJOyEWfUq9oaC+BEvy2QXHwoAD8CjtSC21KvNSkW4TANE3p/pndwoe
         SCvzYbTCKFiyhjM3+Xudr5sO3xYSn7fkxn7vft3DP+O+7Bj4sif/bgFo+rB3IllgTZJw
         IgOdAWOUwXKBpbF25/pgdYvw8e79BEJCQn19MRSki+DAQjlNxtojNZmVzstrm0vkCtrx
         PPfqXVoxPvIaQTa5Vb1sVXw7UopLVabVUsVX1TEgPzvvSad5YPrt7f2J+o/PnQkBgjVP
         zUag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028400; x=1796633200;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AftkWupc/hbODObZoJOJSALWdKNAyh6s6A5i0ItW/aU=;
        b=VH+rDXOEWtVsrsAqR+3QBlG2fjogdHCVaDW0WQd2MhiJiVgbSLWoC7qPiiQc0J4l7A
         l95BJCBUaHz/CJK1I+a2BUCjDFNnZhFO1Cmk0S2WESYV4zHiy0JAoHmi4ERbg2YmnpDF
         bUaXmBQX/6RGmEIoxarVg2Zs3P07UXwV7fYaPcxQDWGYb3we65jGrQI5CLWfb6MRFzI9
         eSnfFjXxiKE2+jVkZuuPicQ6erCYFADQLsFt1gvSyqwmtAvFsuEFX8qFPBhhjqwMIqmY
         CxrX5SqlV+X1ff8W+GPwYFlmUCvEXTIzE4t7YDfVmTknBrihPvpki6jEKVD1283ULisq
         OACQ==
X-Forwarded-Encrypted: i=1; AL+hErFRPuPdTVCxeAk+XW8W6viwKuQycL+ezNHXSrEOTQ3c3JxOY2E85fzKHqXvuQyvG4zkxq0mZkLDVSQyazFHCA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/MGHFd4QDDQRSkQZqsEpSKl/cmtdKwVhV6EzLPDliwvUHQ2iQA
	9FPqohhgEUVU+PLx7jHMp3qWK5cYz8MVM+BvPIiolNrUhs+4baECrGRfScRV7h4PL4msjmoU9QG
	13OGySwmi8WH/ah5DlXmwcXqPQcDmkaI=
X-Gm-Gg: AZFdTZcYmf7BFwXMRuwmrj4i3m1wRohHi8gBVZGocF06RsWuJAH5vNI4b05MKhsk7j6
	RSL609WAv4zM0WFlx3yvCv1xGS/DeeeHWWAdl3hdc9Zddoibp9USWwYxkLlzs9MgQFRB1GLpxc/
	10Ixd1AkiEi1tPAMTzHQ+6IbD0OWtF/+PrG5y8XNlR0P9VYsgGXY6x44YBukqqCu0aIWsVjnYF2
	rhsKHnIySfRhqZJylyJGk6WoTjGl2hlHePJRzMK+Qz10zNLjVe46fSX2Kd8r9V79YPMjQ+TQlaM
	FMhlGJiwNBIe79NZy/j9F1oNZkKFpzvkBagaH8oeJ2Fuu+wRCLy0MJ7zhu1wTc2GAVFBjWlTjMy
	sIKBDl47h0pn1wOOqE/uMB59mJjRHD8tZIJzKXtmrksKYQaC2WoxganpiYA==
X-Received: by 2002:a05:6000:2f84:b0:4a6:4f35:31fa with SMTP id
 ffacd0b85a97d-4abad5ac888mr67305953f8f.3.1796028399554; Mon, 30 Nov 2026
 00:46:39 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 08:46:38 +0000
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 08:46:23 +0000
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
 Mon, 30 Nov 2026 00:32:56 -0800
From: "Poil Zero(Shengqiang Zeng)" <poilandgginchi@gmail.com>
Date: Mon, 30 Nov 2026 08:46:38 +0000
X-Gm-Features: Aa3M54oyDiKX6CHza1hVU_gn02u_zXnr9bCsctfqPe4Pzpob7cOp2rwpKy4Y0e0
Message-ID: <CAGdLfDcLoYY+TNb7W0=_skPY9f4D9ELo30csgkRS+8gXdRfYOQ@mail.gmail.com>
Subject: [PATCH v2] rust_binder: unregister shrinker if binderfs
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
Signed-off-by: Poil Zero(Shengqiang Zeng) <poilandgginchi@gmail.com>
---
v2 fixes the line wrapping that prevented git am from applying v1.

I build-tested the patched Rust Binder object on x86_64 at 89a312991dc6
with CONFIG_ANDROID_BINDER_IPC_RUST=y. I checked the failure path by
source inspection on v7.4-rc5 (fe6ff8d5d675).

 drivers/android/binder/page_range.rs       | 16 ++++++++++++++++
 drivers/android/binder/rust_binder_main.rs |  6 +++++-
 2 files changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/android/binder/page_range.rs
b/drivers/android/binder/page_range.rs
index 52ffbf3..70bb3c7 100644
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
+        // SAFETY: `register` succeeded, so `inner` points at a
registered shrinker and
+        // `list_lru` is initialized.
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
index 955c4c3..1a4b86e 100644
--- a/drivers/android/binder/rust_binder_main.rs
+++ b/drivers/android/binder/rust_binder_main.rs
@@ -309,7 +309,11 @@ impl kernel::Module for BinderModule {
         BINDER_SHRINKER.register(c"android-binder")?;

         // SAFETY: The module is being loaded, so we can initialize binderfs.
-        unsafe { kernel::error::to_result(binderfs::init_rust_binderfs())? };
+        let ret = unsafe { binderfs::init_rust_binderfs() };
+        if ret != 0 {
+            BINDER_SHRINKER.unregister();
+            return Err(kernel::error::Error::from_errno(ret));
+        }

         Ok(Self { _netlink: netlink })
     }

base-commit: 89a312991dc6e638a36adc43ccb91dbc25504c04
-- 
Poil Zero(Shengqiang Zeng)
