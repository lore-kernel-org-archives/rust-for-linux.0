Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143592;
	b=IEOIVGzrXh+/U5iX0+Vcs4sBT69CV3Yu5Ta1nNn7tbQui/ZA6Q9RLR6bgexQDdkSRKJM
	 CeHiaya5+V6eInU8r1wD7hSGMVLgL5C1r4t9L74UzsopDG2kkI82QhOy9pYXIM9qmKcwJ
	 tzV4TCVQkR9eGlnCAiTZvJa1o8RXJM+c57nfK1Lb26RZ8ZksHP1V2N7YTCZh/A+qWfgYs
	 T4VgPp1+ahdyaodzBKD9QhEdaXQ8ZfycukwcCn6at3MoOLUA50/5F0dcyqQo/xrt1wOyz
	 n1f3EBxyioaIV85JXR48L1BpqwWMk6GT0TQb430Rh0sPQxwJVSRUGA4Er6TRFFYPAeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=V3yCkJAKHqJiLL5Ncc4jZqgIG6VD1gHcB9VRGNfYkvw=;
	b=yQhqna/AopNafrYKUoHgw2HcvCbqgUFOGkLqTc5+Os2AQOG2sJ7Mjzljf8uDYIAJabnz
	 RKLGGaY/gHsv9DR00qDUpsZceStR9Jz6CdzgeiArfFUCLVNFCugSNTRuMsHccsrDAc1rC
	 UJdMHWVp+ts6UqSvsDbpuKj+GyMz++3R1j+uS4yfx7HRihikZpmpJZ0oVseEGE7E91hTU
	 D5NBuHW2Wxju3nbDMRMY3N796dAY2PH9K7yJNBJ9RugbFSdquXmGpigEvvy1bzw/jdXr8
	 HfwKo+YySB8gpeDrN1+jbHxT6oebMqx5NnbQ0VKWbyBn//vYYuxCW6vHhdFW/X5WhAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJ0ZdLRI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61F4B606A322
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 16:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61F4B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJ0ZdLRI
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3ab1e5a01a1so8925691fa.2
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 08:46:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796143591; cv=none;
        d=google.com; s=arc-20260327;
        b=qnA6yhaRbR23e25JAnNgwQlwNXmI9mVjEvAVY2kfTGFJcUCJI5Eo3UgCn+AxWgMWPC
         /vWBQzoZJ8F6EOWgSS+s+vQWg2TCi9mRxUUE/Vt9nWJc3hKEXogxJBdZq6SIyz86iQxH
         QkO5IdjuhLVAyVDbVp1TbnhHNiHuP0JumIyuE9EqNfW+Px6ERf40Fi7LHBQlFsexsVU/
         ydii9iFCjagJAq7C65j7m2SKdlTt1pbyCW3ZwRywcDS0pT47fShIpe5EyEvyQxDdEjmy
         bXJXNY2c8t453fFFgbfTapzE/Yv9DQY2mGCAr7QgMM8PnzC/fYAHRBR2IdR8BbsoDJXS
         QBxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=V3yCkJAKHqJiLL5Ncc4jZqgIG6VD1gHcB9VRGNfYkvw=;
        fh=5TMjhMvlC/2GRBf2kEQETAD4+1Yvf3dNPKLJwg0wX74=;
        b=UIfFciTWFvMAYSB+8zfg+lGBMNMiMe/RTpZ6kkt5mpoFvKWpcfncXq7CgrGTji5vAZ
         4fvegvnglBNfM7a2n6ISzRH9k28uRrE4KTzMD7Y/ips+57pCD+o1HyZ49Sh18FXOya/f
         1mPRMF2LSZoHRXyO80B3Swre+ktYlrNwwV8rRSfKckGFuAQwcTVk6ESb8+avZPLd2l0L
         RBL7U9Lau2hv5N9N7nzk/OL/8iBcxWaUFUcRspnroJ+2w66QKZF2zyVy+dWVDkpNhlpa
         zGTKV5s+JhqtG6gVVpu2KyllxIz0LdmIjSQzmdHq8Size1gDLskFsMfSnRB5c8WOCao4
         gZIQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796143591; x=1796748391; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V3yCkJAKHqJiLL5Ncc4jZqgIG6VD1gHcB9VRGNfYkvw=;
        b=JJ0ZdLRI8vFo2vbTeadBFhIc0W96YHk7r0r4xvGZhKbpGEC01hMQIH0vb1PW289Vq0
         ZcIoxWmfWb9y9THboGkfguBiu2FN+irUwxcrK6OdKw8ket740zgxa0oBYs3Kw42lmhgm
         HsCh9FhsslNYLjd6DAmKRwlVqypHZa+0PV6WgPH5/yKiWg5nuuJk7WmeJzZkly08LpRO
         uFoSUvp0rwdFs2QvU3bjJ3iVGQeUAof1IbxCOawQIciEHSQaJhDPYiGEYURGLg4v0wtI
         qWnny+G/Pktg18k38KRSV94dO6+fccn04HL2qpg5f3EJ+D9Y2BwcLVus5faZt7GEJjR2
         O8zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143591; x=1796748391;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V3yCkJAKHqJiLL5Ncc4jZqgIG6VD1gHcB9VRGNfYkvw=;
        b=iQw3cArkuSschFMLObIGL2Htxn3Upi0bXVhLnxWRWq7Lt0LSekfbdJfC7cESz6SIpR
         xY9FFiQnRGi7P2EhLVcFplKeOG8DA81jEN8G1dMiIT50MvbPe0M5PEbarwPrWqqf+aXL
         59Z/FyIBNPusALIC7Gc1LXEX4ACG88MZ1g94oTsQ8GYvntnUiviBMTQ8NzF7S+E+Okur
         MWKYchAfGtpv87yMQ8oRlrJjOEo7qmEO+ZfXoRg6vyIyIKDjyk48hM9MQBxEXC71uEDD
         BjgB6xYEYWbSEOyZXZ4uaaA/Tlzyup8/JQ4NegsPBXS0qel5G0+hXEY2/avxoRX1ndq5
         +epA==
X-Forwarded-Encrypted: i=1; AL+hErGeO+YkAt2JVe3u6H2tPaDINMIau/l1YN17fEZm5l/Z0w/A+0oVk8GWYUryvpxsYud0RAUDwYNEkgUK3jKUMg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9cO6DnyG2NF7rRjVLzmksvDlCZhR2fGKDCODNpYLw72ZcZ+i//
	rsicOCgNkBim5hdoj/gf0xR7B9+ZtJ6FaJY7ivtnF7TaCMK7UGVQNQz9hoIHLkm7j4hFoD/Xjjc
	GqZsuvEnyRW8G/d7XlqGYfp2JN6UIIYZmmwoK
X-Gm-Gg: AZFdTZe5F32fnUhD5W+RnkUqxAXxfOpwoX0ahqtf18FrN3gCp2SH/iCKdbJI23yT/HK
	IfE3i0yoqJ6F1RyaluLNN5d3iB6eOABVAobVAQz+JZMQcyHL/GQNbv590tRic22tc2l5fd/ytcb
	V2HL6T3PO/etbvZ65E3Lbp0IV6cgMr+NYGrgJcts1yHHem/9WLj6ptuNi4jkMzHB46ZPOlKLCnx
	Vg/rr21iF1fUaYQQe7R5DCMKGJuDEaJcE0Fs5Wz5sb2klpOYPNHDwzSYga6Tu6q5nGf0gCtPXgf
	hFu/wMkGHg4VLsYRnWRozzFzypwmSZOcsz+rIDAkOkONNBeySkzj0SAqiQ139+iuDR01x9Zm0lI
	yH9Nz9Y0z7k1oN2VTshpOm+XkX+DHhtfdcN1VeU9X3oXMsUEgBAUou4KtXX7CJuJu5vnA0zSWln
	32TosybE4Qkzj0S2s2WEm3ZzFewTpVeJimJOWwJyVnGTfjPGRS7RXMXxWBkIxPznYm5Z9legv4x
	3SxtDu3IWOTrSt8XBKMImqG1pJUeTghYsUDRFQtjEX+O0Kzc86xnJalugewNnSLRmPWitNqRUXl
	7b2yBUIawP3xmW1IxbE=
X-Received: by 2002:a05:6512:6313:b0:5c1:ac32:9904 with SMTP id
 2adb3069b0e04-5c1bc80e619mr12075464e87.3.1796143590373; Tue, 01 Dec 2026
 08:46:30 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-perf-rust-bindgen-drop-legacy-clang-v1-1-dafbf8d4d3df@gmail.com>
In-Reply-To: <20261125-perf-rust-bindgen-drop-legacy-clang-v1-1-dafbf8d4d3df@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 17:46:17 +0100
X-Gm-Features: Aa3M54oqdM93e_u9KveCQpIxVOInGJpHTFQX_c67NJjO7V-8Hl9B-CvS_eK6TqY
Message-ID: <CANiq72k+XG0F=Gs443eX-zv9N9U_zXKFxh+BDBZ3uE-UAUZ5uw@mail.gmail.com>
Subject: Re: [PATCH] kbuild: rust: drop the obsolete libclang stack-init probe
To: peder.bergan@gmail.com
Cc: Miguel Ojeda <ojeda@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
	rust-for-linux@vger.kernel.org, linux-kbuild@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 11:32=E2=80=AFAM Peder Bergan via B4 Relay
<devnull+peder.bergan.gmail.com@kernel.org> wrote:
>
> From: Peder Bergan <peder.bergan@gmail.com>
>
> For Rust-enabled GCC builds with CONFIG_INIT_STACK_ALL_ZERO, the Rust
> Makefile runs bindgen to check whether libclang needs the old enabler
> for -ftrivial-auto-var-init=3Dzero. LLVM 16 made the flag usable on its o=
wn,
> and the Rust toolchain check already requires libclang 17.0.1 or newer
> (18.0.0 on LoongArch).
>
> Drop the obsolete enabler and the bindgen invocation that selects it.
> On this rust-next base, median warm make prepare time fell from 0.72 s
> to 0.49 s over ten runs per version on x86-64 with GCC 16.2.1, libclang
> 23.1.5 and bindgen 0.73.2. For both GCC and Clang, the generated kernel,
> helper and UAPI bindings matched byte for byte before and after the
> change.
>
> Signed-off-by: Peder Bergan <peder.bergan@gmail.com>

Applied to `rust-next` -- thanks everyone!

Cheers,
Miguel
