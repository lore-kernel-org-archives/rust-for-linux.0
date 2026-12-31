Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798725990;
	b=RIxV32uQyhPQff/enPdnPy1xZWuDs8YKrMGs7VKDVoFFYyPjZNC7l+zACbGsCnXz7fnB
	 FZ5mIDJcE4+Z+fShDwJpymB6R8HYrKciJNOHZoFkniVZizfVyz/v+TVaZwhpvq63sN/pA
	 nvH2wdlDkWC3AzJciPjBR+SaRvD0i9j8DMg19pNaPNEO0D96ejyRovKEsvBc/s1IVA+MF
	 c/GMJNzbgEGfC5dN+Elr+AYF3Yu+2OUlJkWkhGAz3k1AeswJ8SIwJPb8H9sB4o2z1oeBV
	 xWZmXZq/wxC0ARralIziFp/LfO6OCZ4O/DmUb+Cc8DRDQIA/L1lgacipi6jB8eAQv5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798725990;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ta3X0fP2vIL4qKVwOYb6K42kmvnYeOhr932ghSvPcB0=;
	b=3uWvd+Cg+gGZLFQTXiq8l9cEM0gy2kk4pDsgXkZi3aRlDoUlQRMCT6caUcjDCPXYAw1d
	 VvaQjulDm5f5jOdUZn2NZrAB2xDfyq6PCSFhafQj1nbp6dTQI8u0IzrhY9lOWbYk2dCzV
	 fsyuG34iXUWZB8OR0nDZkeLjSWcFkRM90ICf2FUo1YKaiEXR/UHmBsGN6ce4epwwA0eXv
	 YM3GDWHwVVXVpSPJgVdgEguj0WxcnSstClc7oGclEXdWWoQ79OJJGGF9gROue09dESLDs
	 ijeqXRjM4cTQATSWWNdOieU5ofzh7JS/VSSZba06Fb1ckbUW58w6/78X4PjSQDKnD1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZU96RVpN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0426606A31F
	for <rust-for-linux@vger.kernel.org>; Thu, 31 Dec 2026 14:06:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZU96RVpN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EADD21F000DE;
	Thu, 31 Dec 2026 14:06:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798725990;
	bh=ta3X0fP2vIL4qKVwOYb6K42kmvnYeOhr932ghSvPcB0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ZU96RVpNAu7ll5jr/78P33r1k5leSn2g9xpbkoXZhaiencPDINFyUq+1h1rX/Qwd5
	 FYUiqoeboS4I5F2ZYmfs4f77IsaEDVRA/k5fijbbXj3JIEVivFCDJgAauP6OMVgKlC
	 kF0YmV9do3teWbX6K5ROc8HJZ0e9N9ltZdl6ceCLJgT8uCqYAD5dz7oEUCglPKUhyh
	 vUaNuSly9tredgORkoCTr3WRdGzU86+wr/+ig1cwoO5RouqTZJ6jgEkupXt8Vvi2Yz
	 yzYcGpjcu9G6C32fwx4b6dolYaNMa/dEpKMVIK9lDe5lGuoEbG4oyIy0/7tLo8lBvP
	 BS/ThX0SaL+iA==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id 76741198003A;
	Thu, 31 Dec 2026 09:06:28 -0500 (EST)
Received: from ams-frontend-01 ([10.64.2.36])
  by ams-compute-01.internal (MEProxy); Thu, 31 Dec 2026 09:06:28 -0500
X-ME-Sender: <xms:ZGE2a40yAm-i51XIsGr-dsrOK2wE45FbfhmaEYQvnNcymN_t93U_kA>
    <xme:ZGE2a2I1y00eYUwePSthtzBzg9vv2udcQfm3AhLunDCHHOlgzNCXbFcYiSa5BWrmn
    8UG1l8dg-1WsxFP1nNG9Wk_7Tc0UInx-WqlFEUpHir-_yCroe1rYA>
X-ME-Received: <xmr:ZGE2a7ie8T8z9O11qLp-Z4q7tba7GB0StbxPWKPOmjsi0WQTqn4VNlnFnjkncyaLW97j>
X-ME-Proxy-Cause: dmFkZTGAU36MLpeuvOVnuFs+wsYVg6TcHz+CWlcKQ6sQLqEnM86ldwSSNmeek5FdhmkNSy
    M6wiUC6Hm6ecICjTsnsH50njlS9wG1YNS3kIQ54+IV9rJgnCuac/WhEm0O6aLqHVfy6RU+
    lndzi5ocJFXNzsz6iA6hTqin7Gx8FM9FYteTVzyPrkBkfOQfPjP/gf/n/+zv8hKS5P4/MX
    6K/Qwz7LUyUWgQr1gurXlXwOa7/Oyr2paP1yyMxiKpO+UZowmiyHvObDzbNVXww1oz62bQ
    Ss+spynm13XE7R/+cIOff+Uo5n2XLNF1NB5FDAYAvs+5jGdEmWZ0LWz576XuHS5d0G0mdp
    lzI3/in3EGLak6EGl3mCqTxL+o7OAEonbrNw2pl9L+GNtX0vCEv7gzgi0ByPiSaiodPKtW
    SsNOCvdQC2w5h5CzkYmAsiq+WFTxK0v4uiJ6XedIaPVe9PLOWC0xqoq7b5Et0PLPOoH33J
    kB/TVeiP+oXzDhBNxLDwnyCUnbzUkGwzu8M7DK7MXkhaPD28OBla/BnijJxCA4Xj8jAwgh
    djuKcHlkyOQPimtJ3IRns1xAT3xYCslvdmGi21/JuVss/P2vLkAz3pLITPTjl2f0M2/i5m
    XxY6g9mw8Tuvnyidf+ZoJIF7vae5EEc6QawIh2ucM1mdMpUg4tLU8kmJkzaA
X-ME-Proxy: <xmx:ZGE2a-BbHAkk94VuVP9Kp1S0mIZ2gVJY_9BACNyJqW6QpFdnZjZ3hw>
    <xmx:ZGE2a17H3uE1QAc1Mthuctjf25xAxlwhSnnBzhEEc-30tjjfwyH5kA>
    <xmx:ZGE2a7FnE2T6NIhF2xKPglKW2mDeNk40LIOCtAb3XDhSlbvCdf3ZRQ>
    <xmx:ZGE2a4DuEqoZDKgH4Kchq2wmWNPqrYxtEfDDGI84L_KM_aWhGaTwZg>
    <xmx:ZGE2a4wSz6wYnO6VplQWgGgrzH4oUIhcKKc7NXaT4ZM3ivrqdkbUsEhh>
Feedback-ID: i78584a88:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 31 Dec 2026 09:06:26 -0500 (EST)
Message-ID: <7cfb0ea0-70af-4d47-9dc8-0e720902574f@kernel.org>
Date: Thu, 31 Dec 2026 15:06:25 +0100
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/tyr: add missing newlines to log messages
To: Bohdan Tsap <bohdaq@gmail.com>
Cc: deborah.brouwer@collabora.com, daniel.almeida@collabora.com,
 aliceryhl@google.com, airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org,
 boris.brezillon@collabora.com, dri-devel@lists.freedesktop.org,
 rust-for-linux@vger.kernel.org
References: <azV8XFvlW4uI4ULd@um790>
 <20261231021937.1075676-1-bohdaq@gmail.com>
From: Danilo Krummrich <dakr@kernel.org>
Content-Language: en-US
In-Reply-To: <20261231021937.1075676-1-bohdaq@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/31/26 3:19 AM, Bohdan Tsap wrote:
> If that's worth having for Tyr, I'll send a v2 with the commit message
> fixed. If not, please drop it.

It would be good to keep this consistent, deviating hurts muscle memory and
bothers every project with the question of which scheme to follow.

Thanks,
Danilo
