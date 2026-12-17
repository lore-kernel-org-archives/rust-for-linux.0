Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493272;
	b=SwBme0lVApcSwFi4m+2mv26ASnf9zmmUbSWF6Z1oILuru/YqQEkUeMCYvShh8oec5tOD
	 YdnY6FLkwr36K0z/UaWPPdNjkM7O2480KblAhp0/o/GhZ3ZuBphhVWJSve1gMuwawivku
	 joFdrjNBqdgYYi9mZhEqvVMryjbt8eHi7PFmfgW+LrRgY6iUp4Aehk0nxWF2gLq+EHQR0
	 +OvY2mOPBpX5SuxVvPZYuF5Jcr8KNtOquKPjqYCsQKnXp4Bs0hbNs4guOhe0qaCkmKvGJ
	 aougB2hLd3CcjF3lH8i0qw3WAb2z8hmoy7GBHs/4Vq8tJXw6+yrtQRFqiDkkZsbhbDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=7r4RlCIyOLQAXtXCb8T6W0lb+KP1s7CRRZQu6IEfjTU=;
	b=h9nEvIerVYBpCz60zv24OM5ftniOuhTbwHXzoRGkMinUlXIqDDO/H4ek0NNT0UsoQW8f
	 HfJZe/hXVLnnSXaPwdO6lCTySiXHLl8M9ogFKzekfFGhdJ9h34Y/Pw06jLMxfcUuPqwbg
	 N5AczgIyUsXOAwyY/GTkKUhEnVLfXaETqbdF69PDVmivuHOXw0DDMnOgz199DSCc/G8Ob
	 wmKAyPsWmE4ksnqEmLpNvjFHE4Tn94QJWrpCUvJ/Cf9QDbnMBScfqwF/9OmE4KejlEf3U
	 SVacaD8m3wFF0zr9Iml+o1t3/M2ev42vvRznD5UIyA6t8guvgGpXgNVlKcwxTUrV2PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JfxxzrtA;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C29F9606A31D
	for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 07:41:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C29F9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JfxxzrtA
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1ded16011so270727a12.1
        for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 23:41:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493271; x=1798098071; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7r4RlCIyOLQAXtXCb8T6W0lb+KP1s7CRRZQu6IEfjTU=;
        b=JfxxzrtAq1R97AX2JLK8OcYdzZgTqg2AM6evs/72EiH26voJQMOoZniDRSwF0ca9iw
         w9KfOszRWwIIbg7g2O6DLfS3SVDCJPK87Fodf5rjsFGTyetsEZLrUKgk1jLSMmu9jmS7
         1Q2z2d9qB8j0O0fgfwPG7AW2NwSvcsVfwX1hUwTBC/GSaHeaFDBlIGWVBzVamLK7hZSq
         4w08vsteeNtV9eJUM2oCn8Mm9tKMg9jer34mwrkV4LUD08CRSORRW9xZaCS6EM2CwwT1
         eAxpl6GMqtKDx5aTaVouAZKR0U3q/JL0vLjOwPoYfNoNhktVMKOM06Zo2XpBuRr0nq3i
         Nwyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493271; x=1798098071;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7r4RlCIyOLQAXtXCb8T6W0lb+KP1s7CRRZQu6IEfjTU=;
        b=AoTOOncBugKWJAbtm9KzqeEcmPoOGOsEUmQMMcp4S52AnjeWBAQmuQQbnlQn3SVQ3v
         LB050jewJmesXiKO2YoWLdTp/iejo9AvBuURw/0T2UO1caMXS5uHkdanTgqOnlNgNsTz
         7gnQBEnD+eXN7xyYG8h7Ono2gMhBhSsM6O85/T98qajd1pzappPmei7erxgVZT1Frpdp
         KvqV8w0A7707RL7TCUOA5BVKRQIqxo1/VuDnQwBkMj524sxEIrAnHTXyKHxet6HCbt8n
         4Pp+KFU/zRq+IL6kMN7N5q/yyOHAqz8XdJlrdRSO29iyeVMuVze5Bv4bmaA4j0lzv8oE
         2bzA==
X-Forwarded-Encrypted: i=1; AL+hErGIFkXT//GABzditYxXcjhHZHIdv2lfJVppLQ9mLcMd8O8Q/EbsW+E0kDudM+qBk+/6r+MbZjyfE4H9EP3mAA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHZFOOlUu7H5dYqtk2a3Wc81GTe/1c8W+i9WFUE6/HoLn10oHnn
	IUEoJrgiWMpqQcCdMgLdd5VMmwNnrlowBH8h/GcnIWB+aw5jnChRsCKc
X-Gm-Gg: AZFdTZffDijDAsVx3YG/kksgXzY6MtaywvF2VQwYZV2QUUYQnEBweC5NK7xB5BhRSYF
	wR703uYM3nthjw103mxKg9COCT9RFXThF2BczhnHEglJCIL0MKRug0kLeCu4X/e5+rR8f21DN0g
	IYqHpNYbD/1M4uUP7k7wI5pXBw/oZ4yrntP1jIuVAilNFLPHTDVjqquCgPQaE37k6JrdLBmCDow
	ZqS2HC+3B11TG4tBajLxb/vrsu4r7kXX5OJ3z6kO9hD/YGYnasUge6bC/VI5JFcTfU/ew4sG+8g
	sq2Z5Rs9f8B7uy5bFIzTYwj9MCHeLQBmxwd/j0VxElcVk359UtHePI7hh3P/UoUgMsPXg5+N+Mx
	LEjbbUIwHC/6T4qqOh+ZYitKsac3SBsUJso0BnbILqUxDViv/7OgUQPeFLE6hh3NdhNOoIlb4z9
	l4FaK1AOlwxIckK5oH07vCiBrigXxBVrqLZ8fTRgJVoaHVQfiHgGTvPZXXy2UDJ/C7e2WdOG/7x
	x45K1UJPdyRnDSwo4uFvuihDZ6zFjKKKTNjTNUq0W54VlwgFeU7AWlNsmHZHO+pT/Sq9Enh3ZZ4
	//Wp63+OOr+YFet/9SybxeP+0uGkCIKCsGWBYaj5jcPneREJLri6/z7vF6LxO1ywKDFuRcOpFQ0
	q9mqmdg3qOWr0qAHUTVg8BBcXX3keDkRZKyjEuFp8PrH0zBc=
X-Received: by 2002:a17:902:f687:b0:2f5:5920:f69a with SMTP id d9443c01a7336-2f55920f7b2mr1222415ad.34.1797493271182;
        Wed, 16 Dec 2026 23:41:11 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cf900esm66905135ad.69.2026.12.16.23.41.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:41:10 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Miguel Ojeda <ojeda@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>
Cc: Vitaly Wool <vitaly.wool@konsulko.se>,
	linux-block@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH] rust: block: allow configuring DMA alignment in GenDiskBuilder
Date: Thu, 17 Dec 2026 15:40:45 +0800
Message-ID: <20261217-batch4-work-v1-1-9a7bcd818619@gmail.com>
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
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261217-batch4-work-c6c764f75819
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

GenDiskBuilder leaves dma_alignment at zero, which the block layer
replaces with SECTOR_SIZE - 1. Rust null block devices consequently impose
sector alignment on direct-I/O buffers even though they do not perform
DMA. The C null_blk driver uses a mask of one, permitting two-byte-aligned
buffers.

Add a DMA alignment mask setter and use the same value for rnull. Preserve
the existing default for other users. Validate that the mask describes a
power-of-two alignment smaller than or equal to PAGE_SIZE before passing
it to the block layer, avoiding invalid queue limits and the block-layer
warning for excessive alignment.

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Build-tested on x86_64 with LLVM=1 and CLIPPY=1 for rust/kernel.o
and drivers/block/rnull/rnull.o. Source-derived host checks passed
valid and invalid alignment masks and verified the queue-limit wiring.
The exported patch email passes git am --whitespace=error on a clean
v7.4-rc5 base.
---
 drivers/block/rnull/rnull.rs     |  2 ++
 rust/kernel/block/mq/gen_disk.rs | 23 +++++++++++++++++++++++
 2 files changed, 25 insertions(+)

diff --git a/drivers/block/rnull/rnull.rs b/drivers/block/rnull/rnull.rs
index 13048cea8bb0..fca642238468 100644
--- a/drivers/block/rnull/rnull.rs
+++ b/drivers/block/rnull/rnull.rs
@@ -68,6 +68,8 @@ fn new(
             .logical_block_size(block_size)?
             .physical_block_size(block_size)?
             .rotational(rotational)
+            // Match the C null_blk driver's two-byte alignment requirement.
+            .dma_alignment(1)?
             .build(fmt!("{}", name.to_str()?), tagset, queue_data)
     }
 }
diff --git a/rust/kernel/block/mq/gen_disk.rs b/rust/kernel/block/mq/gen_disk.rs
index 0fe640f3aec6..dde9c5a5ccbb 100644
--- a/rust/kernel/block/mq/gen_disk.rs
+++ b/rust/kernel/block/mq/gen_disk.rs
@@ -37,6 +37,7 @@ pub struct GenDiskBuilder {
     logical_block_size: u32,
     physical_block_size: u32,
     capacity_sectors: u64,
+    dma_alignment: u32,
 }
 
 impl Default for GenDiskBuilder {
@@ -46,6 +47,7 @@ fn default() -> Self {
             logical_block_size: bindings::PAGE_SIZE as u32,
             physical_block_size: bindings::PAGE_SIZE as u32,
             capacity_sectors: 0,
+            dma_alignment: 0,
         }
     }
 }
@@ -106,6 +108,26 @@ pub fn capacity_sectors(mut self, capacity: u64) -> Self {
         self
     }
 
+    /// Set the DMA alignment mask for the device to be built.
+    ///
+    /// The mask contains the address bits that must be zero for a user buffer
+    /// to be accepted by the block layer. For example, `SECTOR_SIZE - 1`
+    /// requires sector-aligned buffers, while `1` only requires two-byte
+    /// alignment. A value of zero leaves the block layer default of
+    /// `SECTOR_SIZE - 1`.
+    ///
+    /// The mask must be one less than a power of two and smaller than `PAGE_SIZE`.
+    /// An invalid mask returns `EINVAL`.
+    pub fn dma_alignment(mut self, dma_alignment: u32) -> Result<Self> {
+        if dma_alignment >= bindings::PAGE_SIZE as u32
+            || !dma_alignment.wrapping_add(1).is_power_of_two()
+        {
+            return Err(EINVAL);
+        }
+        self.dma_alignment = dma_alignment;
+        Ok(self)
+    }
+
     /// Build a new `GenDisk` and add it to the VFS.
     pub fn build<T: Operations>(
         self,
@@ -123,6 +145,7 @@ pub fn build<T: Operations>(
 
         lim.logical_block_size = self.logical_block_size;
         lim.physical_block_size = self.physical_block_size;
+        lim.dma_alignment = self.dma_alignment;
         if self.rotational {
             lim.features = bindings::BLK_FEAT_ROTATIONAL;
         }

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261217-batch4-work-c6c764f75819

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

