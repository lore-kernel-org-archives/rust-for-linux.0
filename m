Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015499;
	b=t94/u5XUp3WMx+bQvo8lIdH3c3tmvtuwsSU59Rkd9RJ3AmWgKA1Ejj6j/kWS95pNC6Kh
	 u/TxBF9wrVnUXaHNW3HSc1untlyr+2miFfV90BhPVsLZ9Slp98IP1EKD0i7HgbZVnn/CZ
	 KHOvroVXNtGMWPd+Clz3jozA/UpJQC+zi3odt6Q/QMpFkPmFO5ooFcWNPllG3yZBNY/Zt
	 3001MUXGpbhgboWewIYPvgi7QckhsoEz3Gj2gOikB53l2e9+00QO6BGNmspRee4bOBF1+
	 zdEkHeayDkZe870t449aJQrxNEKBqYzHhOoBMv7zKfUSB9AkTVSvppazNCbdvQz7wBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015499;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=jpLnSCYSXJRlKze33zYytwXEbkRwtk+tiImhxgOMk4o=;
	b=jX3YsrajysRz+RdYbTzOvowkfLi5SATESE7KD1MVzbfrST7Xbx+cOOFoP8+b0ymhjEKK
	 qey3mhBFZeIAA8Xe0pktaVZu+Mb15IVqWTZw8+qoQbX/iba4WVy7eNlczQwWD0RiPIwi2
	 Y19Tys+jn7rruPVD/CBdLdSrP5j+Vc8ynFEotP+SFbxrqBOiDsqDkFgkq4w+gPbElodRG
	 ueNSkC2RNAFBD2ga2K9SwaEM67uUwmXAKRUU78+4C4/mUMKHvYJGzcH0pTH2U8T2TavDc
	 lltFRS0odH1OruewwdyIu46cO16pE+yYXtXTU8KNf0kUjhsYQWy7r01aq2Rq7Z8lV9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IcQWDo44;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5506606A31A;
	Fri, 11 Dec 2026 18:58:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IcQWDo44
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CA8E1F01562;
	Fri, 11 Dec 2026 18:58:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015499;
	bh=jpLnSCYSXJRlKze33zYytwXEbkRwtk+tiImhxgOMk4o=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=IcQWDo444OMCgibPAo6b4IYxa21ibj6r7xd27Vdt55TQ7S2qn1bK64EmPqgH36Vzh
	 9uCZQnqB/IFChQQmLo+A7F0HTKymfyMSuExUOoA1kS+ivf2DmH5oRXboOwvjEKJMuZ
	 qLAB5hgDklUyIoVTEb+PLx2ocCEkCRiShX3C3cZJp0PRTJcLUzHtvQ2HEytnkye67c
	 Xaf153h9eQ1FIC6wrWpZuFzpIY5ka7f2FZI0/bEqoP+Gm4tZJ8SEaiNchLiGPeKzGE
	 FR38ZCy3EOu92Mw3X3FJJS1HAC1BTd9Gslb9/VukB1OEQMjb0/eachjGrr8dh1bZyn
	 qKStDcXNNLzUw==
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
Subject: Re: [PATCH v8 2/3] drm/tyr: add TyrIrq threaded IRQ wrapper
From: Daniel Almeida <daniel.almeida@kernel.org>
To: Laura Nao <laura.nao@collabora.com>
Cc: Daniel Almeida <daniel.almeida@collabora.com>, 
 Alice Ryhl <aliceryhl@google.com>, Danilo Krummrich <dakr@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 rust-for-linux@vger.kernel.org, kernel@collabora.com, 
 Deborah Brouwer <deborah.brouwer@collabora.com>
In-Reply-To: <20261211-tyr-irq-v2-v8-2-ceb70490314b@collabora.com>
References: <20261211-tyr-irq-v2-v8-0-ceb70490314b@collabora.com>
 <20261211-tyr-irq-v2-v8-2-ceb70490314b@collabora.com>
Date: Fri, 11 Dec 2026 15:58:04 -0300
Message-Id: <179701548426.529733.18019921942214685111.b4-review@b4>
X-Mailer: b4 0.15.2

On Fri, 11 Dec 2026 15:18:13 +0100, Laura Nao <laura.nao@collabora.com> wrote:
> diff --git a/drivers/gpu/drm/tyr/irq.rs b/drivers/gpu/drm/tyr/irq.rs
> new file mode 100644
> index 0000000000000..28fbdafd31f1a
> --- /dev/null
> +++ b/drivers/gpu/drm/tyr/irq.rs
> @@ -0,0 +1,240 @@
> [ ... skip 205 lines ... ]
> +        // deregistered. `free_irq()` itself waits for any handler already in
> +        // flight to complete, and having already flagged `Unregistering`, such a
> +        // handler will not re-enable the mask (see `TyrIrq::handle_threaded`).
> +        let handler = self.registration.handler();
> +        let hw_guard = handler.hw.access();
> +        *handler.lock.lock() = IrqState::Unregistering;

This lock needs to still be taken when the statement below runs:

> +        handler.irq.clear_mask(hw_guard.iomem());

But since there is no let binding, it is immediately unlocked instead.

Could you please reintroduce it? i.e.:

let mut state = handler.lock.lock();
*state = IrqState::Unregistering;
handler.irq.clear_mask(hw_guard.iomem());

With that fixed,

Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>

-- 
Best,
Daniel

