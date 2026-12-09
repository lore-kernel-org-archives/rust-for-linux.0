Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796938;
	b=OV2PXuCx+SOzt/hxiVeUb0o7xAZXtdAxKGrkQOwVCygBcZCBV7ady40Kj3d419CkdMWr
	 /gn6rAjV6LoEBdOPQqf4b5A81OKfRqnmjG0E4SyeMrh32Q8s0L0E64TP96DvZyiXakmce
	 soGiLTFaeLDDs0dnxUAcMZ8BfwI88tpRVc3xxrrdv3H60LFBwBWHV0TWpBlnrhyrc+/2I
	 4ppkWeaLbDwWVKd2B21HlgpPp8m7AqLF6PyKyJsV/hCy+OTzFjOc5LWoYg1+xGqex/42F
	 g30z6Kjfq/9W4ttwkSjESm3nHSV7KRbtXQcMb4qp49yBquqSEnMjEYXKGWewAvUcLwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796938;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=aTA7HpBAnfT2U8agQ3rgXZlL7nqNP8MehXKAw5gCRPQ=;
	b=YMNcVDklZlL0WFpJybD0cO2/VqmPmuHpcK7ePEvyqaNr8dG+Cj71zo+LaMC682s5sDjL
	 vFE0JdFOzGU7mrzd0cYa+NIRnHca18gQ5QyuBTyUBTTbRz+rvUQxizaPyqk2itWz2ZMMJ
	 F7QSAbiQp2oL2IJW8zIdQerQdh0bByvRukel9SBSZOq8YsUSSG/l9L6nxW2B4Rnd2uTLr
	 EuU2hUi7wwgjJZsCTGv3ADXclLKbx3AJXCS5kq7+jWze0tYdUqLJrFEVJbj5Bo9gLJpgC
	 jtR63TNdVPtOJLah3Et3tc16iDWSdQ4g/vwXhojl0cD0D3JbvwFlUmdG8y0WgtURxVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bNCLrzMe;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC3DA606A320
	for <rust-for-linux@vger.kernel.org>; Wed,  9 Dec 2026 06:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC3DA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bNCLrzMe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=aT
	A7HpBAnfT2U8agQ3rgXZlL7nqNP8MehXKAw5gCRPQ=; b=bNCLrzMeDdHJXExMdB
	MluVE6SFjRIV1GI/mDoweiq2K6og212azM3Ioxr0a5G6w4U9NvTfrZjl3RVY+Mu8
	VnAA9HSqHNqoSApNg5oS1WXBy14fq5lF9M4bxtYv7MrGXcA0y4XcQS9wgxEQbDRO
	Qy/st7DzxJU+Ms3jNjaAobF50=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wC3vxjk8RhrsvB7Mg--.15698S2;
	Wed, 09 Dec 2026 14:15:02 +0800 (CST)
From: liujinlong176@163.com
To: aliceryhl@google.com
Cc: liam@infradead.org,
	linux-mm@kvack.org,
	rust-for-linux@vger.kernel.org,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH v3 1/2] rust: mm: add VmaRef range query helpers
Date: Wed,  9 Dec 2026 14:14:58 +0800
Message-Id: <20261209061459.361239-1-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wC3vxjk8RhrsvB7Mg--.15698S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tF1fJFy8GF1ftw18trW5KFg_yoW5JFW3pr
	WUGw1YqrsxZ34fAa1S9r9xA345u3s3XF48XFW7JwsY9F13JF1jkFy8Kry5uayvyr4DX3y3
	tF42vF4rC34UZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jozuXUUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5waWqWsY8eY5jgAA3N

From: liujinlong <liujinlong@kylinos.cn>

Add helpers on VmaRef to query the virtual address span and test
address membership:

  range()               - returns core::ops::Range<usize> covering
                          [vm_start, vm_end), giving callers access
                          to all standard Range methods (len(),
                          contains(), iteration, etc.)
  contains_range()      - sub-range membership, returns false
                          on overflow
  is_page_aligned()     - PAGE_SIZE alignment for one address
  is_page_aligned_range() - PAGE_SIZE alignment for addr and size

is_page_aligned() and is_page_aligned_range() are associated
functions rather than methods, since they do not reference any VMA
state.  They live here instead of a separate utility module to
keep the page-alignment helpers close to the range-checking code
that often uses them.

Signed-off-by: liujinlong <liujinlong@kylinos.cn>
---
 rust/kernel/mm/virt.rs | 32 +++++++++++++++++++++++++++++++-
 1 file changed, 31 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/mm/virt.rs b/rust/kernel/mm/virt.rs
index 63eb730b0b05..c11fb4c089bd 100644
--- a/rust/kernel/mm/virt.rs
+++ b/rust/kernel/mm/virt.rs
@@ -18,7 +18,7 @@
     bindings,
     error::{code::EINVAL, to_result, Result},
     mm::MmWithUser,
-    page::Page,
+    page::{Page, PAGE_SIZE},
     types::Opaque,
 };
 
@@ -92,6 +92,36 @@ pub fn end(&self) -> usize {
         unsafe { (*self.as_ptr()).__bindgen_anon_1.__bindgen_anon_1.vm_end }
     }
 
+    /// Return the virtual address range `[vm_start, vm_end)` of this
+    /// VMA as a [`Range<usize>`], giving callers access to all the
+    /// standard range methods (`len()`, `contains()`, iteration, etc.).
+    #[inline]
+    pub fn range(&self) -> core::ops::Range<usize> {
+        self.start()..self.end()
+    }
+
+    /// True if `[addr, addr + size)` lies in `[vm_start, vm_end)`;
+    /// returns false on overflow.
+    #[inline]
+    pub fn contains_range(&self, addr: usize, size: usize) -> bool {
+        let Some(end) = addr.checked_add(size) else {
+            return false;
+        };
+        self.start() <= addr && end <= self.end()
+    }
+
+    /// True if `addr` is `PAGE_SIZE`-aligned.
+    #[inline]
+    pub fn is_page_aligned(addr: usize) -> bool {
+        addr % PAGE_SIZE == 0
+    }
+
+    /// True if `addr` and `size` are both page-aligned.
+    #[inline]
+    pub fn is_page_aligned_range(addr: usize, size: usize) -> bool {
+        Self::is_page_aligned(addr) && Self::is_page_aligned(size)
+    }
+
     /// Zap pages in the given page range.
     ///
     /// This clears page table mappings for the range at the leaf level, leaving all other page
-- 
2.25.1

