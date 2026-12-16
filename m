Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415001;
	b=FHq93nqXiVS+xEj/3IIM3nczcRscg8nF1Xk/TQ5rX7YXngY0Z067MItqDScGW31NXg/0
	 xj06fTbHKEA4rD/CBLvGqZwX61SaXtZoClAqP1p+TY9n5bjCreSD/78Y2ABzcrMzGuRda
	 jZ1YB39D/Gbuy66Rw5VmaBb0vshc6lj4iSFCcUBs/NBqnXojQzxq5b8ZUj99HuIPQDOO8
	 lBcFYrw7RRMbWtUaYM4BBIX89WRHI1tMZ4KynYglTmSEFLDgxazYwzL9sQRkPwDBCx1YP
	 gozMUevzxJqSIpgHOrSvHqMly6ZJzAU2vgEa24rqGkogsFf/UUGAaeXR4P57m6dUwaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415001;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=IbRsEtoT77xCxCWLDSflhT7XYbXF+YWFygzvC4zulGM=;
	b=3oH2nypGzNbdqEmCz2y/Hhy1MMY6rQnJFM1Gr7Wcvw1GdhX5Ybo72OquxIyPDgdRGWb4
	 hZd3V0majk9NFg1M+njooKdf1Qo7gh2dROeBRwiJiDL3PIHxSLWiueonSuBbMRv2Whiy6
	 YsZIuPy2rq5tiKoG3i/34C7TZq6ScGA6KPJGPv8ghwFUPkrYLLtvUL1HTJJdPiaqnyI0A
	 WlUOLFmlT0E+4BovTHOsoG3chLFirP8WwVFj5NDjEzZdhuGCCg55GQ5L5WazztgkCSBiv
	 1to6aWBxns2h0ukLsVmgm4SLBTN9zo1qPm5Jwwx3wiOXoRiGAU+WYGqPI9VTuDQZQ/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=raVqNGeb;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B30D606A31F
	for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 09:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B30D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=raVqNGeb
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 207691476
	for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 01:56:37 -0800 (PST)
Received: from [10.2.11.19] (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 8DDAD3F86F
	for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 01:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797414999; bh=fX1cKoGiKiWZ8mVpzIhlWTMtszZxUgONZWBx2tH77Rw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=raVqNGebxde1EB88Le4Z0PqgdQY+ARx+yZNuNSckANTd5xk7HGqRXW86q+XkNVgdF
	 N23+A3EcRjSTvopIG36mpCfc5IMknj3s2Cd4s6iqRFZ3zwDeatwuIqlJqGC1GNQ53P
	 /1tfPqFuzR6GJCbAm/0fQ4drcJcKmBG2owf67jCA=
Date: Wed, 16 Dec 2026 09:56:12 +0000
From: Liviu Dudau <liviu.dudau@arm.com>
To: venkat.yadlapati@yahoo.com
Cc: Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Steven Price <steven.price@arm.com>,
	Akash Goel <akash.goel@arm.com>,
	Karunika Choo <karunika.choo@arm.com>,
	Lukas Zapolskas <lukas.zapolskas@arm.com>,
	Chris Diamand <chris.diamand@arm.com>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Ulf Hansson <ulfh@kernel.org>, dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-pm@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 1/6] dt-bindings: gpu: mali-valhall-csf: Add MT6983
Message-ID: <ayJgPCNbij_Oc1k4@e142607>
References: <20261213-aries-gpu-v1-0-dce6149d3a96@yahoo.com>
 <20261213-aries-gpu-v1-1-dce6149d3a96@yahoo.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261213-aries-gpu-v1-1-dce6149d3a96@yahoo.com>

On Sun, Dec 13, 2026 at 02:04:38PM +0530, Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> Add the Mali-G710 of the MediaTek MT6983 (Dimensity 9000), whose power
> and frequency are managed by the GPUEB firmware like on MT8196.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>

Best regards,
Liviu

> ---
>  Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml b/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml
> index 8eccd4338a2b..be2512873c0d 100644
> --- a/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml
> +++ b/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml
> @@ -18,6 +18,7 @@ properties:
>      oneOf:
>        - items:
>            - enum:
> +              - mediatek,mt6983-mali
>                - mediatek,mt8196-mali
>                - nxp,imx95-mali            # G310
>                - rockchip,rk3588-mali
> @@ -127,7 +128,9 @@ allOf:
>        properties:
>          compatible:
>            contains:
> -            const: mediatek,mt8196-mali
> +            enum:
> +              - mediatek,mt6983-mali
> +              - mediatek,mt8196-mali
>      then:
>        properties:
>          mali-supply: false
> 
> -- 
> 2.56.1
> 
> 

-- 
====================
| I would like to |
| fix the world,  |
| but they're not |
| giving me the   |
 \ source code!  /
  ---------------
    ¯\_(ツ)_/¯
