Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797705866;
	b=4Q4cbPAYlBsOXXVzhyEZPyqPsdnqOtFFMycnQwz3N2mFJ2RjiHI97BfAwIVciL6c6asZ
	 y4Z7WiHVlz+2FDxosYDPVA9n3QV1psN8Q1DV3HEOv6h1YhIf9R5ozg/VpoA/Ge0YU/Qb7
	 RrfBXn6zZymV8mtGdeWPl9rM0lrfa8eAAQfRbuZY2xgY4BmAgIPLSCpFYQ+IlR+N8Ayfw
	 5V7y8VEnmplCrVQdhpWHuoUljGv8Avv1TyjkhsoYHb41Eq6gKKL5HAHuW+B8LywWlZXyS
	 P7pHT4OdWaYmM2ddiqB+tpVmTaQrcgbzG88Emh0gNq7sbzUOKWIkfoirF6tMRYavBSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797705866;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tL+xdMJHRLW1stFo8hi2nM4FWQugXjd1plzWgFCACgI=;
	b=yv4Il4RyEmNs+TIaGzkvjBQHV/y9o6aad4s6xW4cVB1QuCNSPKzzVloBcRjSzh96fC+C
	 zkqqGwOejHrxnelLYTXBMfDSUPRfMN+gc0iAlmT93D9AhQWXEHCoR7Pn2P0DMcEUKlITs
	 hz+neOMHqzFX9TMmHyXMhW/Wtl+m4uNtxgQUJeQ2tur7BGWwPr3ZEYQH/w6HXohLjlGcG
	 vGnE636CTU9N0qI/ff6TncIJu86IqizBNxBEvWRJ4PFQaVm4DwvJXPKY1kPMOIteH4YHn
	 /dETVd/d/agHce7MlajuTHptiwiLcCRqwJIjltYew/GaDYbCkSr1CNa3tb8WgDIlGUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jRMvzsZT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB689606A32F;
	Sat, 19 Dec 2026 18:44:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jRMvzsZT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E37A81F000D9;
	Sat, 19 Dec 2026 18:44:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797705866;
	bh=tL+xdMJHRLW1stFo8hi2nM4FWQugXjd1plzWgFCACgI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jRMvzsZTtOEJNbiBCAep8rewJuDrlNuoMdvbbUUdS4vQoqXqEZgyc9sysfK27O8t7
	 1WjhKOfoqqGCBtAdBWQe15izJPx6jFYOtD2paFrTqKnftehO9MrZ/VuRKmyouWQfXL
	 /9uzesrW0u5PtYi2/y4D62EcuWvAAJnHWTqrzOJgB3KNb2RYOand58Auhso44hBL78
	 vfQRSH5EBOxWcnLQZLt6+7hiQxlm3NdeAOOUaNiD9gUOiZKcy02yXhFuu15gZoIjms
	 50GAx+9hRJgHSeBWr5aiKYHYFZwErpBz/Yla/gHWUdfWBXBkgd+5MSP8JSEqEjoXu4
	 oVDluwbbDUU0g==
Date: Sat, 19 Dec 2026 10:44:25 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Kyle Stanfield <kylesonfon@gmail.com>
Cc: FUJITA Tomonori <fujita.tomonori@gmail.com>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Miguel Ojeda <ojeda@kernel.org>,
 netdev@vger.kernel.org, rust-for-linux@vger.kernel.org, Andrew Lunn
 <andrew@lunn.ch>, Trevor Gross <tmgross@umich.edu>, Willem de Bruijn
 <willemb@google.com>, Simon Horman <horms@kernel.org>, Boqun Feng
 <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, =?UTF-8?B?QmrDtnJu?= Roy
 Baron <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, Andreas
 Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>, Danilo
 Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, Onur =?UTF-8?B?w5Z6a2Fu?= <work@onurozkan.dev>,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v2] rust: net: phy: mark trivial C wrappers as
 inline
Message-ID: <20261219104425.3db38364@kernel.org>
In-Reply-To: <20261218003816.72696-1-kylesonfon@gmail.com>
References: <20261218003816.72696-1-kylesonfon@gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 17 Dec 2026 16:38:16 -0800 Kyle Stanfield wrote:
> When building with CONFIG_RUST_PHYLIB_ABSTRACTIONS=y, the following
> trivial C wrapper functions in phy.rs and phy/reg.rs are emitted in
> vmlinux:

Doesn't apply cleanly to net-next, please respin
-- 
pw-bot: cr
