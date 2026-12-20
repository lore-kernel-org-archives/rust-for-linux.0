Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.230
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797768320;
	b=ipLIAjj0ucpEOyMZ1a53Sz4gM9h8af/1AvZxKju4wA3f68/NpwL9gbcXje2ltqs+i4fd
	 dLueIwLEXE/ym1rF/Sc7o2eNDhd1kKf5iRl/K8H6u64PFXNcyWgIBy39rbg6Z+w0oPKJW
	 5/Xs7k0DWo3JokTK5i8f2hBSE9JC7A1fo/2YZkh/UaolWLCldyVWrHUFvqzvBUCeeakp0
	 1Z3dEs8w2DWowL8wy7g57K33ZggiPcYtZ5734zl8FETP6Rar9pWixNZ9cw+ZsqYE4m4DZ
	 D3FMwmQv8WXJdA/dtiYUC5gbH11w644x3B16P1q6J0lEQSq4MhlAh+XCyKxNNgPHANw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797768320;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sgoAF9nf6q4jaeU5t8lVxckwapDUr5gWEUiXTnUcdQE=;
	b=3JFXVZviyIX9pNCYVtcP5AtliVTAaLou0VE7OMETg8Va6R7V2QxyqQn/HTbDSfJIP7Vy
	 GDDxInaTCnUV7qoxjhohxITkNLLY5M4g7N3BcEH992UCv7fDdyQN2cGiCDtExpEGHmDAN
	 4JlbA5yk8YxINh3ExzdwT4VwI/g6kRAw6+jms5DgQ5K4UeWynbC9GARapUwtxTDXjJYUY
	 oPdjusc561mdQJCaHDkg0rHGJ5J45Dx+syRyN7Ganni+Lazqg7x4ko29ZQlttnNNos9Mx
	 MGLZ9vFusDQyWLrQJsorzVCsR0YwaDH7Cs8FrmRNYZZPPy0eoL7dKnOTwsEK/rAFdow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="u/dNa+gR";
	arc=none smtp.remote-ip=95.215.58.230
Received: from mta1.migadu.com (out-230.mta1.migadu.com [95.215.58.230])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACB5C606A32F
	for <rust-for-linux@vger.kernel.org>; Sun, 20 Dec 2026 12:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACB5C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=u/dNa+gR
X-Envelope-To: rust-for-linux@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=sgoAF9nf6q4jaeU5t8lVxckwapDUr5gWEUiXTnUcdQE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797768317; v=1; x=1798373117;
 b=u/dNa+gRCwUe00Zlhih7z8TnhH3rvMoYMLoCPhyLq4vGq6LU8AYkIXeMO+ehOGZOXxxaghQI
 9A7RHyfz0/2Mzq0TcFDDryMwMwRXCbJWYysYI0s5tLcEiGomFCoz/jxGNi9+sCwrOcweHdUOPaI
 qrFr5/ReO5RhRPnvfgLRZNxs=
X-Envelope-To: rust-for-linux@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 54f344bd985c80b5;
	Sun, 20 Dec 2026 12:05:14 +0000
X-Mizu-Trace-ID: 54f344bd985c80b5
X-Migadu-Flow: FLOW_OUT
From: Igor Korotin <igor.korotin@linux.dev>
To: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>, Björn Roy Baron <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>,
 Onur Özkan <work@onurozkan.dev>, Rob Herring <robh@kernel.org>,
 Saravana Kannan <saravanak@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: rust-for-linux@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 Albert Esteve <aesteve@redhat.com>, mripard@kernel.org,
 luca.ceresoli@bootlin.com
Subject: Re: [PATCH 4/7] rust: drm: add EDID abstraction
In-Reply-To: <20261216-drm_bridge_bindings-v1-4-6d6239c260c0@redhat.com>
References: <20261216-drm_bridge_bindings-v1-4-6d6239c260c0@redhat.com>
Message-ID: <1797768307583.5a566192de92469db819056e8af53da5@linux.dev>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 12:05:14 +0000

> Additionally, `I2cAdapter::as_raw()` is made to `pub(create)` so
> it can be passed to the C side.

I'd rather this be `unsafe fn` instead of `pub(crate) fn`. The pointer
it returns has no lifetime tied to it once it leaves the method --
nothing stops a future caller elsewhere in the crate from storing it
past the borrow that proved it valid, and that's exactly the shape of
bug that was just reported in i2c::Registration (UAF when a client
outlives its adapter: https://github.com/Rust-for-Linux/linux/issues/1282).

`pub(crate)` just makes it reachable; `unsafe fn` makes every caller,
here and in the future, write down why their use is sound, which is
the bar every other FFI boundary in this file is already held to.

Cheers
Igor
