Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938108;
	b=i8TaG06oCmi55vSwipV4IGdfbhrVhMnBG/5DR9Ape0cKdd8tWjjOXzuf0tJMwMQU4k1k
	 OCSGk8kLP0tV4tuM4AhwJjlAyIAwuVqrao0C94KH5ADyEcESimIIfsD45sqVmdb6Mdi2z
	 /Ag+9zXnAU/uE0lPYRohXohaTDKuPiKxr2HY6Dgy6wBeRvvYPl8yk2S7U29N4gJmG53rQ
	 lm85j6YdO7hMp9AGjijfY2fTflluO1xUEtjAN32+n0iTqTfJAPTuxTFJxohZb+8MC+bLr
	 wsJkooi2ymSTKBw86VFCA+vsIXMMmr2ivU8BfpVz7i5rnJoGMvNJCMqeXbHpQapogvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=vGLmma7Elsg85AQ4rcV7P/EtqaCxYWlsHkn9fDixFds=;
	b=EQa2eph86Jkk51qGmNu0zvUK0nU/Edh7IZ3V7nZxAbZxVTlzYLSpU8YaOLYq6aGZQ2pb
	 crqGPSO23oA/t/m0v5eZDx8zzMomTEc3zmgpt6uO0Afd91C3d/8y9mpm33GJJmOgDduJk
	 gGzexCYUDB+zOiPlmuZVCJs6WEri3CiMsCAz/DrMJ5FDZy8WgkUXS219KbizH/vn3PFsQ
	 0j+0SFL7jBAmVnZ2A0HfGdPbhbJQvzLroAZZTqbeqHKCmv/CAklotFMBAKkz5SH3cN/se
	 flzSHEidi+onaOq9pBP6we0yaLo/Wu4A4z6omZk8RIR+llsNdKM8A1PH63m6Sc9t2Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ib+UWR3i;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E065E606A32E
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 21:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E065E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ib+UWR3i
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f146d5607aso17665ad.0
        for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 13:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796938107; x=1797542907; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vGLmma7Elsg85AQ4rcV7P/EtqaCxYWlsHkn9fDixFds=;
        b=Ib+UWR3iMH6xEUsR+yd/uviCT228dRPLwpambBub63X5Ac1o/U9C/6iAEhXwv+ske2
         yy8zFlTterGOlw8xb7Ou0XQRnI6mMGFWIvoBMrMgjEsgQzsZkZDLPk00ZsKNKK5aZycs
         ZI04RtWVQkT/S/oXr2ZIHadhkdk+pYfepaniBMGl8f9NMNJ/5zQswXrVhiXSUOV9ZT8U
         YRNZk2oV2lfZKu4qLOGnqzdNEeRGqLTTcJA6qODaGR2xmJnsP1F04IVJ5uXrE4CVBW/S
         JYtZdecVO40P2eiYFsXOz8LzPMWY76y197acaE768UNP3lWTvXWSArWowqGrqIM0rhia
         LRdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938107; x=1797542907;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vGLmma7Elsg85AQ4rcV7P/EtqaCxYWlsHkn9fDixFds=;
        b=20o7FAU/bzCejv/1NUOYxwgJPqSe5JwQ8+4UTxbb2cBsdVdm/kcMmPnmACM6qa2UZc
         ju3uRjARulWt4yOFWB0TwIH97aP79so73dIahVNTCsepsHvVeXUlpkn999PY84kXRlrZ
         Auo6NGnSC+ifA7Znh7z+Fbr0eicT1fklOH5g1ox1lYdMb1763qeTuTCrSE2k50lQwXSW
         /HqcKdGpMX/NzScTyl+Vqnv/edH7Z3wzcIM5wGpG9vNV1On0lJcDxU0rNqMFXyRtfs+f
         ajHW+lO04PNES0fQRYQ2MIrVT8uhTOWnsP7q9zpdBUcClbciBr10urnv4FJ3NVZW/G7N
         Y47w==
X-Forwarded-Encrypted: i=1; AL+hErH9uMT7q1NW0dOSHj2x8gdOTszZyEXyg5v7/ed5HIwKbdbb51PyHIZvVBLtZeTgqyxd9x5eHKtwCc/WwE94yQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFqOyrNxVlU93f9ahw+yZ4HXjamtNIRRTFywzEjjGm8aty7tD1i
	NO+IIyoX14R8uPy//1TTzOtTDMCU5QohwrlikmKt99AT+LJPyu/1QfMeNXzxxguDdQ==
X-Gm-Gg: AZFdTZdDYpMhOP9Q2kYrlD+iqDeimrkWVq/JHPq7CkAdU2rKRSHQVhPk8uIIRvOPe9P
	PalVxXg2WSE2lUL+001n6dQmYofl4ifTpZP157+IYo/ULlHf7XOnGLCiZw9fDpkT1nBwqhJ+1lC
	T1aH2j7bjU6VSneDHJddcJ+3c8r5ZaJNuNM8SBm5BrL1UWPGlejaIeQtZ6UGGN0SHTnxDOuhegS
	7yyvMwutCNMePgOj9lg4JJ6Vj1g1l8qf+TWkpQkex1Ze9uqnkA+3n7rXuO7y8R3Zhs9MzFxGHSR
	kyaHHq/jbpGOHJnVsq7AvQQOp84OZcju6qyj2AEgYAUMI13AscD0T/kH2u7CtypbPGS5Tr4OZUu
	tiWIybX1BcLF6Ivzfaa2GqBDFSvuP2GtOayJ+pVUXjrRMakx5SzvB0umS3TiPlgskjMxiAVO6gf
	I1CBF2w03zm40quOYmzdWM1qWab7HOouBQ9SI02gOcafa1gyR2QBl7XW3Qz2NZcm2lgSbRe7w4x
	O8Gg8nBjojESvOCi+XePyySKffgfguO7vojXJGRWS8m1EGKX6otT9dwnwJecgFAvMWzN5ru0W7n
	wz2IjhXg5VEmgTrLXbbnBrHvzpeNq1YaQjClrTOth+9rWUFOl0nDwxPAgG+d8F3fNxfvL18awNK
	c2NopXgl90ZC4/5yvjq/68K5DAHsgTugBFef88unOkP2ct/8PPaWqKPjj3b1EsBlbuvHUVglM3a
	79HmvH/B0bsBFDgBlOMd+M0uoQyWFD7RxeSKCaOujNsItckI+PfHVvy1e/GjjD/0cmI3KFt2uv3
	BIhRvwA6jWiB/p7mAIKwuzJDH4kaougH+kpWk0=
X-Received: by 2002:a17:903:8c8:b0:2ef:d8bd:38fa with SMTP id d9443c01a7336-2f47e23163fmr236685ad.16.1796938106914;
        Thu, 10 Dec 2026 13:28:26 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b9556d44sm618629a91.11.2026.12.10.13.28.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:28:26 -0800 (PST)
Date: Thu, 10 Dec 2026 21:28:22 +0000
From: Carlos Llamas <cmllamas@google.com>
To: peder.bergan@gmail.com
Cc: Alice Ryhl <aliceryhl@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Arve =?iso-8859-1?B?SGr4bm5lduVn?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] rust_binder: Reuse the free-index node in the range
 allocator
Message-ID: <axsZdg09sA1OSW30@google.com>
References: <20261129-perf-binder-range-allocator-v2-1-dfb801051c61@gmail.com>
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
In-Reply-To: <20261129-perf-binder-range-allocator-v2-1-dfb801051c61@gmail.com>

On Sun, Nov 29, 2026 at 07:49:07PM +0100, Peder Bergan via B4 Relay wrote:
> From: Peder Bergan <peder.bergan@gmail.com>
> 
> A tree reservation prepares a spare free-index node so releasing the
> buffer can reinsert the free range without allocating under the
> process spinlock. When the allocator selects a range, it removes and
> frees that range's existing free-index node.
> 
> Keep a mutable cursor at the selected free-index node and remove the
> node through that cursor after finding the corresponding descriptor.
> This avoids searching the free tree again to remove the same node.
> 
> Convert the detached node into an RBTreeNodeReservation and store it
> with the buffer. The release path can initialize the key after
> coalescing the range. This reduces preparation from three fresh node
> allocations to two and avoids one free under the process spinlock
> per successful tree reservation, for both exact fits and splits.
> 
> Reviewed-by: Alice Ryhl <aliceryhl@google.com>
> Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
> ---
> Changes in v2:
> - Run rustfmt on drivers/android/binder/range_alloc/tree.rs.
> - Remove the selected free-index node through the mutable cursor (Alice).
> 
> v1: https://lore.kernel.org/rust-for-linux/20261126-perf-binder-range-allocator-v1-1-7d924585d735@gmail.com/
> 
> OpenAI Codex assisted with coding and testing.
> ---

LGTM, thanks.

Acked-by: Carlos Llamas <cmllamas@google.com>
