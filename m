Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795880138;
	b=efpXW2GG32eBqCnFS/sIQvV/U73+oGQ+imFZOO7PhMeIanUwgS0OvRY6j1p/bw4DWyCx
	 yxZWalLtiSI95Q39A5abMOFZRMkfh021Mjjl8GRrlruC5sG87UriMcQbPniwy0khWvR1M
	 TOmBqkjQVHqGcmh5wpWkJopEBWoX1jrBp8rLHPWq5nK/9zhdK2VBFiaS6CG2eXvyUtwgC
	 +zASVUi7EDUg1yx5WHIQ5CHV/o7AcWaS0qRqmGbExqJ9gQO8LaDWqzt+5Q0si3k/3aqOz
	 k3Ezp+3DJgGvSt4QnxmsXbP7L/eqNOkIAi1yKlcEUIKmrOGX7zehRTqV+P0TAJX0f7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795880138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CZb0j9sicCSTGTsmlIY6mXtGHjwJ55gV+/BGAPdHHjg=;
	b=2siTr+RbmpSldD1R+QaQvjSyq0eE7DJ9FdEdA03WWquPltpq9gAdZNbHD4SQMGW213tB
	 NgLuoJZBm+/B+nwxGUREyQE3jgj+yYWO5VGLUmY9lw7waGH0admERCTYFQQkvxQw3KQ9Q
	 /CPbWsEaaJ22kO4NkhsYQu8aGE69ej/4BNFuZ9cLZRnHx8QcYeui1VKOh2wc+EoO35svb
	 ULnw7O9j5FOkv3o4yJwCGvrgg2dM73KV9uEqH50nX7Aq3A5ZFqIV2SmI/43bpE2s9eoia
	 LcfzikaSIbO33Hkkaf4B1eI8Oqla96P4kw0JkmcCBJU4/3WeVpVCA670BH+cpSS9Kag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hk2F858F;
	arc=none smtp.remote-ip=74.125.227.202
Received: from mail-pi2-f10.google.com (mail-pi2-f10.google.com [74.125.227.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EEFA606A31C
	for <rust-for-linux@vger.kernel.org>; Sat, 28 Nov 2026 15:35:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EEFA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hk2F858F
Received: by mail-pi2-f10.google.com with SMTP id 41be03b00d2f7-cdec1c95f97so608143a12.0
        for <rust-for-linux@vger.kernel.org>; Sat, 28 Nov 2026 07:35:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795880138; x=1796484938; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZb0j9sicCSTGTsmlIY6mXtGHjwJ55gV+/BGAPdHHjg=;
        b=Hk2F858FAT06543sxVz3fX8rLlrNucwxMRhTvs1rvtku18NpGM0RQS2ohSh7GWv2EY
         jhX2mhQ1l2zDC0/Ml/CRYhyRmdSxOdLOLa5lawdQbJWT5tPI4Xsp0tKu2dXxZHyJ3NJJ
         D5ZV1K18PU50MZHnNks3PjBD6iGQruGRpeSgPDQu+PphpAEIpHO45Xe8scUyd4eqHdVL
         z90UCA8dqqorESxfVThdyIr751ME/N261spwG4/xkNkRwBPR+/3vPcGclqsvhwaR+mq0
         MMh6QIh8J70l+sSWP4GXr5XzgT7a82l6/eeF/d3mtEKqElKS83Ur+sLUIWr+dXYm7oHy
         XQ8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795880138; x=1796484938;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZb0j9sicCSTGTsmlIY6mXtGHjwJ55gV+/BGAPdHHjg=;
        b=kx5RqX3RxAGAGiActPGz5wFQpJyyvIKL9JSwHPz4UHcd8r1toBMauPSbbsDj2aLjVC
         BymCPJOOeY3Bt6Ip9JOnI6ye4cxWrGZ8hsNe6pbg9CKgWiOAv3F4T5xG62y8lpjBTLVK
         0s3ZyXKv72veznAf+5YTRzug8lfsywQNc9LOVdsMJcxbRhk9r8SimST3ihXXtjxyrbvZ
         A2iCvoSH6GbNZrGQspxr5U36a0cpPQaOsavxhfg+bXG9LGwwehWNkGR4jKj7riK/SGim
         +WGusyh+cqdBa2MPQIfsirbfb37pwKClnKWMbtf6u03y7hgy5lCqsZcfP4o1iiEV04aa
         HJJg==
X-Forwarded-Encrypted: i=1; AL+hErEJyudwf3Q25szQNMJo1ymgS8iHgquXJAzsCjDsTMglIXFLV5sVHuuGZwcwiaaoJFOI7kQ9jU0p+8F9oyDPcA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/3riUieRb6AJIlpy/KoXI267jJXjUf7+Mt0oLperoWMcAzRPhn
	30pOqK6Ui7LetllZAGF0PJoP7/vPCEhQUHObtsLzwW2+iXx+HqI2vcxb
X-Gm-Gg: AZFdTZf82Rb4ZNy78jhLxKptIRJEywx+F7Hm2MUABYBbSqEwyuxjrYlIgUu31ToLR7w
	UGkXYkhgj66/kBJHbMAp91kW4r6fPLVDODDBVAThAOOH4TFsYqu4Du89lq8F7WFYl1PZykpCAqK
	5onZ9ums/lS8Xlt7rSj4svjVcNTXAUFFF/5LXha4olkEUREBTaio93ilbZESfQlxS1sMxffLC2B
	nEjK+/r0H6WHfXEWawVV1l0w93ONkeqmIpw4NXeoliG0f7HTXitoYTopkOaHx4xgyUcljxDF48c
	LMZgPiAZVm9pm/Xzz8VeWKjywzi5Hp9mHR+u+tfVjgdfeA429akiVbA1tmZvtpU5jOahg1GegfL
	DEiwKYZQKmaevVFlFxgXMLix7BDYB7dUk56VWRpmzyTA17AnmWWReCJtZBrkVmhkouKS1ywsvZv
	CM85I/beIf0qyAGL01eQk2ya4/Ix6FD9IweNqW/MHas5WquQX9cLRu98DCJmVK7ef4LGQKy9gqs
	/IqYT3h6HI3kL8lDtA09Oxd0jrQeBDfCqW6B+jb4RaLtwr2aZbzZL6BPHkyHrCzEtPSi4xYEs03
	JCOEboNdY8THj9TSyLTcrjin0GOAvvCAxQY3IR0=
X-Received: by 2002:a05:6a00:179f:b0:8a0:70ff:ab2c with SMTP id d2e1a72fcca58-8c87daf62a7mr27305745b3a.57.1795880137569;
        Sat, 28 Nov 2026 07:35:37 -0800 (PST)
Received: from WannaCry ([2405:201:a418:c1d0:90a2:f39d:9eab:aa4d])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4d7basm14098062b3a.21.2026.11.28.07.35.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 07:35:37 -0800 (PST)
From: Adhyansh Verma <adhyanshverma2010@gmail.com>
To: Alice Ryhl <aliceryhl@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Carlos Llamas <cmllamas@google.com>
Cc: =?UTF-8?q?Arve=20Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] rust_binder: return ENOMEM on shrinker allocation failure
Date: Sat, 28 Nov 2026 21:05:29 +0530
Message-ID: <20261128153529.143070-1-adhyanshverma2010@gmail.com>
X-Mailer: git-send-email 2.56.1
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

In Shrinker::register(), __list_lru_init() is called to initialize the
list_lru. When it succeeds, ret is 0. Subsequently, shrinker_alloc() is
called to allocate the shrinker. If memory allocation fails, shrinker is
null and the error cleanup path executes:

    unsafe { bindings::list_lru_destroy(self.list_lru.get()) };
    return Err(Error::from_errno(ret));

Because ret is still 0 from the earlier successful __list_lru_init(),
Error::from_errno(0) is called.

Per rust/kernel/error.rs, passing 0 to Error::from_errno() is considered
a kernel bug. It triggers a pr_warn! warning ("attempted to create Error
with out of range errno: 0") and falls back to EINVAL instead of
returning ENOMEM to indicate the allocation failure.

Fix this by returning Err(ENOMEM) directly when shrinker_alloc() returns
null.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Signed-off-by: Adhyansh Verma <adhyanshverma2010@gmail.com>
---
 drivers/android/binder/page_range.rs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/android/binder/page_range.rs b/drivers/android/binder/page_range.rs
index b0c797523bc..a1f432560a5 100644
--- a/drivers/android/binder/page_range.rs
+++ b/drivers/android/binder/page_range.rs
@@ -84,7 +84,7 @@ pub(crate) fn register(&'static self, name: &CStr) -> Result {
         if shrinker.is_null() {
             // SAFETY: We initialized it, so its okay to destroy it.
             unsafe { bindings::list_lru_destroy(self.list_lru.get()) };
-            return Err(Error::from_errno(ret));
+            return Err(ENOMEM);
         }
 
         // SAFETY: We're about to register the shrinker, and these are the fields we need to
-- 
2.56.1
