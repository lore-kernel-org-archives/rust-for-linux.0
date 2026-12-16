Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426182;
	b=kmRznJFam7LGDmcHlwMkB20Bl5T9mrTWN/3Lj72YPDX/fUVyIBwsYZsAb0CcX6zE6iyf
	 2mB3A5viGQs3MbzyejbmBk9lbgpBIWWO+nVeVMeHONIGu/AdScxDUpeNWAhmnEcAWMoX5
	 Lx8hTGr2MEYnloU9bO2NTY4VH76RWKXZakCMOMf1NOd+EyqqTyIx2PZ8Wv8IROMwZqoFZ
	 qoPF2wgTvCvNulJcaoM26dcpVrF0OMceNU70qycs6vVLxBp1m5Dqc1hzek6EtimNdPotR
	 fFB6RRFCgyOyfWmzzdjTWV0lyM4j4UqOACm4bv+N4bITqWUpuPskdbaN/omfSnbwNMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426182;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-Patch-Reply:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cP0WpQI8snV1ZeGlyxOKCJLjJhT4uwhk1wbzKX9DopU=;
	b=BwiZMQ/FobODFgXHL9vY9Ya4puomC9RuX8GyJ1GjE8jIc66V5qd6QSxfWZzNG45gFOYs
	 +MNSkOIYKl1sHlkQbOl927qokT0gpqUPJDVZKr7X4sM0XxXXBtrolxZT39E68v7XUiiRg
	 2/7J8uiVbIPjNGdUcmR6ifVNIlekdBiLei5d5YDPzjo4539oypUkMRQ5vHMamD941KGfA
	 A2dfWCexvuqQ0S5pG6dn6+eGgcqyjxpYwtp254VJOmQd+RY9r0hVl6V/YpXqva9Vfgj0Y
	 EFD5tQVo93oNrTXFjP25L/2E8ACf7pyuuVSppzhDJt0pkZsubZCtn9uMkavdhEXLZYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iYdLpvYM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB1B5606A320;
	Wed, 16 Dec 2026 13:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iYdLpvYM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89E211F00936;
	Wed, 16 Dec 2026 13:02:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797426181;
	bh=cP0WpQI8snV1ZeGlyxOKCJLjJhT4uwhk1wbzKX9DopU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iYdLpvYM0rC27xaeVj9BkPzOcLMmuKa5xhhk9xGas6Sfo8xCfiyxw+Alw4MzXT167
	 gPPhJ6PKlwHXnZFcUEUdT/5aQJDk1gf4GQt581R3QuIV+5l29KhS1s2iQMvmK2CgRu
	 ek14nCV1R1fHkquB7cK6vgcdK89o9ziRLdLVT0sMkHhb/i63wpCKUBfIvALX3OfKi9
	 A5S/8Lt0SKa5oO5MxdNwGtgu5ST+BFb0hldA/l1EJqf5U4KsMNCjuaPz8iXjrTCrkL
	 xozFNSdEI9jg7SPn00Q9STfpUpH2Khpt1NPx3NilxTIVKRoh5Id8sNRnlN5sq/NIAS
	 JHIUxO6al7x+Q==
From: Danilo Krummrich <dakr@kernel.org>
To: Adam Elkerkouri <adamelkerkouri@protonmail.com>
Cc: Danilo Krummrich <dakr@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Alice Ryhl <aliceryhl@google.com>,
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
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	nova-gpu@lists.linux.dev,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Subject: Re: [PATCH] gpu: nova-core: fwsec: use zerocopy instead of transmute::FromBytes
Date: Wed, 16 Dec 2026 14:02:53 +0100
Message-ID: <20261216130253.3036781-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213-nova-fwsec-zerocopy-v1-1-f0ec32ca3506@protonmail.com>
References: <20261213-nova-fwsec-zerocopy-v1-1-f0ec32ca3506@protonmail.com>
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

On Sun, 13 Dec 2026 23:28:53 -0500, Adam Elkerkouri wrote:
> [PATCH] gpu: nova-core: fwsec: use zerocopy instead of transmute::FromBytes

Applied, thanks!

  Branch: drm-rust-next
  Tree:   https://gitlab.freedesktop.org/drm/rust/kernel.git

[1/1] gpu: nova-core: fwsec: use zerocopy instead of transmute::FromBytes
      commit: 82eec08ca036

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for the upcoming merge window for the next major kernel
release.
