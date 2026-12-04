Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796353431;
	b=G3f9tmGQDLcFrh1qG9CfX1L5moCkk6Mt6ge40JYhA99H7QPImvdDUARcbeE6ZqlDz108
	 VyfUemO7iNoPO+tTePCPiJpe3M0xAplMmcdsS3RsGAHPSOPHZ5msTfYl5mnnn4UDEh1Rl
	 DNfLQvAY/YXpvCZeMBrEVs9JqF8CbAumOFfufdKuK849WxYT9S0mpZlviyxzDpJPxUreL
	 7qKZWHv97A0FtdNsrtMUBX6+Ag6r009TGftACI0VY0gJyPG5A3qdFNU+RgTbbcZjOKxjg
	 YyYgt8WthQOScRtFr0+TjG53GC9dsekF5a71cn9ybAzqSleJ9wTrTT6wlUsYkolg+Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GycqOZE+SKDa274umbnI62Ys7B/wUYcBs3PSY2k7uVk=;
	b=ZqL/tTV15rAzpiuCnle9sblYJ19AIJccGITLK8ceiN/y35aXlsNtxFW8YSDvyCnCzCdu
	 4mSCY9MPg/iO1zftpDO8rDhjWwPEBh8zeOMSLZeIukqLV4WgUqkTUeukg6/QAXpjyEiEx
	 w5SZqKDo0ILC/uw0bsev3BiJ79AvMsqoMDuwXCBex8ZLg9StPA8hSLfMHuVHn9RI29MOU
	 GolZkolExgz22VSuQ0mmJPlpGdZDawD5ZBSpsP3HnOea0GzIQ7HRHW93QEFx5SxYi2Zxo
	 MhQ/SNrY4hvA0gKp48x2SPx8kEQ06m0c5GAK2PYQdnJ5+VIREn+bLLGwzqlSNEs4U2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fta2k1IK;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E859606A322
	for <rust-for-linux@vger.kernel.org>; Fri,  4 Dec 2026 03:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E859606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fta2k1IK
Received: by mail-pj2-f2.google.com with SMTP id d9443c01a7336-2efb7c0225bso1504815ad.1
        for <rust-for-linux@vger.kernel.org>; Thu, 03 Dec 2026 19:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796353430; x=1796958230; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GycqOZE+SKDa274umbnI62Ys7B/wUYcBs3PSY2k7uVk=;
        b=fta2k1IKBRJ9ypvwHYOZNTTUgk20PGOTNg2Oa9zgvM4XnrZOydDjMHj8aH/OZf9YNg
         Sp6p8usVyHIQ+Qu6cdqP9vSXd36QJz+rDHit2K8veYutMKKX8C9CG2hmxkIVsqO53Xzb
         u8HD2lCZFV0cEuDHa+LFC1XsnafT+BQGfNXoZhaF7vg2z+4bbkE0RliPbA5vvHlIbvgr
         VfrwaOf9PLCeupp3gjDY+ckWi+2rst2oCjEXryDRxv+yeKXcmjJkltJJwRs63njzmOIT
         B6vD3Pxb6NCFZU+L9c/jrKNrBQkmIPZla2zLwO1ggCaIn+qkh0Naz7fyFbRqxJbP02r/
         jFjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796353430; x=1796958230;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GycqOZE+SKDa274umbnI62Ys7B/wUYcBs3PSY2k7uVk=;
        b=ctACobXGK6to0V92IWNVnnP0bJeayJk79NnAl//VgiWJbQ/XmEitWFyKK3zRO95alv
         q6Yn01ASxsM8nEJWNOyUGMzi/OcM2ZU5OXcqTMEXWScORZpHCuYTH5hcLRlavIcS3xW5
         BJx5V4IF1pnYhaw65pH7K5/sIK/ZfayMvXoem0/mo1eFoCWYlkmg0EwzbS26bkoWQAV7
         uZvJROjRXEEA5V+hld6ninWZIewA4E5SJoZg3VACxGpTmdHs9x6C237Pi+YqYg2naxBV
         VDfoksOWFEaCJJrlZuuRoTi41breog/jaxP8zO8xyQnJ8QAno8bRc6FBQuBVo51LnFV7
         RNFQ==
X-Forwarded-Encrypted: i=1; AL+hErHTl7Rqa2YblVHAcvOQov1CJSJBH9XN3GQ/ajKo9woEgzy5O8flq/MVYPnx6EX7I+9clS4fZ8XcBn/EK5J2Qg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8NI1j3OV8DIdXe+F7wzntxvaf2LizNXLN10LYmX4xhBSD1tZgz
	4PvLijyIXOdKlvU7sLpD9bHv211BMmBVA7YKi6/qzk9ZFOCCApwE5X1B
X-Gm-Gg: AZFdTZcyx7pfsUlnbVKdINQHbIxJOh2kd9cmXbEe3Q2XSAgl/Lb95bQYbt9NxPDeUQ9
	9/nbMglH2zMyqQDul9MfuzarfxQOHLo6QvAbYk7Ky7py7fXHFmjJwB3TRgR0+wJWQ1uTqN18WIl
	pwcis/sORZQvdvEolRKqoeHAbSXXpXq75GmC7vKbE6K+xr1XkmZCDC1EHdpniTu7oAtjsmgXq72
	D/I1ZzuUbB4/2+wHpEJ/V5RBgmdyU0vNV1YCBXAiG40GAhnaDqanE+XDgJBlc5ju55w73IHyFIY
	+w6qykWd5gk8rmNReRZoTvSfs9f21YmrrvfDiagl83j+22iNExnHEh0orCbTnOeMkaqm8up9pbC
	4C2ePja6NgTUxG2anQZ7WmBkQ5HpajSitfPvprS7ZCitdrRKK++hscPAYI02i/518sbCr0j954d
	Qf553N0PQ+y7Icsgz1lQMrjeEOW+ch0qgRxHkuh1RhzuQEDMUULd+aopo9JyG3QJ6pdOCDWoOUz
	5v33QBMyn9og9jQsnuvDnQkjvtKxm9I426878pbe2+onFpFtwm6SUedufFAJaYRwUE27WLiCi3S
	DQ2fEsZFCo67ViG6rmCF1k7o6qES1rw+hCUZRnwLvG0jMQU3yEwnyGpVtFWLKw==
X-Received: by 2002:a05:6a00:a8d:b0:88b:8701:b869 with SMTP id d2e1a72fcca58-8de2e0ef235mr555045b3a.24.1796353430245;
        Thu, 03 Dec 2026 19:03:50 -0800 (PST)
Received: from nixos ([2409:8a28:ae4:7f20:10b0:cb52:60dc:3888])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fee00sm556371b3a.18.2026.12.03.19.03.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:03:49 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
To: Gary Guo <gary@garyguo.net>
Cc: Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org,
	Zixin Wang <w1355457260@gmail.com>
Subject: Re: [PATCH v3] rust: error: add KUnit tests for errno conversions
Date: Fri,  4 Dec 2026 03:03:30 +0000
Message-ID: <20261204030330.426888-1-w1355457260@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <DNB3JOOGBDFT.VP3RFUY3QJEQ@garyguo.net>
References: <20261125120959.244175-1-w1355457260@gmail.com> <20261125130930.288234-1-w1355457260@gmail.com> <DNB3JOOGBDFT.VP3RFUY3QJEQ@garyguo.net>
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

Hi Gary,

Thanks for the review.

The test module adds 113 lines and six tests; most of the size is in the
assertions, not in shared helper code.  The tests cover:

- code_constants_round_trip: 15 code constants are converted to their
  negative errno values and back.
- try_from_errno_bounds: -1 through -MAX_ERRNO are accepted, while 0,
  positive values, -MAX_ERRNO - 1 and i32::MIN are rejected.
- to_result_converts: zero and positive values are success, while valid
  negative errno values are errors.
- err_ptr_round_trip: error pointers round-trip, and NULL and regular
  pointers are not treated as errors.
- conversions_from_error_types: the From implementations map the standard
  error types to the expected errno values.
- name_reports_errno_name: name() is checked with
  CONFIG_SYMBOLIC_ERRNAME both enabled and disabled.

The two mapping tests, code_constants_round_trip and
conversions_from_error_types, are the simplest ones.  I kept them
separate so a failure immediately points at the mapping that broke, but
I agree that they could be merged if the size matters more than the
diagnostic granularity.

Would you prefer that I merge these two tests into one, or are there
other cases you would like removed or changed?  I am happy to send a v4
with a smaller suite.

Thanks,
Zixin
