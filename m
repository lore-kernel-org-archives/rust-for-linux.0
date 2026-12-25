Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218291;
	b=3wi2Vwz8e7KdKiCohlUMuER4BCSv5P+mzs5cCPH+TAX1BlMSf5KhhS0ndsFDtL9Up+vp
	 hTyaT/XllGA7J4TPGqGP0zDsDURkGghDEV8V8EqDEObo+vPEvKBxUdlDceV/e2w+kC4gS
	 NJwHJmkuojXhkslbRH9vsg6tC8BNXgtLiUxYkMkZHlYm8DGjD/sEdRbVsCVdC3ykUR5R9
	 y+HHZul092RfOVTiFWOzPR5lCfZXi5sFrwkB3QQKTO/R3XHvwBo6MhDIzcsYRUgWu6pZT
	 MSLofMmIT7Tzz0je8WNkdMDGBakg9QPsRZMjDaU3zWo6Dmf/5/TB6Hl0RZP95TGsPug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=8CxyS6FcjYdnHeFJjnvXwBCgHB9CaFs41bG4PlG6RVc=;
	b=bykxZuG2AoLuAg6HHaq8nvT7PRBAysgr6/Fem+olGPU623NU6oy/bYzBZ+jd3scTpwfc
	 lBEGpoQYS4ird8AkUNKMzIgDfVTE+MHwAyuqb8BSHOzss0Grsf+t8l+GajIF7aLj8wLS2
	 uH/86VyrX+nbKWmcCC1r0iukH29pihORB5/SDnWJz76l/gUiFOO/XQ2jZdFX9NDFS6le1
	 NzqCebCTjIwICTujfdqr72/afXrowU7xOUZTQ4OqnNYvg/qcmZHfFgNfzyNafV+6BxzpC
	 x/qVsyJqNnrUD5ciQk/EsT5RM6gAqImroqGSHcYABqHJIuUflkRKX0Czyk1JKGxaalA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZGW5TDAt;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B6D3606A321
	for <rust-for-linux@vger.kernel.org>; Fri, 25 Dec 2026 17:04:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B6D3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZGW5TDAt
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso2037511a12.0
        for <rust-for-linux@vger.kernel.org>; Fri, 25 Dec 2026 09:04:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798218290; x=1798823090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8CxyS6FcjYdnHeFJjnvXwBCgHB9CaFs41bG4PlG6RVc=;
        b=ZGW5TDAtVBRP8l/S0V5oqn2CgV+0+Njq710OG7pIV60hUqsJUs1LRhjcUQq2zLdPFt
         DYo5YRovVYNyezdCPyTl8sjFS6xJUsuZv78kMlktZCRvmtjggf0AETCo0fOqQs5OFt1l
         1Cyn2+5hGR3Kz86FCT3lvFrHmp4WtQjPLKzrie3tcxpcpuu/5i1D/MB4UYhJsu1IUoK+
         8lQQ9W3l8VI02Phu1InPnqbLrHrPvL2OVy0C4fdnrMChZx+5mw2uTdkGHCy6AMtPH8AU
         86xcE+8WvpChX/9HbG+Tm1nahvK5ZbOEmNyxYedJPdo5fp0Bw2t3SxQfmrSmisEzMDZC
         YL8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218290; x=1798823090;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8CxyS6FcjYdnHeFJjnvXwBCgHB9CaFs41bG4PlG6RVc=;
        b=2iAorvhtx3LrC9jCRSyriCaBV+Hz5ssj8no8jLMnZECuexb5X3AJ6aloXESCalfpOl
         Cw2Lkg/UVDFeHvFw6zFI88g73eUU/mzzKXimgd1WzBqq+Zx7N27g3Uo83YFYtQ89ypZc
         wF0+im5w1Nl+FnYnCk28fuPZdRmPr8jcGYAoJsuhDyJxkoq5uAOes2ufPWRGsMrcLNUF
         EuVMBraPHntITlXPcmRLlfFEzylAsblOIQU8Dp9c26RloSgxP2nN076OyYtRNto7LoHU
         rptZFWjhQqcggBiPFq79U60xbtz0vsZYls7I4vPkqa7zrO9ibKXUghZncYcHQW4xD++A
         s3pA==
X-Gm-Message-State: AB4q+uGjGsFWcguHyfIpSw0SGf64ro/j2O42eHhtiLhwijZ/e31QjPii
	IY6UpwLTQV/kDE7f1lv2p5wElf1sh33gTplqtzORoHQt71mYIXchT6zP
X-Gm-Gg: AZFdTZeufWvw/Xit3g2T1aN0Laum25XmRxIOXVXhanJy+G6w6f2peSYh5ia+g7mQaUu
	/pH4C/XikiYKa5+VLjF3iS6KHycXYH3gAbAxWsSdHUcXeYz+DWqK77id9ZCdWCI4l9CZS5ly2YH
	G6A+YJ2vtQrN1HYpPv1cLco/hLYWHyyRjrElLQwBLGiWQH6xWZs9DiHzrNwGlL+mvaqAveEUGBs
	wPCzFCH9A+ARljdgSz9lbO54aGgZSGyaXNslh/Xj/uQanRLOlqg2ztlvG8HQzK0TGTnsBLH/I0H
	7kLufLT+TecPUL16XRFmB8u0iciH3xVs8MpVkoUNq/q3MWPnmisc69MjZqV7wKX0u0Pr8+akl7k
	2OQsXLAYKwgbCfLM0K8vvIX+bIz4MqIRUj7XVRCAUu8Z8gRU4Pegy/f3BZC0pPIuCScbk3HYwDD
	okoHesu+qatS50h+y+j6pIHkjAsPvgEiJ9lN0qc8WvbcswkP8WlNYMVebLLrtMrQvo3N2fiDcFl
	6Yvb2BoHqc3+5ki3Fsh1VMPjNf6MffQP72PSZDyFAavQSRKztS6oRc4avm3dc8iDzQt4Xl9NHJb
	CgWsy0jO8oF7Cg2yaneQmkapi1v/KmJlaGf+2fWCJNBE5ps8Wd/Hyh9ciRl+H6BMwVrTd6YAxEY
	n3atj
X-Received: by 2002:a17:90b:4c92:b0:3bb:ad97:4c25 with SMTP id 98e67ed59e1d1-3bbbbbd0e86mr10148435a91.67.1798218290591;
        Fri, 25 Dec 2026 09:04:50 -0800 (PST)
Received: from [127.0.1.1] ([2400:9fc0:2:2a2:1510:9536:41fd:7da6])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cbb5sm15394068b3a.38.2026.12.25.09.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:04:50 -0800 (PST)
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
Subject: [PATCH v2 1/2] rust: docs: remove consecutive empty rustdoc lines
Date: Fri, 25 Dec 2026 22:04:24 +0500
Message-ID: <20261225170425.89314-1-mubashirrindbaloch@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Remove duplicate empty `///` lines in Rust kernel documentation.

Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Link: https://github.com/Rust-for-Linux/linux/issues/1109
Signed-off-by: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
---
 rust/kernel/block/mq/request.rs  | 1 -
 rust/kernel/debugfs.rs           | 1 -
 rust/kernel/dma.rs               | 1 -
 rust/kernel/dma_buf/dma_fence.rs | 1 -
 rust/kernel/rbtree.rs            | 1 -
 5 files changed, 5 deletions(-)

diff --git a/rust/kernel/block/mq/request.rs b/rust/kernel/block/mq/request.rs
index 6115f9a..3d5c528 100644
--- a/rust/kernel/block/mq/request.rs
+++ b/rust/kernel/block/mq/request.rs
@@ -37,7 +37,6 @@ use core::{
 /// 4. Request is owned by driver with more than one [`ARef`] in existence
 ///    (refcount > 2).
 ///
-///
 /// We need to track 1 and 2 to ensure we fail tag to request conversions for
 /// requests that are not owned by the driver.
 ///
diff --git a/rust/kernel/debugfs.rs b/rust/kernel/debugfs.rs
index 2beb55d..8cf4833 100644
--- a/rust/kernel/debugfs.rs
+++ b/rust/kernel/debugfs.rs
@@ -568,7 +568,6 @@ impl<'data, 'dir> ScopedDir<'data, 'dir> {
     ///
     /// The file contents are generated by calling `f` with `data`.
     ///
-    ///
     /// `f` must be a function item or a non-capturing closure.
     /// This is statically asserted and not a safety requirement.
     ///
diff --git a/rust/kernel/dma.rs b/rust/kernel/dma.rs
index 580e1c3..3cd8982 100644
--- a/rust/kernel/dma.rs
+++ b/rust/kernel/dma.rs
@@ -398,7 +398,6 @@ impl From<DataDirection> for bindings::dma_data_direction {
 ///
 /// `CoherentBox<[T]>`:
 ///
-///
 /// ```
 /// # use kernel::device::{
 /// #     Bound,
diff --git a/rust/kernel/dma_buf/dma_fence.rs b/rust/kernel/dma_buf/dma_fence.rs
index 40be89d..d396355 100644
--- a/rust/kernel/dma_buf/dma_fence.rs
+++ b/rust/kernel/dma_buf/dma_fence.rs
@@ -683,7 +683,6 @@ struct DriverFenceData<'a, T: Send + Sync + FenceContextOps> {
 ///
 /// let fctx_data = FenceContextData::new();
 ///
-///
 /// let mut fctx = KBox::pin_init(
 ///     FenceContext::new(0, c"dummy_driver", c"dummy_timeline", fctx_data),
 ///     GFP_KERNEL
diff --git a/rust/kernel/rbtree.rs b/rust/kernel/rbtree.rs
index 938c1ae..75f1fc5 100644
--- a/rust/kernel/rbtree.rs
+++ b/rust/kernel/rbtree.rs
@@ -1176,7 +1176,6 @@ impl<K, V> Iterator for IterRaw<K, V> {
 
 /// A memory reservation for a red-black tree node.
 ///
-///
 /// It contains the memory needed to hold a node that can be inserted into a red-black tree. One
 /// can be obtained by directly allocating it ([`RBTreeNodeReservation::new`]).
 pub struct RBTreeNodeReservation<K, V> {
-- 
2.98.0

