Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980687;
	b=hiV1VKZ/4I01nW8iYnYQYDT1GuFUPbb9q0udMPy9l4FwqY/XXjtivLYegV0zqKkQGjBf
	 dMt+EI4Pbul51WX6XpqBuX5lKgQhyqQNF/ODZ2hujo4EXY4uBJ6uoq04l5Q8QdvvRaePc
	 IGrqmiZ+1qySFs76tc0J0HBWBFCa+4yZZYq522VjUvhYsTZNrBJTeZfW96kEURKfEdBEP
	 scubCVKAfILDrEuS+T9iEbGCWBvJHpjVv8RM8iVPyWpam6ASc0OrJxA6sEYxS+pusxg6q
	 b2EWkB41DaP66RjYy0UTB0W2Z83UKTLUNH+m+l7EpkyDNgTn7McCTgrtkghMbVO9JkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=INuTVdxz8hLkU/+M8WBMKAJ6foFToNb+sERulYqkFq8=;
	b=tDtBhfPfrWr6e5KEQXJZd+nEmmtXXY/2ykX7I4zMEi1KFtwxXw5jJoerV8qweBc3Gu8U
	 Rxwlrf5Oe/ag6I8m6K6sRLAKMkQvu8REI70QBIgg1zTQvYd3iSZzsUaUgQHxzuOyZ44d0
	 R3e12g1/rdz3jgD9Gd/w6yY8rqCgadj2n3e9oTwZpGoUM90VI6A3fbGeIpAGK/lUhntb1
	 GqAbzYkx0mPkzkTxG8MdAzJvuKMvcEbSdhPnSBXG1QRsfPPZxU8NYrrqsKlP2bk9ZWDyz
	 m8nz/F2Rs0W6oUXfWhyfdOg++bLOwt/t7+AQ59yglFSZYH39huV0pWjTBBZMtqEFW1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PeO+ABSi;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE44606A329
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 09:18:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FE44606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PeO+ABSi
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bc1be418c4so5898005e9.3
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 01:18:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796980686; x=1797585486; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=INuTVdxz8hLkU/+M8WBMKAJ6foFToNb+sERulYqkFq8=;
        b=PeO+ABSitbImRUNmXDL0HylLzfe3dxLKsrOZHfM2pdrRyPlEp4zTDJSzSQeHtwQrJw
         vIma7S6V+Tvyd5dIslvHJ7Laq2/SP39NHNehD1hsOXYC9aaa9IkRIAWfjmMc5b5AI7Qn
         Am3gfaUhfCXLgWIB1o2HRCzI4ATL2AmqGm5rTFDGC1u9w2irUHd2BQxhFMZZjDnQ51Ay
         sbh2JpK4RLYnPXMUhbKXqI93wPoyi5ijjgfVGjj+EbAo9uHHB1PZnrtY6FdZdq3Q4HtP
         YQIHGG1f7N+Ln9jXPvwixmfz7kXTlwyKBWvIo1xCQIc9NSmmG3szTUuHBLn9so+Gf7ll
         EhzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980686; x=1797585486;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=INuTVdxz8hLkU/+M8WBMKAJ6foFToNb+sERulYqkFq8=;
        b=ND3J2KQcb0+BS4YCjTPbmzJFsDPMcnZH1w86k8PgFcvbRkMm8dv6w4Q6eLBHhJ28RK
         YeIdMtatpdxBEuld7Hn/yYVoDPEZGnjTrhZnvXFM6S9V7jgtqEXxtAmY1bWNTUbB3Pgq
         oStMydCvdIWU7hJIEU6YpJLAF+dsf0zUDw1F5bnG7F7caZJM+vGwWSM6LXmaILSODHyr
         toDCFTv5ZTKoEb6dpQ+SpbEpC1L8V2neifXaxgINcyEYlCQBEJnS7xlDuSeoGACNR+Nq
         fAYAnenUVgdrgs5QGEJlFjLGOWoXaycXdjPx6gSDQbJbCc6ojrRi/85xsQMojPgLLdOz
         wfsw==
X-Forwarded-Encrypted: i=1; AL+hErGpPHew20n9APpscWn1QAq+sa1BOHFsFGlZZI1ybnEuJP3Lg+y9f2oi1Oqk7Ikg016abEr4JQCuPiAd7tyfzQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Ql5+XbQOL4a8KBuyHUu1UYNrWUbKeNTrVUNbBjC8DR47aRvqK
	ZRt70WvDYQ5Z6T2x0eWmcoPbHKeppiNdOF7RPRFnIjaek1B0wKNjhYjnaaOhd2sOtKH+9ODG9Sl
	Ijwsvyh5qXasrewyQBg==
X-Received: from wmaz11.prod.google.com ([2002:a05:600c:6d8b:b0:4a5:7d42:bd0f])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600d:11a:b0:4a1:fae5:f2e2 with SMTP id 5b1f17b1804b1-4bc279a12b7mr25852975e9.4.1796980685347;
 Fri, 11 Dec 2026 01:18:05 -0800 (PST)
Date: Fri, 11 Dec 2026 09:18:03 +0000
In-Reply-To: <20261211074604.15011-1-mbkchelofficialdev@gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211074604.15011-1-mbkchelofficialdev@gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211091804.81305-1-aliceryhl@google.com>
Subject: Re: [PATCH v4] rust: mm: warn once on invalid VMA range
From: Alice Ryhl <aliceryhl@google.com>
To: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
Cc: Alice Ryhl <aliceryhl@google.com>, Miguel Ojeda <ojeda@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	"=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	"=?UTF-8?q?Onur=20=C3=96zkan?=" <work@onurozkan.dev>, 
	"=?UTF-8?q?Nicol=C3=A1s=20Antinori?=" <nico.antinori.7@gmail.com>, FUJITA Tomonori <tomo@flapping.org>, 
	FUJITA Tomonori <fujita.tomonori@gmail.com>, linux-mm@kvack.org, 
	rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 11, 2026 at 09:46:03AM +0200, Ivan Tverdokhleb wrote:
> Use `warn_on_once!()` in `VmaRef::zap_vma_range()`
> to report invalid ranges.
>
> Signed-off-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>

Reviewed-by: Alice Ryhl <aliceryhl@google.com>

Alice
