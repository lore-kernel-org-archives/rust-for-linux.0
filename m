Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796384607;
	b=pRvCkWnGVDc5NJSf4ScEO17dumI2LXjOhuH2oCfxD3ovLEi9FahClTH9smhVSRqY8cjr
	 bQX5eK7+rjSwl0SLBGL5Wgo1qvX41rgbkGEAEQhO1GOmC40tek8Fy8SEmcdwQHdJcITrX
	 9ydO16Ze12AAxzUBJ9iYRuSMbHfVIpNu8ZpkYMkILTSxwBzXa3KB8UnWB4571R9IS2CGs
	 OVcPDBAAtCRQ1BeacbYeyTQoRGswNePwl+ye25scDIhHgUdA50cS00Bm+h497A8CzpyeG
	 PusTJigsNrzAi0d0BvNPr3KpWTA+FvZnBoUgUwWq9terhXqtBlq0LhxDEW6IcPnb2xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QWtCkcfeR3gFV+s5MatZEQqrscH1+YsOQamzjb9yn+E=;
	b=OHZuH4K8em5SnqotZgl7CdU+lujtk0PqAJbKuyyId8fuQMvUTw7yssGedU4MLFVI5084
	 CbV5RlG3n5D/KjPc8qivKQCjCEkb9ABBnA7rQiGmOwqXREYB5be9tyn9WYmMLB9FFxDSF
	 e0aF5UNQHaEd9wx+SiGWGEC6JnGKRaM1eAIb6HiKkw9brqZetiKHOvskSgUaT+pbla7LE
	 Xr8v386UtmbafRp9nCTwZ6mL2ZnW6uwllKj2E0N8472YkOJ/IbxaDvxJUgUmlUe5I5Ht/
	 rIaEZY9EXs/2ytxKvokq673H8XhW07Vf5vk/GV3SiuXT+O6F3PSFl+FjFJeh1Vjbqdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V1lrvrPU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D18DB606A330
	for <rust-for-linux@vger.kernel.org>; Fri,  4 Dec 2026 11:43:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D18DB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V1lrvrPU
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso4610445e9.0
        for <rust-for-linux@vger.kernel.org>; Fri, 04 Dec 2026 03:43:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796384605; cv=none;
        d=google.com; s=arc-20260327;
        b=W/Z3vXL4ADpxJYdJsvssxtVL57WpomXA30j/9tPdLSEtr83TaIrOqVfM3Pbx9ncJqa
         KDPsUJk9uiDpHJJLbwMzCBp9agOqPewzH0nYjYCh0VZbpZuJtzoP2OKQNUtYJwDlWqKW
         QGQVjauCECJa+WH8Dbc5xyiYaiVvLoNPejBlSmKBpnxap3Uq9jRGTKwMDiGJgwgILQTY
         nP78EQy6Bx8hv9CHZh0ZCjVoo8kJ7OqH5b6CnSNrok6mnWIH8hLkq0Eenu4j++crdCVB
         MLkxQLysidVUrbPgqRnCdgwZIYdBs/A+5nBoir7cB5jy3eBa1S51zrFfww4JG5FNMi67
         765w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QWtCkcfeR3gFV+s5MatZEQqrscH1+YsOQamzjb9yn+E=;
        fh=BOSu9Qj5B4a4PDN4COVSzFcg6TZvBnUi7QM1hfRNPyM=;
        b=VMNmfchp41LV14g+aKG1MouRAMP3IdW95Z2uKM1PuCFXouzuJmYmfEYGItoy85b3iZ
         lktlmOm0dMgqVXPi/N66FlL2CygKI3A9SjtQqx5Kzf3cNiKMVl+o20DBIzANUmyY4Bci
         DogfafFUAF09T9V79FceW3LT1K6GnkUxTGLQ4678zF0JFqNWfIFDX8E8L8ASp0I7/WFG
         T9bNv/9+rFLbVW1s2zkLIv9MwZV9QkIUD0Qyw7Scj05tLcukrFOHAt94Ws11sEJWIO0a
         7O1pphAdwXvpnbaNj2H6loSqgx8PoggFC5b4TkrTiJXKIGvGyLCH811SybgT3pruo5yq
         9JHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796384605; x=1796989405; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QWtCkcfeR3gFV+s5MatZEQqrscH1+YsOQamzjb9yn+E=;
        b=V1lrvrPUdADI1HGVaBXddpq4xKLfJRW+c8szaqoyf75DTf1/N+hgyRofCRNm3iV2Qz
         HRtskD0vGj+ROiT23Ns8zchhz/upsCwhKN19IQOdzNdzk7aE/qrw80Cv1bYu9Zo7vZxv
         GcNym7cCHRnvFwTD36YBW0QWVk4e/vZxvflmFkLfxtURYUBBe3IxITzaaiWRO7FMUN2V
         yqHyYPOGPf4E0zNNsn1pinVaS64VxRbGYWidnGDA+vkWAtyWMf7ZVzlFyBSGD6yMzjmP
         +/05JvdvtPnJwgW2Pigd0LcknhpbgiY5QeJlgEtQOSeXumMr/b6VYDBjbtm7X9fKKSWs
         SR9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796384605; x=1796989405;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QWtCkcfeR3gFV+s5MatZEQqrscH1+YsOQamzjb9yn+E=;
        b=N28jyV3itCCB064HJa4b/eErqlTgvj/clRtXbxg7FXvPKPpvfgNfISTqMLgH1xewhu
         aDSidMd4EXuePlAfOGMOMo7sIKm1zjsYIulbmQtwapgxkPQ8fTo3d9E3VTGO4czM5+7C
         KUQolIxqaCs0+d1p1Ytens+nmzx2B5NQkcDT7g35G69RHUB2UQR2huY3zIfMqlKlH2qn
         +5Tt/O0MxvbRFBQbEziXQUZvHT6Cq3zMYPhUWrl07Ukpp+XXjJQMwwYdJtoJQVm/LU51
         skWhxv7gMCB9FWN0Yy5N6ISqGtHFqqIeXJKX6UJ1Nm22MT+qDLdazt3roG/pVVuy6wlC
         uVng==
X-Forwarded-Encrypted: i=1; AL+hErHGxMc++XCtnumPw3BXfnAO3mHzQCVnD9hO1l25hBb2KH5YoVi9KRLgXbxQSOwwFLzC6dyFQC2yxqWSR2JRRg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8Z8NwFXyM8GSmgHkG5qskYYtVS7bqm1iyHLIHe5GIONcZy3oHq
	eOj5r3bEl+wgGdVUjaQX227RR9EErU4DldeRghn4eUabHAuZMjY4hd6EufpLaDvaz3u3WuwkkXE
	QHYePPPSlgmOpgh7+HqrBSFpOEhgSYeASDRD5amBf
X-Gm-Gg: AZFdTZdFd91Z8rq0tW0G9kPlPFsLjOiB/8djnrjhHQ9p9X1GJvzhkFHEa9aOegsBNRf
	+WxHrs1QGH9VGfHpj3GNSdr+pPBIAcqXEEFAVgA62b5bjPUs38NqFqvarsdNPw7KD/Oz9ITcQGE
	EppZkfCofbI42HNX/JEbjpMldmhFtdkMRFPrJSVo7HzQFtStDouFecW3Y3ulN0jCD9YtvvDhh0B
	UTFPn6P8s4gqyhQlGIqZ31EGpEEyTxVyPZxj3fI3ftPbVegsRDmazN9SWeJU897BVk3dibHepnu
	TomY9g5011/zlOThYc1ZSMujguL5JxkA4VWgmUSFzw2id1/IozU3X8sdCidHbmAQk1vDcvmlJdN
	d7TLuyEhPr206fNeDly+lrAME0+VgeLg7Par9oHcRdpgMaEN8K1JDX7gNp1CNLBoH9SPgQpCtVs
	zvYdSSx7LDLsmZ3KAdDZrZTI83isuBRbfBnpUu9Aqr/Iqy
X-Received: by 2002:a05:600c:c08b:b0:4bb:7033:de79 with SMTP id
 5b1f17b1804b1-4bbeb8d11b9mr21268165e9.35.1796384604636; Fri, 04 Dec 2026
 03:43:24 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-rust-drm-gem-shmem-imported-sgt-v3-0-8ca393e83e20@jannau.net>
 <20261203-rust-drm-gem-shmem-imported-sgt-v3-3-8ca393e83e20@jannau.net>
In-Reply-To: <20261203-rust-drm-gem-shmem-imported-sgt-v3-3-8ca393e83e20@jannau.net>
From: Alice Ryhl <aliceryhl@google.com>
Date: Fri, 4 Dec 2026 12:43:12 +0100
X-Gm-Features: Aa3M54oqfQdsw2ZS4sEcrCRr0IeVP3OgDpC9EKWU7CJ3Jz75yYjZS69MzhaMB9M
Message-ID: <CAH5fLgisvG2_yS5yf5msA3x3+cg7PBmNuthQ5AL7Ke7XAE58+A@mail.gmail.com>
Subject: Re: [PATCH v3 3/5] rust: drm: gem: shmem: Implement
 prime_import_sg_table callback
To: Janne Grunau <j@jannau.net>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Sami Tolvanen <samitolvanen@google.com>, Lyude Paul <lyude@redhat.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	nova-gpu@lists.linux.dev, stable+noautosel@kernel.org, 
	Deborah Brouwer <deborah.brouwer@collabora.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 11:14=E2=80=AFAM Janne Grunau <j@jannau.net> wrote:
>
> The C drm_gem_shmem_prime_import_sg_table() helper function uses
> `__drm_gem_shmem_create()` to create shmem objects. In the absence of a
> `gem_create_object` callback this allocates just a `struct
> drm_gem_shmem_object` resulting in buffer overflows when using it as
> Rust `Object<t>`.
> Implementing the `gem_create_object` callback for RUST DRM drivers is
> not sufficient as `__drm_gem_shmem_create()` uses `kfree(obj)` in error
> paths. This is unsound if the DriverObject contains fields with
> non-trivial `Drop` implementations as noted in [1].
>
> Imported BOs have no userspace creation arguments, so extend
> `DriverObject` with a `create_imported(dev, size)` constructor and
> implement it for Tyr's `BoData`, Nova, and the in-tree KUnit driver.
>
> Tested with the asahi downstream driver.
>
> Link: https://lore.kernel.org/rust-for-linux/20261118114102.490384-1-alic=
eryhl@google.com/ [1]
> Fixes: 80df573af9ef ("rust: drm: gem: shmem: Add DRM shmem helper abstrac=
tion")
> Cc: stable+noautosel@kernel.org # no in tree users
> Suggested-by: Alice Ryhl <aliceryhl@google.com>
> Co-developed-by: Sami Tolvanen <samitolvanen@google.com>
> Signed-off-by: Sami Tolvanen <samitolvanen@google.com>
> Tested-by: Deborah Brouwer <deborah.brouwer@collabora.com>
> Signed-off-by: Janne Grunau <j@jannau.net>

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
