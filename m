Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796025726;
	b=vyo4cL/7lnu9CkaGC5xA9L38lH5wAH4dce0VgZmvpqXbsdFJ5OEh1JvWlgT+DMiLCrQn
	 WXJycoucirmaQlqYqQYaVrlGGAoMg0tOjEuqLOTGAiE1Z1gfaLQFKJAbp4MS56mk1uhL9
	 5/u6kUb74008Ey5obt+9IWR9z4rpe+1zYb74bW6oteDDnxLLm4oTzR0MXkpaI5sz3OWOs
	 bJjJlAO3MrGPzXIdRCKLe7fCzisD7SNKxN8Pb+hQ7Nsn4MzF2Xrnew5tfU03QKteoholv
	 01gB/WZY63Whd9bsqXcg1rElvHGXF/fYYmZJWkF9Ydw9++A57lohR3sdoTyjCg6hvJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=6vpMTjM4dUSwdkcXWdmTywE7uhN9CqYf8dQi9KfZuHE=;
	b=Or7zJHv/NiNisZKOxIxyw2LJaBU01TCgfYsJATLSwyVICMArZ2z87Xbcx21CxRtNtsv4
	 HW1duD+fLlg7NZiuIWzi7u7MLzy007E9aHx9vHww5cEHc+530zLMzo61SNT+EagEb84JY
	 Me2oYdET/KxAjXuum/aTT6CVXODTSIFxA6KME+LnS1+UNUdiLNNnwZijuRx4Q2R5XZqRR
	 27/grcNKdaxzM1WJeBcgmsOi2uum1NjcxvvTGkzLslc31MifKleh4cHGj9rB3LvKP6AFW
	 ugoyMhgx+OoNk6fvpOcPnpHKrF/6iJweD8visT0z21x/nPa6EvSZR73onBrA+x5Gr2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2gbPGCC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5373606A31C
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 08:02:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5373606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2gbPGCC
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso5143763a12.2
        for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 00:02:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796025724; cv=none;
        d=google.com; s=arc-20260327;
        b=m0xBP4e9BB1lTBQJLrFIcPW4SPYGWbUBjdbD7icDoVpX+qY8In2o7qerCeyPQbGhr6
         N5jr6tfT6sVRs9Y1lspX/1Y1a0zRgPSPTBQrC6cburYFmdtRkeEUtV07Ch4Rnqb7WjP1
         OFRw1ng4AC05krTBLPpVTBzwBdtyxCB/fXTgTlcWDAxnTIUdN+PH7fKn2aDOiR1hURnT
         rJYxmwfCseFauiAyZWQ7J88O8dzyHHBO5kHT0mtHvATqQWw/3BlsxD93wStfC3hQ6Hg4
         UH0/NhlRHd8Mof1rdZl+IyqczcvcJDbH2xCh+uDs0MYZQF2/l/r1rywtgF/osxzkntQE
         NEZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=6vpMTjM4dUSwdkcXWdmTywE7uhN9CqYf8dQi9KfZuHE=;
        fh=LX0bC/1iscfSi7+wgN00nST0bCoLwgnKT5HrKUcsleU=;
        b=lf6Esq1kTAR0NAah4/gnPsZ2B7PUINa4NlAbGDfaFBRRevgvn0LkLxlRhvxGv0lSpW
         OjWkK/cf4zWdoxersvZ7VHIqEttWX7mvPbamFmn4DZYcHOoafQc466b7lRGF+yV5hdzk
         UneGf1TzEc20IZcnQZnUl/oaAI6wM64dXqNcxCMeDvnvWdftJaCKytb5XrSMNT3vSzWJ
         rtKoqZ2zr5L01g+aWFLRgP+rYeq6x1vxvDOY4Tii1+8zVq0IpA1nYUrF/YWiklXn91/T
         Ikh/5t9N2a/BXDU6EvUstNBiz4lxKOivFDuy5iGVy+J1HoGaduVXZiOnVCuq4E1+4txq
         1SyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796025724; x=1796630524; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6vpMTjM4dUSwdkcXWdmTywE7uhN9CqYf8dQi9KfZuHE=;
        b=Q2gbPGCCzSQyUOkfbffTI2/pt77JkX1Zuvg/fw/rOIyO1LOhI4VSoCAlsKTnYeKkEE
         iCyG1Im3shEWCZwqfzny2JGYRTcnOGaThNuTBtpDHwrbrLZb9/XrEixTJRDmdcQBjNPB
         g5IVpLGyxvW5R5Tq1XArk8ybWKJD1DH7Dx3etRpnGURTzSOa0PMzxS3WjOQEqFTCVBgM
         LC61bBoHzwez6P/dWdHnjK7E0dBneYZsI71tMpKVPA89IAZyUKMrOCWarEb52fB+jD37
         pRSs5JWg/FSiCiWfaVYMdjXjV7BGKqtc4+pI7GuZBLxkwdAGnWUIbEz85IbmUEIRXbvk
         AhuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025724; x=1796630524;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6vpMTjM4dUSwdkcXWdmTywE7uhN9CqYf8dQi9KfZuHE=;
        b=SnzvymgtF7XjAe17h5jmRz6ZwjDXzZ1bk6dE6ajQmz9T3ho2h8FQvv6mw79mezYPaD
         8pj+NYKptm69lAeP561F+5jpbskwqZnSDjWMuQVOcSGjrLH4eWlrX3cH0Q0hQMdhcUQc
         TKyzUuuvGTDtSjtGPr2iItg+NNRMf1HeBZzuyVDcLdg51jw6IeCsCdJJAlndISPWvlut
         9e0s0BQPWCqiksOUCAou019WOh6RqR/oA8tYYFqPOJJR98WrnqnedLOHG21WBkBIUy4T
         7JGi6/Jvv0f5dNWWK/lGfUojyR7uuBpHeehLFznOXKkxW12kSObPoh8LtQqSHe9mw11r
         KiYg==
X-Forwarded-Encrypted: i=1; AL+hErG8T2hFUsk0nXNRHK4PewRwhNCdCufgnNIWg2kEAcgw9M7pv3qLFuBPNMHkR1I0SRd5tEj5fbpQe87NAfU2FA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+CKfRTSG+CRDJMsV+0uQpCB8bOgNmoalYDNv9REq7ePjEshynh
	j+HrB6NTyzFRvPFRd5q2t+IgvptFdiApxo3nDeNhglJWLLEcEoepKMsL6ZlFT0ec44I/ijfk41p
	pdg6DXt4z98kW3zlr8fq8xwrzdalOb4c=
X-Gm-Gg: AZFdTZdGWs9ugsB4ZPAvmM4lCJMiOotrfV9PxaQCjUn8tO4P6zYdBP771fe9xeZtAwh
	TFgenLNsuHb7Q76UgJiIRPyoavHtpJh42KY4bD4sYVw0zWVnjVAAbP5gqV8A3JWNO04ssX8NzX9
	lGwpnhFEo7tCLpvgpXW6YKPSB59oZ0AjUs5PL/PezasWTF02VFV0Ax4SjHsMfVbsqeKvvKYJ/Jz
	GWjIfsu1BuCJh4g3H/RWxRV3biwpIPWuIFAU9++YEOgSUm2L6uYC6LZERy0Nof/eCm3pxReXyD/
	D4/u7Z90n8pgFh3AxAdUIuZGzUiB6Lweq7C29r2/xkfP5cZFrX1Dnr5tLv1NZh5EpKyqBfv2o7q
	yXZt/rXJ/4EMS0gXrQN4Ibd9NcAFWKndn4mI=
X-Received: by 2002:a17:906:c104:b0:c35:3880:773b with SMTP id
 a640c23a62f3a-c513aadb667mr2509512766b.45.1796025723824; Mon, 30 Nov 2026
 00:02:03 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Poil Zero <poilandgginchi@gmail.com>
Date: Mon, 30 Nov 2026 16:01:35 +0800
X-Gm-Features: Aa3M54om7yb3HFfevhlSpAunP-lGL2rOtSRzAbD6ZROjoVFhltWmqGQXn_Q4aSM
Message-ID: <CAGdLfDca_phe0YMpHqHMVJHkt2WUvYf8CMcvCVg0b3fq53QMig@mail.gmail.com>
Subject: [PATCH] rust_binder: unregister shrinker if binderfs initialization fails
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
---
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
