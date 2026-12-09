Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796938;
	b=06Zv5mr2ox7NjWFcMqmnXDAIlX9bbq3qXeienriMGgCoDh6i/mOmwAly2qJjZ/TP6TVn
	 y+DcrPMXKpmRGWmCxxib1taMSJy8kdNbDjFXksgTRFD7mshBAanrmMnFBBNO1MYChVffW
	 lIApiUg1wbYLdekPM9wFzQFBfb8yd0VpDO8OEb6ri0s4bv6zkOS4HJtB1lRGmzl8ndhoH
	 MZt2kkM6hBR0+ZjVinDYs9LwhRxakT6hzJc8z2aTemo3ZojM7bKazIvpfba6LoSo2BnIj
	 CQ6fKW0I7TEGjaLPIS0wEcSt6P9C7EMHRBnaYCGDjtvF/mCulJqz/ZlJbxBy/i9V7Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796938;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=W1MPpDqPYQiiC/J+nl1y3BU1hMQYg1mrznvFWAMelsk=;
	b=nkPXaeInQvZw994/FgpwpxMutIyOupRwViayQ/cFubuUa7Rtx7wDwj9wbNV+1PoL1fQp
	 nRaS8HcFTROExp0bYTTGmji0h97iFprfBnbdpsud22oBcn+8Hg+2xNkJFI1WZ9slhaozr
	 Epm6Ra4dsc6i0ws4OnLiKsIY5TT3T5NALhSqgrn+6wmiNLt5lWMMwEfCSLze1UDZLtKWP
	 j9+1oLPJnYNcGsIJ7xZsccQwLi0NeaAOrEbvwosOLJ0uj2C9MN5NoNDWcu81TFCw7oOdG
	 tBAn2VUqGadObKCb31iCBtA5njKPuE/0Z82k1BFSM8UXjbz6t9W/mnWnILcbdJ3CQlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BSql7hxp;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C677E606A31D
	for <rust-for-linux@vger.kernel.org>; Wed,  9 Dec 2026 06:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C677E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BSql7hxp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=W1
	MPpDqPYQiiC/J+nl1y3BU1hMQYg1mrznvFWAMelsk=; b=BSql7hxpkW7HmC077I
	u5wxhakISBfetAvAXX4dLSypJbza1KwUNA+M7UBsTH4kqPLCliQvZp6djZr44d25
	z0yHlX87SvmadBAlnxQ91O9qTmLvA36/icHyMEYwk2RkZHaqJZWTA4NcP09ZN6TZ
	grJ29EI/H0g92C87k8pQqSAKE=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wC3vxjk8RhrsvB7Mg--.15698S3;
	Wed, 09 Dec 2026 14:15:02 +0800 (CST)
From: liujinlong176@163.com
To: aliceryhl@google.com
Cc: liam@infradead.org,
	linux-mm@kvack.org,
	rust-for-linux@vger.kernel.org,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH v3 2/2] rust: mm: refactor zap_vma_range() to use contains_range()
Date: Wed,  9 Dec 2026 14:14:59 +0800
Message-Id: <20261209061459.361239-2-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261209061459.361239-1-liujinlong176@163.com>
References: <20261209061459.361239-1-liujinlong176@163.com>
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
X-CM-TRANSID:_____wC3vxjk8RhrsvB7Mg--.15698S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ar1xWF4rKFy3CFyxArWfAFb_yoW8Gw1Dpr
	WDGa15Krs8uF1DCwsFvF18Xa45Cws8XF4rJF4DAw45CF15Ar17urWDKF1F9r1vvr4Iq3ya
	9FyDZw4ayw18uFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jbHUgUUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5waWqWsY8eY5ngAA3d

From: liujinlong <liujinlong@kylinos.cn>

Open-code the overflow and range check in zap_vma_range() with the
contains_range() helper added in the previous patch.  Drop two local
variables and three lines of hand-rolled arithmetic in the process.

No functional change.

Signed-off-by: liujinlong <liujinlong@kylinos.cn>
---
 rust/kernel/mm/virt.rs | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/rust/kernel/mm/virt.rs b/rust/kernel/mm/virt.rs
index c11fb4c089bd..32749039f7c4 100644
--- a/rust/kernel/mm/virt.rs
+++ b/rust/kernel/mm/virt.rs
@@ -144,15 +144,14 @@ pub fn is_page_aligned_range(addr: usize, size: usize) -> bool {
     /// we must only assume that the leaf level is cleared.
     #[inline]
     pub fn zap_vma_range(&self, address: usize, size: usize) {
-        let (end, did_overflow) = address.overflowing_add(size);
-        if did_overflow || address < self.start() || self.end() < end {
+        if !self.contains_range(address, size) {
             // TODO: call WARN_ONCE once Rust version of it is added
             return;
         }
 
         // SAFETY: By the type invariants, the caller has read access to this VMA, which is
         // sufficient for this method call. This method has no requirements on the vma flags. The
-        // address range is checked to be within the vma.
+        // address range is checked to be within the vma via `contains_range`.
         unsafe { bindings::zap_vma_range(self.as_ptr(), address, size) };
     }
 
-- 
2.25.1

