Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474115;
	b=my+/d/9p25+PA/jFlXAaBEhu40KHMFzj+RzV6FAmf/X/kQcMG0aYy2h850wCMYQDU4rp
	 KiROQ379EZuObvexxVJjF4kCS9wYehAS8kg1PVkbaz2PEdDj8VByLQeqFFio28TlXAhi7
	 /7fyVKRM0r/1TzxUklyc8v1PhB7VGXD0kLHoxrbMuxPcTFeQMi9SAWDmRG/vapMTYTI7q
	 NXXCN50kHHaWGfFCVJmVy9tepSzqfpfmCcEU/ty9SXrGgH4m8VUrTOQCtqSN28yx7PGQS
	 QWR0EoXWPiwF0US8DP4/Ku+QqHSZCbITqq3SBB3V5FrSTorf76T0cs7Zpw+C7Bn6hLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=1rU0dQAAtPzbOtFw6uolM4K9c7HrsmlrRW5FnOx3ipI=;
	b=eVKVnNwIO4JtC4AHjlzPt/xrkNd1zUu/42Pi2IhSPqKm5Zdc8Tut3vfVOxHU5Ip2ND+h
	 GEzJicAV9Bmm720GVRJ3eKfQXNesoaRUIIDFTHKhB2dZoGUFrjbduH4iaYhShgWi6RtCW
	 cGTZVzuz5VDDoudy0YUnOoL/pbYAOl3trbgM360JC5Q8Wmfymn4MoRsdj8AjnBAR19FFu
	 N6k0/bUNNAUzw3eBOlkc6LEqA1n5LHsbYZRhmjdD+pK6vNhZn8wj9qLNdVeNJ22jDxfer
	 BrirAYQ/DqrrQfMBjmo0iYzfIx/tLx4zO29UXn1SQZ1F4z7kYdjLtTG5KrK5zqSx3ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z8JOcaof;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FDA2606A320
	for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 02:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FDA2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z8JOcaof
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso159016a12.2
        for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 18:21:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797474114; x=1798078914; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1rU0dQAAtPzbOtFw6uolM4K9c7HrsmlrRW5FnOx3ipI=;
        b=Z8JOcaofegvdTUK6QnG/Tn87HT+vYuqq0xIiEzruNDEeBjtk8e38pPFLuyB1hPHilu
         sCFrKyhI8bRmkfWRxmq0utiav+fiy5B2b0I4+9LJbdwhUG382QaAgIUSYS7155/96A9g
         hdfb8a/bS8EUGj10nDfBoHFy3FFpDH/1d12CNETE/P7quHPD32kDVnWtZyYBeYF4Wytu
         SAH6IQpROhF4oSLayrWSu7XqmeNTp+9onMo4LcP8365/HTuSrGfq96ANjH7QvhmXg929
         F8SeNoMNbqRII22ZJgXgqrUQ/ilXJUa9tNUYbk4TOb0Frs/BBdqEXAHoHfsSdUTe0fx5
         balg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797474114; x=1798078914;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1rU0dQAAtPzbOtFw6uolM4K9c7HrsmlrRW5FnOx3ipI=;
        b=m8Ed7qQ0+dA/pFR/TI2LtYdT+tHsfBy7VKjUXKf5W94XJlHdL0NFcTTUgMM6obPUbi
         hnLERkenwl/1+hMLnSkT7m7ULVVKXMyuhCsagNiY510d8nz1hToiFjBq4ZSC+OeFUkqF
         obm3t29DT5909897U9qgYoTx7+oNjtU/6PDNgEsVQcsM5K8K/J1WLyeHuynLq7X1Y9pM
         G7RYMYnwHwiNwmyNhJYBR6ISWg2AKG7joadFXZ4Ci4EnqLr8DfzbEzQLLBF1k6Wkif2G
         vj019MVrNKyc4cVOKjGWzJvCoYlzIQlFFozXTduZ24GQPSAX+wF6JkyFg5MtKXmnjjbP
         rUVA==
X-Forwarded-Encrypted: i=1; AL+hErHGwOIB8XQffL/zxJUa340dh3z/XPkAWgHyDaDWRXycRBEWYbPa6YMlGRvDWzoBw7MmPAY4n3FQG8a//Hjt0Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uH19klTvKFTfq0azOv0NB+IjvWtIz3TiI09DHr6foyufvj3hg6F
	JXZ872W4W5dPew1fdqBtZ1/chc5Cyua/Deorzbxn6PChva1n87kXKxqb
X-Gm-Gg: AZFdTZchDvW5W6jOCyrQGEjMfO6Rcpmce5T54CXfWS7e5tfpe9Q50E4C4/vj9EU3Y8C
	uSgvHKYm1u7KKka/o7mTsNkJlALrgoR48cYWE7ZOAfD3vOxvNIE37sZPiSlwpqdpLdhLJc0fdN9
	5AfVZn/B3nng5yfHWUB7/9dh/Ft9fA2o6VH9qtapHUTxQytK91gTbt0aTqiGO2tVoe5OGykOn0Y
	+nQgtajMAHf4wL0edAiPHZXSSTtjhiF9uCZsPWrTvgVFdDNZwttCJnatSUZziGYsWjn4d50Hp6X
	nnclcertTHsMq31ZdrtORPZh7PyF4QbMbCQBaW9F7XKaF1JgxZXS3vUqxqVSap9IjaCorBBDyDa
	0mVeXupHiaGSDHjTQya3NQ4UoUK0WuJbkP6VP5clrdEaDFIrzU8B8AP6/iaROdS/9CjG6Jmntwg
	7/msUdcmIu9Ypah06a9/G36Vw0BanzQBS2hx/xoZp63JIhaFbkSb4j17EGUduAuhF0n3nVtx1Dp
	Hxcztv5i+FZWmRYeUoR1zC7qu+gZrhqkCk1nyY/fF3eavoBYJoDYnp9Nk6YWecYz1tXTP0SNxOQ
	If+LGcnW/leJaxnGflns2kcV+Poc0treEkLhrnCbAUGynloZurmNkXLDFQ9DqIgTEWITG3ynTYQ
	veBzgPcHkPSlcm54Q9r3f9LO5ohdHreyWhrjsguxgd0pLnJIqla8lw+olZfBbQDhysUAu
X-Received: by 2002:a05:6a20:e212:b0:424:8077:22a0 with SMTP id adf61e73a8af0-429e88a2bd5mr473629637.16.1797474114319;
        Wed, 16 Dec 2026 18:21:54 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3e6d66eabsm2665181a12.15.2026.12.16.18.21.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:21:53 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Paul Moore <paul@paul-moore.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>
Cc: Matt Gilbride <mattgilbride@google.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 3/4] rust_binder: return EINVAL for overflowing transaction sizes
Date: Thu, 17 Dec 2026 10:20:15 +0800
Message-ID: <20261217-binder-batch3-2-functional-v1-20261212-v2-3-3508f53cb975@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
References: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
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
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

copy_transaction_data() checks the sum of the aligned payload, offsets,
scatter-gather buffers and security context before allocating a target
buffer. An overflow currently produces ENOMEM, even though no allocation
was attempted.

Return EINVAL for an invalid size sum, as the C Binder allocator does.
This also matches the alignment checks in copy_transaction_data().

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/android/binder/thread.rs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/android/binder/thread.rs b/drivers/android/binder/thread.rs
index 4ce6fc533203..71cad241acb4 100644
--- a/drivers/android/binder/thread.rs
+++ b/drivers/android/binder/thread.rs
@@ -1075,7 +1075,7 @@ pub(crate) fn copy_transaction_data(
                 .checked_add(offsets_size)
                 .and_then(|sum| sum.checked_add(buffers_size))
                 .and_then(|sum| sum.checked_add(aligned_secctx_size))
-                .ok_or(ENOMEM)?,
+                .ok_or(EINVAL)?,
             size_of::<u64>(),
         );
         let secctx_off = aligned_data_size + offsets_size + buffers_size;

-- 
2.43.0

