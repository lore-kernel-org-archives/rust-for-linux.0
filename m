Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628061;
	b=cRebd+sGNWhI2jx6+kKXso/OM7G/ju5M/Y9Ba6V77WuMCAvzQvJRr8zncE2s4XBSt+86
	 zG+xb+ZdPyIBp/CM9HpGT3IMvKR0+W+Ko6blRzBebekbcQ7T5oSVu8bvW7afLvv09qhgr
	 6MJxoqJSYIz0nmis7f3fyHMTVjl+NPYeHmcfrzhxe0VQt8l2K/AiiHsJDleFrPRuiTgbu
	 1R77YKPUP8sWTs8S9A5MbbhrHi3e3WlOWXI8KKhF6rtXXWaH0/4pH2YVOF4uvP1zgeZC0
	 LLAJ7P24ehyJFv4pX4JomdKkymx3dLVYJBGxchxhXsWQNXsOySEG5H8oKAqOA2cT9mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628061;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Debian-User;
	bh=apRJg5iioj5BDz9/XnUvVIUdf4qDt7FHqFEf9NscCPk=;
	b=TMPEUmP6i7ncyFkaJoJzg3KZqtDJTeuFWB8zJ4vQ4yMKhdAFyVkm2otSPDvwxn204gQy
	 oMV51oswbpnRDmEtTBsLXnL8ttZwzastkFIKyoLiemmFrENrPhWbeNiWhFZCIu7V2RUDM
	 NCaKyKV2s3/X7W+4dtxJvzL/3/TizgBPtbDqE07/cyPUogu1bT4UB1JULXveQjOpMFMZH
	 WWvMALsYT0l9LwsrCbsn67/mnsiOZrUH/WJyzSVeZWat/mtkm+HEky01u0vTXgmvVjRz2
	 Lu9ucMbW80LLRmDOtTWsxcwRm3rIw3V3mrQ/nhNBYI2GUXEyCsBsBbVVjvkzfUrBF2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b="Qzi/KfrI";
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5253606A32D;
	Fri, 18 Dec 2026 21:07:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5253606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=Qzi/KfrI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=apRJg5iioj5BDz9/XnUvVIUdf4qDt7FHqFEf9NscCPk=; b=Qzi/KfrICvOG1JQfej/NeAOrrX
	dghYAomtjvr6uQmazDg4aFOlxs8CrBb/QNeDRaqGhuWpRhOad8Jn7AhwVdyyQdLR1Do+fUlbBKemQ
	1SHBwGIUEbADVILJ+LrJBL1ikyC9bAhjHLBemiz/YLDqDcrfaor6qpY4S2ZiumVj93uIHwgRNULe9
	v2UDqNEwUcQPW42aCqqr+38QiSEn1qt9JUHvXr3nu6+vGt/VuybayzHXQ6nQZXG3/NgeQZilicbKW
	OINRVnThTL4jr9vC233zGkVetevZmd1ARE21TDs14kv1Mn+CX89ZB/4bZLaxeOPHXLKJAGBDOESb8
	Ym/LyZdw==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <leitao@debian.org>)
	id 1xefAw-000mZp-1q;
	Fri, 18 Dec 2026 21:07:38 +0000
Date: Fri, 18 Dec 2026 13:07:34 -0800
From: Breno Leitao <leitao@debian.org>
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Subject: Re: [GIT PULL] Rust configfs changes for v7.5-rc1
Message-ID: <ayWf70WYhXdU6nej@gmail.com>
References: <20261211133049.a86d4abb085df167@kernel.org>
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
In-Reply-To: <20261211133049.a86d4abb085df167@kernel.org>
X-Debian-User: leitao

On Fri, Dec 11, 2026 at 01:30:49PM +0100, Andreas Hindborg wrote:
> Hi Breno,
> 
> Please pull these changes for the Rust configfs abstractions for
> v7.5-rc1. There is one fix, marked for stable, and an update of the
> 'CONFIGFS [RUST]' entry in MAINTAINERS. I moved the tree to a dedicated
> repository, which is also where this pull request is fetched from.

Pulled into configfs-next, thanks. It is part of my configfs pull
request to Linus for 7.5.


