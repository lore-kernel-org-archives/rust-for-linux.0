Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796430991;
	b=4Sv3uEymq4RoBwc8kKmA7qn6oLmXGNT0NUVJh+OPZKA7zQaxMlPu5YupA6b4uJ5sXaRQ
	 QQ1bi3eky3x/JU3daK7Fafun3Bgv+oyVn9pvnD5dkD1jdkd6YiDqyoknL7DghlHzSXfgJ
	 2knDBVZQUWBTCwRgT53ys3Tj70xKxAng3er3oihovVXrRtPcqYbPwlSIBuqEz1za2Yta0
	 H02lKUinLF3oVil7la4XPQ1ilW6GD3StVmAjaR2IyI9zPRHLa1T5T9DNCHpjdJCX7vsXB
	 oW1NuEHds99givQpC9UAZ8WipLq9CiV73ZVfc0ZPLJcR5aZO5ViBDq2maK5g9RSF/ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796430991;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-Patch-Reply:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zv6taD+H1XaW9+jciGS4G6PyJajef+WvGTmIYUZ3MtU=;
	b=ndoZaM1G1j0abGm0sNY7VBlyLOuNebjh8GzIyddL3tWcfdlOkpDENPeq9tO4Gdycng38
	 0jlimsjg27djvANsf+9Eo1cA9AY43phUsTwzb8hRgh8Fimj1nbaNzWobeDJG6yXv9VLcq
	 rB5QNfyOsYUtRh0gwZNBDg+P5PoVAjA2nraEE5/PC2zQ4jhS2EvzAm7HuIc+SwMDC1p6s
	 PsbAuV9RGEsl1zHrl9gHcEg8XoVjqvuM1rI5fW7tf/ekHChI7EP7+aKgf1zibEZMQ591+
	 sF5viC28E7rOdQ+UnkMixDQL7jykQua6xQp3AauVZIbkjBjkkOk5gX8z18Szdjdgb5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=itQLriUD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03738606A322;
	Sat,  5 Dec 2026 00:36:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=itQLriUD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1217C1F0092B;
	Sat,  5 Dec 2026 00:36:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796430990;
	bh=zv6taD+H1XaW9+jciGS4G6PyJajef+WvGTmIYUZ3MtU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=itQLriUD6obBE+rIZEo294z6YjLwBiFmOhIa7enraT2ksqMXRFunpR+ACePm/3Jy/
	 WYfmJaPaOy96Sqiub9u1cXd2bR1x+gDvqiJnnjNk4AqbzRb/wAoex9Qq9R74Pg+39E
	 mtyIW2KUlHgvoQ/lLFUJ4Y8SPTtFDH6PxkvfDi89RoCAgReGA8xcsveG1EdL2cFprr
	 C1hGp88+P3zjjqx2g2fPW7NQQPWJInnpV83PPHGhrocdnVB9VSf4d6jAfl2JFLKamO
	 PLCQz+RbDrp6+Wzv3ssEbuUUw0O5p6Or9clgLFqTjn8KI6AjclkBRaaS8dZTCx9RPF
	 T7Uq+YgfuDwMw==
From: Danilo Krummrich <dakr@kernel.org>
To: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
Cc: rust-for-linux@vger.kernel.org,
	nova-gpu@lists.linux.dev,
	dri-devel@lists.freedesktop.org,
	Danilo Krummrich <dakr@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Alexandre Courbot <acourbot@nvidia.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>
Subject: Re: [PATCH] gpu: nova-core: firmware: use ENODATA for empty TLV values
Date: Sat,  5 Dec 2026 01:36:23 +0100
Message-ID: <20261205003623.3803219-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202085352.74465-1-mbkchelofficialdev@gmail.com>
References: <20261202085352.74465-1-mbkchelofficialdev@gmail.com>
X-Patch-Reply: applied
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

On Wed,  2 Dec 2026 10:53:52 +0200, Ivan Tverdokhleb wrote:
> [PATCH] gpu: nova-core: firmware: use ENODATA for empty TLV values

Applied, thanks!

  Branch: drm-rust-next
  Tree:   https://gitlab.freedesktop.org/drm/rust/kernel.git

[1/1] gpu: nova-core: firmware: use ENODATA for empty TLV values
      commit: 34cd87656cc8

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for the upcoming merge window for the next major kernel
release.
