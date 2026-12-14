Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292300;
	b=e2JnhQJ6afKMbU6RNS/pg8RZFhsN1G+G2mnHA0XbQ67IU3dLL4ClHRwVtsKWjbZ2jp8j
	 8V0Aof1pb9fWRb6xlinjhJMWctp0KCyPyk5OiRCBM/uNXZL5TX3XrE1OlzNs5Wfef74eZ
	 Tk/6dtTkbm8xMsHUr2decM8K9Byvc/otVOI2v47GChCSNwABCwazj+oudPFKAW8wKeZdh
	 jfA/3PWBysBuxGNYOUw/oxW81nBMB7/AwbvKhA2jD8y9ynYQi97X6gLVOTNre+SJ7CFs1
	 vWU/CZOrE7Z+yGZ0tMNecTOGxeOjILWCcEpHcgcH8IEgpnr2XnPBxKnDi1eBklYZrzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292300;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EvxmE9UDWpZlHjuqfjG8ECzNrFPudw79NywmRrR6Nsw=;
	b=QuGnlGglzHNpGDOYY8YPJTfiAkemh0FpM0vy6zCoyknx54keAat2ahf5XJTFTvdb/H1n
	 5xlLnCLbxOdkxpdtoPNrzOkB56gz955v8WntJ1igaH/58r0s3EXum8Mc3niRIqSfgHTy+
	 cJ4Evc8jjofmHFUMhlsQ3PUcJkgO05yEBjRP8P65PCMbhyxXc8irNncsYQyoHFw+xlIrG
	 RXROclF1stZJXRcLDh5C18OdhhJHpBF364CHaloLycOR81Hu1Wzfg33qRkKNZGMQoJDvO
	 LB5Labv9jpfwb/YM7PzMzbIsduaSDNvrtjO7v1siFexoknoh/lBUsa9txKrWvIh5IsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=fQX9iKQX;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DOIK5Xce;
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44901606A31D
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 23:51:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44901606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=fQX9iKQX;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DOIK5Xce
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 3CC691304FEA
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 18:51:38 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 18:51:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797292297;
	 x=1797299497; bh=EvxmE9UDWpZlHjuqfjG8ECzNrFPudw79NywmRrR6Nsw=; b=
	fQX9iKQX0N8gSiLQlBreqzKShkjwm/vScIZ0zURCjFwBxGSXL8wGPMjNSiiv8mzK
	m3jZ62hr8Qgyqz7NyndicM3wjnswVXY21uZEgj8fwqULPPjEJQ/juVJdkWRgxcAT
	ByhFGY+cJk6mGtGidjJ6UEnfUeMGAH/Ui5rlh7P2bI0y7Lbw+xgG6U82nfR84rWA
	yzLn0KNBSgV17emXt/ToOl397RZx5t8hPmpqjaLg+hSPn735q7VfloEf4eVYu1yb
	HHKa9lmgFYjWMNubYs2RXVgUUDuV8RTdKpFxLbwvoGXSs26JMEeRLS4VgDYv7g74
	K2Ll2+wsjEEPLYi8pkzWDA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797292297; x=
	1797299497; bh=EvxmE9UDWpZlHjuqfjG8ECzNrFPudw79NywmRrR6Nsw=; b=D
	OIK5XcehIk88Ic79ENQjKp6BJJXsD2DTMFnsE5Pkwv8Rn+AXGmo2n9apdVW8EqZ6
	uX+8fSTJno7zsWSzUNDbKP/phMEgQ1no6Al26Y5QohHeuZvTzqB8ZYAKARYLpMJ7
	/zYrof2M2ERlBtH0Sh+vcZkAnCwWlIr8M3cGSIpvzOagupf5rH+2VDtqL6M7WPvz
	DpY9gk0fCBX6CTwSA7FlDbuhzs4NXwXrRoEqhed0flBsmn7QzhyuaSua2vaPVeRv
	kz9ODfs7x1z+3CGHFSRw/Hf6ChTjX/czQ5xFhsQIHD9z49fmAqGQrNd00UHp1IDm
	3L6jti8+9ThOfSK1I9aMg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797292297; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:FwCsOKlU2IvBYAFvoTFu9A5RLI+u+l3mPitNaGp29MBPcZQ
	brlz8qFveUcfQYImREHc2S1T49v+5kceRq/iEAIYoejafU2Uw1WAABYkMgc9EKvj
	u56Lsq9O/8HT3sFdhMhrrShU93KBuax77IXBpe1ql/SgX8rDBpbZKXJFfAjn0e1K
	yL+c0dFTTT1YZWThukqsyELG6Ucq4dKDa//s5p060WlHQC/y2r558Udn3alNFACJ
	C9UKLb/EONrsHyI8xEz5vJiHoI0P0QyywPa5ifd5erc8R/46Ma8gnN/PRqG15IVF
	ED7cHkXj5UzlnUWKXqiWnGtKoEUPSfIttjyxI2g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:2M4jgMed1mo+O9px5Nt8Z3Y97iDhFAtkYgnc79crXPM=:xpGMz99IZMVQgMfMxHdbj447Qsa23YjE0AA/g3jwA+E=;
X-ME-Sender: <xms:CIEga1NfT97gPD4oez0hVvJTl7V5dPbMVA4aODEEg9Rd-z3gXFt4ZA>
    <xme:CIEga9ceU3rvlpPm2voPevllyk6YjEUhikt7qZR0z4H4ouzMF5rjDA6nfFd2N18Qr
    8YH-SbdHc6PtHMWM84ZXDRibSGu8iWFbQE0K44XBaUOhSF3Z9bZfKo>
X-ME-Received: <xmr:CIEga2-1z70GCA43qqFfXX-SQlyNS5d41Y5Ch84tP-RHhcgvmK7q8T65Evgwog>
X-ME-Proxy-Cause: dmFkZTFyOSDrOIt+GDklh7PtAgRDiqptZn5phiS/Qfq9NrRFRBJArgMPx1DIyDeY6+6xxS
    eo4+a5IGlIBVIsgpt7hzxc2Bo9Tw9RtNPOWxmxw+qyMYjNYTqtATY2VdhdZk+/1rG3jsnZ
    LIKdJp68FOEyHAvGY4PDXA1ZSRQcXo+3h2UtH3UvDtIRDaDQJfcjjrl7F3QusAFLRzjmBw
    m/DcBsjztab/V5bX4MFlgrT9KqvAobAQbmtZL40dtxJ/Grr/pDKqRhgF1bXhuwvp63ppag
    UWQzy/at1BhJ7bonuD17loM/kkaKgk0xoFvTXd+LKyhdkjXk2md3TXZDwL7RBKzfqPgpQG
    /fkEOproT5avGDhgg8evEgJta0tQFbNf7NaUaR2cYi0FflY7c0GWX+EBg8aqe+H6v/6bHp
    bukhr+fZwHDNWkxBdJInQy4Fl4mSrujQbzJh9T//qggk/h9rSp2ATSgEe5zeBiBI5qzlb5
    fGOPOchaA92vv33gZZ1/5nrutiKU1+GZlrwqak/nTw68Ci/m3aWjfr9wYKudscoso/s59j
    1baummq/jYOfiM/HZm1cZgv1llX/2Bb8z3QQPjkddpjnIXfnyFEQV/P0mZI6LWH6q1Gj1+
    0rP/XxCedNuMvbV1oDIdSiNA0o+jUet3+VfO79LlUk2901l0w/hzGXeMVByg
X-ME-Proxy: <xmx:CIEga_F59PInkfR8d_4XpgpY5_B1QNn1jAG1kIgpnjGN9qBY9J19Rg>
    <xmx:CIEga4GnYHz_-pYH4-ld-uqwimwN_JcI-KHoNeJjiSPejBe883WKbg>
    <xmx:CIEgaz4J_7PZJK6U4mtW-nzVT23skUrhty2ZTAwtTDiXaSTN2A72oQ>
    <xmx:CIEgazGi8v6rYSuwkR_VMV19CvrTiDM2tPj4BHHGs5gC7fL6TyzgpA>
    <xmx:CYEga1GpW2JkcNURh8ig_9xaoBytOc_Pz1Es7qgClmCSW--43CtKT-vH>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 18:51:33 -0500 (EST)
Date: Mon, 14 Dec 2026 16:51:30 -0700
From: Alex Williamson <alex@shazbot.org>
To: Simon Song <xinmengs@nvidia.com>
Cc: <dakr@kernel.org>, <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>, Zhi Wang <zhiw@nvidia.com>, <jgg@nvidia.com>,
 <yishaih@nvidia.com>, <skolothumtho@nvidia.com>, <kevin.tian@intel.com>,
 <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
 <alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
 <bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
 <aliceryhl@google.com>, <tmgross@umich.edu>, <jhubbard@nvidia.com>,
 <ecourtney@nvidia.com>, <cjia@nvidia.com>, <smitra@nvidia.com>,
 <kjaju@nvidia.com>, <alkumar@nvidia.com>, <ankita@nvidia.com>,
 <aniketa@nvidia.com>, <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <boqun@kernel.org>,
 <daniel.almeida@collabora.com>, <tamird@kernel.org>, <work@onurozkan.dev>,
 <jgg@ziepe.ca>, <bhelgaas@google.com>, <kwilczynski@kernel.org>,
 <dri-devel@lists.freedesktop.org>, <peter@colberg.org>, "Liam R. Howlett"
 <liam@infradead.org>, <linux-mm@kvack.org>, Lorenzo Stoakes
 <ljs@kernel.org>, alex@shazbot.org
Subject: Re: [PATCH v6 2/7] rust: vfio: add common VFIO device handling
Message-ID: <20261214165130.233aa3fb@shazbot.org>
In-Reply-To: <20261210154611.2648364-3-xinmengs@nvidia.com>
References: <20261210154611.2648364-1-xinmengs@nvidia.com>
	<20261210154611.2648364-3-xinmengs@nvidia.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 10 Dec 2026 07:46:03 -0800
Simon Song <xinmengs@nvidia.com> wrote:

> From: Zhi Wang <zhiw@nvidia.com>
> 
> A VFIO PCI device contains a VFIO device. Expose that relationship in
> Rust so common device handling is independent of PCI resources.
> 
> Add vfio::DeviceBase, a C VFIO device structure followed by pointers to
> callback data, and vfio::Device, its alias for struct vfio_device. The
> data is registration data and data kept from the first successful open
> until the last close, which can borrow the former. Share reference
> counting and callback-data lifetime handling in vfio.
> 
> Signed-off-by: Zhi Wang <zhiw@nvidia.com>
> Reviewed-by: Danilo Krummrich <dakr@kernel.org>
> Signed-off-by: Simon Song <xinmengs@nvidia.com>
> ---
>  MAINTAINERS                     |   3 +
>  drivers/vfio/Kconfig            |   8 +
>  rust/bindings/bindings_helper.h |   2 +
>  rust/helpers/helpers.c          |   1 +
>  rust/helpers/vfio.c             |  12 ++
>  rust/kernel/lib.rs              |   2 +
>  rust/kernel/vfio.rs             | 362 ++++++++++++++++++++++++++++++++
>  7 files changed, 390 insertions(+)
>  create mode 100644 rust/helpers/vfio.c
>  create mode 100644 rust/kernel/vfio.rs

Acked-by: Alex Williamson <alex@shazbot.org>
