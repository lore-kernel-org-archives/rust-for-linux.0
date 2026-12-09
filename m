Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781205;
	b=bI3XW/2gIZX+NqilQX/c9KDsH+ajxAjqE39/GPlmupUCGDSnI4IjIiMlEvYf5MX9WdnP
	 kls6QQ6VmBogScVk8BZDC7qUv2aAiwtHmVIQNjH3rTqGKBZw12b7rOO9bEW/PQ6qBg1SG
	 gdVWT6eeoVtDn5LSer3WrwnJKAr6HGvPiJ4Jou5RRcADbg8qk3RnA+SAWgFqbA8ARzHPW
	 UnxTUGqmGsL7hPGRVn3wJkUSAgxw7Qhf7lwx3Q3QHYzhdtkb0mTPureWD34vEi+xQarST
	 A6vee8PnjZmd4qNf/fcv0hUhSew/tRsLNeBYLTnE7DwJskRMhf1co2CwjsmMckRjoww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qeYVFd01WyjSHA6aocMN7/zK0eDbE4AdWn7gTM9JYkg=;
	b=CKctE+fsbP9yhrHGBL6BEYSwgcN5QU8usZoJB2ffBQVBGG1YdTcaWkgWnOm7GskVlob7
	 Yrl8AEG4hdwve3Zaycbfnz2sXTxAsXvVU1XORltvjeWkeAZ5EllY3Za+dxoNuFECr0zO7
	 L5Sujsb8IljbDd10pNlNgtiFCA7Z110HBjeGYCQrv0gcCRI32WVe0P2/ABn+2TmBDY0Ro
	 J+fVXFoxaoiSjd0dbS3+2i0mHx7mA1mIJwD7doVZZO6c3rAGRqWqpjelaEkRfr8h7bNI5
	 wHXNxypvrgjeMqOlPd9BlRlni3f6NXjuQcqNZvpo9QiPRKeosGpc85Z7qgDZaWKoxmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NmTjTG+L;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0047B606A31D
	for <rust-for-linux@vger.kernel.org>; Wed,  9 Dec 2026 01:53:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0047B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NmTjTG+L
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-389abda70cbso508897eec.0
        for <rust-for-linux@vger.kernel.org>; Tue, 08 Dec 2026 17:53:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796781204; x=1797386004; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qeYVFd01WyjSHA6aocMN7/zK0eDbE4AdWn7gTM9JYkg=;
        b=NmTjTG+LWzFv+eGnmWn+Lo7m+W38W97+Nb6CT8VnYsRcBGMXUiLFkcPN+AXYiODTb9
         5oAPlbQAl4zUvZeab/RR5wwY5nQS8+QfN+OZvk8oNieMLdX4F5XV+WgtN6m8gvf0m2ay
         R20sU9mH6M4hI3KbeabCbhjjqNZ5FtABL+sXHJheTPqFMZ1df8cQbTGvNXcm+SZ6P13n
         rD6e3DgkwJPH1FpM2uIJQN/2kj7QtYfDPkH+pvtHrViM7F0wuEHas4g5/Dlf9jGS8KjD
         DygbJf7ngPamge6LkrYf9oYdGTJI54+eKUf1bRuPuZ83a1DSECO1ju82LUAyE+cTdB9f
         7iwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796781204; x=1797386004;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qeYVFd01WyjSHA6aocMN7/zK0eDbE4AdWn7gTM9JYkg=;
        b=aE4SISzqt4/VHaf23HRS0y6uXWBBqFIKhZd0bUNRpBAhOjqZeJF8/o6/+KWpi152Kq
         7rJJEk8vxpwDDHz0IQob3QsG/mYm3dudjhjE7dFGhtNkfhiA/LeUtCbFouiWMx7rNH7h
         +aYH+HnVey5vlifZBiJv78fbgUgphBlhNK3UvK/zTdxUCv07QJ1EW9zkFfI9AegN9mqf
         K289Cj+qiXR/qgnywXDFw0iXKnMm9dUo5EgzM+qofnR6Afb9JIiHigxUTehSV/X8j0lA
         bnPeUmuZH8buxRRNDMk+50tiLZCJS7jqBcP55nYGKC1kJ2OpDe8bATroSCAKjdRbKKEr
         gt1g==
X-Forwarded-Encrypted: i=1; AL+hErGXXF+GAe7jqgb9BuP6ob/Vnu9eeoVSn9vy1aMuovNTchSesjAOgdMsgSQaeAJCyodag+N0O2I4XxUak/l8hQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHup3t+SLRnkMWIhcKD9OvNpE7DjIZPSkhheTH+0CEWwCzLiboH
	egIDddBQowWamBR1vWN5AzuG0fviqf8/nyPeXvbF/Cl/bdDdZHgfRv/V
X-Gm-Gg: AZFdTZfn9CqSxyR7ZC2VXVt9AJNKWYxIGzI9GsjZ1sthTTFvY/DUAbXaTe1L0zka2yW
	r2kRZAWx5VGtP3PUItN8r/+yDXlZ3shIKPRayqQ4xXkqtrSvJIJJ76Lfxlm2maQ0NVn2SQlLpnr
	3z4saX7EYQuKRkHIxIsiJXrZ9mY+t7KQM2aWqtUPeWC2TZmzMo/Ie2rzoa8ywK5/YgaMSzxZeOh
	jvMdbPjO6WEoNFjhvjWu0sx77w9P0ldkKGHEjeWRGmn34JXPphr34lxjV0yEg8/qSs+Jyd/qE7e
	2VI6ytJllVAOLJwF06mWAcdzp1i0QLsU9FosbF8/HMmN3sLo7BUdGApp9LME75FpPZZiDJzxo+a
	kpaydqdRe6rmMIZfcfZAJ6C0o99JgJNa0Ee0mMqy7D8ZEgbhYacHusRtK5y2GHEJvohkS2+uzd/
	ayvn8VC1n75o05TKt5lyA8XT1LBzOnOAl74RpdxyAEJqZOi62acn2v0y7PrnTfzQIKT88PKWjA2
	Qj0cuvh1+p5CCEHHPrWIAWTKtt+CJuBFBs9t+H4x9JsafeCK2wCj3Q8we7ltQxCQR6Epf6/b5xB
	mAT/2rEicI9jRxW2/srHtW0=
X-Received: by 2002:a05:7301:1890:b0:387:58bf:9f57 with SMTP id 5a478bee46e88-389bc5d318amr1169144eec.17.1796781203921;
        Tue, 08 Dec 2026 17:53:23 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becab538sm2329329eec.1.2026.12.08.17.53.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:53:23 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Carlos Llamas <cmllamas@google.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	=?UTF-8?q?Arve=20Hj=C3=B8nnev=C3=A5g?= <arve@android.com>
Subject: [PATCH] rust_binder: return ENOMEM if shrinker allocation fails
Date: Tue,  8 Dec 2026 22:53:19 -0300
Message-ID: <20261209015319.1395201-1-ivanrwcm25@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shrinker::register() turns a NULL shrinker_alloc() into
Error::from_errno(ret). ret is still zero: __list_lru_init() already
succeeded, and shrinker_alloc() does not write it. from_errno(0) is
EINVAL.

With flags 0, shrinker_alloc() fails only when the shrinker, its
debugfs name, or nr_deferred cannot be allocated. Those are ENOMEM.
Destroy the list_lru and return that.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Signed-off-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
---
 drivers/android/binder/page_range.rs | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/android/binder/page_range.rs b/drivers/android/binder/page_range.rs
index b0c797523bc2..d5f25d97630e 100644
--- a/drivers/android/binder/page_range.rs
+++ b/drivers/android/binder/page_range.rs
@@ -84,7 +84,9 @@ pub(crate) fn register(&'static self, name: &CStr) -> Result {
         if shrinker.is_null() {
             // SAFETY: We initialized it, so its okay to destroy it.
             unsafe { bindings::list_lru_destroy(self.list_lru.get()) };
-            return Err(Error::from_errno(ret));
+            // `ret` is zero here: `__list_lru_init()` succeeded. `shrinker_alloc()`
+            // failing is an allocation error and does not set `ret`.
+            return Err(ENOMEM);
         }
 
         // SAFETY: We're about to register the shrinker, and these are the fields we need to
-- 
2.43.0

