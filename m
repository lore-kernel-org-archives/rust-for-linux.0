Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.30.211.244
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378716;
	b=s75cO33cniZUlwUgcHkDYjXogEjJ+C8QrfOFTnvqPfL5ncsgCKGLfNK15/DnQvHNubg9
	 keu27XvNqBNetJaLI2CEr/5f9JFg5qIh0nvmHabwO9anRPNpTk16PIOxDBFA/kCBOIqqb
	 V5kbQF6Z/GqIASJTKpAeTvqt1m4AgpRJdclVq7YIVmzHVrl/SGvUWRoaFh1UxHKS8c5ro
	 6f62opYA6mkELsX87L99XULRnVtP+pec+bha95ma/OYL82A/7xNi/zn3QHAi+XxvszxOd
	 3Ly0kkLfLJt/0gjyZIviV+sAjRlQdppU4LiyTiRuxeDKQJA0rJ+P3riqlyP1Cft5v9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378716;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-HalOne-ID:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xUjamjk8FmeWyXca2G6SV3C3+DKOQJ36usBgXQjtJlE=;
	b=IiQ40qzj3k/7LguJxgfClkQZQCgrV5ldWywZZ0R/1TL8j0YHsC+FrpAnD+Wn1MSY0p4G
	 gJOoar1S7yjN9H32YyDjFY9kIglQDbytV860ngusLksGyn+Dtn79LS6a218acopRJw2OM
	 IK3YLrNzuSy1fU099TkW7OGUhx1kjvjCm5OpJ8RG2ukaBj+vkB331ZdoxJzJDoxn4i0M4
	 I0vQiKNl7mG152lms+IyF64tAjPg8EaXxBPE4eTm2YK9DjIQLuggdWygHEbzxKha/wb9p
	 pBHRcajziyNMrsbJl7ngU/BI19QUa7iAUC3WVWAaZV2/WKjcS1fFA0bYoqHHMxNrbIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=konsulko.se;
	spf=none smtp.mailfrom=konsulko.se;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=rsa-sha256 header.s=rsa2 header.b=qBO4pFip;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=ed25519-sha256 header.s=ed2 header.b=+So2Gtuj;
	arc=none smtp.remote-ip=46.30.211.244
Received: from mailrelay-egress5.pub.mailoutpod3-cph3.one.com (mailrelay-egress5.pub.mailoutpod3-cph3.one.com [46.30.211.244])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90BC6606A322
	for <rust-for-linux@vger.kernel.org>; Fri,  4 Dec 2026 10:05:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90BC6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=konsulko.se
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=konsulko.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=konsulko.se header.i=@konsulko.se header.a=rsa-sha256 header.s=rsa2 header.b=qBO4pFip;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=ed25519-sha256 header.s=ed2 header.b=+So2Gtuj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796378714; x=1796983514;
	d=konsulko.se; s=rsa2;
	h=content-transfer-encoding:mime-version:references:in-reply-to:message-id:date:
	 subject:cc:to:from:from;
	bh=xUjamjk8FmeWyXca2G6SV3C3+DKOQJ36usBgXQjtJlE=;
	b=qBO4pFipSGgAwh5Pzi6TbHvCDnjldXnlJ1BJnwnvW+ZZvSo37Ah0PIpY4Utn4bUI2yw8yUmAHPQGx
	 bi0SwtuPn2IFCfvBpbt5n+N520Jxl7RmbSK52G5KbS6H2Qc8xDbuqf2+40qyCazkW+3L2fhGQMqj77
	 5wtyn3PUJJcAst75LRl/qFABkIqZVHJuLpqmdkGu4MvWlUWwLakD3K9lw2gp/QSjz5/+2++SLTyEIV
	 fqF6E6GPwE99wcXUG9tF2OZqV9cVOTFGIBX30WByJNespvhZY5h2c+YwQvVnsDh2dO4R8Sv4U7Wmpr
	 01kiI+dAKdQ9zvqFiOagWAr7WN3qlXg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796378714; x=1796983514;
	d=konsulko.se; s=ed2;
	h=content-transfer-encoding:mime-version:references:in-reply-to:message-id:date:
	 subject:cc:to:from:from;
	bh=xUjamjk8FmeWyXca2G6SV3C3+DKOQJ36usBgXQjtJlE=;
	b=+So2Gtuj7V2FJd4brDwb6tU3vKVb2Hx2tBDlS4UGP2Oy6xdShbaLiZrRZc12qFPhtPc6ngei4T8ep
	 FuLR1/XAQ==
X-HalOne-ID: 31c58187-efca-11f1-8ce4-bf243b326965
Received: from vitaly-vul-HP-EliteBook.. (m90-129-126-114.cust.tele2.se [90.129.126.114])
	by mailrelay2.pub.mailoutpod3-cph3.one.com (Halon) with ESMTPSA
	id 31c58187-efca-11f1-8ce4-bf243b326965;
	Fri, 04 Dec 2026 10:05:13 +0000 (UTC)
From: Vitaly Wool <vitaly.wool@konsulko.se>
To: Andreas Hindborg <a.hindborg@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Yury Norov <yury.norov@gmail.com>
Cc: Burak Emir <burak.emir@gmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	linux-block@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vitaly Wool <vitaly.wool@konsulko.se>
Subject: [PATCH v2 2/2] rnull: size the sector status bitmap for any page size
Date: Fri,  4 Dec 2026 11:04:29 +0100
Message-ID: <20261204100429.228456-3-vitaly.wool@konsulko.se>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204100429.228456-1-vitaly.wool@konsulko.se>
References: <20261204100429.228456-1-vitaly.wool@konsulko.se>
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

`NullBlockPage` tracks the sectors of a page in a single `u64`, and a
static assertion limits pages to 64 sectors. With 64K pages, a page has
128 sectors, so rnull does not build on arm64 with
CONFIG_ARM64_64K_PAGES, or on other architectures with pages larger
than 32K.

Store the status in a `BitArray` of one bit per sector of a page,
which resolves the TODO to use the Rust bitmap. Its storage is inline
in the page, so this adds no allocation, where a `BitmapVec` would need
one for every backing page once a page has more than `usize::BITS`
sectors.

Signed-off-by: Vitaly Wool <vitaly.wool@konsulko.se>
---
 drivers/block/rnull/disk_storage/page.rs | 44 +++++++++++++-----------
 1 file changed, 24 insertions(+), 20 deletions(-)

diff --git a/drivers/block/rnull/disk_storage/page.rs b/drivers/block/rnull/disk_storage/page.rs
index 1b21b44dd2a3..b7121b8fe1ce 100644
--- a/drivers/block/rnull/disk_storage/page.rs
+++ b/drivers/block/rnull/disk_storage/page.rs
@@ -5,6 +5,10 @@
         NoIo,
         ScopeKind, //
     },
+    bitmap::{
+        bit_array,
+        BitArray, //
+    },
     block::{
         PAGE_SECTOR_MASK,
         SECTOR_SHIFT, //
@@ -15,16 +19,16 @@
         PAGE_SIZE, //
     },
     prelude::*,
-    types::Owned,
-    uapi::PAGE_SECTORS, //
+    types::Owned, //
 };
 
-// TODO: Use rust bitmap
-static_assert!((PAGE_SIZE >> SECTOR_SHIFT) <= 64);
+/// The number of sectors in a page.
+const SECTORS: usize = PAGE_SIZE >> SECTOR_SHIFT;
 
 pub(crate) struct NullBlockPage {
     page: Owned<Page<Exclusive>>,
-    status: u64,
+    /// Bitmap of `SECTORS` bits, set for the first sector of every block that holds data.
+    status: bit_array!(SECTORS),
     block_size: u32,
 }
 
@@ -34,7 +38,7 @@ pub(crate) fn new(block_size: u32) -> Result<KBox<Self>> {
             Ok(KBox::new(
                 Self {
                     page: Page::alloc_exclusive(GFP_KERNEL)?,
-                    status: 0,
+                    status: BitArray::new(),
                     block_size,
                 },
                 GFP_KERNEL,
@@ -42,35 +46,35 @@ pub(crate) fn new(block_size: u32) -> Result<KBox<Self>> {
         })
     }
 
+    /// Returns the index of `sector` within its page.
+    fn index(sector: u64) -> usize {
+        // CAST: The index is less than `SECTORS`, which fits in `usize`.
+        (sector & u64::from(PAGE_SECTOR_MASK)) as usize
+    }
+
     pub(crate) fn set_occupied(&mut self, sector: u64) {
-        let idx = sector & u64::from(PAGE_SECTOR_MASK);
-        self.status |= 1 << idx;
+        self.status.set_bit(Self::index(sector));
     }
 
     pub(crate) fn set_free(&mut self, sector: u64) {
-        let idx = sector & u64::from(PAGE_SECTOR_MASK);
-        self.status &= !(1 << idx);
+        self.status.clear_bit(Self::index(sector));
     }
 
     pub(crate) fn is_empty(&self) -> bool {
-        self.status == 0
+        self.status.next_bit(0).is_none()
     }
 
     pub(crate) fn reset(&mut self) {
-        self.status = 0;
+        self.status.clear_all();
     }
 
     pub(crate) fn is_full(&self) -> bool {
         let blocks_per_page = PAGE_SIZE >> self.block_size.trailing_zeros();
-        let shift = PAGE_SECTORS as usize / blocks_per_page;
-
-        for i in 0..blocks_per_page {
-            if self.status & (1 << (i * shift)) == 0 {
-                return false;
-            }
-        }
+        let shift = SECTORS / blocks_per_page;
 
-        true
+        (0..SECTORS)
+            .step_by(shift)
+            .all(|idx| self.status.next_bit(idx) == Some(idx))
     }
 
     pub(crate) fn page_mut(&mut self) -> &mut Owned<Page<Exclusive>> {
-- 
2.39.5

