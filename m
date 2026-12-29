Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554140;
	b=0TzVT826cRf2nDjYlx3p6Iad3Xanw4+CIBEjNSsharHSRpL3QCqLkH1djrywph1BHbi1
	 TcGc/vkEhTidERh/X6ZKBax0vKqKp4xUu+azEtXA+nc4JmhZe0GPpZPQHkLJbL2aniTc7
	 FfvmQGgokPQxSNMdcwWIfEpy48uQqLvTIYtie6iDuZDQuIMcKoMKI2KKYMS14TU4jA2Ac
	 dssNykfMSnDHAn9hyP9V6WDsHJWJ1u+ztAARfIq7d1qccbbi7b2J4jE7bfgk5xFtUAW0U
	 0FCjTvH6vW0M6lsGZEjRtV4dvM1dnfUlWTwtO8OJ4pdWZg0uFWr2B5+CHxwofybAYSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554140;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=M/5fvty3J7Topjrop+2M2T9ooJEwRFGYCBV60SZ0Nhw=;
	b=ojKwChlCIIS9gYjNdBVOaID6AqvKOQk3YWLcRS6dd1Cn9TDQe90t1fTMOo3U51oQ4jlG
	 pbzaoxSPN/cZ5M784RCXD15YoWxACbS+VkiRiA+jhStVF0PbzYbrh8JX/VKimHBllC1I2
	 kgvAO0u3gLJ6o9dFQt91SS6lGTiT32bHyi9PvGxt5JIwfdcFiT3N1QDwnHYKtGd52Awm+
	 VBjzpYF3bf0lGe7F+cgYInaMlh+cZlFy/0CVXHMpgAwm1qy2Ung+7b3W1vQ67lhwm26fv
	 akEseiIGPuc3bnlpubQcE9qIHTPArU3oU5FeCr+k3CqWD5TvSgzYB9RukbUMQ6HhnFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hiaePOvT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE6D7606A31F;
	Tue, 29 Dec 2026 14:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hiaePOvT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F2661F000D9;
	Tue, 29 Dec 2026 14:22:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798554140;
	bh=M/5fvty3J7Topjrop+2M2T9ooJEwRFGYCBV60SZ0Nhw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=hiaePOvTeSDISD/ISzB2qJd8DLJOSOZm3+OlyPnxlCBXPJsJ1zwHjiYB0T9YWiV5E
	 KSKKv4PyhHYBhvm7TKm0vao9D8WJp2maB6k7mkqrstdZ4YY7q5LeARERxRSpfvYoRw
	 V52WYt2prmVGYcYi/5vntpH1jzitZVtn3hgfVXwhUHbt1NecKj5EvRj67HI4YhskUa
	 ZV0yPQ7z0c1pCSNf9AhL50vWlGzUU1chJzj3Nfxqx7zvp931xke6NQDqTL8c2FYFLD
	 1BqlwtpLtrJ6hQzZMEkPGNLsH6+EVi/Nw3S19joCFpGpVbjjLf5bLymwvGJwWO/GBx
	 WJwZta9fT8iUg==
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
Subject: Re: [PATCH 0/3] rust: drm: gem: add mmap() hook
From: Daniel Almeida <daniel.almeida@kernel.org>
To: Deborah Brouwer <deborah.brouwer@collabora.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ke Sun <sunke@kylinos.cn>, 
 Alvin Sun <alvin.sun@linux.dev>, Sami Tolvanen <samitolvanen@google.com>
In-Reply-To: <20261223-b4-mmap_callback-v1-0-b20e6c9e5943@collabora.com>
References: <20261223-b4-mmap_callback-v1-0-b20e6c9e5943@collabora.com>
Date: Tue, 29 Dec 2026 11:21:55 -0300
Message-Id: <179855411590.399687.1166042224090251018.b4-review@b4>
X-Mailer: b4 0.15.2

On Wed, 23 Dec 2026 17:28:47 -0700, Deborah Brouwer <deborah.brouwer@collabora.com> wrote:

Hi Deb, thanks for this.

A couple of small nits, but otherwise good to go from my perspective.

Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>

-- 
Best,
Daniel

