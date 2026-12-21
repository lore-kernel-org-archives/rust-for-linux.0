Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871790;
	b=X9lIAIam63ba6usHAfapx/JVAkohys3dhp299Me4Pp7mSIvfDS0VHdmk139by3euHYha
	 geQ+JC2TpGVvwFydr9+mHvJbh6BcrhYo+kY5Cl0tfWJQwdlwBdMzP8baWoApr6Yyh0WUR
	 Iai/ZF8vfFXdfdIA2fMLGvudM0ORPfCUBSLBjpoXQYLsHbMPv3v9wGzP5ziwjJ5XhdAOB
	 JfHUUxLek/iNHCWOfvmdmp0aEO/GaQr1B9Pb7Aze6vTotD7y+cU64kZcc8duymRNlERuV
	 mJPe1/HiaVEJ/yC/vblGapj/GcZ5yzYLH3CBNUBg7o9jK0I2U4Wume2ncl9huZXKJ9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871790;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=r7S4BMgZLm1nTb+28Dfpa6K6+nxCTvIDGNttry6wiBs=;
	b=zy9ka3tbR16/MDR04mrTTMUanLyki+5+FZPr1I5IewCLz84UfHojcfMp+v/uZW4PFFeS
	 8Joszm2sFmZ7odC+fgAlCSqhoUP43eOP/cZ7EefIhUpysvHW0SOC6cZP/YcBs78szyJY0
	 hAV8Gkq2YUg2p7fUyTUJOBqPPXytBOq+pqiC3PktzxnZRl0YN/8dKrcOWRYJv6uGdNLdl
	 OnRZjowtNRIJgc8U/qYjaMAdR/L+uJPfG55PnVRd3gw1A2dQ7U4gQP4uP0V41S5A1NM2p
	 yZk0y7Bc/VC6o3cXyUNTB/zmi5QJNdKJplozFjULThhqON75+SGa67qAGtue9gFFJQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=sKD2Lqav;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6125A606A31A
	for <rust-for-linux@vger.kernel.org>; Mon, 21 Dec 2026 16:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6125A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=sKD2Lqav
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
	Date:Subject:Cc:To:From:From:Reply-To;
	bh=r7S4BMgZLm1nTb+28Dfpa6K6+nxCTvIDGNttry6wiBs=; t=1797871789; x=2113231789; 
	b=sKD2LqavqBYJJHsf2ZASjba1r7mN143zZoArDz10LTr0+ZKqV2ufPkc7P8EgqH84cICknDeH4TG
	uy+YsucUVSHK/ohp/HzNNxjBL2bBmCgFEOPHvqvi4b+0kTlJqyayfhJy3PUo2srToeHVfG231akBz
	yi2jdE8A3MaB2JLiLIl6mJ1s/HItXoVF0O7/c4gfpGH2xWE8NzOGqNfh/P+My/Unbl+VUP09s8m8m
	0zXeOenhqSuJyLALh9KuIeQ1fQSdiPT9jEmY2DRJ21hG/vR5svxxey3445d4HZ8ro2xFf6ft/q7Bo
	A/LVlGXqukdJpEz4rBX4Ypp29zRvpbfkGPLQ==;
Received: from [179.105.94.163] (helo=prince)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <mcanal@igalia.com>)
	id 1xfgZt-00000008lTr-409Q;
	Mon, 21 Dec 2026 17:49:38 +0100
From: =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Faith Ekstrand <faith.ekstrand@collabora.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Steven Price <steven.price@arm.com>,
	=?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
	Liviu Dudau <liviu.dudau@arm.com>,
	Akash Goel <akash.goel@arm.com>,
	Karunika Choo <karunika.choo@arm.com>,
	Lukas Zapolskas <lukas.zapolskas@arm.com>,
	Chris Diamand <chris.diamand@arm.com>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>
Cc: kernel-dev@igalia.com,
	dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org
Subject: Re: [PATCH v2 0/4] drm/panfrost,panthor: Refuse to export WB_MMAP BOs
Date: Mon, 21 Dec 2026 13:48:35 -0300
Message-ID: <179787170959.4178989.15678582843604974418.b4-ty@igalia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261122-pan-drop-dma-buf-hooks-v2-0-2ed42dce9db6@igalia.com>
References: <20261122-pan-drop-dma-buf-hooks-v2-0-2ed42dce9db6@igalia.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit


On Sun, 22 Nov 2026 19:14:48 -0300, Maíra Canal wrote:
> This series follows up on the discussion in the V3D cached maps series
> [1], about how to handle CPU-cached BOs that are shared through dma-buf.
> 
> As pointed by Faith and Boris, when a buffer is shared through dma-buf,
> there's no way to ensure that a client will properly bracket their CPU
> accesses with DMA_BUF_IOCTL_SYNC. With WC mappings, waiting on fences is
> enough to guarantee consistency. However, with WB mappings, a missed sync
> can leave dirty cache lines behind, which another client can end up
> writing over.
> 
> [...]

Applied to drm-misc-next, thanks!

[1/4] drm/shmem: Add a drm_gem_shmem_sync() helper
      commit: 89e8c65d1215cc066de16a9c27f602a1cac66833
[2/4] drm/panfrost: Use drm_gem_shmem_sync()
      commit: 940a9bcf484360173721fe695f4b0739c8898342
[3/4] drm/panfrost: Refuse to export WB_MMAP BOs
      commit: 67660e3b8074fc4db1259020fef2d0e63017e4ff
[4/4] drm/panthor: Refuse to export WB_MMAP BOs
      commit: 1223ebe9604b2eca5d8f56c15a239b03ae332a83

Best regards,
- Maíra
