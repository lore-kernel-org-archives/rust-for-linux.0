Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796080797;
	b=W/TOVk4MalYsqaeb4Lco0yfjoLyfIu1xPfZuBrBjCSDbBKc+WkhoeFe1F7vPCqLpCdu3
	 RbBV85KwoDL59JGep2YufTkxa3yPlj4eQsEBICcMzY4ac3O/g8kijBzds/LQ/5FrAZGlj
	 GgEJfYdhxsDB4prJQ6QvWi93W2rnlH37JlNFGlvr33iPGo2//N6MZbQD5SSeLrw2TeQ16
	 SdOGnMXWtCjqCwcjL3YxaQfT0rt/XUMfB2icIniyrBQ3mgct/RdSdSkMGxey/MRjDy3V9
	 fNr7dBjfWW5JOKDrUfK4zsGMYPiknZgwEykQFr8eK8UaROV2I9L9buK0KrF0wH3E/ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080797;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hPBoY1RQQPa9jxBM2o+tzW6HXJYWQgRB7ElWH8xeitU=;
	b=tJyp1Fqu8DjPO3F/UsTqwkqsxrOFRfwBzSj9S59vSSgSkrNF5HH31gsRJz88O3JklMHl
	 WtB/1AR5gcHkInSm9sBqS7zYXSbug1Epw/uuVVP4veC6isQg/L4+IjXh+55sE0kvO4Xc2
	 ZDY0LiZ23rHGHMnYJ8Vg+rqs3F47+Qos4m4wUMRYQ9V1kaDt1wA3EZwgilyUkvomiMLO0
	 9iXZnj7/7jSksROCvJoq1zpix5kqWqnjvgsH/n0I+6Z06+cjDI0MX7+aTiW/+y8M99Neo
	 9DP8wLgMUt3Ess1M2UjA0vQSsg8ELJ5VFfRZ5XmoTejVMB+gXZprJ67tyPNvOyzB7Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aHCI5grD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40310606A31A;
	Mon, 30 Nov 2026 23:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aHCI5grD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5296C1F00896;
	Mon, 30 Nov 2026 23:19:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796080796;
	bh=hPBoY1RQQPa9jxBM2o+tzW6HXJYWQgRB7ElWH8xeitU=;
	h=From:To:Cc:Subject:Date;
	b=aHCI5grDnQYStW2Az8El63f4/uyYmqlhsAQWdT8UT8nfAYZvviyb38xWWfsur+0Pa
	 214Rs1eH1xBCpP432A8Hxn7k0Q0KIBvb3IhxfFq8NEcRHi/Ql6USLGbFOpViIHY/dx
	 K+I0jeucWkN9t7j8sElrtyuc6RWb1O113AWV6ETpbYfYfjODpJYQhpUyaUJHKGAade
	 28vLT57z9ngQrJs8jwVfTaxVvfIirPV7+pMHsbrw3n3rhY7CuTCQzsCGZ60kAKAAjP
	 hi4By4cGWp3/AWpCpkytOqIcjwr+ksx7i/fbBSSnyhEpo0t4K/8yMGohu25A/tn/7M
	 iS8CIM36TUu6A==
From: Danilo Krummrich <dakr@kernel.org>
To: dakr@kernel.org,
	aliceryhl@google.com,
	daniel.almeida@collabora.com,
	airlied@gmail.com,
	simona@ffwll.ch,
	lossin@kernel.org,
	gary@garyguo.net,
	ojeda@kernel.org,
	boqun@kernel.org,
	bjorn3_gh@protonmail.com,
	a.hindborg@kernel.org,
	tmgross@umich.edu,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev
Cc: dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/3] drm/tyr: use pin-init self-referential support
Date: Tue,  1 Dec 2026 00:19:34 +0100
Message-ID: <20261130231950.955224-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series uses pin-init's self-referential support to replace Arcs for
resources whose lifetimes are bounded by their owners.

It also cleans up lifetime names and simplifies firmware loading cleanup with
ScopeGuard.

Changes in v2:
- Use generic names for covariant lifetime parameters and resource names
  for invariant ones.
- Include VmAsData, GpuVmData, the VM operation types and PtUpdateContext
  in the lifetime cleanup.
- Drop the pin-init lint suppression patch and temporarily allow
  clippy::multiple_bound_locations in Tyr instead.

Danilo Krummrich (3):
  drm/tyr: clarify resource lifetime names
  drm/tyr: use pin-init self-referential support
  drm/tyr: use ScopeGuard for firmware loading cleanup

 drivers/gpu/drm/tyr/driver.rs            |  38 +++--
 drivers/gpu/drm/tyr/fw.rs                | 151 +++++++++----------
 drivers/gpu/drm/tyr/gem.rs               |  15 +-
 drivers/gpu/drm/tyr/mmu.rs               |  56 ++++----
 drivers/gpu/drm/tyr/mmu/address_space.rs |  54 +++----
 drivers/gpu/drm/tyr/tyr.rs               |   5 +
 drivers/gpu/drm/tyr/vm.rs                | 175 +++++++++++------------
 7 files changed, 247 insertions(+), 247 deletions(-)


base-commit: abfb640b2374e26de8ff81d488c39d8254db538e
-- 
2.56.1

