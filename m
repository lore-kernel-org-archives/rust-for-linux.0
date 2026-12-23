Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032497;
	b=zl5F/ZL7SLyW8IDQkp2rCCff7q08d2PYDvrTjDM1kuG0Wf5Z/SBbeio9C5k/W+rSRH4X
	 aD6YaDFEyfKTYx8WsNIF7wXtZBcdea/7AQEZ7yfYUbl3KZ4cS5VK05RMF19Jl7AsLO/x4
	 bwdzurhKcB0howCzJYTEmJ+sWhnKMqsZO8dwAkXMpBORksKGK+rONhPIZqfnX+Tr15NQU
	 2xrk+e359bs29bpNDDJS4S/dkRa/oeYVRE1t16HnvilPyT3kyZeZjgDzC6yDX1VMh0mwm
	 q5MSgpjjx7hO1kJpic6DgPS3FlmoPwDZZyLBkFC16Pb37wXwdHTRPoXhMeqYTpm/ZlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=J0D3TevX9vJwxYj6u6ZT3FC0GbvXAOZkeDkNIiL8nAE=;
	b=T03QhnEUPfbk4HFNuhuz0lhoISC6ul4ifDEemQNsvFeEeBesnm9IlDLXz8eEWRco9cTK
	 pmdPAeen1dMckLD/xK+QHaeDEhahTjoEFXp07dqvWU+B10L3VnsjtIlVV3/KbjQhjnhHk
	 v/BceI5sPiea5Vp+6hjewrsuiYzNjwFfb/b6y0TgVqWY8uoe9CtfHIb/ZvFsq0xsfILHp
	 okOf1LrpKw7YgMuqxYihoWsnDCekdD51h3Tt2vsJfNn/tKCklK4er7dlFqJhcg69DfT86
	 XLWbuSxZJ1pVKCX30pLQ31a8qq8o2XAVic/Ny+ExO5yZpq4IBkGMqtlNmktKmWn+cfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WObIe6MJ;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B9E5606A31A
	for <rust-for-linux@vger.kernel.org>; Wed, 23 Dec 2026 13:28:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B9E5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WObIe6MJ
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso1241785f8f.0
        for <rust-for-linux@vger.kernel.org>; Wed, 23 Dec 2026 05:28:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798032496; x=1798637296; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J0D3TevX9vJwxYj6u6ZT3FC0GbvXAOZkeDkNIiL8nAE=;
        b=WObIe6MJ9Mo1Boa5g9dKj9veax1uUTnApswB0pxYbfpKjZAK+H9EIpbzITKLpBgLB7
         7muY5UrmCCR1y8eoUhf+f4+JiHvEP67GZQ+QHHuuGK9slStQQIdjsVnXcfX5Eu7Ihd1f
         d/39u1EAE5VWhHuypl6xq0tZ/xz8c/6sIH2TTfzKBnmAdq8TQjEgRtp6yozr5mYInL8k
         l00mjEyzZJlFaZaUNz2+wP/sDS3FOCuIW2baCwobQ0HT0iBq4OEKp3hftJKQ0vt02ht1
         ZX0wl9NPV/PS3oU1inJNkJlOGH8+8QBwnpH/57JQEJOFVmJ02Zlzo+jAj+2DUzc+R6ya
         sPcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032496; x=1798637296;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J0D3TevX9vJwxYj6u6ZT3FC0GbvXAOZkeDkNIiL8nAE=;
        b=QDoYJIF5ZO+d3h5MMuK5ncZqYCCjznp/RXFbTWbEtUj1ADRazbbMn/shHlHqkaa083
         FXgniMSwzY1NGgo8efyys6O4kh5vDyhC5q7CykP67FxdahOK5VJ/h0iQVVtKoHznfEvF
         HrrVJ4Mnt8zpPFFVH6m4/jrVrnmelYjcnOQyZPDTXsLgwzKKJvCgVqSPdtxNh050QzRB
         DoGeFPQPxQDBKtGK31M23/MdYvcyQ4OPkQn5zZrr21RNQSmUz83It9UArReryBf0HRIB
         0Yvoz4xWgTKKIcBfFlYaANxkd1YBUF7YWX7xdLKUAf1YN26f9TlTAcDZlbQTlLFLxV5m
         fefw==
X-Forwarded-Encrypted: i=1; AL+hErFhHOuP6fCYC4kvBJ479W02a9uZtMlHGDMdopM0iAC+JVCR5/BGsPIGs4s0HFNfzNcvwyD6pzBCucwfHVASoA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFHcMAney05EItbAVUtoE73Yd1ghVCFwSNS9IXHuPsxBipAq3RE
	rAnIbTBkM6oXEoa+Yammyy6GjdBZytX87xhjPYoF86P1UOVvvrPaZFrX
X-Gm-Gg: AZFdTZfTL7z8NEMawPb2XJipC5NtR/RF2sV1SQjifrE3ys3hBnlT1IxKefIckqX9Qy8
	i4l/4av6eqpvmFGK0OWBTv4sYiC+mQfnJVENrYWyx5YubnG5MKweJDL3BybG2B87ik/oh8qct7D
	givLdMzXtIaJ5yYMR8L9Jl2Q/Y9flDYz4Uqw2HB44jRkWilp5HdM8pPfS0TZq6blusTttahG0wE
	b5gTIdwOhfu7IMvoMTjDg+n4lrIfUpzyj1twuTlc/vJ1rc/lp47dT4UWx8slB605cJL5goMrz58
	QsLM8NYtCgEQeh1LdC0/7lhOH7YWwaDNlJWB8FYswV2iBG2o6NyCvhJYCvTFUlZW0Wur3eqMPDR
	2nHWNWjN2BRFP7HmRRfIUv6lNd5qD7N13eOwohwhR6tmehf7dS+NSixZ1ZQ9oWX1MsBwd8AAima
	a2zVglD0IpBj5qNYVeRhCKf11z3FjM4bCUGT4SFyS2v/+owO4YoeJqWmO5rDYoR7CMYZM97Y8/u
	LXGtIDO032oE9SIhZKIi6q1tR6kXcYDzGEcMH2ZYIBSiFG8VS70ZooNDvhVCbISg/iIvvaNsBVe
	82N3jDs8bFP5ULdJGuiU9UcJel2LVAAMLG4tKAd4HGJ27FdPtUw/xcTZ++IEL77V/IndWSkJURf
	P+dfq64/zU4IhiIubW2o=
X-Received: by 2002:a05:600c:4e41:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bdcf8d0910mr99185655e9.18.1798032494726;
        Wed, 23 Dec 2026 05:28:14 -0800 (PST)
Received: from C422HJQPQG-Fractile ([104.30.175.209])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635dbsm5012404f8f.22.2026.12.23.05.28.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:28:14 -0800 (PST)
Date: Wed, 23 Dec 2026 13:28:12 +0000
From: "Vishal Moola (Fractile)" <vishal.moola@gmail.com>
To: Georgios Androutsopoulos <georgeandrout13@gmail.com>
Cc: dakr@kernel.org, rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev, stable@vger.kernel.org,
	abdiel.janulgue@gmail.com, daniel.almeida@collabora.com,
	robin.murphy@arm.com, a.hindborg@kernel.org, ojeda@kernel.org,
	boqun@kernel.org, gary@garyguo.net, bjorn3_gh@protonmail.com,
	lossin@kernel.org, aliceryhl@google.com, tmgross@umich.edu,
	tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev,
	lyude.paul@maintainer.cc
Subject: Re: [PATCH v2] rust: dma: remove DataDirection::None
Message-ID: <ayvMbA37ppH-llJz@C422HJQPQG-Fractile>
References: <20261222160254.2340035-1-georgeandrout13@gmail.com>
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
In-Reply-To: <20261222160254.2340035-1-georgeandrout13@gmail.com>

On Tue, Dec 22, 2026 at 11:02:54AM -0500, Georgios Androutsopoulos wrote:
> DMA_NONE is intended for debugging purposes and is not a valid
> direction for DMA mapping or synchronization operations. Passing it
> to these operations triggers a BUG_ON().
> 
> Remove DataDirection::None to prevent this at compile time. Users
> requiring a placeholder can use Option<DataDirection> instead.
> 
> Fixes: 05aa6fb1c21d ("rust: scatterlist: Add abstraction for sg_table")
> Cc: stable@vger.kernel.org
> Suggested-by: Alexandre Courbot <acourbot@nvidia.com>
> Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
> ---
> Changes in v2:
> - Remove DataDirection::None instead of rejecting it at runtime,
>   following feedback from Alexandre Courbot.
> - Link to v1: https://lore.kernel.org/r/20261219194138.1281692-1-georgeandrout13@gmail.com
> ---
>  rust/kernel/dma.rs | 7 -------
>  1 file changed, 7 deletions(-)
> 
> diff --git a/rust/kernel/dma.rs b/rust/kernel/dma.rs
> index 580e1c3427bc..19d05f667758 100644
> --- a/rust/kernel/dma.rs
> +++ b/rust/kernel/dma.rs
> @@ -322,12 +322,6 @@ pub enum DataDirection {
>      /// The device will write data into the buffer for the CPU to read.
>      /// The cache for the corresponding memory region is invalidated before CPU access.
>      FromDevice = Self::const_cast(bindings::dma_data_direction::DMA_FROM_DEVICE),
> -
> -    /// The DMA mapping is not for data transfer.
> -    ///
> -    /// This is primarily for debugging purposes. With this direction, the DMA mapping API
> -    /// will not perform any cache coherency operations.
> -    None = Self::const_cast(bindings::dma_data_direction::DMA_NONE),
>  }

Thoughs on leaving a comment in the file explaining why DMA_NONE is left
out? The enum's doc says it corresponds to the C enum dma_data_direction,
so its not obvious. Maybe something like:

   /// DMA data direction.
   ///
   /// Corresponds to the C [`enum dma_data_direction`].
  +///
  +/// `DMA_NONE` is omitted. It represents an unset direction, which can be done in
  +/// Rust using Option<DataDirection>
   ///
   /// [`enum dma_data_direction`]: srctree/include/linux/dma-direction.h
