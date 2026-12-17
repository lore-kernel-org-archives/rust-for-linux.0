Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493935;
	b=e6yKS2vwBlOu5k/J4Gn44Tn/7WnYSbDDE2jMBpyw7wH3BqClJ+7OZt9J651e3fKf/FWO
	 u6FdgaL6ZxbHduR2m1FYKVNu1IpnPj1FaC8AbV30b6dtDKJuWKpfX6JGzNErgye5XfeZP
	 7GE1OwoqLkwgbbCHtJJ/RGoPJOOv7LQ0Ygkn9hNr8jayOOQpNPNDHmY2a9Bb3XSwLCr2G
	 bbFoC61jKWVFKZM88vQL0dYoNQYmo1bQo7LfqGhsESZCBCzWnNLIbmmbJCVlR1yseyCFs
	 fI4TXAZUJzGimjR09MIknJizscsy8tx6Dt0g0bvA9aRmo5U+J89eiAUPnl0eusuqkpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=Ke6PwZKPriGKTAc56qkNZdpzZ3OB2WZE0AhOlodI+d4=;
	b=HvdOpCxUQ9pprpS/TJ/iUUPiXWgk84mEWboAMhkYpjqbHVHXUkcOZLHMkn50eE9whY8+
	 fkykKrYrQg+5qiPiQ9Ukhck6QqMYq8plFQtWWmxfqugYsYJb2MuUDBXr115Rqst/n1C4C
	 OC2DnoSm3t+/VE4PvIVCl7grIcUt5Dl6QT/DcRCEXUoAC+wPpE8Nj9+LV4H6VdigieiWt
	 GE092ufiM0hxn7TGBrqI2HVDzuySBpvR9kBOIKlXN/4wfpHbGyF/j5WL0qS1Fb7kdq5ev
	 N4SUoSQaAF9HB50SNrUqCpID2tCqHS4ftWHG7q7CvSCNLPL4G+D8HklbngWQylEBCaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kSq4ULzo;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FF71606A31D
	for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 07:52:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FF71606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kSq4ULzo
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8dfe501002eso308431b3a.0
        for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 23:52:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493934; x=1798098734; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ke6PwZKPriGKTAc56qkNZdpzZ3OB2WZE0AhOlodI+d4=;
        b=kSq4ULzoMQIltAmOa4kM2HuWWPqQUexNC1SyjjKZX9CKP9O3jam9pd9Hm+WXb1pt7p
         nQBtigdqGAdDbA7fTKw/OJEd/O2tzUSiAom6ERj/i/vHfsYnOmX87arP5ZEtcsWEJz83
         Y2nwxiOBTeeGtXKGPWLCQVqJK7gwaQ5Nk0VF0buSI+yn5Pj+lGmSr8hRpZksKZ7DAGiB
         D70yDs07BJ99IxYqfXBPqNZ4SHj4kjmICULWX10ylnbDNzFyBqSjMoY+Q27SNq40dwI4
         xTalxOGLaORStVxzg5/48kxbJxb0taVFecuyVjigF3lHJ2MfYX9TreOz6PCSxssEj/t6
         LXng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493934; x=1798098734;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ke6PwZKPriGKTAc56qkNZdpzZ3OB2WZE0AhOlodI+d4=;
        b=U14MPMedr/P0P0A4RDWWqcZxS+lCumIUBp4IwKT9194W+ljK6gkpmZHxz6+Qa09KFV
         m03OIxpTMHVUyJEie4zPfTUiD8mdy4wnEGa9DSOelS4n0zcPIjznnjE3mBwskgFOJgDF
         NosyrKCZf+dKTGI/P8As95YT8FOarQG3lkL7awjSE0/wv7lWLTeO7NC7X5usS2fj+Ivp
         /nwXIpOTlyrfiOLMvnUZetp0KBBE4lyPMCrzJ7LAIl5d/lDU00WVUoWIMJ07KzOhEq3d
         pMYYMYfYPp6B8t+sNC4xtczTTYX1t0ZkfIhQebBbDlstEb3aftG2qqNTs3k3aePpmUia
         VKOQ==
X-Forwarded-Encrypted: i=1; AL+hErHaH4dpWP8iwOB3rAXSBbbKxZZkv1OXK7vdMDVLjedR4md+yEwcJG9VDldhmNrOG9Gi7ak1xTmWcrqpRSEBKA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHM7jPcdULFpMwkHbc7xD2DYbYsD7FM85S/mMtZ3yFvD11RBg07
	U3+x7W82fZQOOP8FuXwTQ0lSPb1bl2IAXvv0cxT3PntkGOpMIukyuWJA
X-Gm-Gg: AZFdTZcmKxvTSNmpTVGNv3e1x3e0o992/qfxbVAPHPyXYtbIrBqox41F1AWoujTmROy
	0LV0IOzrZuQI6HLJnvwRPldi+n0serDh2MbnED9L/6ndXmBZjPjAFAAFwhFWEfU2clg4r0YxVVV
	5vAcScUxflbzN3qEOj3AUoEBBNKkrn6j0Veg/fmohdDSk7ODdXsTmYJr0emoAfduaTrnWRgOCEk
	QnuLgoWjsAQso+hRAjfgp7eunjyxzE0GnZ5lSSvHnEPva8n/9xmzOSbtaVGV+lsPiycZRCY+YHJ
	5LcMhwhuH78jeU855f/jXsIYAV02/8QM43wb+Sv6X0ugqPywGh9ERAecWIWhJDViUHzI0AHq8P5
	EWcKJvHNnx2sM7n7IK4izkNDpxTN2Aby6TWJmhDONmrsiiFb1BbftK0sLFljfefknQWFRZzI2sO
	klBS36Ue1/1tRepX87/COIYvYiK7ZDtqpZl5BWLK3dfd7hdlWMg/OKwrnpAK8Mw4YYVfht7aAu5
	E67H7tv1xfP86ZGu64pb8Hm3+VDLxH6jiLYnKa/yOQVcj8VvzzwQjWQC4Yefj1j+UT21420Mbzf
	OVojiEEky8Y7qA+l851YQOhu3xW/Rod+EnM2UbQR44bW7z4weMk1iEzwJQFJBjnxxv6hhytSMmg
	WHueXBkmm5yuHH2Ckl+XLHFBqEy5Ez2jblEpPKMnTz2uXGE4=
X-Received: by 2002:a05:6a00:2342:b0:8e7:3a0:a7ff with SMTP id d2e1a72fcca58-8f2120c5c31mr817017b3a.35.1797493933524;
        Wed, 16 Dec 2026 23:52:13 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a59d407sm7380947b3a.46.2026.12.16.23.52.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:52:13 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	David Airlie <airlied@gmail.com>,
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
	Deborah Brouwer <deborah.brouwer@collabora.com>
Cc: dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev
Subject: [PATCH 2/3] rust: scatterlist: add DMA ownership synchronization
Date: Thu, 17 Dec 2026 15:51:28 +0800
Message-ID: <20261217-batch4-work-v1-2-03b589fbc5e2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-batch4-work-v1-0-03b589fbc5e2@gmail.com>
References: <20261217-batch4-work-v1-0-03b589fbc5e2@gmail.com>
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
 rust/kernel/scatterlist.rs | 33 +++++++++++++++++++++++++++++++++
 2 files changed, 47 insertions(+)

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
index 3a5250f85000..a95ebc75640c 100644
--- a/rust/kernel/scatterlist.rs
+++ b/rust/kernel/scatterlist.rs
@@ -152,6 +152,39 @@ fn as_raw(&self) -> *mut bindings::sg_table {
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

