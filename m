Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205980;
	b=sPRXPITQyXE5+TYpuz80QpIkiSp3xLlZlVvb2ntcuQ45XvmpgUJ4CBW/qOiyRqi/8i2C
	 Jr+42USKq+93TX7QsmO5ggr4BJk7kMfJf8w4kCexlSjp1FqVQkp1uOTYQu8TspggqsmET
	 mUGimqn2xRj731DHcJDq9BPbuWpuB5N/bmOTl65g6IbaNuJ5kp0P15sUXX+1LkJoDG3YC
	 mbKM8sXLi3RLf2VBULclmehJR/Fzn2ZUOkJBQ40SkByMtIIzcD6nG7cXe5bNHRu6suy5t
	 LwhmlLuPttsLrqI437pkKTpZLq1fLk1+vGo4kBt8DQr+Ma5uhkRtjKo/bVw2kx5Qk4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=T3+YasZrgwVcNmdI9l7JMZL+M6pP5fMa7GUiFkgKHBs=;
	b=ZXfaveK0XBjUsoLcNWiuqTXx319t5a+Kxp88X8w2u9EEle4U89OidH6mq34z1hpxJILh
	 VNWq3oQDJu3DeIooGQh4QigBDEwdZahhVNvHlWFpTDfYSbhSRR0YDvcYZQV1A6i284Msz
	 ODPxG6o2RZjNn42yleJyTdpvXXt7WYgrRysoJT8oQ2bxx5GNT58Jpq+LnRNx/PV7yA5A9
	 5EFXSzxDbKzch0RU8Or9GQstzYCvS8bSe5JUetkL9JlXGpBD1nlkJNb7eiJNER2AUeuOz
	 N/TmXN5TOkUY1KIzUaxviYMBE62983W5v+ocbR8Q9cke4TOzd3MmeVXuMzvnPPmoUFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jqLQq7aH;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90A18606A322
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 10:06:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90A18606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jqLQq7aH
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a204f135ffso66175245e9.1
        for <rust-for-linux@vger.kernel.org>; Wed, 02 Dec 2026 02:06:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796205979; x=1796810779; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T3+YasZrgwVcNmdI9l7JMZL+M6pP5fMa7GUiFkgKHBs=;
        b=jqLQq7aH/dFSnBVEjVBVOSy+uoSUwak83oqkA166WY1ACIcw7yS8CDifjo6wYD8cRG
         oTNGjXeBDpz/6qIUrkD2RX98ETGAyH8YayfkQifa+2Iw8KhqlZcYU8scZQlTJFZtnKT1
         xr8nuKp0El4vk+9kULUF2QK7Wkl3uploRn8P5K4gfQ4hKCQ4hd1LV56XDOCBRfWTMwEp
         NilU11vk1eA13nGMXmJ+QKqVazt4nfJSceFhslIrs54pvh6iC7XmR9MhehUp2wFItLwL
         AyL1Id9or78/wc53YK/Gp4YDtVE0pBpt7PRGIEuVuuXpUBP5ch1XlgdJJzFZePBLV6Ya
         V9wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205979; x=1796810779;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T3+YasZrgwVcNmdI9l7JMZL+M6pP5fMa7GUiFkgKHBs=;
        b=ZK+dZxbKSQ9uUogekYo0/O/2nwON6dpZ0kqNBNyo1JAKQGkLbOZ65zk0FQXuVHF9NX
         9zEHqGPj5wOp/ga2IpIHZsobST8Ucv9rd3hLcUL7stIwchlHfJaUP13J9iqzUGWexEbU
         8ipCuGpip4ggQD5WLfm/LgKeMYeQaPl6e/acruqSlVBrC5tPFQahqAM/3Z0UTfTnK/le
         Ab7x0cZUuXHv0sYokPIvBLYXoxktcsELyLdX3GhVd6h0zYJTQbTZpMekfjSF9tfZ+tgd
         3lOfT8Vh+TpjWNtl1RxqlXZIEgl/Ihc6rHbwT0Bfymfm4XJs6MlqJ0kUrYKTDJHhrLo2
         ojYQ==
X-Forwarded-Encrypted: i=1; AL+hErEg43YyTCV4Ni1/K6IfxlPlyCYMGJ+S31zDNdrrnVtzQiGu888QxlxkNw6yv5j5IlP1MS2OY/3ESlDr6NHlTA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9aWLxGraZSfj98i3FRbi1ysw/SQ8hpcOoMdCAJSA5ULWYhaljl
	+Kb6BMW3IOnk1srU5w2Cx86D6xSACGnbnl0CBJ6W6D2lb1RyoldrLkRWQHU+Fbez/lx1kiuvTD3
	epKa1QwWKV5TY/PR3rg==
X-Received: from wmxt3-n1.prod.google.com ([2002:a05:600d:8643:10b0:4a1:810f:3937])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:4e0b:b0:4bb:68f1:5bc0 with SMTP id 5b1f17b1804b1-4bb88920967mr797076065e9.33.1796205978498;
 Wed, 02 Dec 2026 02:06:18 -0800 (PST)
Date: Wed,  2 Dec 2026 10:06:17 +0000
In-Reply-To: <20261202010150.1202355-3-tomo@flapping.org>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202010150.1202355-1-tomo@flapping.org> <20261202010150.1202355-3-tomo@flapping.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202100617.4181036-1-aliceryhl@google.com>
Subject: Re: [PATCH v2 2/2] rust: bug: add warn_on_once!
From: Alice Ryhl <aliceryhl@google.com>
To: FUJITA Tomonori <tomo@flapping.org>
Cc: Alice Ryhl <aliceryhl@google.com>, ojeda@kernel.org, a.hindborg@kernel.org, 
	acourbot@nvidia.com, bjorn3_gh@protonmail.com, boqun@kernel.org, 
	dakr@kernel.org, daniel.almeida@collabora.com, gary@garyguo.net, 
	lossin@kernel.org, mbkchelofficialdev@gmail.com, tamird@kernel.org, 
	tmgross@umich.edu, work@onurozkan.dev, rust-for-linux@vger.kernel.org, 
	FUJITA Tomonori <fujita.tomonori@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 02, 2026 at 10:01:49AM +0900, FUJITA Tomonori wrote:
> Add warn_on_once!, the Rust version of C WARN_ON_ONCE(). It reports a
> warning only the first time the condition is true, and it returns the
> condition every time.
> 
> Move the body of warn_on! to warn_inner!, which takes the once flag, and
> make warn_on! and warn_on_once! call it.
> 
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
> Tested-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>

Looks great, thank you for sending this!

One small note on `test_warn_on_once()`: it might be worth adding a brief
comment noting that `kunit_is_suppressed_warning()` runs before the
`BUGFLAG_ONCE` / `BUGFLAG_DONE` check in `__report_bug()`, which is why the
test only invokes `warn_on_once!(true)` once rather than asserting the
once-only suppression across repeated calls. Either way:

Reviewed-by: Alice Ryhl <aliceryhl@google.com>

Alice
