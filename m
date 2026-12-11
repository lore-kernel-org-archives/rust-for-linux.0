Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993565;
	b=CEjbtqwlLuxfs6s4YRhZReeOjmmfY6eQOUh04XUFHd6x38LfF3M1+8PgCQiWvddudPwb
	 DjinCbrg3N1i/1rzFZ/HLbuuzKeCkyn+mfHdnN+QIrzAVWlLLO2C+qAvyu1NnykX1dAo/
	 PbPoSw6YTp1EdYTTYjV2hTGkfcUSSamai/2JLXwhzdtcRI5Nh4iWJU4cm8umZ79Lr+P0E
	 +MaGXdBhSiuTn1SB2a/dpksUXgfT7NlU1MMdnyw7PiZpToAm119IuqATcfHBzVykE8yvK
	 Z/G86zCHRiAL3u4jVEfXaVXOc7m7Hb685G1a3fQL9kw5TOpiaExnEm53bAsPoZUnSsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993565;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9928bzY7QAy7U4bnv5aNWtnDMnh/zgRWiruO/F9tb1E=;
	b=C9sgsD4fu7M+28KbpJ1t5Z5T9VQgilGkQl0kj7EZNF/uDIog+EjwBAzTk6K10WIQQeA9
	 0tNo/J3NIYjynw5+qq8RJCyBLnkW+7BgkbJdzkOp38BUwfpXrDXkOciO5Y8HfPx4yCqLL
	 yO0gI0IPJYK8/Vbe4ZV0ep2yXP7EqPoKcqrOrjOegaGQLd8X/ijfjfm7O/smEshrXbscg
	 wgukeIMq6n4kf0Z9A1tW7ZFVM6ySR82Bf0qnjymuqmDeQIwRF7jr0GrIUOgtiUzblP7B3
	 jMXwD7FUmWgCxs02kh2uFJGWtYKmr/W8mg+tr/AN3q2CGE5acV/KADKgStKrUgfkndw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l4kG5cX3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE47E606A31A;
	Fri, 11 Dec 2026 12:52:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l4kG5cX3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AD6B1F0093B;
	Fri, 11 Dec 2026 12:52:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796993564;
	bh=9928bzY7QAy7U4bnv5aNWtnDMnh/zgRWiruO/F9tb1E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l4kG5cX3SQ6ZWyoHS39do20xcFTi8XuMtw1EjEnRb2x0X4bnfIXJB/AfMexNw1tt3
	 q6hhYfRxzgIb1CYUx42ohuYHFKgo+4iCO9KSsDK+daxKO47x8x3NAot/2M15VmtrG/
	 +RCWNfwbVr9dWeDB9LQAm+vExbSyiqlc/y67R9dXwSf2jCWPkFgNf5iA3diMuXAtS9
	 Oe5mM1+01ouefsRXGgVXXLNtqNegVdH7zwnuvEpFXMIWjCfR5Y3zaFk+Pqy+Lyyifa
	 GmFpDrFnwHmX3A8Qb0m2feGf567CS7z29fkzuXrJu3qzCW2jHJ6oQUPmyOvn/9eFUp
	 Z9UUAHaKbB6aA==
From: Miguel Ojeda <ojeda@kernel.org>
To: acourbot@nvidia.com
Cc: a.hindborg@kernel.org,
	aliceryhl@google.com,
	bjorn3_gh@protonmail.com,
	boqun@kernel.org,
	broonie@kernel.org,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	gary@garyguo.net,
	linux-kernel@vger.kernel.org,
	lossin@kernel.org,
	ojeda@kernel.org,
	rust-for-linux@vger.kernel.org,
	tamird@kernel.org,
	tmgross@umich.edu,
	work@onurozkan.dev,
	yury.norov@gmail.com
Subject: Re: [PATCH] MAINTAINERS: add tree for the Rust num module
Date: Fri, 11 Dec 2026 13:52:31 +0100
Message-ID: <20261211125231.67831-1-ojeda@kernel.org>
In-Reply-To: <20261211-num-tree-v1-1-1279b0f807f7@nvidia.com>
References: <20261211-num-tree-v1-1-1279b0f807f7@nvidia.com>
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

On Fri, 11 Dec 2026 09:56:37 +0900 Alexandre Courbot <acourbot@nvidia.com> wrote:
>
> The `num` module now has its own tree.
>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>

Applied to `rust-next` -- thanks!

Cheers,
Miguel
