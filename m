Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798047063;
	b=Jr4Af3/YEo1hOQ1aOicBsZBkudulXhzLFbAHmIZbH0/MvI9goMDXOWIbgxZC+/2Z1nuk
	 8+BHVf0i1oy5DZiezxtbgTnVkW+RpLYxx++PhDkpSEF/gEUq48tAbrmB/4LM1XM/puZO6
	 iQjK2DEcvUYNvA+gCRee5AQNd7FkvRunG/9cQ+y4ZUmt0Bnfd0KGr/rl7guWsot0uRRFN
	 Tv2xTzufsgZKUMg5zEeD3dZ13UTg6H2lmgs3GNA2Mc4JUE4t5as5FzPJv0Tn0UYqPyotJ
	 BMu6vD9BJeKVpJfwWIWKHq4yTIgUmOMDnkZw+BQATGD5PWnZ8wndmBzW/lNNTNPcXLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798047063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=FE+mmyMhCUjHyEhz2iP8PEgwIQVTkBEYbn94qxrFwv0=;
	b=1N2RhVfO3CuTgo1rB+eO+mG8WT0s+92lHrN234XdXRi+p+c9sV025qoILSlxAOGnexiP
	 9/bhkVtBhUllg7obyn4QIuGJhRNcLlpndDR7l7szG/dqlY5jRPWLFCC6IvbfmEaSooNih
	 0M2jmDbI2bXPjMrniLMBQx9/XY/1n6kjc64j7Q1dK9OqT9IDjVPREUABRJ/kd7cQtDBoK
	 BuzAwv7Qrx3Z/V0eRHXKlRTIntRaPrXZMUKg8f5d8fwsDTYq5iQsv0ibVHSyoNCHTcnoV
	 9a7G4Eu/z+1w6Y2F8QLO6USFtTSADUGXvK7trOpE0KZtLJG2bOzEeFm6rFQC3opRoOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Genq8eM6;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC52E606A334
	for <rust-for-linux@vger.kernel.org>; Wed, 23 Dec 2026 17:31:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC52E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Genq8eM6
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so20363395e9.2
        for <rust-for-linux@vger.kernel.org>; Wed, 23 Dec 2026 09:31:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798047061; x=1798651861; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FE+mmyMhCUjHyEhz2iP8PEgwIQVTkBEYbn94qxrFwv0=;
        b=Genq8eM6o2KUlfiXfZ/GAV+ZleZTHRZurX0DOXLdVWaeoDz8nHNXWD0TRGdXKZiEoL
         4mGalhAtGkI7BQfFzQveTfJLPwZNwg2CSGNzKfcyEgpVJ2oKq6w5DEEy2aLv0MP/8GxG
         hyB6RHVGWT+knoJc2xK9F9vWct+qXM5fxtMTVvqL0q2RQcP8RpqCG6T73XuyghE+nFK/
         z0dG/OOpBXvxehUDAoroJODAurWqV2jDxpUbvlyv69/WD0URVsQHefA5//Li8LAEeOf0
         IW2yVCPm7qPeCf0Njeg/MOsgL9X3eprqWe4t0rpvSOqs0kOnqTFmGXKGeE51DSrNvG/f
         zAvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798047061; x=1798651861;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FE+mmyMhCUjHyEhz2iP8PEgwIQVTkBEYbn94qxrFwv0=;
        b=BxnF5QwNqQD7G6ZmPjqVxDRHfSVn1Ppy0gHP8Ck5MQOXk8WJiFq11bFmBrMTDD4nN5
         ZyClg7nCBMLm7oGfBgZt4ai+IN/xsu1F8ZfiLb0zG7e+JdJoSXME3LzcSib7wnf9ggnB
         8fkYbNJv5q5GARtqjbRC3sAYS6gQKuTXpuZRMcnZvX0B2PThRhTW0lQOt3mCrgYe3xf4
         c1NKBHXCyRU+4Ut3+9UyiEoSE+WEL9q9oo2fZU6Ve3oFaBaaT4BKWEivljiIK4a3R6tW
         gSj7ed9VBj9dv9HNGxCWs3g51l3VTC3QmTNN3rguV61EpQEWQCWa3W5pjba8aVEdOjFI
         RMmQ==
X-Forwarded-Encrypted: i=1; AL+hErFulHwBBUgdd6QH8FuV4Ka3GrdktuytJT0U6X4Y55bj4ACZYkpsRRcc2GKIRBKYF4l8DIBMAxZtHgQgLA4TsA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF8qPd3RjxXmE9DPRiVIE0GewSKgfopOb76BwjATdG2/Z0jMNnA
	OuRRnvx3cRM85R35qsaDvyY7F62jCiCGw487gvgIyRuIhzChHet/i0/x0T7R5A==
X-Gm-Gg: AZFdTZePZ0jlMtwgmp2oq56/ckP0YzZQ9DAiXwSkghThrh0isDAgJzKLUkcP9f5e61f
	bDTMPjZM3WZTSNbskBbGwE63JsCX/OjQt9B+7ogNPPdgxNHnCOFWhTlfzylW3gFjxU3Lr1pc9bK
	sLFRFCg6ykOOe8Eafcf+1TAIgJda0LdHppd203ZAzzJQgKI7zkSDJes/sttw9VF9Jgioib/fxNH
	lfK6s2BsufwTapQeolzQNB9Vv/ghV6Bf412lDVRcR6Jkwo1S7DR9MrqcB99xuwC5H5nEfZ6dj25
	H/fBUVLy78m3ltcKR9RuifpLNIxJ2ZMG+0BlHxdnbXOhQmIgL6HgRwkGj/S/D0crz2c6DjdJgfA
	vNZmPWgpWLL/2Ayb9ji0H7iWoOz/RM9hP+ddzIB6WLBzFh2an0Ps6S4/e6FO6YoXoJO1nHUjD1E
	r434P4hMRHAvPVXNuM4L6OBVIvU9cmFMgr9ylUR7wxKm1+WUu05yI9HUE4xo2zWFzrRwY6rxAdc
	6yaeJVxm/wpqViJy63aM44inTg/KezctWhHyW8o/Z7ON/EGFa5kXucgBI7ThwkEAZfc2sHjm7aF
	5fYDV+auRSJU36tq0SpIMQvhw2sS7vbKPqgUNgXhgD37rtaHRNQYwN3jNajMHNBezv/h4VVSRmr
	zHnr+kswYx0HQGqhAUIA=
X-Received: by 2002:a05:600c:3b0e:b0:4bb:e561:dda3 with SMTP id 5b1f17b1804b1-4bdd4b23460mr93894005e9.23.1798047060953;
        Wed, 23 Dec 2026 09:31:00 -0800 (PST)
Received: from C422HJQPQG-Fractile ([104.30.175.209])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm295046675e9.7.2026.12.23.09.31.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:31:00 -0800 (PST)
Date: Wed, 23 Dec 2026 17:30:58 +0000
From: "Vishal Moola (Fractile)" <vishal.moola@gmail.com>
To: Alexandre Courbot <acourbot@nvidia.com>
Cc: Georgios Androutsopoulos <georgeandrout13@gmail.com>, dakr@kernel.org,
	rust-for-linux@vger.kernel.org, driver-core@lists.linux.dev,
	stable@vger.kernel.org, abdiel.janulgue@gmail.com,
	daniel.almeida@collabora.com, robin.murphy@arm.com,
	a.hindborg@kernel.org, ojeda@kernel.org, boqun@kernel.org,
	gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org,
	aliceryhl@google.com, tmgross@umich.edu, tamird@kernel.org,
	work@onurozkan.dev, lyude.paul@maintainer.cc
Subject: Re: [PATCH v2] rust: dma: remove DataDirection::None
Message-ID: <aywFUjxoz87AZjb5@C422HJQPQG-Fractile>
References: <20261222160254.2340035-1-georgeandrout13@gmail.com>
 <ayvMbA37ppH-llJz@C422HJQPQG-Fractile>
 <DNS6BPPJAF85.271YGMPLB06BS@nvidia.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNS6BPPJAF85.271YGMPLB06BS@nvidia.com>

On Wed, Dec 23, 2026 at 11:15:17PM +0900, Alexandre Courbot wrote:
> On Wed Dec 23, 2026 at 10:28 PM JST, Vishal Moola (Fractile) wrote:
> > On Tue, Dec 22, 2026 at 11:02:54AM -0500, Georgios Androutsopoulos wrote:
> >> DMA_NONE is intended for debugging purposes and is not a valid
> >> direction for DMA mapping or synchronization operations. Passing it
> >> to these operations triggers a BUG_ON().
> >> 
> >> Remove DataDirection::None to prevent this at compile time. Users
> >> requiring a placeholder can use Option<DataDirection> instead.
> >> 
> >> Fixes: 05aa6fb1c21d ("rust: scatterlist: Add abstraction for sg_table")
> >> Cc: stable@vger.kernel.org
> >> Suggested-by: Alexandre Courbot <acourbot@nvidia.com>
> >> Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
> >> ---
> >> Changes in v2:
> >> - Remove DataDirection::None instead of rejecting it at runtime,
> >>   following feedback from Alexandre Courbot.
> >> - Link to v1: https://lore.kernel.org/r/20261219194138.1281692-1-georgeandrout13@gmail.com
> >> ---
> >>  rust/kernel/dma.rs | 7 -------
> >>  1 file changed, 7 deletions(-)
> >> 
> >> diff --git a/rust/kernel/dma.rs b/rust/kernel/dma.rs
> >> index 580e1c3427bc..19d05f667758 100644
> >> --- a/rust/kernel/dma.rs
> >> +++ b/rust/kernel/dma.rs
> >> @@ -322,12 +322,6 @@ pub enum DataDirection {
> >>      /// The device will write data into the buffer for the CPU to read.
> >>      /// The cache for the corresponding memory region is invalidated before CPU access.
> >>      FromDevice = Self::const_cast(bindings::dma_data_direction::DMA_FROM_DEVICE),
> >> -
> >> -    /// The DMA mapping is not for data transfer.
> >> -    ///
> >> -    /// This is primarily for debugging purposes. With this direction, the DMA mapping API
> >> -    /// will not perform any cache coherency operations.
> >> -    None = Self::const_cast(bindings::dma_data_direction::DMA_NONE),
> >>  }
> >
> > Thoughs on leaving a comment in the file explaining why DMA_NONE is left
> > out? The enum's doc says it corresponds to the C enum dma_data_direction,
> > so its not obvious. Maybe something like:
> >
> >    /// DMA data direction.
> >    ///
> >    /// Corresponds to the C [`enum dma_data_direction`].
> >   +///
> >   +/// `DMA_NONE` is omitted. It represents an unset direction, which can be done in
> >   +/// Rust using Option<DataDirection>
> >    ///
> >    /// [`enum dma_data_direction`]: srctree/include/linux/dma-direction.h
> 
> Not needed IMHO. `DMA_NONE` is C band-aid, that is not needed is Rust,
> and thus not worth a mention.

Yeah makes sense. It's only for debugging anyways, so:

Reviewed-by: Vishal Moola (Fractile) <vishal.moola@gmail.com>
