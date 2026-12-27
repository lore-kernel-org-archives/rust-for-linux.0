Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798388546;
	b=YK/P5bzsNiwJd5blZvB/5Sf9A7zN83WzOvnti6mP4aSwGCmISh7z7C75EfK0s3n7TTsS
	 XEl7x29BwbQ1/5qVfUAwGNKIozE5/IPi6CBvlXJ0y72kzkPcdfG5D93fW6INoY8GifL9J
	 JxzCWfcKUXswVmwnNstzIUN332sjaWmn+e37DmagQmkFZueg8M5vnHA3EXteGRJlNoa9/
	 kFRGKfpPSv5XSKBIWVrm6X/ZYJxNec06pxuYIAwxC5BoY1ZZ6G/Q/kUU/sioYzPYBLYrT
	 HF7h34SIz58Wg4GSygv1jH7hMynlda0dVCiXvH1A66RqlgQMeZt0a0FdB6XkYDuL4Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798388546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wHWsXvbzHAK1r4orSn/SHxFYpUz518ZJJqnQlBl+Fyk=;
	b=Vxku8aZYMYbtVTsKAq41w/UIwf7F+s8kPGdD0pnF2HDCUrmQqBCuN3ufdqR60MNNciK1
	 L+0R1s+vmRJtG9KdtLekAZhZk8RnY7vDv2hIBcn6PTlk7aHl2XPUU2md9H6/Ca+JeFhp6
	 UAJF3chiC2ja1jWs/c7x25yVoq5KL8Rdo/DZoGku9Vzl4VKwW3/u7s+WoWS76SFWckObs
	 n84rKsYYB2xcn41EtY8P9crn6NQrsF0IBe20fQfEK54GvJOvPYJaLIGMEzQyYIN1KgBCx
	 poRNQbroOEd9ec+qcSrECmHSPKpp+Pnx44/wNl3cg939Jrs9ysigFXXE6+SMBaMolmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CHuTx911;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D7C5606A31A
	for <rust-for-linux@vger.kernel.org>; Sun, 27 Dec 2026 16:22:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D7C5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CHuTx911
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94c91e29ebaso625887285a.0
        for <rust-for-linux@vger.kernel.org>; Sun, 27 Dec 2026 08:22:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798388545; x=1798993345; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wHWsXvbzHAK1r4orSn/SHxFYpUz518ZJJqnQlBl+Fyk=;
        b=CHuTx911d0FVjgr4NpJVOcMZ7UkGqJb7abq01WDrYl76lC0hgPy78d/t2/HVD1cS4m
         rR9DsvMva3S8txwc0Sbng2k1xFbh/CFLIcybD/loGQHibF6wkafd2Y9qp6CSY+mDDkXK
         llYNivjGZg6nSz8wcBkjeQrqjc2pXuwKPomYxHkdfD0gGJZoLkh6XAdK84W007Vy9C/j
         57KrZjia5yCcWQyiBZJ7Nrcx8bfIwdA9/EPryFzQa6v76jlxrnbuO6wn9bnyRKEg3v93
         bu/1ITR3f8d27nij1JGAr1q3fAcnZ9vHV2Rc/xKdpIKX7pbIES3D3JbETPBLc2KFWtUn
         67zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798388545; x=1798993345;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wHWsXvbzHAK1r4orSn/SHxFYpUz518ZJJqnQlBl+Fyk=;
        b=CVrLtEE+lGPocFjV1ISARhHXRtWjtaD/DtV3c4ipWB+MBUqsC/Mj15FvMO3HURHLTd
         vp6naQd/ejgfwjgP+s5gvjJr616bmMAhGeCVoacFDe1s9tFrITu+l5MaIp4pC0Se65ce
         SS/sVnHvEsqGnMW5VDKmDWS3vv4XpWvbBkxkhVYCMblUKq3tW44no4XrUiaw7J9MtkP3
         VWDZElRm/MOIa83fNDny5WQ8azE9Rw+xVRokvkT5BMBZS65ZC/HE8M+5++aNmQb5kR1L
         fbtXwYC/bBslRt1MtusEah5ExGKWn2j0rE43tkaIXElyda64ztB6wPzPeSN5YygxTpU9
         HvZg==
X-Forwarded-Encrypted: i=1; AL+hErGdDj60oFdQbE7ZUoa2auKgrXvS2SnR77G4129CzMqfpGFxqz1gdVOijurFasDqZ4UUSNOKh8QA0zrdvn5mrQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEC0b4b1sUi2s62wCHIRNur5pyXENuRwTUSuhhXw3GHvESgcAgO
	8b5X1WCz/ol+G4R5/QNhtrDN01vpquqOyVB3okAHFjyvEcTP8wIhZTwX
X-Gm-Gg: AZFdTZelMGyvzcet/i6eEWNOQiZ0yNhdrhtKvSiSqsBs+tRuiyTXDp1AUJZkW/+ytpY
	6BXhjw+ZSdHMeBIDCUwdX5YOBRNo/BmNGmdhDg7Nad6/6gI2aqW+IbN+is+gaKbBtE/26TkQy2u
	oLfiZbP+rmSBC3WmqjzUzMhWGJ9cKMhvV2w83eKZsqx2ifpefjFGDt7QhwVGzjl15K8Wa+IP08d
	JVRCKuplv4JsRCPa1CwE83BOBx1wnvWBzgyn4VzqVisg5FNcNILPIjLug1+8NQWbTr3OoBxC+Ty
	76hI6MkI/7G2m4vMy2PbUcqZ6qm5qqiMPYWmdjWwPVETqW87nSC0RHiu/8K5YtBA3rP0NQ44sM5
	kJ1CLVXsmfGXGAFHS7uKLas5FS4+BKtRieRw+mCbnHrRRfUXNAViaHyz0TCMfHxZ6WCRt0t3hjY
	Y0B+Q/WJ3aw3MsAbnBAdP/KjYMapLdvpArI2BQV1d5MmRXgTrKh17+Sh5lf53bFUuhobKhl5MvX
	TEn5zMD/7aEvlupdb8dsBMgI0703SqiqnCpehyCzLiB4HSBDCgmFYlR2Xf9NMe25sy1E+4dnrVt
	r+fsTVevb4yHOZF2Epu9dpRN8DfCXgSXnYjA3CmlWHMhHYhHRvz/v9EWxHLpV0lwIABnHDc=
X-Received: by 2002:a05:620a:a49a:b0:949:bd26:9334 with SMTP id af79cd13be357-9562ba39584mr2535464785a.37.1798388544679;
        Sun, 27 Dec 2026 08:22:24 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfee9c40sm1984353585a.34.2026.12.27.08.22.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 08:22:24 -0800 (PST)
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
	1479826151@qq.com,
	rust-for-linux@vger.kernel.org,
	Georgios Androutsopoulos <georgeandrout13@gmail.com>
Subject: [PATCH] rust: list: prevent implicit dereferencing in ListLinksSelfPtr
Date: Sun, 27 Dec 2026 11:22:21 -0500
Message-ID: <20261227162221.2677665-1-georgeandrout13@gmail.com>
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

Unlike impl_has_list_links!(), impl_has_list_links_self_ptr!()
does not check whether the specified field path follows pointers.

Consequently, addr_of_mut!() can implicitly invoke DerefMut,
creating a mutable reference to shared data and resulting in
undefined behavior.

The dangerous_implicit_autorefs lint can detect this, but it can
be disabled and is unavailable in older supported Rust versions.

Restore the offset_of!() check to reject such field paths at
compile time without introducing runtime overhead.

Fixes: c77f85b347dd ("rust: list: remove OFFSET constants")
Reported-by: Yilin Chen <1479826151@qq.com>
Link: https://lore.kernel.org/r/tencent_F3A825AD475CB58F5C0D1C833FD3353E130A@qq.com
Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
---
 rust/kernel/list/impl_list_item_mod.rs | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/list/impl_list_item_mod.rs b/rust/kernel/list/impl_list_item_mod.rs
index bdd3e9b5d7c8..b48038616e20 100644
--- a/rust/kernel/list/impl_list_item_mod.rs
+++ b/rust/kernel/list/impl_list_item_mod.rs
@@ -90,8 +90,16 @@ macro_rules! impl_has_list_links_self_ptr {
         unsafe impl$(<$($generics)*>)? $crate::list::HasListLinks$(<$id>)? for $self {
             #[inline]
             unsafe fn raw_get_list_links(ptr: *mut Self) -> *mut $crate::list::ListLinks$(<$id>)? {
+                // Statically ensure that `$(.field)*` doesn't follow any pointers.
+                //
+                // Cannot be `const` because `$self` may contain generics and E0401 says constants
+                // "can't use {`Self`,generic parameters} from outer item".
+                if false { let _: usize = ::core::mem::offset_of!(Self, $($field).*); }
+
                 let ptr: *mut $crate::list::ListLinksSelfPtr<$item_type $(, $id)?> =
-                    // SAFETY: The caller promises that the pointer is not dangling.
+                    // SAFETY: The caller promises that the pointer is not dangling. We know that
+                    // this expression doesn't follow any pointers, as the `offset_of!` invocation
+                    // above would otherwise not compile.
                     unsafe { ::core::ptr::addr_of_mut!((*ptr)$(.$field)*) };
                 ptr.cast()
             }
-- 
2.47.3

