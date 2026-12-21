Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864639;
	b=hxLpE/4cfeQiPVFnNXZ5RXzdtGmOFini7+XehUV25eIDzMd1nLBLkSrU+RlzivXVnUua
	 trF0B1Kf4IWWIpMlD+w/NrqgzYJfHoZ1ae7hgBo+rB8H6R0DsS0QoE6lOdgoSx0XPWl0h
	 yLU4R2xnmG0w8sA6/L2GKxYWoN4+qfkHqocF3LJPpCErIMua5yMXSeCZ39k2xsX3ma06o
	 SpdD6cth6bCYT+aVd7NReLwlVDeC4sclpdJfuSQ+u2qq+ZZiwRYqTmsG9rodozQC9SjGJ
	 jskIDrY08cd0D5dr/3Ia/zTthTsWa8saoj7fCPhmv6j/FhcvBnLr6cUQ3p6OO1LtL5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864639;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Q9EgfJSWeDQOyz7PfIR0Q3+NaPU/2qjyMG2hM5HN5WA=;
	b=pRZagCV2KhiZjBKST0uNBX5WFdK1BcbIPG9ado5G9byxtqymsl7BiAim5hYWZOvyMBGO
	 ZdaCBgV3lG63b/81FnJmKFxhMhzHAV8C9enxNYnMcF1lHdP+1hWtN5kAYE+7YnnBszGNE
	 NfFxrgLsc5Z1ndD/i3ZWQHWr9nna87tFA/9qc/FGqjb+boKs3CMVTkhYp7qQevvElXpiU
	 I7GUVdS+LyfqCOkROyB7rzoUDbHp2japi4VI7LYJ2ThYkE3E+wfyeXarfUrbuZjDMHA7j
	 wqYMZ2ACQ+p+xsYvpIESpy03aGhGqEPCjKOVYRJb7lIt005QjDcXsyMx/Ei2kFIbG+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PhBADkhc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63EAE606A336;
	Mon, 21 Dec 2026 14:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PhBADkhc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79C041F000D9;
	Mon, 21 Dec 2026 14:50:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797864639;
	bh=Q9EgfJSWeDQOyz7PfIR0Q3+NaPU/2qjyMG2hM5HN5WA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PhBADkhcljYy733ocFJ0VDlhPqxqF/bbYISzpfoz9Z5g9KLmfovcOc9DKo1pNGFkG
	 3p0+ekJwVe1Yo7QhpR+0RrRkyMnTLutT0cDwj8V9qiSgaiapPkeAM4c4H4TtYZjN0n
	 NsAM/Z1aJFxgnPZZf7Ew4xbJGMqTXjPYC5MzNeZBTHH5ItUa4Gm7kleGi3r1lMHuYF
	 zDUvMB2QXPUAm/O3NgTmbh/n4wq87Avnqx5kkTQ69Aj1C+THtyvF7Z6TmyW9OYF/nv
	 eVFfOa/aaDxpENYiwP996zzQSaFjQMXE+HBaRNltCeehpEbkyEkBbx8n7e1it20oVZ
	 flzplfwqvE1kA==
From: Miguel Ojeda <ojeda@kernel.org>
To: acourbot@nvidia.com
Cc: a.hindborg@kernel.org,
	abdiel.janulgue@gmail.com,
	airlied@gmail.com,
	aliceryhl@google.com,
	apopple@nvidia.com,
	bjorn3_gh@protonmail.com,
	boqun@kernel.org,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	driver-core@lists.linux.dev,
	ecourtney@nvidia.com,
	gary@garyguo.net,
	jhubbard@nvidia.com,
	linux-kernel@vger.kernel.org,
	lossin@kernel.org,
	nova-gpu@lists.linux.dev,
	ojeda@kernel.org,
	robin.murphy@arm.com,
	rust-for-linux@vger.kernel.org,
	simona@ffwll.ch,
	tamird@kernel.org,
	tmgross@umich.edu,
	ttabi@nvidia.com,
	work@onurozkan.dev,
	zhiw@nvidia.com,
	Joshua Liebow-Feeser <joshlf@google.com>,
	Jack Wrenn <jswrenn@google.com>
Subject: Re: [PATCH 3/8] gpu: nova-core: enable zerocopy_derive_union_into_bytes
Date: Mon, 21 Dec 2026 15:50:24 +0100
Message-ID: <20261221145024.26126-1-ojeda@kernel.org>
In-Reply-To: <20261221-b4-dma-zerocopy-v1-3-9d65b236783c@nvidia.com>
References: <20261221-b4-dma-zerocopy-v1-3-9d65b236783c@nvidia.com>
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

On Mon, 21 Dec 2026 12:30:07 +0900 Alexandre Courbot <acourbot@nvidia.com> wrote:
>
> Enabling `zerocopy_derive_union_into_bytes` is the only way to switch
> these types (and the code using them in Nova) to Zerocopy. The reason
> why it is not the default is that the rules for unions are not
> formalized yet, but it is believed to be sound on all current Rust
> toolchains, and is actually safer than manually implementing the traits
> since the derive macros at least statically ensure that the types have a
> safe layout (no padding and variants of equal size).

Cc'ing the `zerocopy` maintainers:

Cc: Joshua Liebow-Feeser <joshlf@google.com>
Cc: Jack Wrenn <jswrenn@google.com>

We discussed this recently with them, e.g.

Link: https://rust-for-linux.zulipchat.com/#narrow/channel/605308-zerocopy/topic/x/near/637500993

as well as in a call.

If we are going to start depending on this anywhere, then we should
probably mention it to upstream Rust too and consider enabling it
globally.

Joshua, Jack: do you know if anything changed lately? What would be the
best link(s) to use to track this going forward?

Link: https://github.com/google/zerocopy/issues/1792

Thanks!

Cheers,
Miguel
