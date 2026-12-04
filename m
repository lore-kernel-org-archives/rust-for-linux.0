Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369043;
	b=kcfAN7q1GYhvpGar2n7BqveqW5Oe8tnDiVdp/RYX1KUQBbN11VqJlE9NnTt9bFAAYoPX
	 xsv+9NMIc+yDRUgZ0nBG3KMd4Y2AcQ8drZWQAX6lhNuBqdUQYz6FRUhdiGfSdfpMoymtq
	 /DwLukABhsd44TTv7hKrA4Nc0Ia7YbOrUXl6a2WbbFcxj5jRt4gRBkjhEt3WpEWB+NZj/
	 t73pbqti2cmMtFPd+yZ7vVyyl6eNIE0/kylK10WHHv6bLwlDu2CizGzzlvdQCAx10MUJF
	 NIT1Tp5gOOenb+AkhUA0QdO3LNkTCTM8P58/KEiX0BFIenIh+SS8tAReCOMn/HjKriw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369043;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jRLuxFYAZ8cG1yI/uyIeIurhZnZaLfgqybV2bqz4paQ=;
	b=qxiRMYy9wLcFsckmXO09qTSkx5Cfqzdakk1KAtltV5XYylzQLM66oDSkcpdFAVNU3kur
	 hDa6Qi0Y/advbd0aYxnxcgOEFY0uo95OmGYLf/sLRDt2JNFh3f6EoYAxM89M46lY/Bi3y
	 6lHxTqgaAHnoMfGE3MH4AjU+bOXoPEEAVODJG+jWqPvhkKKL7r7wTvM36PhyOBJUlBL9z
	 jNs03vZiEeZK9MADs70UlHdpN58XHNPpF/M5tov8PH2Fivr5Qe6qezZ0p+s/3MPFha5UT
	 XdbMceMfjbip8Qi9OsfcyWz4hp74qrnUV4YqG/BQllDMM28YZs0+1qSk0pZ6qv5RmCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 25BAC606A322;
	Fri,  4 Dec 2026 07:24:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25BAC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 9C837245923;
	Fri,  4 Dec 2026 08:23:55 +0100 (CET)
Date: Fri, 4 Dec 2026 08:23:54 +0100
From: Joerg Roedel <joro@8bytes.org>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Will Deacon <will@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Matthew Brost <matthew.brost@intel.com>, 
	Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>, 
	Robin Murphy <robin.murphy@arm.com>, Boris Brezillon <boris.brezillon@collabora.com>, 
	dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	iommu@lists.linux.dev, Deborah Brouwer <deborah.brouwer@collabora.com>, 
	Sami Tolvanen <samitolvanen@google.com>
Subject: Re: [PATCH 2/4] rust: iommu: pgtable: add iova_to_phys
Message-ID: <axJqZlh1WdkVO-Ua@8bytes.org>
References: <20261117-tyr-remap-2mb-v1-0-2a8efd4c8180@google.com>
 <20261117-tyr-remap-2mb-v1-2-2a8efd4c8180@google.com>
 <CAH5fLgjwOypVwBGaac100KiyCCwb+SqQU6Fz=CO98tJCd3zG4w@mail.gmail.com>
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
In-Reply-To: <CAH5fLgjwOypVwBGaac100KiyCCwb+SqQU6Fz=CO98tJCd3zG4w@mail.gmail.com>

Hi Alice,

On Thu, Nov 19, 2026 at 05:23:22PM +0100, Alice Ryhl wrote:
> Joerg, Will, any objections to merging this through drm-rust-next?

No objections.

Acked-by: Joerg Roedel <joerg.roedel@amd.com>
