Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297912;
	b=ASOO7XHDgl217HhYbFuCL+Bx1G4snABnfORnMvF4/mA2aV69NM2/LTfmCYgaluylcZ7V
	 KfrINNg+1EWrF0jestJP/BVF5cJgoiZLs/SOsn6x9xa0UwAPIERmwmDu/dcruUzZgNWpm
	 olA9xoLcAiQ00/ZD8HJqkafkciRD5mOAN1Tapa1/wjf0wQJO17+A7IPGPhwScEIlwbbdN
	 a39w4m1QNROGaqdkH6blN1OnZDJRbV4qs3abby02hvw/xUZFxEi+R0Yt+vNLzm8227fRm
	 Lgy5B0+auLHyEYouwYZhw7K0/dZyPKKJeehVWKcfsMjEYX85bmP7BvtPB3lZvCYo4kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5YJQZCLx3vVkRSPCDalFaTDVVS1NejbHNWpyQo90T7E=;
	b=UQO1SJcDpki6lDymy7dF0EV6ur4GIg4nc7t6S/r4MRXslhbo4553pUIAVIVQvJ7Kveti
	 zE+xaOuX90IcwpWSWp4BeK5hCa0eQQJz6OWadjHIda0Za7G9Wa1nlHWyRpQ83SQOuWYLv
	 I4Nr1garwd1Rq5M/8k1lKiVuz+c8/9BCQT77KvFbjE+d3JiDkdXBl7cD+4iGF0Z7qyrcf
	 RmPYAnPZzDQmfZ/3AzwSTzYOMyOTfUPgLTsCi+/mnAsI54k7HcV3Ke+WyU+9bQu4IAdis
	 0SjhWV5wbAuMtto0UJg9H8xsP19fhZYHo/hkiz/mfUojGqz3iQ0UGAmLi0CMNqnCBzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jV2yF1kW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA696606A331
	for <rust-for-linux@vger.kernel.org>; Tue, 15 Dec 2026 01:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA696606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jV2yF1kW
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd829e7984so2312155e9.0
        for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 17:25:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797297910; cv=none;
        d=google.com; s=arc-20260327;
        b=CxrWK5FxdWy4NEkGBvTsGAWVh3Naf+QzBWcNMhNag/6Y66zYFQXdl7vEtgRCoOQ6K1
         5hITJ4u2L2e96WknBd3V9KCD4MoTeGJbQLgZ0Es/OdW1MVLsRMwhuk57Tsm+L5+8Tlgn
         pULQiq+66w9JtEDs5pwstOLneTlH6TsyupzpMyAl+oLPLEjL1pyDU2PlJwxcqyF/TBfz
         TcgGQryrWiCHTD4Gco5MhnqAwK7aZPy7O0kYsN/FseGBVmSlLtz9byYsxE0SzMc6xRqK
         fAHGL6HLNrGLsQ4wxd9bwwIpFhRRVsTda5nokKbNRyJ3iyeFgq6ec05RlPVrTktcJ9o/
         6v0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5YJQZCLx3vVkRSPCDalFaTDVVS1NejbHNWpyQo90T7E=;
        fh=i7xe7aTPHV8HrFdvNOXb2AAY9vvDUMLf670jSSj34E8=;
        b=rlQYOvMtLqwLCNgx7c97JpIsiwpE48Gu8RkeGli6vk/VHVRSjYv5j3FHwPl9ApWjkR
         TaGheIWWsN5L9iCcrjik8RAFQxjKQwdWMXBkIRkGHRWerqZOh29FsMB4K8HSFRNhGllJ
         H8nNTiKGYIY8ZS4F5u7UKDU6+uNmI9w+KmrcG3DqgusxcKV2BicrP4CjoOreDgvkuPg5
         9ALVcdwt/3YRmvpEz7PP3PvOqCHrm1WsMtS/65s7IcYw5u9RTC1vQogJgrGDIOPGZuT4
         VYm4DiWqhxZg43EqOCQaLNSfq23aNt8j3A8LnXkPB4Cm8bJ8ClpI0hnD9IAFY1DVz0fs
         1K8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797297910; x=1797902710; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5YJQZCLx3vVkRSPCDalFaTDVVS1NejbHNWpyQo90T7E=;
        b=jV2yF1kWcALE1C+726Xj030S4VAhmfwUsU0DwQONdAdk9K7WNkyD7blvxpeQXOC/bT
         dFElQL3RdVol3XPOamrqkrW6pQv73ytlOW59ryteP5uI1aip6GnQ15fmX5Ls92P+iK6L
         23JXFyct4JVimPqWZnq6yyPiLl4NFeWtRAI21CzaKAweOhvtaif3kAhJFfdQHGczI33o
         IhOuJfXKkqhR/tREYQNxrZV1kWId5t40qeXZL2LSrjpH5if4y8x27plYZuvDY5Z56qaX
         su+s6IhbweKVHwKqCPGdQ9m2GWLylj3ZP/COQOAJFHt1D5DUlmb7zi8jzSlXQxD3rvNR
         HG2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797297910; x=1797902710;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5YJQZCLx3vVkRSPCDalFaTDVVS1NejbHNWpyQo90T7E=;
        b=LsBuflc9UqIesWj3wCXoy8bpYBb7vGSOEMiDZbcFNtxWFtFksku3tg/X99eKtENr1v
         yhBSJhaX91di+lKkJiDPLG0C9SxXG3Gq/EsNfgNlYvI447ixznIRqfLG9dgzraMTM4th
         PTk4iY5mGZaqcIjsp41zWqtKggs03tBuImVGmcjZUh+O3bOYe/IHnJZp2aeH3QhM/3vS
         gaZk+d1RP4wFW6hTkl9Vc/RSQhg9WnSskplU5iWucQMoYB1Od2M7goGPctYEjz7HeXjw
         DX+Q0new1c+Tv7dyj1SMJ+w5dD8fnKyBe5Ey/EuNDCXXJLEh66CvqbA9gpsDQ6KLS9D0
         AWaA==
X-Forwarded-Encrypted: i=1; AL+hErFsq6ckwYNXKZlfTXLGnWIp04ADGElghPxvK64NqJhbBYbuXEWuwNhhCnTSYUYyPps6/71I8jjN76u8awdGow==@vger.kernel.org
X-Gm-Message-State: APuU4Z8oTMioRgiQQerQrZVX2ZU2B6N/5ltCI1DcH8dhV5is8Erxks2v
	+rH1XXbthVNWyzyYiDYgl4WFwZhsxZAhR/K84WYvvlHCBKgeqYmtNjI7sRqWb1E+7X6ea5h8ccy
	4+fIPxm8vhMdHdRXLR7KKfnRwBT7T0PM=
X-Gm-Gg: AZFdTZfeSdbxkmq5THDpWCyd6MnVDibhMphl/dgwGMtj3m04X3yTfeZn+hSExK0IDKi
	XJFICkO69wgUsx8BePywTslydF70iiPIh9w6JMn6ymXwlNOKhIfLmAdgwy5AM/54EzH3hkgVz+i
	ca0prsBC5aEVRXMoZZq4XXHdP9ngnQtN98Qxc7JYKRT1ezteWXF31csHMfy9m8dPCm8Z9t1sdM2
	Ne2etq2+Z+nrEgUGfTPFXiPUzxNz55xaoXYvEuUHZwIYYDblRhN9PkyyaPhMbJiTur6TdJdS2Op
	64pevPY+cUTzUEWcuhRMbqsIJHlw2kw/Q5kbumP5TX9iNSykGjpFjV+bkKzfBJ/mzukntZWfiSS
	c4y+nGjOeeZuU1WJGuHuf3CAH2xklyWgtkrpsXzbDJeduWBESAMC2jUVL473nXrNWtlQ9A4s=
X-Received: by 2002:a05:600c:3e14:b0:4bc:67b9:d1f3 with SMTP id
 5b1f17b1804b1-4bd8c196b72mr6447675e9.6.1797297910085; Mon, 14 Dec 2026
 17:25:10 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-binder-batch3-2-functional-v1-20261212-v1-0-e9727a54c222@gmail.com>
 <20261212-binder-batch3-2-functional-v1-20261212-v1-2-e9727a54c222@gmail.com> <2026121400-askew-dreamt-3e19@gregkh>
In-Reply-To: <2026121400-askew-dreamt-3e19@gregkh>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Tue, 15 Dec 2026 09:24:57 +0800
X-Gm-Features: Aa3M54oat5mVrbWGU9fjdTDGSUuIg5wleG-Uk3_fWYLE6_vScqm_ut07-F26PYw
Message-ID: <CAGdLfDeiZL51wxVLg2j_pAH0mA6JokooVrOdSfOKt4j4N0u6Zg@mail.gmail.com>
Subject: Re: [PATCH 2/4] rust_binder: return EINVAL for failed ioctl argument copies
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: =?UTF-8?B?QXJ2ZSBIasO4bm5ldsOlZw==?= <arve@android.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, 
	Carlos Llamas <cmllamas@google.com>, Alice Ryhl <aliceryhl@google.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Paul Moore <paul@paul-moore.com>, Wedson Almeida Filho <wedsonaf@gmail.com>, 
	Matt Gilbride <mattgilbride@google.com>, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> No blank line after Fixes: please.

I managed to make the same typo three times. I'll remove the extra
blank line in patches 2 through 4.

Thanks,
Shengqiang Zeng
