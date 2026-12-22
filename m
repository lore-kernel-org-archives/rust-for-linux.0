Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969403;
	b=E3BixHLNddaSlqWQa22cv9lrcw03y2MwVCYJucSqXjS3by47Skbtwjl3l6l/LwinYpD3
	 IOMS/dy+0v5WxxWjcyCfdUtAEFfcrnZbntoWomtW5s5nSp1ZlXW/pt35Ke6oYpfkY6e5i
	 LxEcXFtq01PANjpfGnEqX+a6ufY9AMgrAQqU9IPXzuKH28APgHSXYE2IBy3QHseEL8OOw
	 +EaYUmhYMQqVeJOPFb8wLC6A144ZM0Bw5jaSmEWhNN7iuruArcr06NCwsp/gfw8bOM3Oa
	 mNvXae1Zk1WKvlfCpLJzOx6t5C3RhqkESfEQnD2adB0T/iKkRFYv8xn7at7r3HoxTNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969403;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=YdsNeZPk2XscQxfb8j5Z4VO+VCPkUB4lBbCOfXz6IoY=;
	b=jpekI37deIgWMRfq/LKv0uDzblto1WqekX37PIv6zChRpb1b/59cNT156gAGgxKcw+Fm
	 1Uqv0sg/3FwuC5+lzPatdLsMxlISv6890IAn0bM1/A02iJ81mu6ItZVwYnC9Ojjto90bz
	 E7YYDKMdDtY6venzBP55TDhFT3vXDG0tlUbk7cmo4WyeR/NEHGCLM9WeRSbuas9iHLoe3
	 o5CrPS1z4oyWd+S+twRCfOaKO6HsEnyfv6691+3AVOA887hBtlVTKMBLBFmX5HC5jCLnE
	 sU+XN7HmZ1/z/GEtH5m5on8rXVe1SNoENQhslIW1R55Rmc824pwVlHPRDnFIVx3ifXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mp/KDs65";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CABB606A688;
	Tue, 22 Dec 2026 19:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mp/KDs65
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 413841F00AE7;
	Tue, 22 Dec 2026 19:56:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797969403;
	bh=YdsNeZPk2XscQxfb8j5Z4VO+VCPkUB4lBbCOfXz6IoY=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=mp/KDs65HfjSNocLAq7U+V15qS6UuAMGBcR5OHJuSkq5+qCUybLPFMTIAoW4ilbdd
	 GpOQe24wRu6vDt1r3GMr63muZ7vyd7jCdtt+NrtuI2mqcuEq/jj9svbedJXJa6MdEH
	 ggC/Q23VmMUsIzm65FsnbMQxtos+oYLfIbx9s4PXL5Nxnp49IEPk3xc9hRw4idZNuG
	 URkCoNfFoZszMmx1Ruz5/x4yAi2LhIE3Q/yNNKtlvTcku97aHO+pwTBB8B/wAoN1Xx
	 /UndVZXJgu50tnakn3SGRCSUbdBjyYRGLM5zba+Sp8uKQYFYk3BwR2AdUyXffMPOd7
	 vVFkF9VNVSYPg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 33577380823D;
	Tue, 22 Dec 2026 19:56:43 +0000 (UTC)
Subject: Re: [GIT PULL] Rust for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261219193021.127562-1-ojeda@kernel.org>
References: <20261219193021.127562-1-ojeda@kernel.org>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261219193021.127562-1-ojeda@kernel.org>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/ojeda/linux.git tags/rust-7.5
X-PR-Tracked-Commit-Id: 2938a4ce7d8908f00be484056e9783614de26fc1
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 68498c53377c7d6a5f78783eb2fd00f0456700f0
Message-Id: <179796940241.1166485.13384137602517379029.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 19:56:42 +0000
To: Miguel Ojeda <ojeda@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, =?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>, rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat, 19 Dec 2026 20:30:20 +0100:

> https://git.kernel.org/pub/scm/linux/kernel/git/ojeda/linux.git tags/rust-7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/68498c53377c7d6a5f78783eb2fd00f0456700f0

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
