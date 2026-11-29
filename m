Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795958499;
	b=hQf5/68u9oMMR8iO5TvJh3BZisvEVAv0Ugj6PfB1+v5m2jf+n+cD4eXGTmOS5UUI1Kci
	 nMBMbyc5ICX4DZO8PmS95AmJLlXct78eakR74qaIJi66x+aaMpftmvWNTp4P0d90gdJmT
	 U3m7jJQoRboSZC33ODlmF7U6dSghrmWXoVUxzHowdaDjX8qQhKgwYDINo91rBY5IDIxfv
	 w8LBHIvZgfp7l1NJkwhA83B8Kxa2xYiNYNNudFDKNx4ECz56fiXyBcM013HBoiPRvYGDc
	 sfO0323HcqhkJXP5lr8UbIbqio2KI+fvTQ78pFpBh/r/CwmuT4UfUknPIkqiufRgxFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795958499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=l2pdzxlYFK52lnZbi1luqb7V+baNNWN9bahHf7ew6Uo=;
	b=OCkrVANvPd/wcqAS0mtc7uZc2i59A/cwWf3uHIaazk1IhMfgnA65PgChG5m9zFn+ppPX
	 b+HMx0S+AX2GEByI96Y2r8wvb5nvNFsuYNWSiqRiJesEVZ+RGcP93PeGWXrr5tfuBM9hq
	 0M+CqwKatMWpJ+7lQE7MyEor1gdtF/+tYt90Q70pdHa/wu5BisVgaDMTJmqeSpLGz65cA
	 SSJ2sfqhaePYw/a6+Q0NRc/rIJ1KIkGrdcuWacC4XAKla1q+sp23g55HS89iNq6kzr7Lj
	 56ucm2nO8AnH1o+H3ckaetuezUQdr31hMDebYdITlcmLi7wrIh2s+B82ZsRM8NUrw+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MSuAs+nj;
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6110606A31C
	for <rust-for-linux@vger.kernel.org>; Sun, 29 Nov 2026 13:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6110606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MSuAs+nj
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a4654add56so65454685e9.2
        for <rust-for-linux@vger.kernel.org>; Sun, 29 Nov 2026 05:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795958497; x=1796563297; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l2pdzxlYFK52lnZbi1luqb7V+baNNWN9bahHf7ew6Uo=;
        b=MSuAs+njJhJoD2mcoq1Cv/HIK6CKDjmm08foo4XJ9hq0lDUS1wKGjXFOCcAZseLT4O
         Iygew20gIDkDBpjdO5bpLVz+YxfHg/GnFbc23queFR91ZrrpDCz4NbokDkat/i0jkDBu
         /DWOSB7GQj1b2CwF9drMHCcWhAKub6IprjhxLaVReSanHRZyM+oW7bggD0c1uyjzTjPM
         /7/rVwt/ycu2J37qqdGPZvXhoWmQewQIrRL3T869CTszqMQ5vFrywVenNkHvzGYBXXmM
         uoBtl3ERZISeLxPVjy2qSBW3kbtyPWsjC+5XjLgkNbc1/NvT74WdLBiSHDpVOcav+lMe
         NUYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795958497; x=1796563297;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l2pdzxlYFK52lnZbi1luqb7V+baNNWN9bahHf7ew6Uo=;
        b=B34Qk4eK5fs5b8uVBqrsALxNZvz8yLyWPzbijqbUVs7PngjSutCi6LdP6z5SUOjtos
         R6JZg5biBlKur5sdcZFmCv07uT9LZo8dX/sRL96zfp7kFonHzlB9+P6jdmqJ0UfDS0E8
         noQFRZzZdC7hm31vYDgNz6skF0x1LBI86Ho0DYX5zLGaVep15qgE9lbdlxaR/ajDdgEi
         867AkU1fztQqnbSxy8ALrh+1BX9pg4wctSEDsslnKzSwP2YWazgRilCCvgmlngLJuno7
         ynJzlFBciqFEn6h3REN5O9Vqgf7qFzZkMJI6zeNH0IvzMB45tahyspUOAJOW4kpAMZnH
         O+TA==
X-Forwarded-Encrypted: i=1; AL+hErGuCegbR6KoAJM2e2bIUdyK6A5dRSfndfZZGOqwnN/ihAQJa+4gXxmc+Y60qoODlqezBTAcYRooDUyOs/IMQA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8RcyZQhUPpVVKh9PtWU7pwpRRJPf2vPBS00sKZOhmvJzM7W7sw
	d6kqBB5vfBgoZ47COQ/om6bnqnk8BArMAXDmcX4ATqSoZrEDvJl5JA+hK1bfXhKoJlAN8SYhIjk
	PVVizUmOQCgrEerC6mw==
X-Received: from wrpq17.prod.google.com ([2002:adf:f791:0:b0:4a4:35d8:cd7b])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:a55:b0:49f:ce78:356d with SMTP id 5b1f17b1804b1-4bb88827db0mr651650295e9.30.1795958497100;
 Sun, 29 Nov 2026 05:21:37 -0800 (PST)
Date: Sun, 29 Nov 2026 13:21:36 +0000
In-Reply-To: <20261126-perf-binder-range-allocator-v1-1-7d924585d735@gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261126-perf-binder-range-allocator-v1-1-7d924585d735@gmail.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261129132136.1489927-1-aliceryhl@google.com>
Subject: Re: [PATCH] rust_binder: Reuse the free-index node in the range allocator
From: Alice Ryhl <aliceryhl@google.com>
To: Peder Bergan <peder.bergan@gmail.com>
Cc: Alice Ryhl <aliceryhl@google.com>, Carlos Llamas <cmllamas@google.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	"=?UTF-8?q?Arve=20Hj=C3=B8nnev=C3=A5g?=" <arve@android.com>, Todd Kjos <tkjos@android.com>, 
	Christian Brauner <brauner@kernel.org>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Nov 26, 2026 at 07:06:03PM +0100, Peder Bergan wrote:
> Convert the detached node into an RBTreeNodeReservation and store it
> with the buffer. The release path can initialize the key after
> coalescing the range. This reduces preparation from three fresh node
> allocations to two and avoids one free under the process spinlock
> per successful tree reservation, for both exact fits and splits.

Nice optimization, thanks!

> +        // Keep the removed index node so releasing this buffer can restore a free range
> +        // without allocating under the lock.
> +        let free_node_res = self
> +            .free_tree
> +            .remove_node(&(found_size, found_off))
> +            .ok_or(EINVAL)?
> +            .into_reservation();
> +        desc.state = Some((DescriptorState::new(is_oneway, debug_id, pid), free_node_res));

Please run `rustfmt` on drivers/android/binder/range_alloc/tree.rs.

Also, optionally, you could use `self.free_tree.cursor_lower_bound_mut()`
and `cursor.remove_current().1.into_reservation()` to avoid the second
`free_tree` lookup and the unreachable `EINVAL` path, though I'm fine
with either approach.

With the `rustfmt` diff fixed, feel free to add:

Reviewed-by: Alice Ryhl <aliceryhl@google.com>

Alice
