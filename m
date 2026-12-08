Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728381;
	b=IloC4xKmkcxQGFfLWqBsIAxeQxMAah+9hxNGSXuI8RnjNBqbkZc95f3KRUntgICa1hYn
	 b7jwLO+DNPv4JWxX04RnCSNNN3v6Lrm790bpTGHdaxw6xrURwV4PZE3wP6mBQO/UTo3Tr
	 2gehdkgChZ4OsCWn/b/zBxXY2RfEEQiKW3GegUWEN1CCiHKulnfE4/LJtoHwgbnw/eTzT
	 AaWfjOgP8CCD4uWwTXl2bqDB8c2F5TMia8BXJGB7bsjjHh0rK0qB07dm/3nvTlFEuTh/q
	 3swbp8Afntnoz7WG12+5uDm2/P+XKyVQ0GFcsEMI/Ay11lOVdiPH3rgrf4lC8bQOVpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728381;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qJrJF+3Hwea6nOn7doksrwXODSjywNW/3q650+QxHNM=;
	b=hyCb0yVk3oVDTVuT/KpZeuqfHDz1NnWG5e70Iwvhn822+jOf9L3YrA/Hmjw1O2J7bHFg
	 Ha4XU1NmTYqvNjVcvcobH22fgKMIC5Ag1AI6oFBL86rnTbY1n/s0vrI97qu6CDiv38HAI
	 vtdA5MoqFN6bD+qD3b/TY3qgR85Urj6lt0Fj8XEX0g4v5q80z/vckj7fF7LhXV9CXv6SG
	 82nsyt62wkE4u/92ZcucUx4CS4mgTms0VEpfDLvwQsR3ZUmEbD1dN1vnuvqM1n9bO207l
	 CJwlde+S9eecjqSdr9lemqplM4m710rffJxJYTBru1gTtOxSCNIMg2gsGuROIlQ7RAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ky0vO9Bh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFA6606A32D;
	Tue,  8 Dec 2026 11:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ky0vO9Bh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B9001F0092B;
	Tue,  8 Dec 2026 11:12:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796728380;
	bh=qJrJF+3Hwea6nOn7doksrwXODSjywNW/3q650+QxHNM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ky0vO9BhCZ8Frt5vdhoobM38zdlBOkMDza/c9dE6BdySxiqYDCb+Qs8mzQJAmopwd
	 oEBJh3nTCPdXI2OBN7tjYh4NbBEY/2GyoYSK/pvPurmgTBkbVas1kh1qvVRslAuViH
	 QJ+gFUYyu9b+m6LnfuTOev94cJVueqEHiZ0IyCSpDdg5XSrKMFddFTFIAKJso9pZu0
	 96MwibCoi+yDPfe5VlC9utE7SEXDJPmuNmy9BWDTTrIqBiL+QmqXEjBn6FuCKcD4v2
	 n2dE+kUvsH1Rvmyrn/O7wqRyLmHTtSjkSkmRa8CdE+CL45ZbCMVTnvKqUGNE0BT/qy
	 XZfwuyP4dU+TA==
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
Date: Tue,  8 Dec 2026 12:12:42 +0100
Message-ID: <20261208111242.14077-1-ojeda@kernel.org>
In-Reply-To: <DNBKVL3QL7XO.3F5PAQD13SCZH@nvidia.com>
References: <DNBKVL3QL7XO.3F5PAQD13SCZH@nvidia.com>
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

On Fri, 04 Dec 2026 11:04:11 +0900 Alexandre Courbot <acourbot@nvidia.com> wrote:
>
> Unexpected features seem to keep getting added, but I cannot predict
> what the future flow will be. The module is general enough (all things
> numeric) that we can expect it to grow further imho.
>
> My proposal is in the interest of making things more efficient/less time
> consuming for upstream Rust maintainers, but if the current flow is
> deemed to be fine then that works for me as well.

Ok, I have set up the `num-next` branch, so if you think it would be
useful to use it, then please feel free to do so!

I didn't request it for linux-next, but if you decide to start using it,
then I am happy to (and in that case please send the `MAINTAINERS` patch
to add the `T:` field).

(I took one of the `num` patches a moment ago, since it was simple and
already Acked-by, but if you prefer to take that one yourself, I guess
we could still do it.)

Cheers,
Miguel
