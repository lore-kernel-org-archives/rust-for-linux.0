Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259415;
	b=cleS/CYE3TNMiIAOnPWoT93cXgp8/bp2BkY9GwsP5WkohPmK5bRqPYnh+8scnMigSqKm
	 LMY0V29nveDxU1mO+abXN+PhOWW1iGrm9o13iaZDlAqZc2lQhOskUQCz6RHsv/Jnk50i/
	 UW/NI52M6wivNtJTxzPflX1wMwYixVUTEZOSri5Z5h0kXtuqRM2QWHk+FaNQB4mn0A/YL
	 2TeXhAxBpTEvrjyHBTj9UHGO7dfqjbrDKIMd2astHz7z3WcZu9y+84lcnRnWFjI4P1ie7
	 tyV84/xoxxw+xS+yh3byi1BVuF1sqeuVf5Cl2Uo7T2XMmd2EWM99dy2jZJHoL9cTP5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=bA/BKsYLn7ctyIJtqgrpGHCbsdOwvJhStir0/wyj0G4=;
	b=R7YyhFhDjf9iPcJ5lVszL2vgXlqERQJxZ1231MrPmcjzhmVG9bMaC+FZgoLhFGmVFePV
	 +lhu7igxEYrqciqVdy95v8uCFYbHvHOeIqudE8PV9syhDmI5YDh5g3b9ATZf+DRB2XXvV
	 sVuWWgCb5mIsCn3jNeLFbKqFOPHTRCQxZ4xdTvxJsEKMfkdEZKp+AqMvC1YQ4jZofJC4V
	 nDxZkZgIasW/+GiKzinm/4Zj4qSYqZwDq/thZDhJW9D89MGUYt4SU4U1MjKs+EyeG2NjL
	 KzMG5M4g+ltW/FJv9Gcca0N3WAiXHNXdiCdsVk+/qILkGPpYsxDsAfjYzcUiAYFW0tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JS3Uxo0f;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 203EC606A327
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 14:43:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 203EC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JS3Uxo0f
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e8f515955eso1861694b3a.1
        for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 06:43:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797259413; x=1797864213; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bA/BKsYLn7ctyIJtqgrpGHCbsdOwvJhStir0/wyj0G4=;
        b=JS3Uxo0fdVudVXAkfLHih6xqrmycWZI+yJcHkQPNdMrf1QXZLDzNYmttZbuQW2+N3p
         ai0FlWuWatb/8QdZNq0XpOjPIawB8C728yeX9124thiRnC2HL5Uhihwk73OQsCxylIsk
         0LRzJclF3JF6SXlKojR1tLnO8JrXMgI1X2NUBWrdBAEaGlDKNKZzuzQ673FYITuKiCz2
         9FoOPff8crUoIs1DLZiDsr6L/2RYgqH67MDINMcGi23FJvXLv2F0uWFtEpZoOQES33su
         AR0xnllFcY62OXSjOxWPx7Hv4pJ7bI2247B8I6ikPEj+r7wBcWVs9lTWs7EhgYj6a3wZ
         r4yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259413; x=1797864213;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bA/BKsYLn7ctyIJtqgrpGHCbsdOwvJhStir0/wyj0G4=;
        b=tHxuT+B/uBY0N0xLZQ5Ctk6S3Pt8VbAgeOUsYcVvJuUPT+9hm87nUBU64HE2yt1TP+
         zWo9/CuB0Y+t8nJ8KHWVhJQFOmjvyQkjjBSoRa1g6Sv8SK3+NxA7Nc4Fd4twtZZ+trqF
         kohxiP53nC9DnOVLZrLiM3EWtX3SqJMrSY6I3i7pXFMrFc8gJ2XpcuShallF3tHGRoe6
         Qyp0Uzu+sgHzPIAFRuOW3xHqP0sppjbcp/av33/509uaOF4iDB7gIuocjGhe2kBVlJyE
         eEQPPJeGFynMWcUqFArTFIYqLsnRH0KBd4qNbnD3A5OCC9bpqaGVQb+mfhdcLaQGEZ4j
         d1zw==
X-Forwarded-Encrypted: i=1; AL+hErFXisb6HaW9MTVMXRA8vmCgN6mxIl9FMHUgkADfp9NIdJrD+3KDN1ZS14vlPEo1emRC8NHjWNboIF9EeDaW8g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFfaX+61NfgQAvFUp+gkSbzZuZQxFsp/kmCuDBVLK6/Aozzi7LH
	4spYLB8So6YL4PTJy/oUkG8is4E9opn78fuPueSyuDiPv4IYO1/p18Hd
X-Gm-Gg: AZFdTZdoD6Qbhesj/sMy75C7T73Y6ZBOxddgfeeBnDJ06CIHy93hMPpf1jKBfOQNLP3
	JrWPu12Z/21fTSGIOE54bxbEBIvtEEmWE6QhjrHFD2ligFjeimdzUMPjsm+vEjQiE/tvxKIVwex
	+/OeTZ5w1UaUXyHivoIyGe0uCeQmguucWhGwmTeFFL8nF4YhXYeMNVZaK5hDrtyk1AM1lgM++r9
	m+7M+oOG3grs3723JviCs1ZCBfdf2gIDL0FXib6ETvf7LqDtyXX52ZoHPEtro83Gar4Q1DqGbtn
	tYCgmBwNMBQfHRdQh41hkmuMJ2TiKCdlmWR5LfUB7WHNeo9fpgLp6jpJgFqG63yp7yYtriwRRGV
	FtmHHBm9VDFb1mxPiIhZ+ScidtlJlshh09iyVQexDYmKWIPRRgC4QWjbu8B4FFa/xzsfTGcCYxH
	BDh1c5N+Yp1W6MCG0OW5r8hgdXgDonvpF0RTJlRZXwdkyq8ioiohcjei7jgI/Un4Uhu+Tp0gnJ9
	6eY5a0mRczz1wTPR4vkLWNTT+DbIQHvSAkzxoW/x0XzK0iuwB80+H7jiGMspl9M3R6aCoTMZJ0S
	ClQXWV9NZ94fUFBv2JXflAKaNhhB0Bm9XMpM8McR+M4U23ZNs4FO7Whvqt+dq1XKk5obiAlcWR4
	Lt2d8cMLYc1gbXO5XR+jc5/PGjQ==
X-Received: by 2002:a17:90b:254b:b0:3b4:c9f8:abce with SMTP id 98e67ed59e1d1-3b8e06be074mr5258671a91.35.1797259413281;
        Mon, 14 Dec 2026 06:43:33 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.176])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b5af653sm232799a91.17.2026.12.14.06.43.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:43:32 -0800 (PST)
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
Subject: [PATCH 3/4] rust_binder: return EINVAL for overflowing transaction sizes
Date: Mon, 14 Dec 2026 22:42:30 +0800
Message-ID: <20261212-binder-batch3-2-functional-v1-20261212-v1-3-e9727a54c222@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212-binder-batch3-2-functional-v1-20261212-v1-0-e9727a54c222@gmail.com>
References: <20261212-binder-batch3-2-functional-v1-20261212-v1-0-e9727a54c222@gmail.com>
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

