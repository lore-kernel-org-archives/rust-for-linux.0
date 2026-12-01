Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796159934;
	b=bLQfNPJH1EbQHdIYJU4iyEG/qiNavSDPaxrlcgI+406THHLhLhX2KnrUg/YlqJBc0h9t
	 ZOWH0YghEbwlQN2tLgFwkMzM/lhaqx6B1WM3atkPgHpV2kgEDDYGoaA1rBQMNYXV+7MOt
	 51CffCwrxnNPZ1gKxmPhgdfkhofj9SbK2hucvgfsZoc/C2amr7bDt/8nx22+4vvtmYDRb
	 fQKutHnvPC3Jv5OldLd2HUB8Q7ByDdVKF0O7GCub7hnw7SMGIl7wwp7udhZet6Gj1AXiP
	 +N6RS7IlxESh7RD0XbQF1mI00ZgryzkS0XDPzh2ikgej32+k9fFahl6jxHqTcvxOeGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159934;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LRd5LVQ7KPKGGjHe5c9lZSlqHUNvI/irlw+CnF+c5Lk=;
	b=F8fSR0LRYdXqS30Ki7b6sVpcEJOrXb3nuBxff24z5NN+krXcFX8oVtcsXUtHcGq2w6wP
	 7H0PJnoaAS5YV8CC9OqVtESNpD1UPZm1vfZhVYzpxDzOavsSkFiRrcpooQGhPRUApdlOv
	 PNJb7PKe610AcVFaWplg+8UACKMHDU0SIEecGCyJ3sJ4oJ63cWVuOhTd23xQ+fsLn7rky
	 m6Wzl8y/R3oCVgur8E7f+Kw0YYbyJZfHTB9OQJ2a3mvY7nyf5uW0ZqO+u4J5jXVGogLvs
	 zNVhCQx11MI91AritoNWEePLBGzD0ssAbilGL8PBEi9k2D0FR05gnI7yuxDYL6vI6hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ReddFqBI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA8B606A31A;
	Tue,  1 Dec 2026 21:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ReddFqBI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7704B1F00893;
	Tue,  1 Dec 2026 21:18:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796159933;
	bh=LRd5LVQ7KPKGGjHe5c9lZSlqHUNvI/irlw+CnF+c5Lk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ReddFqBIrMgU8nwD372HcFQ5eODEgnul3+ElY7F1WerOVmA6lGSKtke68Ttt/rR2u
	 2oTiJTYH0s/8vRUTvECBB8133dKMoFaOA5G79gqwc9M6FQNzINWo2mWpx4Xl5CpB+u
	 Sz4/mxgDgFfzJV9EAzjU/ISLOVKZFN2XB18f0JZzLap7n1shlNk3ZXdDDmcOQ7wfKH
	 X1W/PdICrFzHNZD7eCrvXxGxspn7e3BzFZ4BKW1hxnR62Ef+BdEoKkabKOjgpNx2tR
	 JG27AVuUdtdzW6svazdSjroD4W8rn1TvLlQxSuqgjJe7ZprK9lt+4J0maBdF/SvhAy
	 V/KedPHuxg/Dw==
From: Miguel Ojeda <ojeda@kernel.org>
To: acourbot@nvidia.com
Cc: a.hindborg@kernel.org,
	airlied@gmail.com,
	aliceryhl@google.com,
	bjorn3_gh@protonmail.com,
	boqun@kernel.org,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	gary@garyguo.net,
	linux-kernel@vger.kernel.org,
	lossin@kernel.org,
	ojeda@kernel.org,
	rust-for-linux@vger.kernel.org,
	simona@ffwll.ch,
	tamird@kernel.org,
	tmgross@umich.edu,
	work@onurozkan.dev,
	yury.norov@gmail.com
Subject: Re: [PATCH] rust: bitfield: add conversions to Bounded of matching width
Date: Tue,  1 Dec 2026 22:18:40 +0100
Message-ID: <20261201211840.12778-1-ojeda@kernel.org>
In-Reply-To: <20261127-bitfield-conversions-v1-1-2f0b127c0857@nvidia.com>
References: <20261127-bitfield-conversions-v1-1-2f0b127c0857@nvidia.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, 27 Nov 2026 21:05:40 +0900 Alexandre Courbot <acourbot@nvidia.com> wrote:
>
> `From`/`Into` implementations already exist between a bitfield type and
> its storage type, but these are not enough to support nested bitfields,
> since every field is a `Bounded`. This resulted in some ad-hoc
> implementations to enable this kind of declaration:
>
>     bitfield! {
>         pub struct Version(u8) {
>             7:4 major;
>             3:0 minor;
>         }
>     }
>
>     bitfield! {
>         pub struct Id(u16) {
>             15:8 vendor;
>             7:0 version => Version;
>         }
>     }
>
> Generate these conversions automatically through the `bitfield!` macro,
> as these tend to be useful.
>
> Tyr had such ad-hoc implementations, so remove them to avoid conflicts.
>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>

Applied to `rust-next` -- thanks everyone!

Cheers,
Miguel
