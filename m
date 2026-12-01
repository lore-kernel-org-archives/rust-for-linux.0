Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128167;
	b=s8gRtt3DsB5sR/T0hayosAC94INv4y3AH+QfldegE4j/HNPs6LpEIm2tGPNaYO4sJAoz
	 6tp2Q6+GAYYHGrWi0+MLpBv2lADWDkPlYlYUYu4EtiBku85CaqU6yjfYW3057t/Mt1rEH
	 2UHJaf6zktW6jnkMdEmnBrKkMdZGukjpDgx36QH0L+m9w2xvyIglgLxS4w3IPwMqQ2l3j
	 I3G77/uozKRd98Ocut6i3UZfpzbJ0sHrGDNp3/3q5iHZHbDYnyXZ4xZfb3Wp/jRuRyNAs
	 0YWFsZ13v/tW4DK18iJ8NRaBxDyGhS1nlfzAiHYQ/s0BtWx2oAaIaMqnG9oXRJI8sMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128167;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=X/dc+hnSG2y5CQWOLrK0ZkT6joxeHmaVmNZwI9oN1p0=;
	b=RhaHadJcx0lBAbFT7SYvLjwldLu47kPujHVKy8SI7qCPK0vfQu7bsE/VLNv+x5NLfaK1
	 ORGzjtfm+kUXbGy8PYuSngVHC2KA27jZIsK/DrwPhk4ca+yrUeCwfCyhkn2GZGA2MRHZN
	 i7L3mwnQ23K3H6aW7RzWWNMDumZ0kDnu6ZTSF0eG61JiMQOfcwq+j/o/93qHYp6U5Cbpl
	 FViziQdz4nHfgJ3Aioq0Efo2AyiIhisDzqxR25q2hhmGaEC7Naa6NCqzjMjmFmBrwpiUD
	 HqzTAYVIB8C8gfOMpWRkCFQqypCwqdXJaHc38IJE4ccFmWVkBMGNk6TIXDwiNBZJjqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P0EnuVCu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE949606A31A;
	Tue,  1 Dec 2026 12:29:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P0EnuVCu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E51C1F000C1;
	Tue,  1 Dec 2026 12:29:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796128167;
	bh=X/dc+hnSG2y5CQWOLrK0ZkT6joxeHmaVmNZwI9oN1p0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P0EnuVCuZcPEjvtuIw7NGX6GDVGH3G6fmOPHaXRpeldzzmmu60+k+Y5H1Q9Xk13HK
	 GRDyPeVPeI8UbETNeuz0ypjsWd2A8h6/cGQCeeSMGaV7fAe+98gPZTVhdenp+f7A8f
	 0egvigo4IaeGIMpU1+9YqbYdUwklMbN8jM0nV0o1X+Xcrr1/hjGM+beyZ2EyGushfE
	 Jghss4bgSJP+WLfLE/SQRDa1E+h1rS488l78M1m5O8qZmVyRQL/CnzpKx1s2ASFENj
	 uefYHm7Jzz0G8FiAYAkombGX3QrR9N/oW9PM12mWW9t6H3jH46yWlCygbGUkJiFzx+
	 8u4apLIR2uoyA==
From: Miguel Ojeda <ojeda@kernel.org>
To: lyude.paul@maintainer.cc,
	Lyude Paul <lyude@redhat.com>
Cc: linux-kernel@vger.kernel.org,
	ojeda@kernel.org,
	rust-for-linux@vger.kernel.org
Subject: Re: [PATCH] rust: Update my email in MAINTAINERS
Date: Tue,  1 Dec 2026 13:29:19 +0100
Message-ID: <20261201122919.291240-1-ojeda@kernel.org>
In-Reply-To: <20261130231409.332971-1-lyude.paul@maintainer.cc>
References: <20261130231409.332971-1-lyude.paul@maintainer.cc>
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

On Mon, 30 Nov 2026 18:14:06 -0500 Lyude Paul <lyude.paul@maintainer.cc> wrote:
>
> Update the email address I use for various rust subsystems, since I'm no
> longer using my redhat.com email address.
>
> Signed-off-by: Lyude Paul <lyude.paul@maintainer.cc>

I can take this -- Cc'ing the original address.

By the way, you may want to update the `.mailmap` too.

Cheers,
Miguel
