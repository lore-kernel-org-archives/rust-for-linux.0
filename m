Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500060;
	b=dwCFwo2X50EF9EGbp/XwTr0h/9lls9QM8VFL6ikYs0ZpauWqSKVHpIeupPgsj1Co3aX4
	 UwKi6X4v4EtQ1UHBRA+fSbvLpGrv9CA5RpTyMQTeOV3QVK4gtwQbgAcEXzPT7Sc+yLMzF
	 ZajwUdQHaN7fGWQu1WgIQbz/pTovxjC3z3PCVXgfBBEHSixriUwn/O6Y4dmlCR4tGoR/M
	 UQ3b03ok1b8bUf1UQBD7Z7f5m6coKs9Zt7j6FeNiSeHb5ZokjX+lx7ntPBbZkDeWl6rIR
	 1bwBqWMeT6iLrs2dPHvWo7i1vbL7PDPGWTHZDtwioVqDhbiM2XCdQlCQw+SvLfUY7JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=nPbDs+PeovfQaWJQbvzdM4hf4NDWDKDyC6+PBI1vimM=;
	b=LEllBTZZ1qVzUiQKi2tKVqFVQWKJHje+Del97D/puu8ZB/RB1iQegTReA5DvxkjdrdOo
	 DLvdQxGnjmBoTjnrT6RmFSjcUZWl05ir2KLs0YUzGp3srchURFxTtjSvV/zXTcXLY966Q
	 TEkJsovX2KBvYUWW3utkdBUZtRrRlFPL7ZzdMOofex0VXhFEAnxmR00rLtxhzAU9t0vBK
	 b+wMjJj2D/LnYBTYzbGgbRjZ0XN1eZ+ugwthHwq+utf9DKiCjpah0E36RlQhJ2C8q4Lvk
	 2GVT+iRx0L/Mw3NH1dLONMbY6Sgap69l2t+U1R3DCHkADatfiOuoe+2xwDuR97SWoiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vx9JRwJB;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D394A606A33D
	for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 09:34:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D394A606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vx9JRwJB
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8f0bb67c65eso449105b3a.3
        for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 01:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500059; x=1798104859; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nPbDs+PeovfQaWJQbvzdM4hf4NDWDKDyC6+PBI1vimM=;
        b=Vx9JRwJBXWZZpYthje+iCz8gbIou8LJR+bk/8oGaFpoCKQDaiZXecj1HnvK6wKwRQ5
         ND0VBlKUsDsBlcJIOmk3rIWgkZ+hB+hWq152jYl59HsrqtLS2gyruvYlf58I8UKTjeKe
         BbZIukWaSdKzLVGGZpAsulSR4tcwtMMthK4DMfy350qarDGgFe6oBF+sTCCwpFh6zNca
         yerbl7+KNLL8OwEff+4OxdspalplJRJOFPcq4nv13zvWDqU9xZ9wnPrhR8k+7/sFQquE
         4GWruBwJG012M0KwTKhUFPekUSDMtWo+Sgc/0gfLMHKPLSnyMt8m87U3TJTohZaSGDs+
         K74Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500059; x=1798104859;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nPbDs+PeovfQaWJQbvzdM4hf4NDWDKDyC6+PBI1vimM=;
        b=MoIKkxw+nbGxrm/KAp1Q7awgoLe3xmkB0he2KFi9MmmYLlvTRLLHv38xuvmekaqhnP
         36+uanLYN5m79luK11XiQpSZZ6tey5SadEzUnHkgokPxOsZqO8LebmkevETT0uZrDcjJ
         uNT7zleQfzm/hYLSJ2ShOncMIZx5SCr5u/9GpfJi6hk8IWIuUE1dnzJQ/qJI7JQ3M6OX
         kCardAR8kjXtBB9zWdxz9ZC6A7fsy+i1cCb04iTR+ZJ731S5ywnNiBr+m10C6khNJcBU
         4JdUJNTvQue5mpUfFJXxBs36V5VycIWBA0Hk4c2M9Efkt4zDQTex127nV52s4hVlEFvE
         ByFw==
X-Forwarded-Encrypted: i=1; AL+hErGhsGcKx+2TfWIFk2mmyC9Vx0lELrTfBnqpZm0wTbPIk5YaforAsNTrf01DNIK2DfOAVZiqusdH4BuY0eMrJw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH0t5ZuN3of1NAbyrjgAr79a91DLGDaJsnFr8IznpfMwC8sldy4
	qyNCgm9YeHv4/QLs2tlqlLBhzM7x8O1MB91OULJ9Xp1yx0KHfifSirpM
X-Gm-Gg: AZFdTZdBHg2VXXWYUwANYD7jeQlQozCt2j/+Th8FRIlk412DAe24OKrBFAM2YLNP/Sl
	6toXF4AddDpVYRlfuwOushACJmbdD8uA++fSFdb/8yHyCQBnuDyMhhGH9DFlmbi/vDmflAchcvM
	K2/Jct+q3edpBBOYvT/MWeTDVSJcJDOankL/gy8/QaN7VKiWBXxWDO4HwsBWW8T8L54NsrCdHbF
	6uYhKZMUwA9AcJWjPxEJr1xNERs5sst6JmvpoEKCGRpJQYtwErlWrxp2XRKzd/RGUdlGAGZ1MeI
	BHRcKPGMysTsDdj2PS+rhmjEZ83QrNsB7qz713Nyj6YdiHH/ukmrH/3R199Wh2N5nRYC1lsSzGQ
	7efFUuqCvMsOWviSzDRwn6iv2eYy0sER3fOJeiDp23yAKqLHkJE4GGayL3cpULfo5utLMS08euj
	oKqUWeZM/RSg9F9dCpnuC22/84oAZwTvKoUqkxSK5NhlhkHJXd0yrmeISSn+LJYR/AAva7T9rbE
	qX2sfOrZ4feO4ASPyI86Rm7mMLnp2inIzbeW66XeOol8plWsx3Q39v9niwB41ug0h4WS+cfA9TS
	DUIXOJihe8JfjXnW/vJXv/PlSi8vPTLodKB8P0iYmkLiPGItnFKD1foLGDCNw9eRLtmJoESVeEH
	49oTPYc80jP1tNa1KkCUIc7p60h+9oQvnoewiniPLzYG0fgE=
X-Received: by 2002:a05:6a00:1d9d:b0:8e1:9359:d4b5 with SMTP id d2e1a72fcca58-8f21279d16emr950363b3a.32.1797500058979;
        Thu, 17 Dec 2026 01:34:18 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b5ac1sm7486742b3a.42.2026.12.17.01.33.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:34:18 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Daniel Almeida <daniel.almeida@collabora.com>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Abdiel Janulgue <abdiel.janulgue@gmail.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Deborah Brouwer <deborah.brouwer@collabora.com>,
	dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev
Subject: [PATCH v2 2/3] rust: scatterlist: add DMA ownership synchronization
Date: Thu, 17 Dec 2026 17:33:06 +0800
Message-ID: <20261217-batch4-work-v2-2-f1f3d101d82d@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-batch4-work-v2-0-f1f3d101d82d@gmail.com>
References: <20261217-batch4-work-v2-0-f1f3d101d82d@gmail.com>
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
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Add unsafe wrappers for dma_sync_sgtable_for_cpu() and
dma_sync_sgtable_for_device(). A borrowed SGTable does not retain the
mapping device or direction, so callers must establish the mapping and
ownership requirements.

Use the DMA API through C helpers so that configuration handling and DMA
debugging remain in the common DMA implementation.

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 rust/helpers/dma.c         | 14 ++++++++++++++
 rust/kernel/scatterlist.rs | 35 +++++++++++++++++++++++++++++++++++
 2 files changed, 49 insertions(+)

diff --git a/rust/helpers/dma.c b/rust/helpers/dma.c
index ff8f24dae9df..a574fa6fd6a8 100644
--- a/rust/helpers/dma.c
+++ b/rust/helpers/dma.c
@@ -54,3 +54,17 @@ __rust_helper unsigned int rust_helper_dma_get_max_seg_size(struct device *dev)
 {
 	return dma_get_max_seg_size(dev);
 }
+
+__rust_helper void rust_helper_dma_sync_sgtable_for_cpu(struct device *dev,
+							struct sg_table *sgt,
+							enum dma_data_direction dir)
+{
+	dma_sync_sgtable_for_cpu(dev, sgt, dir);
+}
+
+__rust_helper void rust_helper_dma_sync_sgtable_for_device(struct device *dev,
+							   struct sg_table *sgt,
+							   enum dma_data_direction dir)
+{
+	dma_sync_sgtable_for_device(dev, sgt, dir);
+}
diff --git a/rust/kernel/scatterlist.rs b/rust/kernel/scatterlist.rs
index 3a5250f85000..f62c5b2cfa3c 100644
--- a/rust/kernel/scatterlist.rs
+++ b/rust/kernel/scatterlist.rs
@@ -152,6 +152,41 @@ fn as_raw(&self) -> *mut bindings::sg_table {
         self.inner.0.get()
     }
 
+    /// Synchronizes the DMA-mapped buffer for CPU access.
+    ///
+    /// Before the device accesses the buffer again, call [`Self::sync_for_device`].
+    ///
+    /// # Safety
+    ///
+    /// The table must have a live DMA mapping for `dev`, with the same direction `dir`.
+    /// `dir` must not be [`dma::DataDirection::None`].
+    /// The device must have finished accessing the buffer, and the caller must ensure that
+    /// neither the device nor other CPU users access it during the ownership transfer.
+    #[inline]
+    pub unsafe fn sync_for_cpu(&self, dev: &Device<Bound>, dir: dma::DataDirection) {
+        // SAFETY: The caller guarantees that the mapping, device, direction and access
+        // ownership satisfy the requirements of `dma_sync_sgtable_for_cpu()`.
+        unsafe { bindings::dma_sync_sgtable_for_cpu(dev.as_raw(), self.as_raw(), dir.into()) };
+    }
+
+    /// Synchronizes the DMA-mapped buffer for device access.
+    ///
+    /// Call this after CPU access and before the device accesses the buffer. Before accessing
+    /// the buffer from the CPU again, call [`Self::sync_for_cpu`] or unmap it.
+    ///
+    /// # Safety
+    ///
+    /// The table must have a live DMA mapping for `dev`, with the same direction `dir`.
+    /// `dir` must not be [`dma::DataDirection::None`].
+    /// All CPU accesses to the buffer must have finished, and the caller must ensure that
+    /// neither the device nor other CPU users access it during the ownership transfer.
+    #[inline]
+    pub unsafe fn sync_for_device(&self, dev: &Device<Bound>, dir: dma::DataDirection) {
+        // SAFETY: The caller guarantees that the mapping, device, direction and access
+        // ownership satisfy the requirements of `dma_sync_sgtable_for_device()`.
+        unsafe { bindings::dma_sync_sgtable_for_device(dev.as_raw(), self.as_raw(), dir.into()) };
+    }
+
     /// Returns an [`SGTableIter`] bound to the lifetime of `self`.
     pub fn iter(&self) -> SGTableIter<'_> {
         // SAFETY: `self.as_raw()` is a valid pointer to a `struct sg_table`.

-- 
2.43.0

