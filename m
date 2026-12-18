Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559158;
	b=To8gsD2RXDeLmvuh4N4vNYEDI+k6iGXGM8Dl4bUU1IRSNgcwulYBAMypyHmRNPg9M3CU
	 tZtUoOckDOW5bOvj0ZykEhsW5MM5EWC0tnDBv5kXBhQ809eT6rHFnjmriWAsTLHpUxdY+
	 IUifixrxUBLDt8bnI6bBQ7L9MIzlxFHJqoGT69CVj5lDAqoO+EREYtry5hUPG611fG6iy
	 9piR10ihXiK8cedcOhYbafhahdqKG4btlWkGAMmNCETu0gX0R/8NHFok75TKAvzep88R5
	 Rz8JrY9x36nKEzJPrTz+LStwosZgMz6qycTl9ymh43/FnSgv5U8dSUMAH4w9s9hKx9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559158;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pbwLNCIGbI+0EyG06VQgm2g1FxMVSjK/6Z/REXzSejM=;
	b=QH4IzKoBU3eYh6LELD5tfMCHDbzDk5fTVo1HzpxuxpN0TO9WBP5q/EZUTwezL2nOER5r
	 Jvs3r+Vll9bt0KvNoxqxvNU5uUFGBW8J7wSLNgzm/bnB+UQ5f4//lYmP4f8Z3Y8mJwK1H
	 FrftdoihMuUwvMT0/IsivAufub8dyP3yGC+pLcBrWk1NG0UPmhJOnasArXuA2WviXRUX9
	 bA1iSEEJeV8LLQalZkPg3n/k+WAEpbF50b/kU5nTAEbdmL15RXLy5UEFLXDXyDCcS9rqK
	 k92IjAYgDOzkZq3+xsEqBXg+VUCCDRai6p66oTNSYPBLfsQKrdUK960DBT3uwOAQGxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=b8TdKtf3;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 524FF606A6A6;
	Fri, 18 Dec 2026 01:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 524FF606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=b8TdKtf3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797559261;
	bh=pbwLNCIGbI+0EyG06VQgm2g1FxMVSjK/6Z/REXzSejM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=b8TdKtf3JEmqz1HKBw6KYRIbtA+KDhWhJBxCHVql2bpF1rDOtGdCVDTcW8W23xKa3
	 TCDVCKu4X9hirGXIajnmiKhsCBLrFnj84MPvpNW6KvdleaXulWpncFB3TeT689BRM7
	 DC0ek6Et++++Z4mgXe090C6ybaW24ca2MG3gydJEfON6KWKMAbSDTI1ajuQZRoNc5S
	 xqJMgRvPIlk++efj88kN90t+HlftEwBtjFxUecWb77bjvgT/RRZJKpQxrHIwY45uqk
	 yrpV5BoE9KbHEh2hjyFXxFbodEDjGACGM3bd1rdyxm8fVC59kWKpXCDxoRXNGnrrHs
	 1IvPVLlCwrwIA==
Date: Fri, 18 Dec 2026 09:58:56 +0800
From: Cunyuan Liu <cunyuan.liu@cixtech.com>
To: Liviu Dudau <liviu.dudau@arm.com>
Cc: boris.brezillon@collabora.com, steven.price@arm.com, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, gary.yang@cixtech.com,
	fugang.duan@cixtech.com, daniel.almeida@collabora.com,
	aliceryhl@google.com, p.zabel@pengutronix.de, daniel@fooishbar.org,
	akash.goel@arm.com, karunika.choo@arm.com, lukas.zapolskas@arm.com,
	chris.diamand@arm.com, dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
	cix-kernel-upstream@cixtech.com, robin.wang@cixtech.com
Subject: Re: [PATCH v5 2/5] drm/panthor: Support disabling system cache
 allocation
Message-ID: <aySTYGgImnzAaf9b@cix>
References: <20261216123226.1848422-1-cunyuan.liu@cixtech.com>
 <20261216123226.1848422-3-cunyuan.liu@cixtech.com>
 <ayLb-696Afqcw-Aw@e142607>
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
In-Reply-To: <ayLb-696Afqcw-Aw@e142607>

Hi Liviu,

On 2026-12-16 18:44:11 +0000, Liviu Dudau wrote:
> 
> With these changes:
> 
> Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>
>

Thanks for the review.
I will address these comments and pick up your Reviewed-by tags in v6.

Best regards,
Cunyuan
