Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969232;
	b=WIKv+NRMudCmphPdFa7IwcBb++LHW0uOY3irUIJ5lV2FVtnf/Dg8Mr4FZlDQPPYbKRYc
	 ieGQdpvdmHof2iz1LmNdCCwNmLtCs+UTPEflj5vPKGK8eYfubOjBdlIq+j/QVRXHQoVqH
	 /ZIGBcEwQdlx9QI/O/Zj8eCYhAn9dhCSUcuDs3QpTnihj4K1qghZE7bPKd2rHSEXGRsrj
	 Csb1fUAO1SHuTEvk1nKv6KP9c1nRz3zUCMSWq5D5Q28WfX8XQl6WqaTxFLWAfWsMToQ7K
	 S5kxRQi0R+BbHiLmQ645gfmoCkqFAP4/TtizedY8EeLNuY8zIva+KtmEkYbp0xJH6VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969232;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=e9srriIEoveHINclSk0TSVVcP5zSXthoJ/gpnfYiDHo=;
	b=C2CqnpR9/nOT05JxmCtIInEatE/l5TcfOLqNuDq26COhKHobKuQL2yphqhG0tMqEXumx
	 LmTtxuobRp04ZcdKXHiAqbIZh9jj+QWKf8Cr8MWIEoxRLgdH11qQcB0EypXBIEjxarpY2
	 kRsV+sRXBElin8ZyNCOneR1tUsjRTTZSyWGZBxWusLbMGA7B/oSegefrfnunU8n+lzG/3
	 TpYLyYvSkde1XeL7BmSI+M9qUwAO4Q1tBl6V/2dDHHzpJ6LhM04ZrXEk6yffXBjdqJ7qZ
	 HOyXSu1Pn8/V2VK6V2OzYrPxjGYkGoFXOEZVa8SX+84axYEXIXpZ/54ayaGYhtJwR5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kLCmUE+c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE597606A31A;
	Tue, 22 Dec 2026 19:53:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kLCmUE+c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5CE01F000DA;
	Tue, 22 Dec 2026 19:53:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797969232;
	bh=e9srriIEoveHINclSk0TSVVcP5zSXthoJ/gpnfYiDHo=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=kLCmUE+cGjN4X7KWx7+py/QCChQbG7ZlctHvw1RYkVlqmm3syUC5EMzb/4zMrApDu
	 hkAoXjKZ31o5UTRdNUvY/IIixM3jRLPsX8kh33W0OEEMj+8CxUHM5g2dWjSdbgsKJM
	 I3nNCEh/pckDLq3vnPErTqQXOPgjtx0/vTapG7UMFRJNUH5Q1hA0BFaeddBcUVQnJN
	 ndbPxyirtGy8X0A1tLxBMmeEYN+ieZfQX+/PhkO8LpOuBhsBIeJ6X/VD9o3psbAE4d
	 KVL80TB3JGRd+P8lgurmvvh36EEGTyzCAlQfqOLmnebIfxG7CwdqAdK4vd8mfE58qz
	 tSZTThHIh5GLQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 94DF8380823D;
	Tue, 22 Dec 2026 19:53:52 +0000 (UTC)
Subject: Re: [GIT PULL] Driver core changes for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <DNPQCJPWK31P.3AZO40T4IEDG7@kernel.org>
References: <DNPQCJPWK31P.3AZO40T4IEDG7@kernel.org>
X-PR-Tracked-List-Id: <driver-core.lists.linux.dev>
X-PR-Tracked-Message-Id: <DNPQCJPWK31P.3AZO40T4IEDG7@kernel.org>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/driver-core/driver-core.git tags/driver-core-7.5-rc1
X-PR-Tracked-Commit-Id: 35eaa53af173f9a52366eecf53205906e6e7415c
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: f2ff61f518c31c511059a2891418024190ad34ae
Message-Id: <179796923135.1166485.982135989031558839.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 19:53:51 +0000
To: Danilo Krummrich <dakr@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, Johan Hovold <johan@kernel.org>, Saravana Kannan <saravanak@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, driver-core@lists.linux.dev, rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sun, 20 Dec 2026 18:18:45 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/driver-core/driver-core.git tags/driver-core-7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/f2ff61f518c31c511059a2891418024190ad34ae

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
