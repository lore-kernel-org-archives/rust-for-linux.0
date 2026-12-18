Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597126;
	b=psVcH/7lkDsrS3PV6TbIXBtZwMHSMeKXmHng2NDAUolOeU4jklSZWV3lH+DunuE6agP5
	 vAoKldZQ37V5SHeHJhVgLSTrAobCOCFRxMk/dHPsThfbxcT3OeO9zUZmIerm+6yRJhPsU
	 pANadQ1VzPLrl1GvzMJ9r1rP9ncAqsH3J4tyep1QBORjnYJgrV15uXXWFfxfHD3kIhPZL
	 bGn2PdH1tFiUbBHsYfRUKg4GAWLFvymv4eNG0lSG9R/csXyWf1ErK8UvDipinfWqh1MdG
	 UMnKFleVeoU10YyG/BqOf1Qb+ozbmh71D9dWQv+tJrjHu3L9e5i2lMIypeqgrwa441A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597126;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=S8xxva4ThpC2oCA53EXJgyB2wQoeT9mq5ot1WPwLUys=;
	b=GL6ZVd0od+tU3XfNnB1Qz8pTjRbFab7wcNI2j0RR4+X16Uk4Btliak7nrJR0QuMSn7Eg
	 WhUpuVuvuyqJCL5ZylmQRqvY+U07cSHFKA3zeyCPNzQBUrX7RgniLE7b8CotfJ/UN3Wo/
	 qHX19A55W+jaOkhjXyxkX/r/wwhkUPJ5K0WtLfCMitLBWp+wwXfgeER+mxI2FPj4vUljG
	 jOGySQRl1JriRxmjdhO1gK9/a5kFnaCQhhoajdqiXyCJotL4BlHN9AEGm7dTWYqUyMLRo
	 L9zPUaj2aKEkin3ah+nyEO7Hy42UCkwE418JHuf3NC5ZezzM0Nl8IaOMZWFTmED6bsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=MJC90aRe;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 104A4606AACD;
	Fri, 18 Dec 2026 12:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 104A4606AACD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=MJC90aRe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797597230;
	bh=S8xxva4ThpC2oCA53EXJgyB2wQoeT9mq5ot1WPwLUys=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=MJC90aResyDSuwTj9NWp7I1WMBxIv/SsgDkj0c5LJoKXKaZ6JdxSKTkbfBxB+mRe7
	 6IcBSWWAmtqc6OicfSWIf5KHmUHg0ml8hP7y4lrtDmyTKlEWcWx3RsVSPds29rtDv5
	 HlDcXHWVUSQ3U4u4FvFWBm2arV6gbRBN1MHr81iwJWRqPtJKM12/um9PekRJMXc0kX
	 rOJ4l9OG9xCkZfVPdDp6E7yTwnjOiW17ReD9qYIW533vxxttJ7k1wL1k/QehefYIfB
	 fXTvfAprIJr5ZEbyYQePrrAOLrY3h6I/yXWezcTFZQI34muisxuCjfdMX/wjcUpLLL
	 qUAbyfKRuejTg==
Date: Fri, 18 Dec 2026 20:31:25 +0800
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
Subject: Re: [PATCH v6 5/5] arm64: dts: cix: Add GPU support for Sky1 Orion O6
Message-ID: <ayUnnesj7fqnn0G_@cix>
References: <20261218113245.3008548-1-cunyuan.liu@cixtech.com>
 <20261218113245.3008548-6-cunyuan.liu@cixtech.com>
 <ayUf6gUYQ3f6jLoq@e142607>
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
In-Reply-To: <ayUf6gUYQ3f6jLoq@e142607>

Hi Liviu,

On 2026-12-18 11:58:34 +0000, Liviu Dudau wrote:
> On Fri, Dec 18, 2026 at 07:32:45PM +0800, Cunyuan Liu wrote:
> > Add the Sky1 Mali GPU node with its registers, interrupts, clocks,
> > external reset and GPU power domain.
> > 
> > Keep the node disabled in the SoC file and enable it on Orion O6.
> > 
> > Signed-off-by: Cunyuan Liu <cunyuan.liu@cixtech.com>
> 
> Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>
> 
> Do you want me to include the patch if I push the rest of the series
> via drm-misc-next?
>

Yes, please include patch 5 and push the whole series via drm-misc-next.

Thanks a lot for reviewing the whole series.

Best regards,
Cunyuan
