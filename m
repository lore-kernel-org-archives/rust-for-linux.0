Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759303;
	b=E81G8mQu/8ooRr8pyIzHQgicfVt8VLvk5bcRznUpOpiKedFh9xRR+28hJ631vm9rO3cY
	 Nwi6e5mBNg3HPOdbnsqHH1hKbkVIwuO88NcXCZOs1fkEeJgR/fjzy/8FFUq8Zl+pqLGaE
	 LhbskYtBFSfmhmnh8erupI24E/CfLuGdN1bfz197KJYU1/89t1rQjSc+oFLbybHUr2Dc0
	 lTdKmrl4EVWv639Lu4ZDpCKgUJFgN/nm4irecG5/8/gB4Ig1GBtOJmBPYfv+qXwR4N5II
	 Pe0lFDV6xflbR12Fr9tkubIVHl8s+BNFCs7K/y3m2k7e3ZSHPF80IQDShUZlofQimdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759303;
	h=Received:DKIM-Signature:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:From:To:Cc:Subject;
	bh=Rtkg9a5HrJCQmkomaoJ0yfh6LSk/4yj0SkLQ3FiKIZg=;
	b=uLpA1LaNc9WQHfWI4LeCjJOEPiqppnmOWJBJ/hdzFY+WXZ57qVhzhgMXXEUWdNloB6W2
	 A/KQXSxQOygHbBcveJnmhK5xbPCqYM3Lje5Zfw8y5VJzEaBrbUufYqnIhHjQqZvWU8Aoj
	 Ehn99Mw19il2opWGKql2+C3ykEt2W84/Pou5KTLmrvY4W2mGL4cKkkLoZ3P4FLM73mRaO
	 JUmuwrOAJIKwRPcl6gC/DHN43DHFWPFw1hJ7+lW/3IeIrtrpp3duvjAHnzobT1UHTD9eG
	 m7aBMG+NV+StgygutCNI6BHes8xWxpSw2P73hTb5Zbi7Q7OXpbimngAmiyIuEwdY/vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AlfdzzjB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01AD2606A31D
	for <rust-for-linux@vger.kernel.org>; Tue,  8 Dec 2026 19:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AlfdzzjB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B20B11F0092B;
	Tue,  8 Dec 2026 19:48:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796759302;
	bh=Rtkg9a5HrJCQmkomaoJ0yfh6LSk/4yj0SkLQ3FiKIZg=;
	h=Date:From:To:Cc:Subject;
	b=AlfdzzjBfLZ40crRtljtVxRcl0DHwa3W4kcjaHtmBup7Gv1d1KJAieUsuD7fFMk36
	 jSKRjO4vbP0HhhxDftUUIHrwAW6gILZIuIXkkmDKqEAHy+Sca884/LoP/Gp4Am4zQA
	 yLe26hUVy8aRm50b6UIFmnwZFQWzPrsAkOicvrZ2wrTS+YuvDR2CgQDXHgUc/2N+AP
	 jsZcAa6HM7CLKc8exVUZxaHfwFz0F5wn7qLpsBanCOOMi3O0kVQ2kC1ZAuf2toYKGW
	 wp7Dg6rnV8axeDPHCtg3Q43oa3Ju0PIdhESKtrcRQGMHsQTQPfwXchNKfhKwcQZWKC
	 7amQdPU1R6Q2Q==
Date: Tue, 08 Dec 2026 20:44:14 +0100
Message-ID: <20261208204414.81a0c506c8904ad4@kernel.org>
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
Content-Transfer-Encoding: 8bit
From: Andreas Hindborg <a.hindborg@kernel.org>
To: Miguel Ojeda <ojeda@kernel.org>
Cc: Tamir Duberstein <tamird@kernel.org>,
 rust-for-linux@vger.kernel.org
Subject: [GIT PULL] Rust xarray for v7.5-rc1

Hi Miguel,

Please pull these changes for Rust xarray for v7.5-rc1.

The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  https://github.com/rust-for-linux/linux.git tags/rust-xarray-for-v7.5-rc1

for you to fetch changes up to fe0612239662b50da2fb7b95409be1f3aa7a2f1f:

  rust: xarray: add debug format for `StoreError` (2026-11-23 16:30:55 +0100)

----------------------------------------------------------------
Rust xarray changes for v7.5-rc1

 - Fix false positive lockdep warnings caused by all 'XArray' instances
   sharing a single lock class. 'XArray::new' now takes a name and a
   'LockClassKey', and the new 'new_xarray!' macro supplies a unique
   class for each call site.

 - Add a 'Debug' implementation for 'StoreError'.

 - Clean up the formatting of 'use' clauses and of a documentation
   example to follow the kernel coding guidelines.

----------------------------------------------------------------
Andreas Hindborg (3):
      rust: xarray: fix false positive lockdep warnings
      rust: xarray: minor formatting fixes
      rust: xarray: add debug format for `StoreError`

 rust/helpers/xarray.c | 17 +++++++++++--
 rust/kernel/xarray.rs | 66 ++++++++++++++++++++++++++++++++++++++++++++-------
 2 files changed, 72 insertions(+), 11 deletions(-)


Best regards,
Andreas Hindborg

