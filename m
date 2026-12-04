Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395937;
	b=br7FHiIET+O6wkLfH2xxnCMMIYpbXCfmKvjhaHVwH72w3FAaejywtYUYWzYFNllO/3E/
	 5L3GPJdzZcbVx3vqPDa1A/3aixo06Z4VY/Xb4bat3QUjNZU7GUBxz5Eu1rezc1rdDjvKw
	 C7clayTPNv0SLDje3/z5frYfUOjsao9JHo9kvS5TU1KEDDwP+8KG06+kAzPjbVMhPc3T5
	 0y0GZl9fVBm6HDKGlDz5kPBCFz0opPOigI32ktDIgiyBUHJCv3fDih6QhjQZynyPufUso
	 LYguDIptmn7v+4qZvISb3i7h/1ylJJfV13P4xoj1QKvUqACsVhfeXfN2pnt72+dJm4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6VoaFSTB2Hvh5EUb0xitbdzzFK2+vmK4fsTcbkFOw8E=;
	b=SohemTboKjEB4Hb18KMs5yCW/S3o0iPXS48bmUt4xsKcKOI9sE0IyUCCMG9qdVttF5Kx
	 IQHMmMWYY+YtKLS3+1kdLcHhhpD3k5PmH7rXM3RJOl+jjvSTDonVQe5TkTTIxsWtb0ta0
	 y29O6rrogVtuzrGebBDPQ98jog+SKAhWndfSr240OIx8hF/0YquAf8ERFmt7G2oaOqWkE
	 Cz9ANcphIAiwRMhD+ozTxzALTL+s1ds30lipIOcAd95yHNrfQmv+lG0+18tSuMjC72nAY
	 wm25eqzQD1h7Ke4d8rv8HyZMvJ6AjxamJMoaeHxSx68bIMmgrPekdepjztMK+VG8fwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ejHgzwfu;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E9AA606A32F
	for <rust-for-linux@vger.kernel.org>; Fri,  4 Dec 2026 14:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E9AA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ejHgzwfu
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0621eec70so7209605ad.2
        for <rust-for-linux@vger.kernel.org>; Fri, 04 Dec 2026 06:52:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796395936; x=1797000736; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6VoaFSTB2Hvh5EUb0xitbdzzFK2+vmK4fsTcbkFOw8E=;
        b=ejHgzwfuqXsjoGcG5yEFJyUrG2nCGWF7YzAdlETtpgQIqhpSSmodhiPkqN7fDF28r9
         80xLWGRCNytkeY7Ugd2oa+DNzvS1M7fj8tEaqPFZBWHXfHx+wDZO3A0diYAMM/B2tqG2
         sqe37pHOT6dInzHAlcY8vwi8eTqvpiU0AwVimEeIHQwzB+faVVeyIvPymV5mS96nW6lx
         4krJuAS7OqEv6NVXzg5IbbvZcrARXiEhphjiGUMqIZqBPScCEFb5XuhNHCrXxJ6awTVA
         q7PmJaAOGe9p8Alf2VZjx0726UcCo+tcOCDpGOTXMdYwFV0gj9NOvT0nKOkpFLY/cBKs
         230A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796395936; x=1797000736;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6VoaFSTB2Hvh5EUb0xitbdzzFK2+vmK4fsTcbkFOw8E=;
        b=OKIngGu6GN8nQdtRZF8AvnrlsN2XlhKCNZ3W37PqNUAWRmTZf1MjtaKRES1qlFU6BP
         OAGel6FXzHtpxt7a5d5sQFmQUDvp+50p/lAR4MCaQCWMlTnpROqS2aleoKqoYPXegzpY
         lOixHhj0nieBhOVENDiQgAUSZS8VcdooVRTA3juPDyud+JxyzScOpjqKQSNGUBJGRues
         Zzf33VdMTilELdbA6Lb9vw1VJQNEy7Dv6cOz2G8vs8+Y3mC+jHhqiZMg1oboeXq5hRHG
         hrGyvg48crS3dcI/yxgjCMhax6Eac+E0lxWdgUtRx/BmCrHbc24IiCqgm7FCNrG0iMg5
         /Azg==
X-Forwarded-Encrypted: i=1; AL+hErGqPIlfhWAb54jCYD9V1h5q+aLsO7kadpSaCFzZskQTpcPR4udctNPijBmc5KXmW3AdNiX4nOps3yzaLHo8mA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHstGEmtKxHEEfbISTmbSJoVjp/0IX07OmBlwyy+RaZj1t0LaEQ
	lsCnx/KCL5aLotF5ZGzObeYwzkK+nwBSGbFoSSAYgLZOd+GBYgSHArnFKOZoChU8
X-Gm-Gg: AZFdTZfV6MfHm4WwfD9ZGoRcNvyXQwLaoNfvqOOY2KXK5G4CYcNYZgj4k7q8qSPf8JA
	xVh9k+Gnw7QhBK9C37c6u0NDi63pie4j7s3iwIpoueH6aJSJM9mC2B5/LnI2WHDbLpfSAsM8mEb
	y6Zuu1zzDm95htmdN+r1j4L52rg/1i2A7eKwdGTqZilBvUgIYUAryTpW4REr1XFfmp7dGYXAuFb
	LljkMl60bv1OPXy3CyEIXSWMXqID/5/b4qWLuGkixbH+zXUkb3Th/knnrbhobg53VxYEAXd++nq
	icFSRw4Rf9z7G24CAOknhukCs3/5/SjBwrVvrtrWMH4xFfXhPp/OhmZ2g3V9A35e8bXT9baI39w
	YNzsEP7YO9KfBGrEcPZTgPU4nbnkUHrpJNIPu6jRBC0NYpIbGjH5KXsL4f7FxKYPp4JHGDd5Mq1
	dd4cgqUwQTTG19Y332/4KSkT0Ru4ESO6wxmLoo03rBTtWKdRzOf4Wyy6UrxiGO+f7kMLbiVU7Zg
	7pf22EPse0U6I4FV2iOdpoinUpl0ae23CxVDXystK+xkzaMQZK5gov1Hpw4S/vRmCu/l1w5keSd
	7piG6JkDpb5TF4X+sKDLa2By7ZQH8tT2D6vBxsRK9hPIq+4Y6EghJBAL9oz9698V/xPz1PtcY0c
	TRI1UeeUmFwq3hqlRk2g6avRNIGRbDaZXdRdTIybTcpYkFA==
X-Received: by 2002:a17:902:dac1:b0:2d9:216a:cdd3 with SMTP id d9443c01a7336-2f1ba135632mr20972725ad.18.1796395935521;
        Fri, 04 Dec 2026 06:52:15 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fa381sm13828885ad.14.2026.12.04.06.52.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:52:14 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>,
	Jens Axboe <axboe@kernel.dk>
Cc: Boqun Feng <boqun@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Asahi Lina <lina+kernel@asahilina.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Zhi Wang <zhiw@nvidia.com>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Carlos Llamas <cmllamas@google.com>,
	Yingjie Wang <x-professor@outlook.com>,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Subject: [PATCH v3] rnull: reject device size overflow
Date: Fri,  4 Dec 2026 22:51:56 +0800
Message-ID: <20261204145156.2564382-1-poilandgginchi@gmail.com>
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

The configfs size attribute accepts any u64 value in MiB.
NullBlkDevice::new() converts it to a count of 512-byte sectors with
capacity_mib << (20 - SECTOR_SHIFT). Bits shifted out of the u64 are
silently discarded, so 2^53 MiB becomes zero sectors and 2^53 + 1 MiB
becomes 2048 sectors. Smaller values can also exceed
BLK_DEV_MAX_SECTORS and are clamped by set_capacity().

Reject sizes above BLK_DEV_MAX_SECTORS / SECTORS_PER_MIB in the
configfs store before updating the saved size. Also use checked_mul()
and check the resulting sector count in NullBlkDevice::new(),
returning -EINVAL if either limit is exceeded. Validate capacity before
allocating the tag set or queue data. This prevents a device from being
created with a wrapped or clamped capacity.

Apply the same overflow and capacity bounds proposed for C null_blk
in the linked patch by Yingjie Wang.

Fixes: d969d504bc13 ("rnull: enable configuration via `configfs`")
Link: https://lore.kernel.org/all/20261201140214.346038-1-x-professor@outlook.com/
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Changes in v3:
- Move MAX_CAPACITY_MIB to configfs.rs and make it private (Andreas).
- Include the maintainers listed in the v2 review in the recipients.

v2: https://lore.kernel.org/all/20261204094213.2149164-1-poilandgginchi@gmail.com/

Changes in v2:
- Move MAX_SECTORS and SECTORS_PER_MIB to rust/kernel/block.rs (Andreas).
- Define MAX_SECTORS from the C BLK_DEV_MAX_SECTORS macro. Move the
  macro to include/linux/blkdev.h and add a bindgen constant helper.
- Use the shared block-layer constants in rnull.

v1: https://lore.kernel.org/all/20261203115742.384873-1-poilandgginchi@gmail.com/

Applied with git am --whitespace=error on v7.4-rc5 (fe6ff8d5d675).
Build-tested rust/kernel.o, drivers/block/rnull/rnull.o and block/genhd.o
on x86_64 with LLVM=1, CONFIG_RUST=y and CONFIG_BLK_DEV_RUST_NULL=y.
The standalone capacity conversion model passes all nine tests.

 block/blk.h                     |  1 -
 drivers/block/rnull/configfs.rs | 21 ++++++++++++++++++---
 drivers/block/rnull/rnull.rs    | 11 ++++++++++-
 include/linux/blkdev.h          |  2 ++
 rust/bindings/bindings_helper.h |  1 +
 rust/kernel/block.rs            |  6 ++++++
 6 files changed, 37 insertions(+), 5 deletions(-)

diff --git a/block/blk.h b/block/blk.h
index 105fff157bfb..13fa24aa05ea 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -23,7 +23,6 @@ struct elv_change_ctx;
  */
 #define BLK_DEF_MAX_SECTORS_CAP	(SZ_4M >> SECTOR_SHIFT)
 
-#define	BLK_DEV_MAX_SECTORS	(LLONG_MAX >> 9)
 #define	BLK_MIN_SEGMENT_SIZE	4096
 
 /* Max future timer expiry for timeouts */
diff --git a/drivers/block/rnull/configfs.rs b/drivers/block/rnull/configfs.rs
index 34ef96fa125f..a6f5268314c0 100644
--- a/drivers/block/rnull/configfs.rs
+++ b/drivers/block/rnull/configfs.rs
@@ -2,9 +2,12 @@
 
 use super::NullBlkDevice;
 use kernel::{
-    block::mq::gen_disk::{
-        GenDisk,
-        GenDiskBuilder, //
+    block::{
+        self,
+        mq::gen_disk::{
+            GenDisk,
+            GenDiskBuilder, //
+        }, //
     },
     configfs::{
         self,
@@ -25,6 +28,9 @@ use kernel::{
     sync::Mutex, //
 };
 
+/// Maximum capacity in MiB that does not exceed [`block::MAX_SECTORS`].
+const MAX_CAPACITY_MIB: u64 = block::MAX_SECTORS / block::SECTORS_PER_MIB;
+
 pub(crate) fn subsystem() -> impl PinInit<kernel::configfs::Subsystem<Config>, Error> {
     let item_type = configfs_attrs! {
         container: configfs::Subsystem<Config>,
@@ -247,6 +253,15 @@ impl configfs::AttributeOperations<3> for DeviceConfig {
         let text = core::str::from_utf8(page)?.trim();
         let value = text.parse::<u64>().map_err(|_| EINVAL)?;
 
+        // `NullBlkDevice::new()` converts MiB to 512-byte sectors by
+        // multiplying by `SECTORS_PER_MIB`. Reject values that would overflow
+        // that conversion, or that exceed the maximum block device capacity,
+        // instead of letting the device be created with a silently truncated
+        // or clamped capacity.
+        if value > MAX_CAPACITY_MIB {
+            return Err(EINVAL);
+        }
+
         guard.capacity_mib = value;
         Ok(())
     }
diff --git a/drivers/block/rnull/rnull.rs b/drivers/block/rnull/rnull.rs
index 13048cea8bb0..269f55d65168 100644
--- a/drivers/block/rnull/rnull.rs
+++ b/drivers/block/rnull/rnull.rs
@@ -59,12 +59,21 @@ impl NullBlkDevice {
         capacity_mib: u64,
         irq_mode: IRQMode,
     ) -> Result<GenDisk<Self>> {
+        // Reject capacities that cannot be represented as a 512-byte sector
+        // count instead of silently truncating the shifted-out bits, and
+        // reject capacities that the block layer would have to clamp to
+        // `BLK_DEV_MAX_SECTORS`.
+        let capacity_sectors = capacity_mib
+            .checked_mul(block::SECTORS_PER_MIB)
+            .filter(|sectors| *sectors <= block::MAX_SECTORS)
+            .ok_or(EINVAL)?;
+
         let tagset = Arc::pin_init(TagSet::new(1, 256, 1), GFP_KERNEL)?;
 
         let queue_data = Box::new(QueueData { irq_mode }, GFP_KERNEL)?;
 
         gen_disk::GenDiskBuilder::new()
-            .capacity_sectors(capacity_mib << (20 - block::SECTOR_SHIFT))
+            .capacity_sectors(capacity_sectors)
             .logical_block_size(block_size)?
             .physical_block_size(block_size)?
             .rotational(rotational)
diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
index 215753171cef..3acdcb895394 100644
--- a/include/linux/blkdev.h
+++ b/include/linux/blkdev.h
@@ -58,6 +58,8 @@ extern const struct class block_class;
 #define DISK_MAX_PARTS			256
 #define DISK_NAME_LEN			32
 
+#define	BLK_DEV_MAX_SECTORS	(LLONG_MAX >> 9)
+
 #define PARTITION_META_INFO_VOLNAMELTH	64
 /*
  * Enough for the string representation of any kind of UUID plus NULL.
diff --git a/rust/bindings/bindings_helper.h b/rust/bindings/bindings_helper.h
index 3791af0aadc7..d9ff2be53e17 100644
--- a/rust/bindings/bindings_helper.h
+++ b/rust/bindings/bindings_helper.h
@@ -123,6 +123,7 @@ const gfp_t RUST_CONST_HELPER_GFP_NOWAIT = GFP_NOWAIT;
 const gfp_t RUST_CONST_HELPER___GFP_ZERO = __GFP_ZERO;
 const gfp_t RUST_CONST_HELPER___GFP_HIGHMEM = ___GFP_HIGHMEM;
 const gfp_t RUST_CONST_HELPER___GFP_NOWARN = ___GFP_NOWARN;
+const u64 RUST_CONST_HELPER_BLK_DEV_MAX_SECTORS = BLK_DEV_MAX_SECTORS;
 const blk_features_t RUST_CONST_HELPER_BLK_FEAT_ROTATIONAL = BLK_FEAT_ROTATIONAL;
 const fop_flags_t RUST_CONST_HELPER_FOP_UNSIGNED_OFFSET = FOP_UNSIGNED_OFFSET;
 
diff --git a/rust/kernel/block.rs b/rust/kernel/block.rs
index 32c8d865afb6..99548379c73d 100644
--- a/rust/kernel/block.rs
+++ b/rust/kernel/block.rs
@@ -4,6 +4,9 @@
 
 pub mod mq;
 
+/// Maximum sector count accepted by the block layer.
+pub const MAX_SECTORS: u64 = bindings::BLK_DEV_MAX_SECTORS;
+
 /// Bit mask for masking out [`SECTOR_SIZE`].
 pub const SECTOR_MASK: u32 = bindings::SECTOR_MASK;
 
@@ -13,6 +16,9 @@ pub const SECTOR_SHIFT: u32 = bindings::SECTOR_SHIFT;
 /// Size of a sector.
 pub const SECTOR_SIZE: u32 = bindings::SECTOR_SIZE;
 
+/// Number of 512-byte sectors in one MiB.
+pub const SECTORS_PER_MIB: u64 = 1 << (20 - SECTOR_SHIFT);
+
 /// The difference between the size of a page and the size of a sector,
 /// expressed as a power of two.
 pub const PAGE_SECTORS_SHIFT: u32 = bindings::PAGE_SECTORS_SHIFT;
-- 
2.43.0

