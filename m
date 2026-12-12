Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087813;
	b=wJmTBeBFYTanrN5wdLAe7GymrpwFvu+mfBOyXtlDfyc34UuLuqKRYaEKdPSkPHTmmi/T
	 GcbewQo27Tp8yTboT/Um9yDuzsrA290JHspKMf/ULXAZOnXmBclouh+lHyerNZEm2yYOG
	 R4Wtu3cajBAwn38X1SQSy5+Yg7uC8ZmHaKZMkbGB92lB9aUD0lWtxiSvQJvswxuJf6IEM
	 SRXuoPp6efy0tuLiH+Dh/Vm4NcQMp6XbYo2C/JvRZx0diCddifThe+JAEW5P7+bHhyBSX
	 mVhFT3WZuHhPUleYACfFw16q8AIu6jWsuGs0k8ZBYj/BpM1O9Z2IkNn/sg1e5OAXvag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087813;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=jFx/koM9Ze5IBYJrBuzAc3sg2R060XJn50m5/c80do0=;
	b=Ysla9aloln89LY0cM/PE+FwiGMCCUPvDnXKh0R8iV4q1wJovIQQ4fvOgN+BOhYE7O8v+
	 P6v3o+qEb2pZNGWRnzcs7OPegv4P8UD6b3pjzIQ5ds5t19fVeCqjuAEKQSEv9cD8z1CXk
	 VWIxerC4EA9GxoOU0EEWE86M3PA7q7hbNhyJaykutBMXoupUmkQPmbxUikgg64Ht4VJkj
	 dyrn0D8POV4flso/CXM7h8NA0KrA2Y6Xgc7KNSHeIm01i9k+swX/8SLuyqgA9DDTzDrVA
	 3FYTPTsajrv1AfJ3SjDfGe32f7/L7GPYx8MBNDJ6VIVDxUe5LaeF1RtBfxod3/gbXmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YaUzx4Ii;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BD35606A327
	for <rust-for-linux@vger.kernel.org>; Sat, 12 Dec 2026 15:03:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YaUzx4Ii
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B68051F01562;
	Sat, 12 Dec 2026 15:03:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797087813;
	bh=jFx/koM9Ze5IBYJrBuzAc3sg2R060XJn50m5/c80do0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=YaUzx4IiSONpNwJen/bzdUaCXcOqcg2qR+RqKUUOc1buzeLVOUjRA0zHDp8q6lbMw
	 QcM1B/kU7aRpjlV+DaZ+KBD4JFYJTbccTM08zOERWFmqKaR5OjaMTNShmxIResFfIr
	 rRr4JBDz5Lq+Fbp+yXBNkUZvFpBG4xv4eDvzY1uWzLD8oBjkXNFgJa9/li1zJa1Y4e
	 6i4S+C7rxrR+SN4z+iM4lBBfp/mWpxMbS/sSeRk4lH4OFBbahaPubskyixyHU7ekiQ
	 aZOuHIV87raydLpnGnGXI3cgw7U5ClWKcmvbDH5nA8ipwArsnFX2aHV4jnTEEMbj7A
	 YsLKzttLK3vmA==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id 37AAF198003A;
	Sat, 12 Dec 2026 10:03:30 -0500 (EST)
Received: from ams-frontend-01 ([10.64.2.36])
  by ams-compute-01.internal (MEProxy); Sat, 12 Dec 2026 10:03:30 -0500
X-ME-Sender: <xms:QWIda3lLlUrBxwodjP6jQjRLA8E3ijuf-Xqbj3fwKjKY-MO1H_YLtQ>
    <xme:QWIdawY4nxgNrTXZnCS9mIvgBltOmJ1gpW_Ojxy7j7JwhB5taMqCYTcf-r2Z3iuEd
    hlRniSMazWOe4cE-3fspgczYBmN1D1fi3HhyNjT-qbLAmb4tg8TXSHD>
X-ME-Received: <xmr:QWIda3PG-XVeF-ig1gX4n488kFb1WfKpT7NyQvzfJJzDoIYfBuAdhLTximUfa-tXTrSC>
X-ME-Proxy-Cause: dmFkZTGi307j0hxaaLOBAQNP60MdPCE8T8WIO3YmJuDgfEWMtNbABF1F480h+Lm2jJKVu3
    HuMu8jKHfPdHAAWxXvSt406kOfxxWiULgLDBXSDhVyZANo4wuWKBFKmzk2KZbRSeOXZUUu
    dR9hoSNDlLq+gwI6wWL96acEYTkOZfvxdC8XDh7OLQTBh7NFlr2DrHCUHB5/UqrBGj8xV+
    /snorZZ66yZhSBC8vBar2xRRwLPHxrgIDQKtgXRh+Qk8A9gnrMvkMwgTw3KBaHVwSnDM55
    1lBm3d201LTbEQlH9NJIxf5jC6bVQMyKvxPjLwWBXoAR7h42bvMjFdaPPSTryoop0GDrS6
    lrjdChfG/gjE1nVquMSojXtdD3n8OpFhqJOqcUb/zdTlWvWYI1qtTe45/U+QSMLt13yO8u
    Qu+Eu3tbZInHPckANBt3ZL1wyBGvuUj+zvtjpItrys88820EkO6ss+AfnkJX3SMtJ1mTLO
    DLS+DoXZdGPG5NgycenXoeK8L6i+SRTYy9ZVlgLFZ5Nd7YyFimSos8TId4bwfNNVvqcJMf
    vWiOWeTZd+2l8G+lh3CioLOktFvtPu8Rj6FP5xCf2cWd611cR5PbaMuIs7WB60w+bkKWTm
    NMgxpxhBHH5OaLMkipjomLpzv6zPzYuiGR/KVo4oOCflOuOKnGgol5xHuOAQ
X-ME-Proxy: <xmx:QmIdawcPLy9hJ6apDEkTUqurLemuvnso4eYqmT1asBDhw3T8JU4JnA>
    <xmx:QmIda9HL-cAXGPE5DFF30ZmvCzcbI0oYEYY2nrbpXQ_qBsJWIJA4rw>
    <xmx:QmIda7vZi4u3Vo277ic8NppMGcEvInTIbBLwtCYolKRG_LPSxRssvA>
    <xmx:QmIda3r0jMKR28GK4LmdTjiA1Gy5heClCiBYZ4BLuMWgSITMYOHQpQ>
    <xmx:QmIdaykyWuJCOy4fn7BjnjQC-hG2EYIg5K8hpOnWDAoKsWapIIl7BSYo>
Feedback-ID: i78584a88:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 12 Dec 2026 10:03:26 -0500 (EST)
Message-ID: <7b006d3b-29eb-4bf3-8bd5-f86fae07a79f@kernel.org>
Date: Sat, 12 Dec 2026 16:03:26 +0100
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 1/2] drm/tyr: add GPU reset infrastructure
To: =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
 dri-devel@lists.freedesktop.org, aliceryhl@google.com,
 daniel.almeida@collabora.com, airlied@gmail.com, simona@ffwll.ch,
 ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net,
 bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org,
 tmgross@umich.edu, boris.brezillon@collabora.com
References: <cover.1797054767.git.work@onurozkan.dev>
 <10208302f3dc352f4132bcf040d1c0d7c637412d.1797054767.git.work@onurozkan.dev>
From: Danilo Krummrich <dakr@kernel.org>
Content-Language: en-US
In-Reply-To: <10208302f3dc352f4132bcf040d1c0d7c637412d.1797054767.git.work@onurozkan.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/12/26 7:33 AM, Onur Özkan wrote:
>  pub(crate) type IoMem<'a> = kernel::io::mem::IoMem<'a, SZ_2M>;
> @@ -70,6 +65,12 @@ pub(crate) struct TyrDrmRegistrationData<'drm> {
>      /// Parent platform device.
>      pub(crate) pdev: &'drm platform::Device<Bound>,
>  
> +    // `ResetHandle::drop()` drains queued/running works and this must happen
> +    // before clocks/regulators are dropped. So keep this field before them to
> +    // ensure the correct drop order.
> +    #[pin]
> +    pub(crate) reset: reset::ResetHandle<'drm>,
> +
>      /// Firmware sections.
>      #[pin]
>      #[uses('mmu: invariant)]
> @@ -87,29 +88,12 @@ pub(crate) struct TyrDrmRegistrationData<'drm> {
>      regulators: Mutex<Regulators>,
>  
>      /// GPU MMIO register mapping.
> -    pub(crate) iomem: IoMem<'drm>,
> +    pub(crate) iomem: Arc<IoMem<'drm>>,

Why? ResetHandle is pinned in the same struct, please use a borrow instead.
