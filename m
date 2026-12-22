Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797976080;
	b=ViHUlNcG161n8wGC/qEsCkW6N/6doKatu0zUFULiBk/TLqIG5swJk/kt15IK2YrBm5+H
	 a4pDfGie+xOan/JyXMXO41193guVnA7Sq/W/fQS4788urZs67pTViXK7Vb2CbNXjnDMmb
	 vpj3uTDEg8kbq5J8ji9GXwO0LpJYWYSIg7KxehdzbaUuvpIbog6vcwk/8qKCUCw6E39as
	 s9XySHTM3DdP6Mys/gBO3fwDTKS5AvqbmpuoGeXCm2K3ESFZLZyGbpcE+s1tvz7SXfB6L
	 /5WiKXIV92PssTwgxAG4S7ut3YxP7XCriYUA46NbqbZeAGYnYc543hravyfQFPJAhqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=eW+Q1tiVdgTweD3rDQFh+NHbSnzeaNEolDQM8sOZ5nk=;
	b=AAgEJjKEcUrW4Pw/cMz/pECu9cKUGbXwgEPuRHh76ui+KMuWQOY1AEldpR/HWpuYwiFC
	 RY/l4+LtmXKbs7o9xQ2/p8M1ojipqGQRB4DSuVBJlmTkrtwbKWVwkFK+dydWHbC0HFl4y
	 rbBQnfB8jfHUxPafzbbM0SIcEt5/Wh74tPy8+K7piLW/rd4mdpXDje4N4EWorCJ87QA4e
	 dWfU50zqilCkyNJaqS/jG8WYpOmKuL0RViLAJOOQzjL/sjjS7zH/Zv1nNXeO5rFoHM6YL
	 FUrK4fadi6ZVq/VPigiAJ8qfK8ANCoq1u2/D8JTea+HgNFRob8Zf/z1XssrcyBCkcqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfxPpjya;
	arc=fail smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF7C0606A334
	for <rust-for-linux@vger.kernel.org>; Tue, 22 Dec 2026 21:47:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF7C0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfxPpjya
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3c3506ec257so3691981fa.2
        for <rust-for-linux@vger.kernel.org>; Tue, 22 Dec 2026 13:47:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797976078; cv=none;
        d=google.com; s=arc-20260327;
        b=GBRpIRVs0oePUmv722U70kWyT53ym1d3S3jLpU6u5aem9sMh7mfR+md8y1wVzCDnC8
         /1Nj3hzEEPyheWEMmMoj7oYO7efRvfgJqlNU+N97/BCsrHUMDVbwgTCrjVK85/zKFE0z
         AcBKlVUDz+bwhiGNizmSE29c7X+yieKCPiiCYSeQJ4PL4QZYjgP4fktf/Sz6h/4HOg9C
         kzEqwIGicVihJjQ2mrLswwcwVprNcgV+Li02sfXkNd0Zs7Yr65btKw3USxnJ4AO5lQiV
         sJQXrpnghWqyNlXSHwS48s4RIAPQy98ls/B+pPv3ImWbNCLWY/dOnFuH/NbLVVCkeRdn
         y+QA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=eW+Q1tiVdgTweD3rDQFh+NHbSnzeaNEolDQM8sOZ5nk=;
        fh=FUkDbazXJHNcy6ioiyVKoY3Ub7yBscY6jDMEKlPdnrI=;
        b=oyZ8pc1CBZ1qtf3UECUCV6acHVgGxutfuNoZ7lhwGxINeIt3NRkdvGDp5uUfsMo/Uf
         3fM9l9q/9GfTi70uXYClWzc2nFQsNfb+hLsMzP6v6fPlRyc7R7Sm3Chh7+Xzpou2pyGK
         9UwjXoayaK8H38SBROTjH8P9Haddr/4+/J1pqgCVHCvt0vIVU9xxSCsb8jFH0kZgD4Ru
         YtPq9uJuv183skWcz5OcY6vBmH+W+RlXCEXYlzKi9IleARRtO+/CIQhDnY9/MuDzzdoV
         U8tooSfpEjkpNh75IBDWg/fElWGNkkVHH5DikXDsZLISiADsK2cGNz2vAKkRjdciA3nm
         RkXQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797976078; x=1798580878; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eW+Q1tiVdgTweD3rDQFh+NHbSnzeaNEolDQM8sOZ5nk=;
        b=WfxPpjyapm/GMMP1x59JBMfO0m3np9HJcFcQMO5a0GZm1lD3uxT1aR5mA/e7fOEfWG
         5xtEahrsTyQo0bpzGUMAycdPiBwNovjEMUW5CNYp0u2DH/5AgrJiJjpvGzstVrJ3rOwM
         Ud0TNG/hLVzff3gCx4xdvsrObiSQ7q+8NT3ipMi3bOa9PWs8DpkoJwT+zyJmZZ5S76dg
         kSW5DmamqZcfALhcoJ1HWWWjFuPsn2OyQOCPPY3W8Zp0kapDNd8Mu3anJC4jIXxL1exp
         hkVkQuLW2a/lOQKq5jMKviMNEDWMahTwo6oUrP4wtKxhG2i0SbzZv2K5PGtJMcMaXIfB
         LYxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976078; x=1798580878;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eW+Q1tiVdgTweD3rDQFh+NHbSnzeaNEolDQM8sOZ5nk=;
        b=00KqtyeQyxdPeISF5lxLaam/cUQ8ljXcAKM9NeF9gxY4+Inqb/u98x/6V6UP9C6Me6
         fcU4PMEvhgB01l2rHF4QEjGnwkeJqFOGjLxZp7VeKVY//5phnwIOOymJDRan2MnyD9an
         TIO9C/Pi4Y94zjcfX89b9zLC1y6RT2P1/jzpwDzK4qL337wMq67j9vT/+K0BO8Nw5RLl
         zKRffPmi9uQl4yvI1cpqho7uyRokZ+t/lmY9gKGjRLewtaJWUsqoBnJ8CJZgDFXO25aK
         db6AoMQgLRQMeteh90UAFeUMbCM6M3H/949sXi7HXZb5VIem8Vrmq6a/jPyapaXMjtLn
         glRQ==
X-Forwarded-Encrypted: i=1; AL+hErHRUU6VH+JkroVwStbSaA0iQTiT6xj9ABGq3kMwNgCElslNTiYT7h6Nk/mgHB+lhLbyWyvkhDjeW89rFEd4RA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFQtL7S0ezB9oy7X4nLX/KaYpP1kCo343Lg18xHxRr2PW0OLb1H
	8sOJ7V9o8gon1YPWVZ0AUlQYsHw8ZK5t673yDwUPtli4BvhzQLi3X7UvjWdE6/Rvs/c++qrUsKD
	j+sXg2xXrCE4AJ8G1KwemgOyGgA1+nCU=
X-Gm-Gg: AZFdTZfeIj5HHUQ8F3a2dxX5Q31xXU1lZads1TYr/e9boKZlB4V1Kq36iKSHAe9Cfkf
	YdR+dGUFRvnY7IWoeQRLABrDPulqVShKC/lEaiejLEX+us8kD0XSeis5eEsxK1c1Zf76Zdd9Hwb
	8E9Wa+s/ltXShDfxRHYE8q5mkyuJDtXI5LaoStAY5cFq4qEDwsCjnt19mCj5XW+PR/vT8TO9gO8
	qrZuPW3a5GZhzcn6x3NCDvr9fxR90IKFkwLOyT0LFom53+wF/GLPCk1hq78CBvZ4fHYUxddD3s5
	OyLT4KZJddSuP/MzK6vkwH2TvHzGtIIgF6djm6nbYQvZhogVZK9tBO+beIXFAxy6e9chw3KJI6n
	zCeEs6HRlLalHEu/kn0PbnhyvxmNN8YCSNLJgMX1d+2abyAitSKXButwDo27QpJckmjFcseOV1g
	BR9cpWvyVuPnjDKy9zpttNmqcCpv7G//7n5WIy
X-Received: by 2002:a2e:a99c:0:b0:3b0:3230:76df with SMTP id
 38308e7fff4ca-3c2518f700dmr9521521fa.3.1797976077861; Tue, 22 Dec 2026
 13:47:57 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
Date: Tue, 22 Dec 2026 16:47:46 -0500
X-Gm-Features: Aa3M54rhbkYI1yR0XH6Z_aJ-dMe1yNiOmTVHRdqr4-tFu3v776jXjVUBrDpaCow
Message-ID: <CAESH5ociYgKxg_v1k6EMzxW03u_GRHtzLfNmhT=o9Jo03=tSjA@mail.gmail.com>
Subject: [BUG] rust: pci: cfg_size() panics on quirk-restricted configuration spaces
To: Danilo Krummrich <dakr@kernel.org>, Miguel Ojeda <ojeda@kernel.org>
Cc: linux-pci@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

Device::cfg_size() assumes that the PCI configuration space size
is either 256 or 4096 bytes. However, quirk_citrine() and
quirk_nfp6000() restricts it to 160 and 1536 bytes, respectively.

Consequently, calling cfg_size() on an affected device triggers
unreachable!().

I reproduced this panic on 7.1-rc4 (287afdc7671a) by applying
quirk_citrine() to QEMU's pci-testdev. The issue remains present
on 7.4 (c912c0c963de).

I wanted to report this finding, although I have not yet identified
an appropriate fix.

Best,
Georgios
