Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491523;
	b=IP+2L9np0lgeogF18GSkoCLBR0h3ZFwvnoCzCIowgjJQ9gOZ54/htyfP7zUzdc7x2l8I
	 9pnVyMVbl+FAq/3AXzeEFnNIi6pgB5QOQ2r1RzKV+2O2q82KOTsEcL+Mra9UfcQA6gkWO
	 X39lGxPVaN1/jXrQskpgHKeTS5RgVQHEH0BaPYLsnFM03hxLHPaiFC9cjuOAb2AYZXIBR
	 9+7FsDbj5OQGAzLdNptgqkihUHoaxnySChXBwW2Gba18BKfCtE5evbHxEF5RsMqf5fuY9
	 v1DQTqRZMn4wH3hvTgVk/wP7znSLclpMpncnbQjXiVgycbFZTiYgAtZN+Sx1isFl/3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491523;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FJK95/tFyoizyMlVJyWVF1j0A9S+F8peAvfqNf6jMBc=;
	b=ue79IhM2eZyJtc6afhqhvaxwQVrEDm4m21Mm/1/2/AGyELLNmuvzCrXn3L772C6AaOlw
	 LWDrzwp+SSCu6nSiaM4TnskaJOlIUeaQPXBs8JusZ4HuiA0axiTQyGbX3vmOiCFISNw5Y
	 2VIfSx8gUtfaaS80kN9UXdBSWUgLYBB2DrVwBwwYA8FSPcXNae0kAZLW6Px//Y7vma4eD
	 Xc2GrWUcocyGhlhGTNMZ2KUPtVRamui2niFqTR8QjeXBSfU1vSyNfLjUJ0AlByXEtsPOZ
	 +IwG8KLVB1+j/QP2gKEG/mXRQiKrsMSGqeXJfXw2oS1bKsxSvb30NHQ2WkkTQuD9CKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I+f8xPMs;
	arc=none smtp.remote-ip=91.218.175.210
Received: from mta0.migadu.com (out-210.mta0.migadu.com [91.218.175.210])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D33606A681
	for <rust-for-linux@vger.kernel.org>; Sat,  5 Dec 2026 17:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78D33606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I+f8xPMs
X-Envelope-To: rust-for-linux@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=FJK95/tFyoizyMlVJyWVF1j0A9S+F8peAvfqNf6jMBc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796491520; v=1; x=1797096320;
 b=I+f8xPMslJhDd7hVaLQt4avpSTopt/zczfFRRcQofPNsBCin9KNrfLW/cX1c7CXkAtYj3cjI
 FHV5gzU2MguhXJU2gE/N8An8gNKueO+GvNGTAcXencmHmn/cbRDOL+5YbREoitKuoy8zyMjyhRy
 BmEE/saliVIGal81739t5Sco=
X-Envelope-To: rust-for-linux@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 831316b2336dfab0;
	Sat, 05 Dec 2026 17:25:16 +0000
X-Mizu-Trace-ID: 831316b2336dfab0
X-Migadu-Flow: FLOW_OUT
From: Igor Korotin <igor.korotin@linux.dev>
To: gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org,
 johan@kernel.org, david.m.ertman@intel.com, iweiny@kernel.org,
 leon@kernel.org, ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net,
 bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org,
 aliceryhl@google.com, tmgross@umich.edu, daniel.almeida@collabora.com,
 tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev,
 bhelgaas@google.com, kwilczynski@kernel.org, markus.probst@posteo.de
Cc: driver-core@lists.linux.dev, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org,
 linux-serial@vger.kernel.org, linux-usb@vger.kernel.org
Subject: Re: [PATCH 5/7] rust: i2c: remove the unbind() callback
In-Reply-To: <20261112005455.1224352-6-dakr@kernel.org>
References: <20261112005455.1224352-6-dakr@kernel.org>
Message-ID: <1796491510449.3251c715df864fa786afb370f6daac9a@linux.dev>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 05 Dec 2026 17:25:16 +0000

Acked-by: Igor Korotin <igor.korotin@linux.dev>

Igor
