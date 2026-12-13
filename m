Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181958;
	b=hDHaoE6Mpl4/zzRIKzLP3J0rWT7aKdC/1w0bOisa8zOGgMcVaG7qPxDyUmx6rOS605sW
	 krHAbQ8C7V3yhHbtz9rhTw4IFMtM4ZH5YpZD8Yelze7OtCIxcOLmzkDEpc1dqjDTYpuXU
	 htOIKEidqpUQw/igQDLFWn9Oo/5NqTVx7CF/h44Evj2CtjNdiP8gYz3XxrmbuZjvhMCok
	 r+yCjU57Hvxbm3gt2eEIfjKV0PpCBhchYXHBjvHBClnmRy9R4o4Bi4qcXry/nEWgIiuEI
	 L2rdgAYWRdA6zzUpKHDloB89Ye6K85OvNo4qsxtZS59K2C3eO2x5M5YbwW7T+Dmcbow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181958;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=V7cEfahMkCGAJbcuDBapsLPrItnKSJdmFa/4lg0gQls=;
	b=P8QetvIytRYPPMqlgrWK0P3r+l6bsbqn+IGOgnAS08E2nsqO/+2/fHZH5o/rgsGOx7RN
	 lCkDqg2L+ubB7kAt3QrYFOie5n/qOJ7MDuhHnORu6Ec9UI+Uf9fsDN527opOm7ih/PNFs
	 7I1ySWTLp9T46PcwJeJfX4iq8V3MWRz2bz0+AVElljFtPR13LwQKIBeXcd8mdCaWWWOoQ
	 YMbA2VQuPHq4stoSEFt+RJLHkZX6Ct+11lMqgfqPOMViIGc3xmi9fIHogaF4Z07647Bn1
	 nlBPMG47XavfIJ+znzQR/RKJKmOfXFuH5kUzGcq5XfXR8jW+UCMtRQ3dj3jy/cFQSow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2d5BzS9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1177606A31D;
	Sun, 13 Dec 2026 17:12:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2d5BzS9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A43CB1F00936;
	Sun, 13 Dec 2026 17:12:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181958;
	bh=V7cEfahMkCGAJbcuDBapsLPrItnKSJdmFa/4lg0gQls=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=N2d5BzS9/Wd74EdVqaUGKR44+nIm1HLc3Y/YCr+CwtTXvUxbzUQ0Rqkh6+zGWj98j
	 C2fCd0J8bEWGBRiNFcjuegbCHlxn3+BeQvkWzg9zlrnaEfcai1tDPuCNFKF4CVn+Xe
	 0mqtl9a8uXZaD09Q967/pGByqmiaS823XAhpw51yTQAWyaOqwjLu9UGPHTFPkeEtXN
	 Rm+OHPk5uLUo4AaodkvhVKEMJaPWYm5YIOg6xlvh4TGRCY5tiWSW1nPKHctkQ4dy9+
	 PLPjpIRNx4svjyGaM3SOpMQsHubRhAi0LLbaz8QVQ0Yva/hTnIcu+fQvECrcf0l4SU
	 L233YMshwkQaw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BDC3808236;
	Sun, 13 Dec 2026 17:12:38 +0000 (UTC)
Subject: Re: [GIT PULL] Rust fixes for 7.4 (5th)
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261213132011.11721-1-ojeda@kernel.org>
References: <20261213132011.11721-1-ojeda@kernel.org>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261213132011.11721-1-ojeda@kernel.org>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/ojeda/linux.git tags/rust-fixes-7.4-5
X-PR-Tracked-Commit-Id: b37698770845296feb5be65ddf26fa002d4df0cf
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 8e858401c74b2e433c19731631dec4c408014d23
Message-Id: <179718195719.1906277.14693008884170056348.pr-tracker-bot@kernel.org>
Date: Sun, 13 Dec 2026 17:12:37 +0000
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

The pull request you sent on Sun, 13 Dec 2026 14:20:11 +0100:

> https://git.kernel.org/pub/scm/linux/kernel/git/ojeda/linux.git tags/rust-fixes-7.4-5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/8e858401c74b2e433c19731631dec4c408014d23

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
