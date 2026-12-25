Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218317;
	b=YLFOkZ3RNURinhQ2UodqidbjfG2ls9wRGlYelvkTpkXXgzA8/znjQ4LcptZfkg9PVp4x
	 VqsYXhUAa55ldTSAb+ILZDpYs8qcRcQS+79dewqleig4QKlyBFx687fuZIZyncPRnI4F6
	 srFRNqSmr4DtoTb4471OfJ5XVUrzjt6+KO7aWWBrOd2TeziN1XDC7kGDL1AiT+Dec1V7r
	 QIHKwIjIBeTG2lAVfaHFfKDi/lK/873upId8jtCZ/JJVnuywx4DYt6UpgtmmoLBqNkxob
	 J94JwQCQEucpCLmcTiH3q+35pjtRb/iaopDq5wX3WaKW7VuJH8e9365aZOA7ykCc3Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SdPlotF10tdAyqZ7C4vZfXWxmHJW+fwWrfoEmXQz+kY=;
	b=3gOLGlydUhv/bFvSk92MX6Sutm1IfkE/cH1WAEClm9yEbPIWuLL6RPt4iyIs7h7CKBUi
	 7+OE0QmpXPLPo5KCNEBSdxKl5legSQ6tIfyHObaIegiz8mxnK6SOtkcEZgwR9gvJjQbO1
	 VD6Dv3dL3WUJuR744+1qrmQKt60TCbCGP5QaXj43+CyX1JYMrzLcxOnZpCR5vmBPxL1f9
	 uCU6rECUlTjyItvxlzq1Mr8wqbTkrU3heHIWiYwfQs2KvIuCYMX6sxccsqHBRSxd+IPYj
	 IueM0JS303/kXFHC0UJGxA7A7X/0PffFPyL16FhXKiypfS62KuY/8k+XEenwRpQA+YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fH2aAxx+;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8AF9606A31A
	for <rust-for-linux@vger.kernel.org>; Fri, 25 Dec 2026 17:05:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8AF9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fH2aAxx+
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f723cd65f8so17117295ad.0
        for <rust-for-linux@vger.kernel.org>; Fri, 25 Dec 2026 09:05:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798218316; x=1798823116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SdPlotF10tdAyqZ7C4vZfXWxmHJW+fwWrfoEmXQz+kY=;
        b=fH2aAxx+65AITw/XgChOU6B177MagKX3RcXbv0ZkT2CmMwYgp28avXVNTePsw9XxiT
         i+3sA/g/5rjt6pxcosdd+0mbueszDEcDt/83JmNS+am8uwuWmsyDR7mTrWUr6ceDJrcj
         SZ05EHB7C2ZfZaKCbcyCJ/m1aMu5bqSn+xW1ScTbSa1G4u+axTP567cUFEKaidiC8ZsE
         w2UDGirk8ReHRzkJ2YAkaBW9otbGiYSAV0BvVnFg8L3K1GVacE8A6AYFAIzc0Wd+NbKe
         tOOpRTVClmypU+4oD+pOIZ8zxa3+WthztcBA2fFBBMdth+qdcFO63ms/4VcDlDHoHDwQ
         A0vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218316; x=1798823116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SdPlotF10tdAyqZ7C4vZfXWxmHJW+fwWrfoEmXQz+kY=;
        b=WvKfRMbFCvTnJaP1obN4+8+UhVj5wtdqMCFBtzf+IGqDuxqbqg4ieCCmOgBOzLFZRU
         EY8PMbWlLSCGniULRt5eGxpH5HaXkNXygIZ14v2W0PFO58LyAg8ESqg4V7Ay2PbT1atp
         nrl+Gyjg+0POESL6d5HuoGur1Wu5dmMG/ot0AKLt10VnZfMMFKj57dojKRxtexPqsAM3
         H8Te1ySHPEJ3ReQdgzfm3dfzC1T13aAV1Mi+mVFkQpIRfpemtsN6JE6rP0KAN5BdS/5D
         fxDF0uhe2YSp2JD6bvyCw5YjfjoEmoxTAWNNN9hKMJjOdUC5o6y6tbRrOCLFMMfYvHkD
         6BFw==
X-Gm-Message-State: AB4q+uHTo9udTfKPibok0Clczben7sHkzYoRvQitvhV56cWbx5foboUZ
	mAKgQbp7L1YGcSFTA5+vhsQNXk6VeqrRVDhkoNd2uSoveoECwq9qooRl
X-Gm-Gg: AZFdTZfizs0z0urG/E1By9zMPPNnduxn1tFZlM2vZ8+mCYyztbhzw92YnR0tluQqGAM
	Gp6NI9+5XkpP/NroDe7wzoNKIDPCLFWccHPTt6/tOpuWk/+rbjpIIrVBY2YMkT2s/G3iM2zdFlU
	U03uTLdqeJBisrQ8uiD9D/Eqm89ICpKHclkpAeMTY1Ff7cpMdW+YLOLQuDESdtHiOalTvImVDY2
	Y6fA7m/mpT3anBczTDqXO6EDr4Q6GTuLgwmlpdU1nGT3p5K1q41w9RBqjodlPszEL6gpgo1wt/X
	Y3G1//K5M+3AiSkRZRMw+hpnmN7qY54wWaH4nLYebjg6u+JhegpTnWbGBc3oOapj0R3IES39sx+
	zfkcB/UJK/fxR0gxcb8lNKMJtWb9ZKU+ril1NSzkT6KjB1wg1aZb6B77GlEDDLso8fKPdm7EhLg
	CWQroSJKHXyAaDOF4QjIgD7TOQlhUSk1LOdhmacGzRDJOQCcO2c9wpi4Fo+BzYdmElQ6HJAVMt7
	/BeUSj3tA41Kjq/oCXAv7xHW/ZWgmZQ+mKV9ZORCOhFIbKzfg1tqJjHZ5G7qZ9DPVmCUn/xoYT5
	CfMrVQb9cgkTwHKpJvYXZjCu8yt5Uu0oganTB05Sojva1QihtOASlWU1SKZj9Wo7dEtSoIw92XC
	V+sMj
X-Received: by 2002:a17:902:e74d:b0:2f5:a1a0:2b42 with SMTP id d9443c01a7336-2f76588b4a2mr91109865ad.11.1798218316192;
        Fri, 25 Dec 2026 09:05:16 -0800 (PST)
Received: from [127.0.1.1] ([2400:9fc0:2:2a2:1510:9536:41fd:7da6])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f72aa4b2aesm113069465ad.36.2026.12.25.09.04.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:05:15 -0800 (PST)
From: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
To: Miguel Ojeda <ojeda@kernel.org>
Cc: rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	lyude.paul@maintainer.cc,
	gregkh@linuxfoundation.org,
	abdiel.janulgue@gmail.com,
	christian.koenig@amd.com,
	igor.korotin@linux.dev,
	johan@kernel.org,
	liam@infradead.org,
	phasta@kernel.org,
	rafael@kernel.org,
	robin.murphy@arm.com,
	sumits@kernel.org,
	dri-devel@lists.freedesktop.org,
	driver-core@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-block@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-mm@kvack.org,
	Mubashir Ahmed <mubashirrindbaloch@gmail.com>
Subject: [PATCH v2 2/2] rust: docs: pluralize rustdoc section headers
Date: Fri, 25 Dec 2026 22:04:25 +0500
Message-ID: <20261225170425.89314-2-mubashirrindbaloch@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225170425.89314-1-mubashirrindbaloch@gmail.com>
References: <20261225170425.89314-1-mubashirrindbaloch@gmail.com>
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

Use the preferred plural section names `# Examples` and `# Invariants` in
Rust kernel documentation.

Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Link: https://github.com/Rust-for-Linux/linux/issues/1110
Signed-off-by: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
---
 rust/kernel/debugfs/file_ops.rs  | 2 +-
 rust/kernel/dma_buf/dma_fence.rs | 2 +-
 rust/kernel/i2c.rs               | 2 +-
 rust/kernel/io.rs                | 2 +-
 rust/kernel/page.rs              | 2 +-
 rust/kernel/sync/set_once.rs     | 2 +-
 rust/kernel/uaccess.rs           | 2 +-
 7 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/rust/kernel/debugfs/file_ops.rs b/rust/kernel/debugfs/file_ops.rs
index 47acc48..7a863aa 100644
--- a/rust/kernel/debugfs/file_ops.rs
+++ b/rust/kernel/debugfs/file_ops.rs
@@ -20,7 +20,7 @@ use crate::{
 
 use core::marker::PhantomData;
 
-/// # Invariant
+/// # Invariants
 ///
 /// `FileOps<T>` will always contain an `operations` which is safe to use for a file backed
 /// off an inode which has a pointer to a `T` in its private data that is safe to convert
diff --git a/rust/kernel/dma_buf/dma_fence.rs b/rust/kernel/dma_buf/dma_fence.rs
index d396355..9c1b6b2 100644
--- a/rust/kernel/dma_buf/dma_fence.rs
+++ b/rust/kernel/dma_buf/dma_fence.rs
@@ -275,7 +275,7 @@ impl<T> From<AllocError> for CallbackError<T> {
 ///
 /// When the fence signals, the callback will be invoked.
 ///
-/// # Example
+/// # Examples
 ///
 /// ```rust
 /// use kernel::dma_buf::FenceCallback;
diff --git a/rust/kernel/i2c.rs b/rust/kernel/i2c.rs
index b15e73b..047a98b 100644
--- a/rust/kernel/i2c.rs
+++ b/rust/kernel/i2c.rs
@@ -237,7 +237,7 @@ macro_rules! module_i2c_driver {
 ///
 /// Drivers must implement this trait in order to get a i2c driver registered.
 ///
-/// # Example
+/// # Examples
 ///
 ///```
 /// # use kernel::{acpi, bindings, device::Core, i2c, of};
diff --git a/rust/kernel/io.rs b/rust/kernel/io.rs
index 1dae2dc..fbf17e8 100644
--- a/rust/kernel/io.rs
+++ b/rust/kernel/io.rs
@@ -1232,7 +1232,7 @@ impl<'a, T: IoBase<'a>> Io<'a> for T {}
 
 /// A view of memory-mapped I/O region.
 ///
-/// # Invariant
+/// # Invariants
 ///
 /// `ptr` points to a valid and aligned memory-mapped I/O region for the duration lifetime `'a`.
 pub struct Mmio<'a, T: ?Sized> {
diff --git a/rust/kernel/page.rs b/rust/kernel/page.rs
index 1c0796e..ab1562c 100644
--- a/rust/kernel/page.rs
+++ b/rust/kernel/page.rs
@@ -70,7 +70,7 @@ pub const fn page_align(addr: usize) -> Option<usize> {
 /// This type provides a borrowed version of a [`Page`] that is owned by some other entity, e.g. a
 /// [`Vmalloc`] allocation such as [`VBox`].
 ///
-/// # Example
+/// # Examples
 ///
 /// ```
 /// # use kernel::{bindings, prelude::*};
diff --git a/rust/kernel/sync/set_once.rs b/rust/kernel/sync/set_once.rs
index 139cef0..7bb6796 100644
--- a/rust/kernel/sync/set_once.rs
+++ b/rust/kernel/sync/set_once.rs
@@ -23,7 +23,7 @@ use core::{cell::UnsafeCell, mem::MaybeUninit};
 /// - `init == 2` if and only if `value` is initialized and valid for shared
 ///   access.
 ///
-/// # Example
+/// # Examples
 ///
 /// ```
 /// # use kernel::sync::SetOnce;
diff --git a/rust/kernel/uaccess.rs b/rust/kernel/uaccess.rs
index 9c79309..e4b8267 100644
--- a/rust/kernel/uaccess.rs
+++ b/rust/kernel/uaccess.rs
@@ -559,7 +559,7 @@ impl UserSliceWriter {
     /// Note: The memory may be concurrently modified by hardware (e.g., DMA). In such cases,
     /// the copied data may be inconsistent, but this does not cause undefined behavior.
     ///
-    /// # Example
+    /// # Examples
     ///
     /// Copy the first 256 bytes of a DMA coherent allocation into a userspace buffer:
     ///
-- 
2.98.0

