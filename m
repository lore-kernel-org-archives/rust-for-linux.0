Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759836;
	b=UdjM1RZid6IGN0Zfhw8fGt8lX8sBXBEk22RsFifmiI1/+6uGvK/tlD3CovAsU1TT4CtJ
	 u7ioRR/T4zW+X6pr4VnnW0bVMaiAVNtQCuYu4ou9mBiv6RKJWqXVrRQXk0w+Z72dO32/b
	 OiZv8+rA//3vyuKOw2zn7/ndS6ifL4VaS41hl+HfMXxGY5GXDnWiOYdbRWChXiJb4igmM
	 COb+U3U0wobgj6527b8vd9bNuPhBB5WVWlXjhscBi1aQtARnxVSQARUFUjgb4HdK5pfxQ
	 pC1dBxdilQ0ckv7l5UZFpJnJ7NG+Aprxez0tLp0My0fb4oVlG2ZqRykBMir9MMYhsCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759836;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:From:Subject:Cc:To:References:
	 In-Reply-To;
	bh=CcKUl4FPako/ay9231lBx3k80cBHeAmUokiGO8WXoag=;
	b=mOcaqObe+lDZIR/ed+Ly3MA6s70wAzote4/CR8+5r48bmkKgSuqtmUOfj6JIIWkx9izL
	 U3Hum2aHCd5GsRh2J/GCfN4lCM2Hwe6C82ZlCFtf71seQWbB4tDs6yHmLRLUIpmesEvO/
	 UjFTRzMBxMSrNBP/xbP1ElaY7slFrVWvn5w4RxqVvdFfLARjg3ZPQpeV67oz7oAJkFBSR
	 jhGp3JH8gXlY8DEH4R9Bh/Fy82N6rNF2RBE1qqGSh4mB5YHhZaFvBvWV2IuuAYH4uLWGh
	 Djh/7b5EWrwwpnGOphOhxjo1kITiOgrDftJExpQb1hNI7igAESozQybAwWYnkhGmfYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvXQppuH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46DCF606A31D;
	Tue,  8 Dec 2026 19:57:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvXQppuH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D46D1F0092B;
	Tue,  8 Dec 2026 19:57:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796759835;
	bh=CcKUl4FPako/ay9231lBx3k80cBHeAmUokiGO8WXoag=;
	h=Date:From:Subject:Cc:To:References:In-Reply-To;
	b=YvXQppuHM21EBipDBoPrdHs13wB1nbpy5us8BkrwL40zWZFr9akBv+skEyeaxqwCA
	 FnEbAsd/IhpRRSwrQCH/DMKgSNCvJsiiTHDp+bMe6d+ovYoOePU6hcvcWcDhZFcG9A
	 4ukyqvViTu9kFlaJ1a4n33PqeXZoZ3CtI7NUbs9RvLMBo1Cwtv8ZrPKqk4VE2jmBfo
	 UByOx4o0EIYEZ6qs9Kh3Yg9xLL0XientgG3cRQLBK0yVUjqhXMzIBfeigdV/EOYS/J
	 l7+7Db4jRF+fgkGRX/oFdVJVMMI0y+pHGKsVTyoXfMbgGHsNxmP1Z0rhNT4PxCXYEl
	 D+rsVWNLAScEg==
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 20:57:09 +0100
Message-Id: <DNFM7AMFETGP.1MGCJG38BFAA3@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH v2] rust: bitfield: implement compile-time bitfield!
 overlap check
Cc: "Alexandre Courbot" <acourbot@nvidia.com>, "Boming Kong"
 <michaelkongboming@gmail.com>, "Yury Norov" <ynorov@nvidia.com>,
 <rust-for-linux@vger.kernel.org>, <ojeda@kernel.org>, <gary@garyguo.net>,
 "Alice Ryhl" <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>,
 "Simona Vetter" <simona@ffwll.ch>, "Yury Norov" <yury.norov@gmail.com>,
 "Boqun Feng" <boqun@kernel.org>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein"
 <tamird@kernel.org>, =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Jakub Kicinski"
 <kuba@kernel.org>, "Alex Deucher" <alexander.deucher@amd.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Jens Axboe" <axboe@kernel.dk>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>
To: "Miguel Ojeda" <miguel.ojeda.sandonis@gmail.com>
References: <20261204034830.117532-1-michaelkongboming@gmail.com>
 <axQVXbwbR-U8aMIp@yury>
 <CAPmuOwBgk9Nkvxw=oHfr9zXwzS3NWSNvSM6_5G-Q9Ji6w6D2uQ@mail.gmail.com>
 <DNFF0QTH8LDF.19U1486HZMO7R@nvidia.com>
 <CANiq72nu9aMzB887LM+vvnVhmtXCUn8NYA2n=TMdTD8_kji=zg@mail.gmail.com>
In-Reply-To: <CANiq72nu9aMzB887LM+vvnVhmtXCUn8NYA2n=TMdTD8_kji=zg@mail.gmail.com>

On Tue Dec 8, 2026 at 4:20 PM CET, Miguel Ojeda wrote:
> On Tue, Dec 8, 2026 at 3:19=E2=80=AFPM Alexandre Courbot <acourbot@nvidia=
.com> wrote:
>>
>> In practice, we currently have 2 structs with embeddings out of 234
>> bitfields/registers in the code, and zero pure overlaps.
>
> Agreed, if those are the numbers, then both should be tagged.

+1, it is good to catch those subtleties and be explicit about it when it i=
s
intentional.

If it actually turns out to be a burden, we can always drop it.

Thanks,
Danilo
