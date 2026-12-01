Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121363;
	b=YQ3/fK09rKGfemnl2XrxONzL1/8ouPJbVSG1tsOcycsgV9EUW2ywMIZeESBVLNv6c3WN
	 w5Po916Yv3NVME6YfaauFjQzNGqEwKjGBpCWRfSI+QLQSYv8RPWJj/mMwcla61C8tHvHY
	 CnHrbFhGhRNtVbJf2u10ZnnHIVV0Rrxh2tQNZsCmeZeHcES81YYPwplPwOIzd6JpLkKlg
	 9J34PH/a2INzn+/IuQJC4//UVCDMa6p272uiAZLBRKdo05YEDTV6YUuEdghLQPa/eRa2w
	 djX/DCgySugZ4tcVzWAJp8rrm++vFzme2O6AKBYa8b+60imEMaulHEuu3j8IbEWCyZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121363;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=j+am+BJBQnBXYyEWQml/AXt5YSOI6Zyq0aFOuFiFji4=;
	b=Wf5EL+2QGy4505rsN1kV7Cn/t9Xk6k9w7F6QMnFD5jMVwztyipDJlBTzOCzY3A2dNqMy
	 vfIRqn4MsZmvtDgy2f28JZ40liq+CQNNKrYcQkVBy1g3hStlgJH20bHlV0qzTl42O7sbP
	 mYJBESqZ+YMAaCHEj+h24N+zFjyCg9QGOiJhoJE1UcT+PRfi96fXVEv5yaK9ekRXba/N2
	 5n3JQiGPAeL5yFO6pc+bpUiF1FJTGxuOX7Y0KWr1zrkp049TcdpxYKw/bMvsNUdfGOMlO
	 RJLlTtOXPxdjbuJiGkjjokcGC7YtNtLVcAOFrZbsqtvkODK7TtT1lweYpsigyPNUTMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O0IQ6oC/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78730606A325;
	Tue,  1 Dec 2026 10:36:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O0IQ6oC/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39BFB1F00893;
	Tue,  1 Dec 2026 10:35:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796121363;
	bh=j+am+BJBQnBXYyEWQml/AXt5YSOI6Zyq0aFOuFiFji4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=O0IQ6oC/yNgx9uMX4TTxEZvHwBQ12TieF9EgwRBJJqBAp4h2nfdiCGpmOp5bpDL8s
	 oL/wus8Rgte/lqlDFg/6ygmSBnJVy7QIUukZDEqAMAvBC3XwtEhY+L1Ro1essBYRWt
	 wwEN9KMU1TXafc35PAd7z7++Q3H6Smwa2vTgemtZsE4uG7ajBlUPwtaHtRQff4m3OW
	 FWZ2724uT2x/YNDT/xsFea19hgCVxeXkrixNFTQbei3E0NHDpHahne/+XBscXDaNEu
	 TiubLSQZccbleDzzItVd+vEFnLvWAjC65tfU7px2WadoT6lRU6W6dsolbPSledgvkY
	 xsTkV3803QsdA==
From: Andreas Hindborg <a.hindborg@kernel.org>
To: FUJITA Tomonori <tomo@flapping.org>, corbet@lwn.net, ojeda@kernel.org
Cc: acourbot@nvidia.com, aliceryhl@google.com, bjorn3_gh@protonmail.com,
 boqun@kernel.org, dakr@kernel.org, daniel.almeida@collabora.com,
 gary@garyguo.net, lossin@kernel.org, rdunlap@infradead.org,
 skhan@linuxfoundation.org, tamird@kernel.org, tmgross@umich.edu,
 work@onurozkan.dev, linux-doc@vger.kernel.org,
 rust-for-linux@vger.kernel.org, FUJITA Tomonori
 <fujita.tomonori@gmail.com>
Subject: Re: [PATCH v2] docs: rust: add guidelines for Display and Debug
In-Reply-To: <20261130234307.750295-1-tomo@flapping.org>
References: <SPsuLLzxgxO7PaZCjQrJslthAe9jYAU5mRDRgypaT3BVUAG4QEuuGTFfiDVZT42xuKDHHNXOuT-dT0Y-_I9LFA==@protonmail.internalid>
 <20261130234307.750295-1-tomo@flapping.org>
Date: Tue, 01 Dec 2026 11:08:41 +0100
Message-ID: <87jylts47q.fsf@t14s.mail-host-address-is-not-set>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

"FUJITA Tomonori" <tomo@flapping.org> writes:

> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
>
> The kernel crate has no written rule about when a type should implement
> Display and when it should implement only Debug. This came up in the
> review of a patch that adds Display for Delta.
>
> Add a section that follows the usual Rust convention, with one kernel
> specific point about types that correspond to C types. Also say that
> the output of Debug may change, and that a type should provide a
> method when a stable output is needed.
>
> Link: https://lore.kernel.org/rust-for-linux/87se19qgeu.fsf@t14s.mail-host-address-is-not-set/
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>

Reviewed-by: Andreas Hindborg <a.hindborg@kernel.org>

Best regards,
Andreas Hindborg


