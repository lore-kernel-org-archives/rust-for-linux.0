Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992310;
	b=Vg4DNBWznKjFwddVnJ6YHLqb1rN1FhWjGyNlEppmaz90iTeziWnux2IMNsQfAJr6qEVG
	 YJHs9UaOLItYo2WIeZFBhUTH4Jdbwf/NQTmlIOBU0GNj0aWeoFO0A0p06VDz7HDGw0MIe
	 bKBiAB0Skj7CMeu2zhIz1ipbA0p/ljKciWaR0KB20C477dhyEp0mu99XIh03UMsBvPIQv
	 7JGismmayj47lYPZ++BDVYsudrbhqKSI0jMRHpaEKvSdS4J5kv6Ut/ASQ4nOTNkqk6Cbk
	 fra03bChVR6yNWxRZOzYyDv0DyBHBX9QJuC85h6wyWglkmDX9Ga984SWY7WvpLxrBoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992310;
	h=Received:DKIM-Signature:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:From:To:Cc:Subject;
	bh=LmvF0N7K0Enl+vd+Uf6MRhY2VJfsyVdO/OxKcYyd3gg=;
	b=FqmFxH37UMt7/TUUuUg54HDCDHZ+m9VeHWYnufF/97csenmcx7xLy1rVtDgCnpDMyJzQ
	 eSjQFWdSgINtWAhoM0sgh8jMr1z8RX1c2+4YGKtN0mscR2ZdbOKiv06fba2DH+ADbHM+G
	 PqEMjw8Dx5XXVwXWJi5kDWIETUQNtfEok6UQYPjL9Qh7xa/o9ViJJgB9wEFbaAWlIFcCv
	 8fznJ7EVyotynmt6fYp8ibo+FBhDOYz/o3xp04aksKKGmJM+iGvqT1tTxPzTNpXf2ZMz2
	 Tl+aCDqN5aB247QsOhKg378upGo6cK0veLArjJCLdbYTfkQAJQfHvSxz1A29W1v50mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VRrVAGtb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E06606A325;
	Fri, 11 Dec 2026 12:31:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VRrVAGtb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45F891F0092B;
	Fri, 11 Dec 2026 12:31:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796992310;
	bh=LmvF0N7K0Enl+vd+Uf6MRhY2VJfsyVdO/OxKcYyd3gg=;
	h=Date:From:To:Cc:Subject;
	b=VRrVAGtbXjTm+Nco/ZcQExpQHqZWT+XM4HWjVg0cKAT5A77iUryu/gSeJqu+gGk5Z
	 Zc5Il7cxvCJbxhiE1AfRHVwbkf17IEUdpJv9fK94EPf9fYmhaA9uepLJjneq7rMwtV
	 W+/IeGvIRXHI0ZEyotWOp7RrulcLk29p1PaLum3SyzQ4Qmln3u2pdrePp1PdFKvf9u
	 j+Q/Zy3TWnp/AsoJIfkHUICwM7nRDJx1zZJQ0AY2s4HQ8ze1We4ci2bvLLVRTHQwXq
	 l/ky6wwv0TGQGP9s7BAuujEobBv4v8copC5isXXm5j50hQ5dqbjDjC2D4Y9TBrqdnE
	 bUYAFyTchLZtA==
Date: Fri, 11 Dec 2026 13:30:49 +0100
Message-ID: <20261211133049.a86d4abb085df167@kernel.org>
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
To: Breno Leitao <leitao@debian.org>
Cc: linux-kernel@vger.kernel.org,
 rust-for-linux@vger.kernel.org
Subject: [GIT PULL] Rust configfs changes for v7.5-rc1

Hi Breno,

Please pull these changes for the Rust configfs abstractions for
v7.5-rc1. There is one fix, marked for stable, and an update of the
'CONFIGFS [RUST]' entry in MAINTAINERS. I moved the tree to a dedicated
repository, which is also where this pull request is fetched from.

Best regards,
Andreas Hindborg

The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/a.hindborg/configfs.git tags/rust-configfs-for-v7.5-rc1

for you to fetch changes up to d66375eec700313ea6f31e65d2902476e1caba92:

  MAINTAINERS: configfs-rust: move configfs-rust tree (2026-12-09 13:44:54 +0100)

----------------------------------------------------------------
Rust configfs changes for v7.5-rc1

 - Set the module owner of configfs attributes created with
   'configfs_attrs!', so that an open attribute file pins the module
   and the module can not be unloaded while the file is open.

 - Update the 'MAINTAINERS' entry to point at the new dedicated
   configfs tree.

----------------------------------------------------------------
Andreas Hindborg (1):
      MAINTAINERS: configfs-rust: move configfs-rust tree

Shengqiang Zeng (1):
      rust: configfs: set the module owner of attributes

 MAINTAINERS             |  2 +-
 rust/kernel/configfs.rs | 11 +++++++----
 2 files changed, 8 insertions(+), 5 deletions(-)

