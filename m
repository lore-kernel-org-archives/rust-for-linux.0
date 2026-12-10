Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892074;
	b=C1HsdmhgeUMxiXAQnwRoMF+pUzpiSpeaw2nZEonsMrXshAt+xypiPUy8f+6Qe1R+pXcD
	 Jl/fermkUJXHjAVf7HB6wplJv8aIaOaFDDZOW9xmfDTVywFh71Nbf/aXeKMiZ7qaVTM0y
	 3QfhzY31PtEtdzHVpTZ133TonSYb/P3Dn3VscNVHFlSvod0DF9jvciY96sTPIHaiHEbgn
	 BbK6f4+RQqxEgTt16wphGYjaEegasXZxETHwG4u+a1pWQzbIbKPxz2n90CYAC8Vewh6E3
	 ohfyRP79SkxMQOd0LkMBxNBg3W5G4+A8nL8Mjxps9FIBGQrcGmfeEt/BDZqjJ3exHAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TBZ2gd27lZM1AD+RzorLGvDqqCP+IDBT+xBRqo2eZbA=;
	b=Xv74aYJQa3gGuCr7Vu/Jt+6YK9mHH9q1pnbuqXeYIHOLIddz6BQ06PoBBF104VcY4fJ7
	 BVb511Sr3tlTzasobmdBIXBZtzT8bI5NSRDxNtPjK+ddDMOLBXPrLZq4opCcsH8cAq8RP
	 Ryrc5AXhIl5p/pha89quaFb2J5GX9wVxurppp5Wdf43SmBKIL9LSSJw2O+LLuvkFRnuwV
	 QA6ldY9AAQ/4rf8l6y9pRtABG25nJRUnvUwHSI+TccZkOeKmNCkrRFQEAICrqO8R3C8qY
	 YIBVIjkp/jqomcysbarSGyMGlQJNhh3uwjS/RWgYDa++WvsWQbjbfkOpjeQubTG/3Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ENzW0eRw;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE5C606A325
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 08:41:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EE5C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ENzW0eRw
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc0b273d2dso13745345e9.3
        for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 00:41:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796892073; x=1797496873; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TBZ2gd27lZM1AD+RzorLGvDqqCP+IDBT+xBRqo2eZbA=;
        b=ENzW0eRwtfbJFyzCoCOrBPrccop2u9Ynp+KSJftDlXIV7enqVfk0UjtSsqnEHmXie+
         cXm6j3FbK1tSZ89w0N/BzjilfslFOYtpRsBj2gy9kSGel2NhZijfOWLrtPC6v24/Qhj8
         S5ycmw5Ukyw73oLjVRLfiV3CX7LA2FXK0N9pU4f4Vk9U787JqYjk8aVgrwTnri0VuG60
         dsfcgd5MzU/Z3Acz4fzqk0qsjAowW98nXat4a/M0ywTHjXXWOxrfdMFW4rqn6cPJIX3d
         9VpsvLC+8FpgPu+oY+DOP0Di4/M3/Kebag2Had9OLP/5XuU46L9OkijXIyM34n/9aAiz
         Yy8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892073; x=1797496873;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TBZ2gd27lZM1AD+RzorLGvDqqCP+IDBT+xBRqo2eZbA=;
        b=u25Zc+ZI2n40g7tUV/KWiXvAShAJOllJe7a6SeEAdFTjXqzFpX+WHAvdcuY4xuA0ID
         1MccxYdFbMvgSpQeD1rGMgFd1LPaT65V6fpJ5sG5cueCoD35vWeJ/cRZBUe1jdD8gXYV
         QxndKyU/ZMq4FY/+rKC6rfZo7G5Xcgml4zSP5dxaNj5NSg/w/hT5/XVadGKJSAYSRq9x
         A6YcUC7XXGMfAAIa8wiGGmciebx9B2ThohTaR8mXULSC+BaQLGJtWKKxXHd+UmHgr+Dx
         ko/E4WkBvoy57qSrLCzJHaBGkJbABF4PEDo05zdcmvdSKxITuGlIBd7i+3aJJ7HSiQn9
         3R3w==
X-Forwarded-Encrypted: i=1; AL+hErFNbv/+rBVybyCCX1EgDsitxKm9NGOgWLUY0Oth6czWsOTR0MvXKGKwAZHO7NyJfj3dPbV2q1eZ9bPbFfGnCA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+L6eRWNz4DmQ1qhS2F6jzYPdELdxZXgafB3rEEHd2Wib1/bgr3
	DiEejQYhx8MLUIQxt0fulXkFrMlhXSS023o7Ud43lzIYjvZTGznM0Qg2e6QorvzhVb4=
X-Gm-Gg: AZFdTZebxF6DX/+yNJ1KEEpXFXnEfEMTXMP2sLgn+DigFC4OdANW1INtbwsELa/n0Jh
	+mEdOiDTV3KDg7yS7PGBxCDSzufDE3eYFUTkEEkNuJhh9Kwt8gIDf+xTLjZZl86Y0k4M2AHZSK6
	tJKg1QX8/8SR7KoE9U8WjInZLq1U2gK3PhCZ3YWwpoMgVpyrhCru/01lxCF0h4gRbVdjHU4OalY
	wEy/dIjK+j9TE5Op87Ao9z2aaKPE1yc15XUDlndbo6Qy2Dff5ieFAVDfqFJTVN4lBX9fHfuDs8z
	jX1ZtpsijInn/4JRmx6BFvmlfKmvzGcm9zCoAyFxue4FL1qfPJSLAyOCFBZPrje2K1zCw/R3ksm
	Ei9Nt3sIlBckE7e5S0zidXxndVIewciO0XvH3INzuDSAaouGWuNEJcOrgWfZ90yJt9QHIHfvOT/
	owei3DJx/bKOsb6zTSjPYpxxRSQJMy7WIIBSVcEgTYujql3VqG0dPx9WS/x2JK/CqcUD/cpw3xN
	BqN2E1yBemU+pEE4wXTelM2IThh9mSVh5jziX4SwHIBjO6QlrvKFgKTwwlQi4diHYkrZ+qYama0
	I1YoGuZNhf6UmbSC0qpuzcr2DsqmFXr4dUtc4zmBGQfAKNAIlQxPzqamRZ5Vey83zf3OuQ==
X-Received: by 2002:a05:600c:19d0:b0:4bb:7347:d5df with SMTP id 5b1f17b1804b1-4bc0ed48247mr90358925e9.13.1796892072770;
        Thu, 10 Dec 2026 00:41:12 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadaca9sm24040965e9.2.2026.12.10.00.41.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:41:12 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Danilo Krummrich <dakr@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Michal Wilczynski <m.wilczynski@samsung.com>, 
 Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 Daniel Almeida <daniel.almeida@collabora.com>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-riscv@lists.infradead.org, 
 linux-pwm@vger.kernel.org, linux-clk@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Maurice Hieronymus <mhi@mailbox.org>
In-Reply-To: <20261209-clk-type-state-v7-0-98ad23e9dc4d@collabora.com>
References: <20261209-clk-type-state-v7-0-98ad23e9dc4d@collabora.com>
Subject: Re: [PATCH v7 0/5] Clk improvements
Message-Id: <179689206833.3916230.5467822246621413030.b4-ty@b4>
Date: Thu, 10 Dec 2026 09:41:08 +0100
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=620; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=MjAZ3QUqTWas0uKaYMv/9oO/5KmWv+fNCm9uHpu3gpM=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNlSqcsVy65Xe89trJv0+NzWJYKW3g8Y+ZZMLlzmN7s/6
 9YN7gczO0pZGMS4GGTFFFlquKvF30lqfZk1Xec2zBxWJpAhDFycAjCRvxWMDE33Fn3flGXhPFfh
 7L53NryeXMfqhTQ+3zfdeHOjXpXMdzZGhsn7Ga8wdGqWJs+vXBb59XxWjU11TLWwyO0KUbMyq1V
 F/AA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

Applied to local tree (clk-rust), thanks!

[1/5] rust: clk: use 'kernel vertical style' for imports
      commit: d38f232f0dc16793b1d488dd4685b9aa885e5614
[2/5] rust: clk: replace `OptionalClk` with `Clk::get_optional()`
      commit: 6d35c16abd7a64a1a15d0bd717b7858f076bf186
[3/5] rust: clk: use the type-state pattern
      commit: 7bafe7b3dad6425c81d6f61627105c615dc208f0
[4/5] rust: clk: add guards for scoped prepare and enable
      commit: 0ec8e432ccec5494d6f4b04e5f67e843a9f815b1
[5/5] rust: clk: add `ExclusiveClk`
      commit: e27093f7c6374debc9a282c32d711391166dbfd4

Best regards,
--
Jerome

