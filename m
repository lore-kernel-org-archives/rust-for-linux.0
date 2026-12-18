Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588553;
	b=0ujt++JGT99GFYu70hVWtG7kuS7AnooLdz2LJyyXF0rEiybx9d2aRAUYBFA5710vjUdq
	 wEeFBCPoLUb88nL4A2WzuQu1g6ylJaeY7P2EmQoXLuKKnc2zlwvFIC/5FaGeJ9VDZIbCu
	 jIiCj0qxOIOdD75bdPA17i2G7Ccbh0Rg/w0kVDg1L1rNQC3B3jsg5bEuQVAKTuwxvMlml
	 YJc6ytoTOcVjhS7/sotbWQbSLMg0Lmd5c8J8chwXN/tZRH1TwgsJ0zAfuka5sSHqTWd+V
	 uel9gg8XW0TDQi82oSQ4JkylR06rMyiI1M+KuqMshKEFnqTyMW7oKiwMh30qNbBPrHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588553;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=9Fm+avDdbHpW7Et0I/Fhy3PWIP/3p1jZqS2O5DcGo6U=;
	b=uNvc5DGn6GiIixgWFmoOYNViPj+eKEfBIKeByzEUaYORNWVofe057eTLo0DppZIKIc/9
	 jQfVIf8rtw7118GsxeawyN1MAHuAFkBurkG4U14XFsV6ACan7LbAyFqsWl4IknD+QrLfv
	 rAkuNI2+t/Qy/50aaCHPcdkWpIWerU9zFmioWqyN6jC5Lrlp1CNypUyU+Y8Fx/UYYpgK2
	 E5vnTK0Lfs4PvKhLptFeq9FER/32tMkl0clRSLrYbwvBTHJpLqGPr0FCAW0HxuJYPlcuO
	 TwIiB8ooMs1F2ZSpvmlvxI+xi41bbXt3vXa6JvTrkuU4X1h2PhhPrBlGoiwXhXoyrYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mwvKdBYZ;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3327606A336;
	Fri, 18 Dec 2026 10:09:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3327606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mwvKdBYZ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 2969C4E41A14;
	Fri, 18 Dec 2026 10:09:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DF69C6054E;
	Fri, 18 Dec 2026 10:09:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5154D103C10BC;
	Fri, 18 Dec 2026 11:09:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797588548; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=9Fm+avDdbHpW7Et0I/Fhy3PWIP/3p1jZqS2O5DcGo6U=;
	b=mwvKdBYZ4e5BamAoonbyUGEkbIMmKHYSAkp/MyOl4wKDNUWyUblnIjmGa7NBGcl015M7rt
	ZbBY3qIuem+PaTksC5pU7/tfMEG2NEN1749yQQQ8Ktm5J5VlcPaOg4jkTB2v5+n45OcOKA
	xVey0CdRh4MvXhMpSebCKUKGZw7HZk4BnptmxhHz/0Gi4CLCGVBMbKGJA5eIQis4yk7Lzr
	7tfY/QlKQ2VMua8nBXj94aQH/W679Bk7PWHdpFffNzYr2yz6IfTtnnBKiCnHD9GE7CTfNh
	PHUvbBI+4RcqbTAEc/G7VD8JLsRhy1onY7vt2fjgpz8jl5DAroDNc8djhfeZXg==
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
Subject: Re: [PATCH 5/7] rust: drm: add bridge consumer abstractions
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Albert Esteve <aesteve@redhat.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Igor Korotin <igor.korotin@linux.dev>, rust-for-linux@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, mripard@kernel.org, 
 luca.ceresoli@bootlin.com
In-Reply-To: <20261216-drm_bridge_bindings-v1-5-6d6239c260c0@redhat.com>
References: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
 <20261216-drm_bridge_bindings-v1-5-6d6239c260c0@redhat.com>
Date: Fri, 18 Dec 2026 11:08:56 +0100
Message-Id: <179758853675.846452.16436137284901992024.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Hello Albert,

> Add a Rust abstraction for the DRM bridge subsystem, covering
> the consumer side of the bridge API.
>
> `Bridge` wraps a reference-counted `struct drm_bridge` and
> implements `AlwaysRefCounted`. It exposes consumer-side
> operations (attaching the bridge to an encoder chain,
> filling connector modes, and reading EDID data and notifying
> hot plug detection status) and provides the `from_of_node()`
> associated method for looking up a registered bridge by
> device tree node.
>
> `AttachFlags` wraps `enum drm_bridge_attach_flags` and allows
> combining the flags passed to `attach()`.
>
> Since `of_drm_find_and_get_bridge()` is a static inline stub
> when `CONFIG_OF` is disabled, add a C helper so that it is
> always callable from Rust bindings.
>
> Following patches will handle the producer side.
>
> Signed-off-by: Albert Esteve <aesteve@redhat.com>

...

> +/// Flags for [`Bridge::attach`].
> +#[derive(Clone, Copy)]
> +pub struct AttachFlags(bindings::drm_bridge_attach_flags);
> +
> +impl AttachFlags {
> +    /// When this flag is set the bridge shall not create a drm_connector.
> +    pub const NO_CONNECTOR: Self =
> +        Self(bindings::drm_bridge_attach_flags_DRM_BRIDGE_ATTACH_NO_CONNECTOR);
> +}

Just a wild thought here...

Maintaining the non-DRM_BRIDGE_ATTACH_NO_CONNECTOR variant is annoying, and
getting rid of it is a painful work. So I wonder whether the bridge rust
side addition would be an opportunity to enforce
DRM_BRIDGE_ATTACH_NO_CONNECTOR for all bridges using rust.

That would be an incentive to migrate drivers to a
DRM_BRIDGE_ATTACH_NO_CONNECTOR-only implementation (or a disincentive to
write rust bridge drivers?).

Luca

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

