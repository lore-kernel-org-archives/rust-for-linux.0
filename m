Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722672;
	b=QLV4X+pr1JrPqcyg0zcHpIKBj1YpoyvVI3I2z7nN2eUgY5Es5Pf/I0tH328MccKLSHib
	 Q1gWPJ0i9uMuoO1W2wrC0jepaSjgWUfdrkmiOaQ28BwC3od/VHpAW3fDSQfKwglIuZ+gc
	 bJaXoWGipo7PjDHETK+DLoDaAFHGsZ32YS5BjuQrvStruqUB6q1KCCF97RyV5SftqiRJ5
	 Jkduh78vnCbhqjzHRfI0WSU30cXni6URy9+HBITyjSd0IZsnkjglxiehG0IAxGGozySej
	 CQwqvm6FFTmBMBc2qqWHqzxKBdtXXJ3D7Xy7KoMi90yDAVV6uvMyofmDU9p2l3paUUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Jbi9ZCrqeYhKspu0xJlKP01tp8A/8L2nMceS9I65e48=;
	b=1jVu5lwL1kZtbAB2xlCPglK3E8kMtQb1J2c72mx0ErhNwt9jLfhM1aEfo9v76IHY/Vol
	 UAyanzLicCuwLpk2X+y1eC9ZrMfStA5zMQQNcmiUL2RBE4iaqEup6AT3fzLqFNON/pnuB
	 uU2zI/lpCnMrfi2bBZXzvKtamDgUlmwFI6LjVuT2j5xxqNiQdXuAdAXjP7kmvcR6xlauk
	 Tr4YRk/2TjdgiAsD0glK1Obz4TLIFzcHXY+0fQmX7o6/oDhjTwYUWB84d7Rgy5KdwWfEe
	 y4WGaWzrCDjea6QEcByjwUUd1zvrMDCPU51XMtTEAsfoE2ISwOwH1XfVc2J2esZBBeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YHZMR6N0;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F7E1606A32D
	for <rust-for-linux@vger.kernel.org>; Tue,  8 Dec 2026 09:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F7E1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YHZMR6N0
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f0634667aaso3972225ad.0
        for <rust-for-linux@vger.kernel.org>; Tue, 08 Dec 2026 01:37:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796722672; x=1797327472; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jbi9ZCrqeYhKspu0xJlKP01tp8A/8L2nMceS9I65e48=;
        b=YHZMR6N0DnzZqb9XedHydbYPR2oakUoFydgyKudfmIOKEooSx5BRoMdJ/tAtZXsw++
         pLGHMNqCn5r7jD6Kb/WM6g8M0u++p/GOQQkHW5clV3xCrV+Bo/aJom7i1ccvNbjMUPMs
         o5Wm7JJjCDkiPPy60fCjAwwVWQwGqId4vpoIaZeo4Ogoi16edKFeM4VicFvZEiAX7OW5
         /WQ3BiSvE5hfdz9j/K42JvWOROW4D5s4dqTAvYHhKUQdDDQmdAFxMMiMKp10UBoZmEOf
         fq8S8D/MImdaZMeyTqCY4BOl9IOZJI6aP3uXhPzebFQLsfjrMkiqw4RmikojCOaDgGrg
         QsZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796722672; x=1797327472;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jbi9ZCrqeYhKspu0xJlKP01tp8A/8L2nMceS9I65e48=;
        b=gCw9Z4+M5xb3DuSfqSRjHcspwzMBOXsziaFLWmkPoRRUxVPfxLa3wTBSGr94oabzwZ
         4ewWlmzuSnVIVaBw2SEEcSXw9201LY1qbNZGdX5GKz7kHxzgoYHWcRmHVzZH7xjnHC7S
         nDKbVMz2yizphIZB1EN9G98P5tQFSojVlJeWu24M1m5eTKZsuHS/cN9HHpfdsjelOvU1
         nwPa/yVqJEUb6xaDqNtQA1tUPtNWVfBa6Z5kP0WkG1UasIu7m6By8WXb1AYTS9knerbT
         rpyjmnrSMswTuGFAbqGuPVFXWLcFqRBgD4gTvkiU7IzUroN1/NZPNwe/f+2TbmVPEKiU
         tqCg==
X-Forwarded-Encrypted: i=1; AL+hErHEFWi65rF4sOcpthFO8IwxNY1hxzF3VuAZUgmnxzLgbvfH643bo25yggFI1tzc4ULkQtrXAcBlJ7qU/y2V0g==@vger.kernel.org
X-Gm-Message-State: AB4q+uF4VYDFbTBjKH/ahBxfbVZR4pqa2vTqRszk8w7YTCs4X412uhpc
	q5JnxppYC4p2Bt4xpE2vg0WH41bSHuw/FIEAZOcw7VvUCLQwOHTrKzxg
X-Gm-Gg: AZFdTZcGap8GTAoLAFL6TSXBreplKqqNVSvbPu5HZrv5W0dFe9h3VPPqddL6QP3p2kR
	ouwdHxPMC2vzYvTmM79Fla17lZZK9+SVnjTS1DpekIHJSM70cj6Ti53W48HBq1MkDx/UyBN/DRl
	ImCtw6lqCQd8pe/ma9HK+r+4ZdCvjRRDJXoDA5xlrDEoM6IX+H+c0whs9SmNiq6j49a5mGbwG3x
	9+VwMgWY9jspLjP16DiRZ5QdIjAr76O/ML3oR5iBjRcehjgAqn1E5X40ph+wtaypSYBjB24Hd8j
	FkQZwTvdZAIm/eDA9NYqTJ5sgW6DzLDvo7ITuqLGt3fQWxBcPWoFrBHmdN25SII6hYQJQssZ/aS
	I9G2UwSDHJ7dy68gWj/f/WupB12ayQgTVuJc2zxrjwOYv93d3zqbBpmI58RfiojYMLMZrNDbNXg
	19ZXkH0z3wvWkCgYSpgZPNmJhQmTnXpoabWp7apmxFDlosC4EQ64yRUp2ZTA8R2u1bBUrb3PMah
	Kms1JfqzLUVWlS1NWtZ2QULlr47buYXbmaUjXYrE6baNzNdIMuzMwsWJ82OM5sVdeCY1MMjNP7o
	DPdwWDBF2IIQBkq3g4jzuKwJOYdYbtthUmzk2XLlwvbKOyeUaabtIObUUL4h8N4ZoGMDPydeMZF
	k4uyP0U5I2jw1IHtdLJDQl5Ox
X-Received: by 2002:a17:902:dac7:b0:2ef:f6dd:87f7 with SMTP id d9443c01a7336-2f3fe7ac937mr16117505ad.7.1796722671683;
        Tue, 08 Dec 2026 01:37:51 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78f9e7dsm63726775ad.26.2026.12.08.01.37.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:37:51 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Janne Grunau <j@jannau.net>
Cc: Danilo Krummrich <dakr@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Asahi Lina <lina+kernel@asahilina.net>,
	Lyude Paul <lyude@redhat.com>,
	dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev
Subject: Re: [PATCH] rust: drm: gem: validate the object type when looking up a handle
Date: Tue,  8 Dec 2026 17:37:36 +0800
Message-ID: <20261208093736.2174156-1-poilandgginchi@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207144019.GA998229@robin.jannau.net>
References: <20261207-emailbox-review-0006-v1-1-71ac62a864d7@gmail.com> <20261207144019.GA998229@robin.jannau.net>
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

Hi Janne,

Thanks for pointing me to your series. I've read it and agree with your
approach of avoiding C-helper-allocated GEM objects in the Rust shmem
abstraction. This addresses the allocation and import paths more fully
than adding a check in lookup_handle().

I'll study the design of your series to better understand how the Rust
GEM wrappers should handle object allocation and dma-buf imports.

Thanks for the explanation.

Best regards,
Shengqiang Zeng
