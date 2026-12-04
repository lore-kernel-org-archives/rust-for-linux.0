Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796419385;
	b=BsR/WC+Cqs1XN2TY3OcnWwt698SrR3X5oTZZQ2zv0FwqpiU75x5lvlyU8Eb1MI5Zzz00
	 5qBAIFPClH+CugO4ji4dp4p3AS+yIiLbVO0DbUkNFh2DzWPFCqiB02Oi/S9RkbezVP+zo
	 4A2sKTMTALNAsgzTTbiTbu1b3H7V5lcEUjVdZTpf89OyMSHYW51jpYAyJvpk1DUktxGLA
	 a5tMZ+bUI2N6Ml4+sVx+MC3Q6LBaJzHyGBk0PSlUpi1Jfj4wK4kbprTWr0lsyLOmVebpv
	 xrB7RwZu65nLxRgl43dJofaF7BsazIVA1pDmRmIrK67k3+61G2trKVbm5uglmj9cgeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419385;
	h=DMARC-Filter:DKIM-Signature:Received:Content-Type:Mime-Version:
	 Subject:From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer:X-ZohoMailClient;
	bh=aTrG2U3nnsahZNHEmxNMi33V9p9IP53O5HAC6ElbmRA=;
	b=P9DjQ4pq0cdCPX70xExbM2K+AWEko4AbGUQO8UETQBSQCXowOj5T4G8XvOTmIG3UtIZG
	 SzwzUanC9YCLamHYspC8ircNJ6b29R0PNiEeWZRRbykScMu4o84nAIuJRfHchDzKpMJ/8
	 NmB0vyyHILY+VbPH8yu8jY5h3543AiPMj5xy+lNpNN4AQutuJb5skcY9VEMl+2OcmANmX
	 lA4ZeE/EZzaj2z7q/bBaBdoOLkm0Lj9MS9217TCI7H3wu/wkAhpaxOWv4YTi6d7mBo9NI
	 jkC7gJm8oRy8nIc6bHuIysaxEmVBMfRolkSijiYNkB73GX5xpI5AFuwWnV+yMCWk+eA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b="UtI/T+yG";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 038BD606A32C;
	Fri,  4 Dec 2026 21:23:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 038BD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=UtI/T+yG
ARC-Seal: i=1; a=rsa-sha256; t=1796419343; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=CR7Y3J0vAOM+m+PDHt7HYQ0th+nIOO2xi+RgdSMlI2JrvAFruu8Ssv7XuoZHU0hUy8be4zVpsYZkR+4e1a1cy+sOtCUnBlUwuknritsG/7EMtdBWbZBLWTeRfgwaiUkOcO8TtsOz3yYuP/Nc8FLizyK/S8I356T9P7OobRFROBk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796419343; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=aTrG2U3nnsahZNHEmxNMi33V9p9IP53O5HAC6ElbmRA=; 
	b=nNo2psFIojXtlgn7RDt/X1w65R039U+kGOXWBtKJ/XbIbh0WLyWcL9ErXN6v8ptp+DOY9ntPdpNdSNZEd7RAj8tR9yO3HhtQzhqblkEBccis3BLsMX6jnuQXrDvWkNlXNs/MsTcX45Svll2NmM/rjnXkerGXIfmEXftqOmKl4Q4=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=daniel.almeida@collabora.com;
	dmarc=pass header.from=<daniel.almeida@collabora.com>
DKIM-Signature: a=rsa-sha256; b=UtI/T+yGgGPZ9/HB3OpgWFPqTmOCRHe0NcJRfcpKPspjDfRaWfs4znElm+pCR4wiIMhsu6j+A4y7lBApAs9C+4/4zWM9PMTeeAnfTrQAJL5LvVKI5lMFVbZnl1oTiFTWHqTNx+5TdMsEm8noyqV9+5j1XGYW+ILJNQfcbwl9OnM=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=aTrG2U3nnsahZNHEmxNMi33V9p9IP53O5HAC6ElbmRA=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796419340277463.0298808877568;
	Fri, 4 Dec 2026 13:22:20 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v3 5/5] rust: drm: gem: shmem: Do not free SG table of
 imported objects
From: Daniel Almeida <daniel.almeida@collabora.com>
In-Reply-To: <20261203-rust-drm-gem-shmem-imported-sgt-v3-5-8ca393e83e20@jannau.net>
Date: Fri, 4 Dec 2026 18:22:00 -0300
Cc: Miguel Ojeda <ojeda@kernel.org>,
 Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>,
 =?utf-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>,
 Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>,
 Trevor Gross <tmgross@umich.edu>,
 Danilo Krummrich <dakr@kernel.org>,
 Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>,
 =?utf-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Sami Tolvanen <samitolvanen@google.com>,
 Lyude Paul <lyude@redhat.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org,
 nova-gpu@lists.linux.dev,
 stable+noautosel@kernel.org,
 Deborah Brouwer <deborah.brouwer@collabora.com>
Content-Transfer-Encoding: 7bit
Message-Id: <5D7E53C0-9FBA-4F8B-871A-AAFACE4901BA@collabora.com>
References: <20261203-rust-drm-gem-shmem-imported-sgt-v3-0-8ca393e83e20@jannau.net>
 <20261203-rust-drm-gem-shmem-imported-sgt-v3-5-8ca393e83e20@jannau.net>
To: Janne Grunau <j@jannau.net>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-ZohoMailClient: External

Reviewed-by: Daniel Almeida <daniel.almeida@collabora.com>
