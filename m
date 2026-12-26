Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798295994;
	b=4dCfRk1q9lfjs25MnIO6HDYiGwPpMCcykLcSaImznxT3hP5K1NE+iErAKu/UCCV4yiAW
	 o1yVdyVe8yHu5rWlr+r4niN05EUefVwfGTtUWcHwiq6CihGYqx/5FHSmJ0fWc3HCcLUGb
	 phQAtIFoSFwKxtC0wtf1LsuEMUNzr5Sp9BWhaUDjIRRv00g+/KksdZyxtnI9zSd8lwTga
	 D4EnuQNxeSCe1gDis8bFORjfZHf2+pWYjhw8lszE55BFRjxssP2pwlo6y3Y5YgPdwke3G
	 BJZg4Po/UvGbrcUYDzucBU6DP3LBXh23a1FilcYbnHK57tbsfHgtQIVKrVn6y4vEYtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798295994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dMCxl3dZt9+YVZdb8/4k1GvGsMoxlJFDq6oPCmWqbT0=;
	b=bBi1XylTXOEhJi8HoYbCFv+OBnIB/bVgxiWknOrj/roZcTfGb3YvQClz9+/72zDSBO07
	 V406EpYElkt/w4LFf3sEZxdDIwSIh+u0Nx0LQdUZG3s7DLWEocnikhWZHhKbRGssKUhah
	 +ddTiHQH1Ei09lyltTOV9muCCHeLJUtE+pPEGvlWVNajqfPWcEWgomd5QPq9q9K+/Xowb
	 NigbONGbnKhhfZZL+7QOE6soZlMVlBR0/bGHSywCXDroebi8aiODvcb08DrHPLnV73F0h
	 jH+AGt/wnoLHadTs0ndBEMPgApkFfVFajz6aNB86AhqM0W6u/gzlNl5vZliwYUEw4kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wVNYvb+E;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27991606A31A
	for <rust-for-linux@vger.kernel.org>; Sat, 26 Dec 2026 14:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27991606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wVNYvb+E
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ef23c94113so2705410f8f.1
        for <rust-for-linux@vger.kernel.org>; Sat, 26 Dec 2026 06:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798295993; x=1798900793; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dMCxl3dZt9+YVZdb8/4k1GvGsMoxlJFDq6oPCmWqbT0=;
        b=wVNYvb+EzJ5EXX2FXcyc8/au4nAiIBZ0As4Xguu9gD/e7NaJ0kQhhdHIA8+lkB3goc
         qkcvfTbCofNwiE3FVT8GbQnyl8F9pgVqIpi8J+1P9hWPZw20CGOrbxl5txmuYCORpXlp
         CF4uzPNmmtrFn0MP0PpqAY2+ok4uG7XEnqWE/COrbeDyVU3KlphvYmhjg/SOJcOD0i6Z
         CKtvXDU6DuoIF2t4oBeRm+MAUWrNt/2mlYe063gCnNowkl27XLCl+gJdm/f8c2uad/c0
         6THFYtmPZJ1x7l876UnBKzGWC1+33SsnwZvavHSV21sNbrRstnlHU6cUAx5wKJ1el/Gs
         N6rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798295993; x=1798900793;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dMCxl3dZt9+YVZdb8/4k1GvGsMoxlJFDq6oPCmWqbT0=;
        b=AuB+ARvbas6Pc4USVRhBpNpI/856QmeCP6hSq2amMZRviBIqqpn1UCRuwXAt4Ct8+7
         LEfiOY8PcKtQAxavcj6Ah9omV/QbPm40lTMKdd7q6iuYvzgttstZSasipDcSX0GkIaYl
         oLrfYcmuhJOGrTjE6C3FQ5FEqOywpBvju388L8CgRkTPpYqPD9tA/3KAEz50tXaAdXHA
         YxUMmGWikfERsz615NLBx1Pi4XWhfzl1LZYY0fCpgLxSOAY/RJJL5tfuGxAstOVI5xQa
         i6K3ovfa8P5A4G//1ZmM3pz6olD8KBrmQv9GQ9H6LuHveTklnjRXJDtK80pPauUHG0sx
         XfEA==
X-Forwarded-Encrypted: i=1; AL+hErFF/KCQL/Ck59aZYMnYcAk9af5OY1POhgpLniJ7v43DXvHcFjfAJEC6Cj1nDNE57CaN1uEb4Ut8x9/MBFBEyQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEAKccJwsxIMLduAAF+vaPM1XYMQ6V68tYM2Kp0AYn5KLTfgB7v
	PG0QsItARKulertWkf5yE8N3YgdJsdn4cCjz47HZVZPCsh0PKdjyWoXC
X-Gm-Gg: AZFdTZf7XN01WAK07Cr//6+JN6hm85YtFLX8E6NdzQ+V49UpbEh2n439Z1DWY4gQxUL
	ysaDnX9thSOuVfmCWZi89Qa9KEuLK0Q2hAioUhVvcWW8IRJy5QPw2aHST0V4pHL7M9aWvEOah4e
	bf0WLt1IxzI8JzoATk8WJNJcncQvy/9C6jPSeF+i2Mw+BFUiIHE4aSmUJKRMB2QveccIU7C18w/
	pN2pC8haziyGvGpd3isCsdGWo5/Fik2tcqFVgMjbpfXj/pZMpiHN/VfYzkjYaAGJzo2+5L5T56r
	OG5zvrMFWrxpi0iSl2UGL41ujiEcukG5g6Us5DQ8/Uzqe77g6WK54Lj1G9YpUAlGLgWKOZl3nCq
	Zdqlr9+nxwtgWUl0BkjcrKHMlPNtoEoZWVXqKSMgbe9vzKpr9OYlC92cdTsDFdYW4f9fwt7ilXQ
	6nFe9w/hHfMrc7lWJZZhwep5SLVoUDfU8rwQ26If3CsqQPZ6d8x9z4lBCUqo5u2BUW/RYlzi6ce
	E0pBVujGNYT8eyGI81eT2PePfpciAF81zm1bL9tKtsWcT8sJMDxV8UO+qZyTYeEPPvmEXBYDujP
	v46qLo3q/5AQXnDHObVrFnH6lndZYwo8H4yqOhz018xFu9uc86zFRsN0N3q4vz5tXQ==
X-Received: by 2002:a05:6000:2382:b0:4f1:5c65:3442 with SMTP id ffacd0b85a97d-4f15c653855mr6624255f8f.15.1798295992654;
        Sat, 26 Dec 2026 06:39:52 -0800 (PST)
Received: from DESKTOP-7KDDCQ4 ([46.2.218.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm41545613f8f.25.2026.12.26.06.39.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:39:51 -0800 (PST)
From: Kerem KIRMACI <kerem300yt@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Daniel Gomez <da.gomez@kernel.org>,
	Matthew Wilcox <willy@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	Bjorn Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur Ozkan <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] rust: rxarray: add KUnit test for boxed ZST pointer entries
Date: Sat, 26 Dec 2026 17:39:43 +0300
Message-ID: <20261226143943.1806-2-kerem300yt@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20261226143943.1806-1-kerem300yt@gmail.com>
References: <20261226143943.1806-1-kerem300yt@gmail.com>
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

Add a KUnit test across XArray4 and XArray6 storing, borrowing, and
erasing a boxed zero-sized type (KBox<()>) as an Entry::Pointer to guard
against ForeignOwnable alignment regressions.

Closes: https://github.com/Rust-for-Linux/linux/issues/1277
Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>
---
 rust/kernel/rxarray.rs | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/rust/kernel/rxarray.rs b/rust/kernel/rxarray.rs
index 9b939b014..8b59f87f7 100644
--- a/rust/kernel/rxarray.rs
+++ b/rust/kernel/rxarray.rs
@@ -1404,4 +1404,25 @@ fn store_error_impl<const SHIFT: usize, const SIZE: usize>() {
     fn store_error() {
         for_each_xarray!(ptr, store_error_impl);
     }
+
+    fn store_load_zst_pointer_impl<const SHIFT: usize, const SIZE: usize>() {
+        let mut xa = XArray::<KBox<()>, SHIFT, SIZE>::new();
+        let boxed = KBox::new((), flags::GFP_KERNEL).unwrap();
+        let old = xa
+            .store(0, Entry::Pointer(boxed), flags::GFP_KERNEL)
+            .unwrap();
+        assert!(old.is_none());
+
+        match xa.load(0) {
+            Some(BorrowedEntry::Pointer(&())) => {}
+            _ => panic!("expected Pointer"),
+        }
+        assert!(matches!(xa.erase(0), Some(Entry::Pointer(_))));
+        assert!(xa.is_empty());
+    }
+
+    #[test]
+    fn store_load_zst_pointer() {
+        for_each_xarray!(ptr, store_load_zst_pointer_impl);
+    }
 }
-- 
2.53.0.windows.1

