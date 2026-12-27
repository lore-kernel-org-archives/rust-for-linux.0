Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798388500;
	b=AzdSxI5c06pjuM3lfHrY3jxtNmG50jn4SBOUsaPVIB2nKX9yLX7xzjhFLSaerPokXDs/
	 FtldjO+a+fRvC28giz8h/Gs2eAtqtQliH2n3DS7ItCqwfMGsalgrWskX+Cz/jiu2avbZt
	 Uqs4zffyX783Q/rMcAzGYlyMBjb76khBcDD6KWcxvjRVUWoHFBqEvwuR6Y6cbg+hQN+t2
	 PW/coivSNt6S/5Z0w+VdIC1umq94huARIJxhmnqrAOSXUoiOk4x/rHKxtgx1RQJLpGZMb
	 qUZAav0PJJ6MtRUcUgxSbl1tZqR1eeMffBdhoLItO4Ys/dDtN5XzNkoivr+75dac9PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798388500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/3sKr9hHY0JLBpFsllAa/FARVCnsnooTCvO7L2BQEGE=;
	b=ZVpJ48lXt9/NZ/KkzJdieKnDSvjWbCJnLO4dS0TYXaPKvqJIEwyMennetL5CAimVi2ij
	 CCKLeUWbEdYIcGU3iJ9BRnA9YXrjVEXkq/l+Nw35NGph+n1d9gKkUGhvcmiTSgxoDLAVH
	 AB8acrcTvk62P+8jZNycJLiLxNgGjy8A+n3KRma/HnJ4LSjGFlDv5ULHKPGFipWGZ26XF
	 L/EbxUCObmDRcq0Qqa3SRi6QRClHawZANqMxxd6Gb+qqQDtYNpT9TEdlZT4OaDnOT/JnM
	 868S/zzM56P+Y10ps+RBSzTIsVxJbnXlsreh82bCCNMbob/LsYE8wOBN8GHiB0s9p8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0D4Mtk/W";
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED84606A31A
	for <rust-for-linux@vger.kernel.org>; Sun, 27 Dec 2026 16:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ED84606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0D4Mtk/W
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-952e66f8555so574507685a.1
        for <rust-for-linux@vger.kernel.org>; Sun, 27 Dec 2026 08:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798388499; x=1798993299; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/3sKr9hHY0JLBpFsllAa/FARVCnsnooTCvO7L2BQEGE=;
        b=0D4Mtk/Wjg3vuynEis/ojgJP3sCR1mM6cnkoL+5QKifNyYSYDfGmpVloNeGWm93Nyl
         eKz0PM8pKNywziRtU4xg5wmqHyxSaV7cZpuS+xyOImFWDqxXE09+v8uFqGnl+5A1XIyF
         OPhvmQLKft2APLD6Ti6RlmmjLZNzoxWaUVOz8YtaY5/5yvadbo1oAtkGLjVqU9P/MLQm
         mUHbAebMhiUQSXZjoGF7/1MYAtJmyRMtcCdONsOWp3OzGMU/GkZmGJSV3f7mAPVrp4kJ
         JXESrC0mZym5EPkaROCbqp/9uscFRiP/Cf6w7FSpYQiQCxUaQ2Z0/k8VtVA5XP0/C1Y3
         YkhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798388499; x=1798993299;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/3sKr9hHY0JLBpFsllAa/FARVCnsnooTCvO7L2BQEGE=;
        b=oSIlzFFVPGsvR9BIUxFun+lfIX6RaITrcAf48sDkwyqLHZAVT8scfRfLvSXMZvImhw
         BgOrLp6MY5d+SmZ7SOgxvOGSQIqOegRpJvxOP4ITGkUq7Ke7fwtLJcqoXU2w+jHmY/lR
         ij3erPkqEBNRqz7gzGdnH+zKfNf88iE09BQExZytXX9OznYflBMDf2xDHHNgA95GqHGw
         HCjyRWjHuPyhKNgoH90TfnHP1g2ft9FZOLPGb927HySKlPQp4TfEI2X452Zp4MUUZxG6
         uTJUzuj4b30hOdfVgypcVA+NiA3XJ5m8e6qnuWg14kIm5pNPJM3ErpaimiNOUjjC1zOf
         96OQ==
X-Forwarded-Encrypted: i=1; AL+hErG1mYbexXNNxwwIvREZd6uCvvsSK7I/8kAz6m7/E4CHUILUPTY8sZt4XSglVbdFOrDIdcIbEBqNigGwlFd9Fw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGQah7JUgCHJ6fi6HdP1TvhLq/vZ4idmmTOoPZbDwkM4iHy8TDs
	KeepQEJSZmd0YXWAhYWLRB+CFDZcdBaSku7GlvmsK88eQG6XLmfSpYih
X-Gm-Gg: AZFdTZf6h09B1lDDCmyuGNuxfemV3S3ih39SPx8z8F0kMVUXf2qMsjzdddxnjW2LKSQ
	yxB6zcCe7JWJTR8W62aWnY+WZx0gwR9v7tvc9VjkpzIAaFXKIA0b3gxHp5ajZQh59PGHjiGnXXR
	4QYbS6GzKcpoIRl1x5HZLzGrl3YFYhgMUNgXckRvgRmHPRUvCT9abz6F8hyCrxcb9EEjSMNcKLF
	vY5AfS8vwapPuwcV4bZHv01WlEJUK63DaC7Ju7w3KCpAOjnPu8aGhVhtpKzEvhT4p6bfPo0c1t4
	ZY1k5ch+EuCUXAOd1TfsabrvcwXz/uLdHN2dz0vWhDuLqXCTtmltxNT8rK0ubVeKmtlkdMA/Gi2
	sZNCSpUN6yu4CRunPuc1IhKwV3Fp64eZ1WW28/8fE9ohteK/oZ/DAFnbpAFhsKQ4mIrizRP1vD+
	CFU1+7LuC0E08TJaFtOjZslWXdMiS0avQnjwWOVOpiMMGooWJxYI8XmWGB8ouAo79lCtLXM08kX
	E8g1dcpPG1eG3cIabGYOdRn78OJjRtBoGc/Z+FS9Vx2Tllu1KpM6jNCehVHPSY/Bkv630Tg2D4N
	fVXGPGnZXTWrj+SnOK13ZVdW5rhf6YI1DbDToIDhPzZKI1HnNs8Uu2QG08I4At2L/9lMFiY=
X-Received: by 2002:a05:620a:468e:b0:94a:7cbc:1fbe with SMTP id af79cd13be357-9562b26e4b4mr3068485985a.8.1798388497420;
        Sun, 27 Dec 2026 08:21:37 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-953c0e2c424sm1673008885a.17.2026.12.27.08.21.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 08:21:37 -0800 (PST)
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
To: ojeda@kernel.org
Cc: boqun@kernel.org,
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
	phasta@kernel.org,
	rust-for-linux@vger.kernel.org,
	Georgios Androutsopoulos <georgeandrout13@gmail.com>
Subject: [PATCH] rust: list: forward list ID in impl_list_item!
Date: Sun, 27 Dec 2026 11:21:34 -0500
Message-ID: <20261227162134.2675352-1-georgeandrout13@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The ListLinksSelfPtr variant of impl_list_item!() does not pass
the list ID to impl_has_list_links_self_ptr!(), causing the
generated HasSelfPtr implementation to use the default ID of 0.

For non-zero IDs, this allows an ordinary ListLinks field to be
treated as part of a ListLinksSelfPtr, resulting in memory
corruption when prepare_to_insert() writes the self pointer.

Pass the list ID to the helper macro to ensure that the generated
trait implementations use the same ID.

Fixes: c77f85b347dd ("rust: list: remove OFFSET constants")
Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
---
 rust/kernel/list/impl_list_item_mod.rs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/rust/kernel/list/impl_list_item_mod.rs b/rust/kernel/list/impl_list_item_mod.rs
index 5a3eac9f3cf0..bdd3e9b5d7c8 100644
--- a/rust/kernel/list/impl_list_item_mod.rs
+++ b/rust/kernel/list/impl_list_item_mod.rs
@@ -257,7 +257,7 @@ unsafe fn post_remove(me: *mut $crate::list::ListLinks<$num>) -> *const Self {
         })*
     ) => {$(
         $crate::list::impl_has_list_links_self_ptr! {
-            impl$({$($generics)*})? HasSelfPtr<$self> for $self { self$(.$field)* }
+            impl$({$($generics)*})? HasSelfPtr<$self, $num> for $self { self$(.$field)* }
         }
 
         // SAFETY: See GUARANTEES comment on each method.
-- 
2.47.3

